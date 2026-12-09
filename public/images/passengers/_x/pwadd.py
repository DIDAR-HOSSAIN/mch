import sys, time, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
import run
t = run.new_target('about:blank')
ws = run.WS(t['webSocketDebuggerUrl'])
JS = r"""(()=>new Promise((resolve)=>{
  const out={};
  function fin(){ resolve(JSON.stringify(out)); }
  try{
    const p = chrome.passwordsPrivate.addPassword({url:'http://c01.lab/login', username:'zztest', password:'zztest123'});
    if(p && p.then){ p.then(()=>{out.add='ok-promise'; setTimeout(fin,800);}, e=>{out.add='err-promise '+e; fin();}); }
    else { out.add='called'; setTimeout(fin,1500); }
  }catch(e){ out.add='ERR '+e; fin(); }
  setTimeout(fin, 9000);
}))()"""
JS2 = r"""(()=>new Promise((resolve)=>{
  try{ chrome.passwordsPrivate.getCredentialGroups((g)=>{ resolve(JSON.stringify((g||[]).map(x=>({n:x.name,c:(x.credentials||[]).map(c=>c.username)})))); }); }
  catch(e){ resolve('ERR '+e); }
}))()"""
try:
    try: ws.call('Page.enable', timeout=8)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=8)
    except Exception: pass
    ws.call('Page.navigate', {'url': 'chrome://password-manager/passwords'}, timeout=20)
    time.sleep(3)
    r = ws.call('Runtime.evaluate', {'expression': JS, 'returnByValue': True, 'awaitPromise': True}, timeout=20)
    print('ADD', (run.js_val(r) or '')[:1500])
    time.sleep(1)
    r = ws.call('Runtime.evaluate', {'expression': JS2, 'returnByValue': True, 'awaitPromise': True}, timeout=20)
    print('GROUPS', (run.js_val(r) or '')[:3000])
finally:
    try: ws.s.close()
    except Exception: pass
    run.close_target(t.get('id',''))
