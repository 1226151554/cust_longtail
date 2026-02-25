from flask import Blueprint, render_template

longtail_bp = Blueprint("longtail", __name__)

@longtail_bp.route("/list")
def list_page():
    return render_template("longtail_list.html")


@longtail_bp.route("/detail")
def detail_page():
    return render_template("longtail_detail.html")
