import os, json, urllib.request, urllib.error, subprocess, shutil, datetime, time
from pathlib import Path
for line in Path(__file__).with_name('.env').read_text().splitlines() if Path(__file__).with_name('.env').exists() else []:
    if '=' in line and not line.lstrip().startswith('#'):
        k,v=line.split('=',1); os.environ.setdefault(k.strip(),v.strip())
KEY=os.getenv('GEMINI_API_KEY',''); BASE='https://generativelanguage.googleapis.com/v1beta/'
def api(path, payload=None):
    req=urllib.request.Request(BASE+path, data=None if payload is None else json.dumps(payload).encode(), headers={'x-goog-api-key':KEY,'Content-Type':'application/json'})
    with urllib.request.urlopen(req,timeout=60) as r: return json.load(r)
def model():
    chosen=os.getenv('GEMINI_MODEL','auto')
    if chosen!='auto': return chosen.removeprefix('models/')
    data=api('models?pageSize=100'); models=[]
    while True:
        models.extend(m['name'].split('/')[-1] for m in data.get('models',[]) if 'generateContent' in m.get('supportedGenerationMethods',[]))
        if not data.get('nextPageToken'): break
        from urllib.parse import quote
        data=api('models?pageSize=100&pageToken='+quote(data['nextPageToken'],safe=''))
    candidates=[m for m in models if 'flash' in m and not any(x in m for x in ('image','audio','tts','live','preview','experimental','embedding','robotics'))]
    if not candidates: raise RuntimeError('Set GEMINI_MODEL in .env to an available text model.')
    return sorted(candidates,reverse=True)[0]
def android(*args):
    if not shutil.which(args[0]): raise RuntimeError('Install Termux:API app and pkg install termux-api')
    return subprocess.run(args,capture_output=True,text=True,check=True,timeout=90).stdout.strip()
def main():
    if not KEY or KEY=='your_api_key': print('Set GEMINI_API_KEY in .env'); return
    try: selected=model()
    except Exception as e: print('Model setup failed:',e); return
    history=[]; voice=False; lang=os.getenv('JARVIS_LANGUAGE','ta')
    for line in ['╔══════════════════════════════╗','║ MRAPRGUILD JARVIS AI v1.0    ║','╚══════════════════════════════╝']:
        print('\033[96m'+line+'\033[0m'); time.sleep(.12)
    print('Model:',selected,'| /voice /text /ta /en /reset /battery /time /open URL /exit')
    while True:
        try:
            if voice:
                print('Listening... (say text or exit to switch)')
                q=android('termux-speech-to-text')
            else: q=input('You > ')
            q=q.strip()
            if not q: continue
            if q.lower() in ('/exit','exit'): break
            if q.lower() in ('/voice','voice'): voice=True; continue
            if q.lower() in ('/text','text'): voice=False; continue
            if q in ('/ta','/en'): lang=q[1:]; continue
            if q=='/reset': history.clear(); continue
            if q=='/time': answer=datetime.datetime.now().astimezone().strftime('%Y-%m-%d %H:%M:%S %Z')
            elif q=='/battery': answer=android('termux-battery-status')
            elif q.startswith('/open '):
                from urllib.parse import urlsplit
                url=q[6:].strip(); p=urlsplit(url)
                if p.scheme not in ('http','https') or not p.hostname: print('Use a valid HTTP(S) URL'); continue
                android('termux-open-url',url); answer='Website opened.'
            else:
                pending=history+[{'role':'user','parts':[{'text':q}]}]
                result=api('models/'+selected+':generateContent',{'systemInstruction':{'parts':[{'text':'You are JARVIS, a helpful concise assistant. Preferred language: '+('Tamil' if lang=='ta' else 'English')+'. Never claim to execute device actions.'}]},'contents':pending})
                parts=result.get('candidates',[{}])[0].get('content',{}).get('parts',[])
                answer='\n'.join(p['text'] for p in parts if 'text' in p and not p.get('thought'))
                if not answer: print('No response returned.'); continue
                history=(pending+[{'role':'model','parts':[{'text':answer}]}])[-20:]
            print('\033[92mJARVIS >\033[0m',answer)
            if voice: android('termux-tts-speak','-l',lang,answer)
        except (KeyboardInterrupt,EOFError): break
        except Exception as e: print('Error:',e); voice=False
if __name__=='__main__': main()
