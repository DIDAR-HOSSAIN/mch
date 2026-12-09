import sys, time, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
import run
t = run.new_target('about:blank')
ws = run.WS(t['webSocketDebuggerUrl'])
JS = r"""(()=>new Promise((resolve)=>{
  const out={};
  const done=()=>{ if(out.a!==undefined && out.b!==undefined) resolve(JSON.stringify(out)); };
  try{
    chrome.passwordsPrivate.getCredentialGroups((g)=>{
      out.a = (g||[]).length;
      out.groups = (g||[]).slice(0,60).map(x=>({name:x.name, n:(x.credentials||[]).length,
        creds:(x.credentials||[]).slice(0,10).map(c=>({id:c.id,user:c.username,url:c.url||(c.urls&&c.urls[0]&&c.urls[0].url)}))}));
      done();
    });
  }catch(e){ out.a='ERR '+e; done(); }
  try{
    chrome.passwordsPrivate.getSavedPasswordList((l)=>{ out.b=(l||[]).length; done(); });
  }catch(e){ out.b='ERR '+e; done(); }
  setTimeout(()=>{ out.timeout=true; resolve(JSON.stringify(out)); }, 8000);
}))()"""
try:
    try: ws.call('Page.enable', timeout=8)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=8)
    except Exception: pass
    ws.call('Page.navigate', {'url': 'chrome://password-manager/passwords'}, timeout=20)
    time.sleep(3)
    r = ws.call('Runtime.evaluate', {'expression': JS, 'returnByValue': True, 'awaitPromise': True}, timeout=20)
    print((run.js_val(r) or '')[:12000])
finally:
    try: ws.s.close()
    except Exception: pass
    run.close_target(t.get('id',''))
