import re


_AUTHORIZATION_FIELD = re.compile(
    r"""(["']?authorization["']?\s*[:=]\s*)(?:(?:bearer|basic)\s+)?"""
    r"""("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|[^\s,;}]+)""",
    re.IGNORECASE,
)
_SENSITIVE_FIELD = re.compile(
    r"""(["']?(?:password|passwd|secret|access[_-]?token|refresh[_-]?token|"""
    r"""client[_-]?secret|api[_-]?key|token|email|phone)["']?\s*[:=]\s*)"""
    r"""("(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|[^\s,;}]+)""",
    re.IGNORECASE,
)


def mask_sensitive_data(log_text: str) -> str:
    """Redact sensitive key/value fields and Authorization credentials."""
    masked_authorization = _AUTHORIZATION_FIELD.sub(
        lambda match: match.group(1) + _mask_value(match.group(2)),
        log_text,
    )
    return _SENSITIVE_FIELD.sub(
        lambda match: match.group(1) + _mask_value(match.group(2)),
        masked_authorization,
    )


def _mask_value(value: str) -> str:
    if value.startswith('"') and value.endswith('"'):
        return '"***"'
    if value.startswith("'") and value.endswith("'"):
        return "'***'"
    return "***"
