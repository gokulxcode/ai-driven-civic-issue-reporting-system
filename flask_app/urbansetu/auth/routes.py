from flask import flash, redirect, render_template, request, url_for

from ..services import auth_service
from . import auth_bp


@auth_bp.route("/login", methods=["GET", "POST"])
def login():
    if request.method == "POST":
        email = request.form.get("email", "").strip()
        password = request.form.get("password", "")
        user_type = request.form.get("user_type", "citizen")
        if user_type not in ["citizen", "admin"]:
            user_type = "citizen"

        if not email or not password:
            flash("Email and password are required.", "danger")
            return redirect(url_for("auth.login"))

        try:
            user = auth_service.authenticate(email, password, user_type)  # noqa: F841
        except Exception as e:
            flash(f"Login failed: {str(e)}", "danger")
            return redirect(url_for("auth.login"))
        flash("Welcome back to Civic Issue Reporting System!", "success")

        next_url = request.args.get("next") or url_for("citizen.dashboard")
        if user_type == "admin":
            next_url = url_for("admin.dashboard")
        return redirect(next_url)

    return render_template("auth/login.html", title="Login")


@auth_bp.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        name = request.form.get("name", "").strip()
        email = request.form.get("email", "").strip()
        password = request.form.get("password", "")
        user_type = request.form.get("user_type", "citizen")
        if user_type not in ["citizen", "admin"]:
            user_type = "citizen"

        if not email or not password or not name:
            flash("All fields are required.", "danger")
            return redirect(url_for("auth.register"))

        try:
            auth_service.register_user(name, email, password, user_type)
        except Exception as e:
            flash(f"Registration failed: {str(e)}", "danger")
            return redirect(url_for("auth.register"))
        flash("Account created successfully!", "success")
        if user_type == "admin":
            return redirect(url_for("admin.dashboard"))
        return redirect(url_for("citizen.dashboard"))

    return render_template("auth/register.html", title="Register")


@auth_bp.route("/logout")
def logout():
    auth_service.logout_user()
    flash("Logged out successfully.", "info")
    return redirect(url_for("main.index"))

