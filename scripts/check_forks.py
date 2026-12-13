import json
from pathlib import Path
from urllib.parse import urlparse
p=Path(__file__).resolve().parents[1]/'community'/'forks.json'
data=json.loads(p.read_text(encoding='utf-8'))
assert isinstance(data,dict) and set(data)=={'forks'} and isinstance(data['forks'],list)
assert len(data['forks'])<=100,'Too many entries'
seen=set()
for entry in data['forks']:
    assert isinstance(entry,dict) and set(entry)=={'name','url','description'}
    assert all(isinstance(entry[k],str) for k in entry)
    assert 1<=len(entry['name'])<=80 and 1<=len(entry['description'])<=250
    parsed=urlparse(entry['url'])
    assert parsed.scheme=='https' and parsed.hostname and not parsed.username and not parsed.password
    assert parsed.hostname.lower() not in ('localhost','127.0.0.1')
    assert len(entry['url'])<=500 and entry['url'] not in seen
    seen.add(entry['url'])
print('Fork directory schema validated')
