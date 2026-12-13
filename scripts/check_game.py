"""Lightweight syntax gate for the current single-file MVP; not gameplay QA."""
import html.parser
import pathlib
import subprocess
import tempfile

class ScriptExtractor(html.parser.HTMLParser):
    def __init__(self):
        super().__init__()
        self.in_script = False
        self.scripts = []
    def handle_starttag(self, tag, attrs):
        if tag == 'script' and not dict(attrs).get('src'):
            self.in_script = True
            self.scripts.append('')
    def handle_endtag(self, tag):
        if tag == 'script':
            self.in_script = False
    def handle_data(self, data):
        if self.in_script:
            self.scripts[-1] += data

p = pathlib.Path(__file__).resolve().parents[1] / 'game' / 'index.html'
extractor = ScriptExtractor()
extractor.feed(p.read_text(encoding='utf-8'))
assert extractor.scripts, 'No inline game JavaScript found'
for script in extractor.scripts:
    with tempfile.NamedTemporaryFile('w', suffix='.js', encoding='utf-8') as f:
        f.write(script)
        f.flush()
        subprocess.run(['node', '--check', f.name], check=True)
print('JavaScript syntax validated; gameplay NOT validated')
