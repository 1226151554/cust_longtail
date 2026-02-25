from flask import Blueprint, render_template, request, redirect, session
from common.db import get_conn
import hashlib

auth_bp = Blueprint("auth", __name__)


def hash_password(pwd: str) -> str:
    """最基础 SHA256，先够用"""
    return hashlib.sha256(pwd.encode("utf-8")).hexdigest()


@auth_bp.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "GET":
        return render_template("login.html")

    username = request.form.get("username")
    password = request.form.get("password")

    if not username or not password:
        return render_template("login.html")

    conn = get_conn()
    cur = conn.cursor()

    sql = """
        SELECT user_id, username, role_code
        FROM sys_user
        WHERE username = %s
          AND password_hash = %s
          AND is_active = 1
    """
    cur.execute(sql, (username, hash_password(password)))
    row = cur.fetchone()

    cur.close()
    conn.close()

    if not row:
        return render_template("login.html")

    # 登录成功，写 session
    session["user_id"] = row[0]
    session["username"] = row[1]
    session["role_code"] = row[2]

    return redirect("/longtail/list")


@auth_bp.route("/logout")
def logout():
    session.clear()
    return redirect("/login")
