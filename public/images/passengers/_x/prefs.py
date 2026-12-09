import json, os
UD = r'C:\laragon\www\mch\public\images\passengers\_x\ud2'
p = os.path.join(UD, 'Default', 'Preferences')
d = json.load(open(p, encoding='utf-8'))
def g(*keys):
    cur = d
    for k in keys:
        if isinstance(cur, dict) and k in cur: cur = cur[k]
        else: return '<missing>'
    return cur
print('credentials_enable_service', g('credentials_enable_service'))
print('profile.password_manager_enabled', g('profile','password_manager_enabled'))
print('profile.password_manager_leak_detection', g('profile','password_manager_leak_detection'))
print('autofill.profile_enabled', g('autofill','profile_enabled'))
print('autofill.credit_card_enabled', g('autofill','credit_card_enabled'))
print('signin', g('signin'))
print('account_info', json.dumps(g('account_info'))[:400])
print('profile.name', g('profile','name'))
print('profile.exit_type', g('profile','exit_type'))
print('profile.content_settings', 'yes' if g('profile','content_settings')!='<missing>' else 'no')
print('sync', json.dumps(g('sync'))[:300] if g('sync')!='<missing>' else 'none')
