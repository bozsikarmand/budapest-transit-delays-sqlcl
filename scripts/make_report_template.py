"""Build the AOP Word template for the weekly delay report.

AOP fills {tags} from kfg_report.data_sql; {#routes}...{/routes} in one table
row repeats that row per route.

The template is stored base64-encoded, as a text static file of the APEX app:
SQLcl 26.3 `project stage` reads changed APEXlang files as UTF-8 text and
fails on a binary .docx. kfg_report.template_base64 reads it back.

Run from the repository root:

    uv run --no-project --with python-docx python scripts/make_report_template.py
"""
import base64
import io
import textwrap
from pathlib import Path

from docx import Document
from docx.enum.table import WD_TABLE_ALIGNMENT
from docx.shared import Pt, RGBColor

OUT = Path("src/database/kfg/apex_apps/kesfig/shared-components/static-files/templates/kfg-weekly-report.docx.b64")

doc = Document()
style = doc.styles["Normal"]
style.font.name = "Arial"
style.font.size = Pt(10)

doc.add_heading("{title}", level=1)
p = doc.add_paragraph("Időszak: {period_from} – {period_to}    Készült: {generated}")
p.runs[0].font.color.rgb = RGBColor(0x55, 0x55, 0x55)
doc.add_paragraph(
    "Vonalanként a napi összesítések átlaga, a legrosszabb pontszámtól a legjobbig. "
    "Medián és P90: indulási késés másodpercben; >5 perc: a megfigyelések aránya, "
    "amelyek 5 percnél többet késtek; pontszám: 0–100, a magasabb a jobb."
)

headers = ["Vonal", "Nap", "Megfigyelés", "Medián (mp)", "P90 (mp)", ">5 perc (%)", "Pontszám"]
cells = ["{#routes}{route}", "{days}", "{obs}", "{median}", "{p90}", "{pct_gt5}", "{score}{/routes}"]
table = doc.add_table(rows=2, cols=len(headers))
table.style = "Light Grid Accent 1"
table.alignment = WD_TABLE_ALIGNMENT.CENTER
for i, (h, c) in enumerate(zip(headers, cells)):
    table.rows[0].cells[i].text = h
    table.rows[1].cells[i].text = c

foot = doc.add_paragraph("Adatforrás: BKK OpenData (CC BY 4.0). Generálta: APEX Office Print.")
foot.runs[0].font.size = Pt(8)

buf = io.BytesIO()
doc.save(buf)
OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(textwrap.wrap(base64.b64encode(buf.getvalue()).decode("ascii"), 76)) + "\n")
print(OUT)
