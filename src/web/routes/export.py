from flask import Blueprint

export_bp = Blueprint("export", __name__)

@export_bp.route("/excel")
def export_excel():
    return "export excel placeholder"
