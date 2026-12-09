import sys, time, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
import run
url = sys.argv[1] if len(sys.argv) > 1 else 'chrome://password-manager/passwords'
wait = float(sys.argv[2]) if len(sys.argv) > 2 else 4.0
t = run.new_target('about:blank')
ws = run.WS(t['webSocketDebuggerUrl'])
JS = r"""(()=>{
function txt(root, depth, out){
  if(!root || depth>12) return out;
  let kids = root.querySelectorAll ? root.querySelectorAll('*') : [];
  for(const el of kids){
    if(el.shadowRoot){ out.push('SHADOW:'+el.tagName); txt(el.shadowRoot, depth+1, out); }
  }
  let tc = (root.textContent||'').replace(/\s+/g,' ').trim();
  if(tc) out.push('TEXT['+depth+']:'+tc.slice(0,500));
  return out;
}
let out=[]; txt(document, 0, out);
let items = document.querySelectorAll('*');
let sels = [];
for(const el of items){ if(el.shadowRoot){ sels.push(el.tagName.toLowerCase()); } }
return JSON.stringify({sel:sels, out:out.slice(0,60), html:document.documentElement.outerHTML.length});
})()"""
try:
    try: ws.call('Page.enable', timeout=8)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=8)
    except Exception: pass
    ws.call('Page.navigate', {'url': url}, timeout=20)
    time.sleep(wait)
    r = ws.call('Runtime.evaluate', {'expression': JS, 'returnByValue': True}, timeout=20)
    v = run.js_val(r)
    print(v[:8000] if isinstance(v, str) else json.dumps(v)[:8000])
finally:
    try: ws.s.close()
    except Exception: pass
    run.close_target(t.get('id',''))
