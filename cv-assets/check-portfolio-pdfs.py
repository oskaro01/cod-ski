"""Verify portfolio annotations in the two exported CV PDFs."""
import ctypes
import json
import sys
from pathlib import Path

root = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(root / 'audits' / 'nuurmart' / 'pdf-tools'))
import pypdfium2 as pdfium
from pypdfium2 import raw

results = []
for name in ['CV-Sabit-Al-Hasan-Without-Photo', 'CV-Sabit-Al-Hasan-With-Photo']:
    document = pdfium.PdfDocument(str(root / 'cv-versions' / f'{name}.pdf'))
    matches = []
    for index in range(len(document)):
        page = document[index]
        textpage = page.get_textpage()
        cursor = ctypes.c_int(0)
        link = raw.FPDF_LINK()
        while raw.FPDFLink_Enumerate(page, ctypes.byref(cursor), ctypes.byref(link)):
            action = raw.FPDFLink_GetAction(link)
            if not action or raw.FPDFAction_GetType(action) != 3:
                continue
            size = raw.FPDFAction_GetURIPath(document, action, None, 0)
            buffer = ctypes.create_string_buffer(size)
            raw.FPDFAction_GetURIPath(document, action, buffer, size)
            uri = buffer.value.decode('utf-8')
            if uri.rstrip('/') != 'https://port-main-m.vercel.app':
                continue
            box = raw.FS_RECTF()
            raw.FPDFLink_GetAnnotRect(link, ctypes.byref(box))
            label = textpage.get_text_bounded(box.left - 1, box.bottom - 1, box.right + 1, box.top + 1).strip()
            matches.append({'page': index + 1, 'label': label, 'url': uri})
        textpage.close()
        page.close()
    assert any('Portfolio' in match['label'] for match in matches), f'Missing visible Portfolio link: {name}'
    results.append({'file': name + '.pdf', 'pages': len(document), 'portfolioLinks': matches})
    document.close()
print(json.dumps(results, indent=2))
