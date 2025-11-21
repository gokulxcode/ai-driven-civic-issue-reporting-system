from __future__ import annotations

from dataclasses import dataclass
from datetime import datetime
from functools import wraps
from typing import Any, Callable, Literal

from flask import flash, redirect, request, session, url_for

UserType = Literal["citizen", "admin"]


@dataclass
class UserSession:
    id: str
    email: str
    name: str
    user_type: UserType
    avatar: str
    created_at: str


def _create_mock_user(email: str, user_type: UserType) -> UserSession:
    username = email.split("@")[0]
    return UserSession(
        id=str(int(datetime.utcnow().timestamp())),
        email=email,
        name=username.title(),
        user_type=user_type,
        avatar=f"https://ui-avatars.com/api/?name={username}&background=48bb78&color=fff",
        created_at=datetime.utcnow().isoformat(),
    )


def authenticate(email: str, password: str, user_type: UserType) -> UserSession:
    user = _create_mock_user(email, user_type)
    session["civic_user"] = user.__dict__
    return user


def register_user(name: str, email: str, password: str, user_type: UserType) -> UserSession:
    username = name or email.split("@")[0]
    user = UserSession(
        id=str(int(datetime.utcnow().timestamp())),
        email=email,
        name=username.title(),
        user_type=user_type,
        avatar=f"https://ui-avatars.com/api/?name={username}&background=48bb78&color=fff",
        created_at=datetime.utcnow().isoformat(),
    )
    session["civic_user"] = user.__dict__
    return user


def logout_user() -> None:
    session.pop("civic_user", None)


def get_current_user() -> dict[str, Any] | None:
    return session.get("civic_user")


def require_user(user_type: UserType | None = None) -> Callable:
    def decorator(fn: Callable) -> Callable:
        @wraps(fn)
        def wrapper(*args, **kwargs):
            user = get_current_user()
            if not user:
                flash("Please log in to continue.", "warning")
                return redirect(url_for("auth.login", next=request.path))
            if user_type and user.get("user_type") != user_type:
                flash("You do not have permission to access that page.", "danger")
                return redirect(url_for("main.index"))
            return fn(*args, **kwargs)

        return wrapper

    return decorator

