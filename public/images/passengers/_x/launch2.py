import subprocess, time, urllib.request, os, sys
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
UD = os.path.join(BASE, 'ud2')
CHROME = r'C:\Program Files\Google\Chrome\Application\chrome.exe'
mode = sys.argv[1] if len(sys.argv) > 1 else 'headed'
for f in ['chrome_debug.log']:
    p = os.path.join(UD, f)
    if os.path.exists(p):
        try: os.remove(p)
        except Exception: pass
args = [CHROME]
if mode != 'headed':
    args.append('--headless=new')
args += ['--user-data-dir=' + UD, '--profile-directory=Default', '--remote-debugging-port=9223', '--remote-allow-origins=*',
         '--no-first-run', '--no-default-browser-check', '--disable-gpu', '--disable-dev-shm-usage',
         '--disable-background-networking', '--disable-component-update', '--disable-sync', '--no-pings',
         '--host-resolver-rules=MAP * 127.0.0.1:8765', '--ignore-certificate-errors',
         '--enable-logging', '--v=1']
if mode == 'headed':
    args += ['--window-position=-6000,-6000', '--window-size=900,600']
p = subprocess.Popen(args, close_fds=True, creationflags=0x00000008 | 0x00000200,
                     stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
print('LAUNCHED', mode, 'pid', p.pid)
ok = '-'
for i in range(40):
    try:
        v = urllib.request.urlopen('http://127.0.0.1:9223/json/version', timeout=2).read().decode()
        ok = v[:200]
        break
    except Exception:
        time.sleep(0.5)
print('CDP', ok)
