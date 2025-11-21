import os
from pathlib import Path


class Config:
    SECRET_KEY = os.environ.get("CIVIC_ISSUE_REPORTING_SECRET_KEY", "dev-secret-change-me")
    BASE_DIR = Path(__file__).resolve().parent.parent
    WTF_CSRF_TIME_LIMIT = None

