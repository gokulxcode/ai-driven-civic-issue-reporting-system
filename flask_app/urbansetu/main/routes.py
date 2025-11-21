from flask import render_template

from ..services.auth_service import require_user
from . import main_bp


@main_bp.route("/")
def index():
    return render_template("landing.html", title="Civic Issue Reporting System")


@main_bp.route("/profile")
@require_user()
def profile():
    return render_template("profile.html", title="Your Profile")

