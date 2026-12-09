import os, shutil, json
BASE = r'C:\laragon\www\mch\public\images\passengers\_x'
SRC = r'C:\Users\IT_Admin\AppData\Local\Google\Chrome\User Data'
UD = os.path.join(BASE, 'ud4')
D = os.path.join(UD, 'Default')
os.makedirs(D, exist_ok=True)
def cp(rel, dst=None):
    s = os.path.join(SRC, rel)
    d = os.path.join(UD, dst or rel)
    if not os.path.exists(s):
        print('MISS', rel); return
    try:
        shutil.copy(s, d); print('OK', rel, os.path.getsize(d))
    except Exception as e:
        print('ERR', rel, str(e)[:120])
cp('Local State')
for f in ['Login Data', 'Login Data For Account', 'Preferences', 'Secure Preferences', 'Web Data', 'Bookmarks']:
    cp(os.path.join('Default', f), os.path.join('Default', f))
print('exists LD', os.path.exists(os.path.join(D,'Login Data')), os.path.getsize(os.path.join(D,'Login Data')))
