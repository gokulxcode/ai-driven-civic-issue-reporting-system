from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime, timedelta
from typing import List, Optional


@dataclass
class Complaint:
    id: str
    title: str
    description: str
    status: str
    priority: str
    category: str
    location: str
    created_at: datetime
    updated_at: datetime
    image: str


MOCK_COMPLAINTS: List[Complaint] = [
    Complaint(
        id="1",
        title="Pothole on Main Road",
        description="Large pothole causing traffic issues",
        status="resolved",
        priority="high",
        category="Pothole",
        location="Main Road, Sector 15",
        created_at=datetime.utcnow() - timedelta(days=2),
        updated_at=datetime.utcnow() - timedelta(days=1),
        image="https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/pothole.jpg",
    ),
    Complaint(
        id="2",
        title="Broken Street Light",
        description="Street light not working near park",
        status="in_progress",
        priority="medium",
        category="StreetLight",
        location="Park Road, Sector 12",
        created_at=datetime.utcnow() - timedelta(days=5),
        updated_at=datetime.utcnow() - timedelta(days=2),
        image="https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/streetlight.jpg",
    ),
    Complaint(
        id="3",
        title="Garbage Accumulation",
        description="Garbage not being collected regularly",
        status="pending",
        priority="high",
        category="Garbage",
        location="Residential Area, Sector 8",
        created_at=datetime.utcnow() - timedelta(days=1),
        updated_at=datetime.utcnow() - timedelta(hours=8),
        image="https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/garbage.png",
    ),
    Complaint(
        id="4",
        title="Water Leakage",
        description="Water pipe burst causing flooding in the area",
        status="registered",
        priority="urgent",
        category="Water",
        location="Near Community Center, Sector 5",
        created_at=datetime.utcnow() - timedelta(hours=3),
        updated_at=datetime.utcnow() - timedelta(hours=1),
        image="https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/water.jpg",
    ),
]


def list_recent_complaints() -> List[Complaint]:
    return sorted(MOCK_COMPLAINTS, key=lambda c: c.created_at, reverse=True)


def get_complaint_by_id(complaint_id: str) -> Optional[Complaint]:
    return next((c for c in MOCK_COMPLAINTS if c.id == complaint_id), None)


def create_complaint(data: dict) -> Complaint:
    complaint = Complaint(
        id=str(len(MOCK_COMPLAINTS) + 1),
        title=data.get("title", "New Complaint"),
        description=data.get("description", ""),
        status="registered",
        priority=data.get("priority", "medium"),
        category=data.get("category", "General"),
        location=data.get("location", "Unknown"),
        created_at=datetime.utcnow(),
        updated_at=datetime.utcnow(),
        image=data.get(
            "image",
            "https://raw.githubusercontent.com/heyabhishekbajpai/UrbanSetu/main/public/logo.png",
        ),
    )
    MOCK_COMPLAINTS.insert(0, complaint)
    return complaint

