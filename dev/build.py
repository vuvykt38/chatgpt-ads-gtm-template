from pathlib import Path
import json
import base64
import struct
import zlib

root = Path(__file__).resolve().parent.parent
dev = root / 'dev'
names = {
    'page_viewed': 'Page view', 'contents_viewed': 'Content viewed',
    'items_added': 'Add to cart', 'checkout_started': 'Checkout started',
    'order_created': 'Purchase or booking', 'lead_created': 'Lead submitted',
    'registration_completed': 'Registration completed', 'appointment_scheduled': 'Appointment scheduled',
    'subscription_created': 'Subscription started', 'trial_started': 'Trial started',
    'product_list_viewed': 'Product list viewed (custom)', 'hotel_search_completed': 'Hotel search completed (custom)',
    'custom': 'Custom event',
}
def condition(name, value, op='EQUALS'):
    return dict(paramName=name, paramValue=value, type=op)

def field(kind, name, label, help, conditions=(), **extra):
    result = dict(type=kind, name=name, displayName=label, simpleValueType=True, help=help)
    if conditions:
        result['enablingConditions'] = list(conditions)
    return result | extra

def select(name, label, help, options, conditions=()):
    return field('SELECT', name, label, help, conditions,
                 selectItems=[dict(value=k, displayValue=v) for k,v in options.items()],
                 valueValidators=[dict(type='NON_EMPTY')])

def chunk(name, data):
    return struct.pack('>I', len(data)) + name + data + struct.pack('>I', zlib.crc32(name + data))

def icon():
    # Neutral bar chart on navy, no company artwork.
    rows = []
    for y in range(64):
        row = bytearray([0])
        for x in range(64):
            bar = (14 <= x < 22 and 35 <= y < 51) or (28 <= x < 36 and 24 <= y < 51) or (42 <= x < 50 and 13 <= y < 51)
            row.extend((136, 233, 209) if bar else (22, 38, 63))
        rows.append(row)
    png = b'\x89PNG\r\n\x1a\n' + chunk(b'IHDR', struct.pack('>IIBBBBB', 64, 64, 8, 2, 0, 0, 0)) + chunk(b'IDAT', zlib.compress(b''.join(rows))) + chunk(b'IEND', b'')
    return 'data:image/png;base64,' + base64.b64encode(png).decode()

init = [condition('action','initialize')]
event = [condition('action','event')]
params = [
    select('action','Action','Choose one action per tag.', {'initialize':'Initialize Pixel','event':'Send event','consent':'Update measurement consent'}),
    field('TEXT','pixelId','Pixel ID','Copy the Web Pixel ID from Ads Manager.', [condition('action','consent','NOT_EQUALS')], valueValidators=[dict(type='NON_EMPTY')]),
    field('CHECKBOX','matchingDisabled','Confirmed that automatic advanced matching is disabled','Required. Verify this in the Pixel owner account before initialization.',init,checkboxText='Automatic advanced matching is disabled'),
    field('CHECKBOX','adoptExisting','Use an existing SDK installation','Use only if its owner already initialized this Pixel, owns SDK loading and verified that matching is disabled on every Pixel sharing it.',init,checkboxText='Adopt the already-initialized Pixel'),
    select('consent','Measurement consent','Select the explicit measurement decision for the page SDK.',{'deny':'Deny','grant':'Grant'},[condition('action','event','NOT_EQUALS')]),
    select('eventName','Event preset','Pick a supported website event. Attach an exact-match Custom Event trigger.',names,event),
    field('TEXT','customName','Custom event name','Use 1–64 letters, digits, underscores or hyphens, starting and ending with a letter or digit.',event+[condition('eventName','custom')],valueValidators=[dict(type='NON_EMPTY')]),
    field('TEXT','eventId','Event ID','Optional stable identifier. Reuse for the same action across browser and server.',event),
    field('TEXT','value','Event value (major units)','Optional nonnegative decimal, e.g. 129.99. Supply currency when set.',event),
    field('TEXT','currency','Currency','USD, EUR, GBP, CAD, AUD, JPY or KWD, in uppercase. Required for priced values or items.',event),
    field('TEXT','items','Content items variable','Select a GTM variable returning the documented array.',event+[condition('eventName',n,'NOT_EQUALS') for n in ['lead_created','registration_completed','appointment_scheduled']]),
    field('TEXT','planId','Plan ID','Optional stable plan identifier for enrollment or custom events.',event+[condition('eventName',n,'NOT_EQUALS') for n in names if n not in ['subscription_created','trial_started','custom','product_list_viewed','hotel_search_completed']]),
]
value = lambda x: dict(type=8, boolean=x) if isinstance(x,bool) else dict(type=1,string=x)
def permission(id, params):
    return dict(instance=dict(key=dict(publicId=id,versionId='1'),param=params),clientAnnotations=dict(isEditedByUser=True),isRequired=True)
def listparam(key, items):
    return dict(key=key,value=dict(type=2,listItem=items))
def globalperm(path, execute):
    inputs = dict(key=path, read=True, write=True, execute=execute)
    return dict(type=3,mapKey=[value(k) for k in inputs],mapValue=[value(v) for v in inputs.values()])
permissions = [
    permission('access_globals',[listparam('keys',[globalperm('oaiq',True),globalperm('oaiq.q',False)])]),
    permission('inject_script',[listparam('urls',[value('https://bzrcdn.openai.com/sdk/oaiq.min.js')])]),
    permission('access_template_storage',[]),
    permission('logging',[dict(key='environments',value=value('debug'))]),
]
parts = {
    'INFO': json.dumps(dict(displayName='ChatGPT Ads Pixel — Community',description='Independent community web tag for the ChatGPT Ads Measurement Pixel. Requires advanced matching to be disabled.',id='cvt_Oaiq1',type='TAG',version=1,categories=['ADVERTISING','ANALYTICS'],icon=icon()),indent=2),
    'TEMPLATE_PARAMETERS': json.dumps(params,indent=2),
    'SANDBOXED_JS_FOR_WEB_TEMPLATE': (dev/'tag.js').read_text().strip(),
    'WEB_PERMISSIONS': json.dumps(permissions,indent=2),
}
def block(s, spaces):
    return '\n'.join(' '*spaces + line if line else '' for line in s.strip().splitlines())
scenarios = json.loads((dev/'scenarios.json').read_text())
parts['TESTS'] = 'scenarios:\n' + '\n'.join('- name: '+name+'\n  code: |-\n'+block(code,4) for name,code in scenarios) + '\nsetup: |-\n' + block((dev/'test-setup.js').read_text(),2)
(root/'template.tpl').write_text('\n\n'.join('___'+k+'___\n'+v for k,v in parts.items())+'\n')
