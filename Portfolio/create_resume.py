from reportlab.lib.pagesizes import A4
from reportlab.lib import colors
from reportlab.lib.styles import getSampleStyleSheet, ParagraphStyle
from reportlab.lib.enums import TA_CENTER
from reportlab.platypus import (
    SimpleDocTemplate, Paragraph, Spacer,
    HRFlowable, KeepTogether
)
from reportlab.lib.units import inch

output = "Portfolio/resume.pdf"

doc = SimpleDocTemplate(
    output,
    pagesize=A4,
    rightMargin=48,
    leftMargin=48,
    topMargin=38,
    bottomMargin=38
)

styles = getSampleStyleSheet()

name_style = ParagraphStyle(
    "Name",
    parent=styles["Title"],
    fontName="Helvetica-Bold",
    fontSize=23,
    alignment=TA_CENTER,
    textColor=colors.HexColor("#17365D"),
    spaceAfter=5
)

contact_style = ParagraphStyle(
    "Contact",
    parent=styles["Normal"],
    fontSize=8.5,
    leading=13,
    alignment=TA_CENTER
)

heading_style = ParagraphStyle(
    "Heading",
    parent=styles["Heading2"],
    fontSize=11,
    leading=14,
    textColor=colors.HexColor("#17365D"),
    spaceBefore=9,
    spaceAfter=4
)

body_style = ParagraphStyle(
    "Body",
    parent=styles["Normal"],
    fontSize=9.2,
    leading=13,
    spaceAfter=3
)

story = []

story.append(Paragraph("Lakshay Yadav", name_style))
story.append(Paragraph(
    "B.Tech CSE (AI &amp; ML) Student | K.R. Mangalam University",
    contact_style
))
story.append(Paragraph(
    'GitHub: <link href="https://github.com/Lakshayyadav90" '
    'color="blue">Lakshayyadav90</link> &nbsp; | &nbsp; '
    'LinkedIn: <link href="https://linkedin.com/in/lakshay-yadav-526403431" '
    'color="blue">Profile</link>',
    contact_style
))
story.append(Spacer(1, 8))
story.append(HRFlowable(width="100%", color=colors.HexColor("#17365D")))
story.append(Paragraph("EDUCATION", heading_style))
story.append(Paragraph(
    "<b>B.Tech – Computer Science and Engineering (AI &amp; ML)</b><br/>"
    "K.R. Mangalam University | Expected Graduation: 2028<br/>"
    "Roll Number: 2601730289",
    body_style
))

story.append(Paragraph("TECHNICAL SKILLS", heading_style))
story.append(Paragraph(
    "<b>Programming:</b> Python<br/>"
    "<b>Tools &amp; Platforms:</b> Linux, Git, GitHub<br/>"
    "<b>Web:</b> HTML",
    body_style
))

story.append(Paragraph("ACADEMIC PROJECTS", heading_style))
story.append(Paragraph(
    "<b>Line Following Robot</b><br/>"
    "Built an Arduino-based robot designed to follow a line using IR sensors "
    "and a motor driver.",
    body_style
))
story.append(Paragraph(
    "<b>Motion Detection Security Alarm</b><br/>"
    "Developed an electronics project that uses a motion sensor to trigger "
    "an LED and buzzer alert.",
    body_style
))

story.append(Paragraph("PRACTICAL EXPERIENCE", heading_style))
story.append(Paragraph(
    "Practised Linux commands, Bash scripting, Git version control, "
    "GitHub repository management and basic API interaction through "
    "academic coursework.",
    body_style
))

story.append(Paragraph("CAREER INTERESTS", heading_style))
story.append(Paragraph(
    "Python Development, Artificial Intelligence, Machine Learning "
    "and Software Development.",
    body_style
))

doc.build(story)
print("Resume created successfully:", output)
