"""The translated guest must follow the same contract as native TFiles."""
from pathlib import Path
import sys
from difflib import unified_diff

reference = Path(__file__).with_name('fsedge.ref').read_text().splitlines()
if reference.count('direct_handle 0') != 1:
    raise SystemExit('Check the direct open_dev result in Kronos3vm')
expected = ['EDGE '+row for row in reference] + ['EDGE done']
expected[reference.index('direct_handle 0')] = 'EDGE direct_handle 1'
actual = Path(sys.argv[1]).read_text().splitlines()
if actual != expected:
    raise SystemExit('\n'.join(unified_diff(expected, actual, 'expected', 'translated', lineterm='')))
print(f'Translated osFiles: {len(reference)-1}/{len(reference)} VM results match, working direct handle verified')
