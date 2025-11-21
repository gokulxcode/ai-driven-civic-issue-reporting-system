from flask import render_template

from ..services import auth_service, complaint_service
from . import admin_bp


@admin_bp.route("/")
@auth_service.require_user("admin")
def dashboard():
    complaints = complaint_service.list_recent_complaints()
    departments = {
        "Road Authority": 12,
        "Sanitation": 8,
        "Electrical": 5,
        "Water & Sewage": 4,
    }
    return render_template(
        "admin/dashboard.html",
        title="Admin Dashboard",
        complaints=complaints,
        departments=departments,
    )

