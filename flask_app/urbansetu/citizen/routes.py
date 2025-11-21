from flask import flash, redirect, render_template, request, url_for

from ..services import auth_service, complaint_service
from . import citizen_bp


@citizen_bp.route("/")
@auth_service.require_user("citizen")
def dashboard():
    complaints = complaint_service.list_recent_complaints()
    stats = {
        "total": len(complaints) + 1,
        "resolved": len([c for c in complaints if c.status == "resolved"]),
        "pending": len([c for c in complaints if c.status == "pending"]),
        "in_progress": len([c for c in complaints if c.status == "in_progress"]),
    }
    return render_template(
        "citizen/dashboard.html",
        title="Citizen Dashboard",
        complaints=complaints,
        stats=stats,
    )


@citizen_bp.route("/report", methods=["GET", "POST"])
@auth_service.require_user("citizen")
def report():
    if request.method == "POST":
        try:
            # Get form data
            title = request.form.get("title", "").strip()
            description = request.form.get("description", "").strip()
            category = request.form.get("category", "General")
            priority = request.form.get("priority", "medium")
            location = request.form.get("location", "").strip()
            latitude = request.form.get("latitude", "")
            longitude = request.form.get("longitude", "")
            image_data = request.form.get("image_data", "")
            
            # Validate required fields
            if not title or not description or not location:
                flash("Title, description, and location are required.", "danger")
                return redirect(url_for("citizen.report"))
            
            # Prepare complaint data
            data = {
                "title": title,
                "description": description,
                "category": category,
                "priority": priority,
                "location": location,
            }
            
            # Use image data if provided, otherwise use default
            if image_data:
                data["image"] = image_data
            else:
                data["image"] = "https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/logo.png"
            
            complaint = complaint_service.create_complaint(data)
            flash("Complaint submitted successfully!", "success")
            return redirect(url_for("citizen.tracking", complaint_id=complaint.id))
        except Exception as e:
            flash(f"Failed to submit complaint: {str(e)}", "danger")
            return redirect(url_for("citizen.report"))

    return render_template("citizen/report.html", title="Report Complaint")


@citizen_bp.route("/tracking/<complaint_id>")
@auth_service.require_user("citizen")
def tracking(complaint_id: str):
    complaint = complaint_service.get_complaint_by_id(complaint_id)
    if not complaint:
        flash("Complaint not found.", "warning")
        return redirect(url_for("citizen.dashboard"))

    return render_template(
        "citizen/tracking.html",
        title="Complaint Tracking",
        complaint=complaint,
    )

