"""Request-local scope propagated into synchronous FastAPI handlers."""
from contextvars import ContextVar
project_scope = ContextVar("netfusion_project_scope", default=None)
