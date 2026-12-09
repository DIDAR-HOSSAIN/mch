import sys, os, json, time
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
import run

JS = r"""(()=>new Promise((resolve)=>{
  const out={steps:[]};
  const fin=()=>resolve(JSON.stringify(out));
  try{
    chrome.passwordsPrivate.addPassword({
      url:'http://testzz.lab/login', username:'zzuser', password:'ZzPass!2345', note:'n1', useAccountStore:false
    }, ()=>{
      out.steps.push('add_cb');
      setTimeout(()=>{
        try{ chrome.passwordsPrivate.getSavedPasswordList((l)=>{out.n=(l||[]).length;
          out.items=(l||[]).map(x=>({u:x.username,url:x.url}));fin();}); }catch(e){out.err=''+e;fin();}
      },1500);
    });
    out.steps.push('add_called');
  }catch(e){ out.err=''+e; fin(); }
  setTimeout(()=>{out.timeout=true;fin();},9000);
}))()"""

t = run.new_target('about:blank')
ws = run.WS(t['webSocketDebuggerUrl'])
try:
    try: ws.call('Page.enable', timeout=8)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=8)
    except Exception: pass
    ws.call('Page.navigate', {'url': 'chrome://password-manager/passwords'}, timeout=20)
    time.sleep(3)
    r = ws.call('Runtime.evaluate', {'expression': JS, 'returnByValue': True, 'awaitPromise': True}, timeout=20)
    print(run.js_val(r))
finally:
    try: ws.s.close()
    except Exception: pass
    run.close_target(t.get('id',''))
