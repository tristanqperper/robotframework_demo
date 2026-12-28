# Robot Framework API tests

This is a standalone Python/Robot Framework project equivalent to the Karate
feature suites in `D:\karate_demo`. It includes the comments, posts, todos,
and users scenarios (31 test cases after expanding the scenario outlines),
including the sensitive-value masking scenario.

## Prerequisites

- Python 3.10 or newer
- Internet access to `https://jsonplaceholder.typicode.com`

## Set up

From `D:\robotframework_demo` in PowerShell:

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
python -m pip install "robotcode[runner,analyze,repl]"
```

RobotCode is installed in this project's virtual environment so discovery,
analysis, library documentation, and test runs use the same Python packages as
the suites.

## Run and inspect

```powershell
robotcode discover tests
robotcode analyze code tests
robotcode robot tests
```

Run by feature or tag:

```powershell
robotcode robot -i smoke tests
robotcode robot -i comments tests
robotcode robot -i posts tests
robotcode robot -i todos tests
robotcode robot -i users tests
robotcode robot -i get tests
robotcode robot -i post tests
```

Robot Framework writes `output.xml`, `log.html`, and `report.html` under
`results/`. These generated results are ignored by Git.

## CI regression pipeline

The GitHub Actions workflow in `.github/workflows/regression.yml` runs all tests
on demand through **Actions → Regression tests → Run workflow** and every day at
00:00 UTC. It runs with Python 3.13 and uploads the Robot Framework results as
a workflow artifact, including when tests fail.

## API endpoint

The default base URL is JSONPlaceholder. Set `API_BASE_URL` to target another
compatible API:

```powershell
$env:API_BASE_URL = "https://jsonplaceholder.typicode.com"
robotcode robot tests
```

The POST tests assert the same `201` status codes as the Karate features.
JSONPlaceholder simulates these writes; it does not persist the created data.
