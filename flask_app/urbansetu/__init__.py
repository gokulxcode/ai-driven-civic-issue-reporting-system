from flask import Flask

from .config import Config
from .extensions import csrf
from .main import main_bp
from .auth import auth_bp
from .citizen import citizen_bp
from .admin import admin_bp


def create_app(config_class: type[Config] = Config) -> Flask:
    app = Flask(__name__, instance_relative_config=False, template_folder="../templates", static_folder="../static")
    app.config.from_object(config_class)

    register_extensions(app)
    register_blueprints(app)
    register_context_processors(app)

    return app


def register_extensions(app: Flask) -> None:
    csrf.init_app(app)


def register_blueprints(app: Flask) -> None:
    app.register_blueprint(main_bp)
    app.register_blueprint(auth_bp)
    app.register_blueprint(citizen_bp, url_prefix="/citizen")
    app.register_blueprint(admin_bp, url_prefix="/admin")


def register_context_processors(app: Flask) -> None:
    from .services.auth_service import get_current_user

    @app.context_processor
    def inject_globals():
        return {
            "current_user": get_current_user(),
        }

