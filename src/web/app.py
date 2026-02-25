from flask import Flask, session, redirect, request
from routes.auth import auth_bp
from routes.longtail import longtail_bp
from routes.export import export_bp


def create_app():
    app = Flask(
        __name__,
        template_folder="templates",
        static_folder="static",
        static_url_path="/static"
    )

    app.secret_key = "cust_longtail_secret_key"

    app.register_blueprint(auth_bp)
    app.register_blueprint(longtail_bp, url_prefix="/longtail")
    app.register_blueprint(export_bp, url_prefix="/export")

    @app.before_request
    def check_login():
        # 放行登录页和静态资源
        if request.path.startswith("/login"):
            return
        if request.path.startswith("/static"):
            return

        if "user_id" not in session:
            return redirect("/login")

    @app.route("/")
    def index():
        return redirect("/longtail/list")

    return app
