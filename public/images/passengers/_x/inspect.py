import sys, time, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
sys.path.insert(0, BASE)
import run
url = sys.argv[1] if len(sys.argv) > 1 else 'chrome://password-manager/passwords'
wait = float(sys.argv[2]) if len(sys.argv) > 2 else 3.0
t = run.new_target('about:blank')
ws = run.WS(t['webSocketDebuggerUrl'])
try:
    try: ws.call('Page.enable', timeout=8)
    except Exception: pass
    try: ws.call('Runtime.enable', timeout=8)
    except Exception: pass
    ws.call('Page.navigate', {'url': url}, timeout=20)
    time.sleep(wait)
    for expr in ["document.title",
                 "location.href",
                 "document.body ? document.body.innerText.slice(0,3000) : 'NOBODY'",
                 "document.querySelectorAll('*').length"]:
        r = ws.call('Runtime.evaluate', {'expression': expr, 'returnByValue': True}, timeout=15)
        print('EXPR', expr[:40], '=>', json.dumps(run.js_val(r), ensure_ascii=False)[:3500])
finally:
    try: ws.s.close()
    except Exception: pass
    run.close_target(t.get('id',''))
