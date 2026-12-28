import os

BASE_URL = os.environ.get(
    "API_BASE_URL",
    "https://jsonplaceholder.typicode.com",
).rstrip("/")
