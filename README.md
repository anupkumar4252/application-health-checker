# Application Health Checker

## Project Overview
Application Health Checker is a Linux-based monitoring tool developed using Bash scripting. It checks website and application availability by monitoring HTTP response codes.

## Technologies Used
- AWS EC2
- Ubuntu Linux
- Bash Shell Scripting
- cURL
- Git
- GitHub
- Cron Jobs

## Features
- Checks application availability.
- Detects UP and DOWN status.
- Identifies HTTP error responses.
- Records monitoring results with timestamps.
- Stores monitoring logs.
- Automates health checks every 5 minutes using Cron.

## Project Structure

```text
Application-Health-Checker/
├── app_health_checker.sh
├── .gitignore
└── README.md
```

## How to Run

Clone the repository:

```bash
git clone https://github.com/anupkumar4252/application-health-checker.git
```

Navigate into the project:

```bash
cd application-health-checker
```

Give execution permission:

```bash
chmod +x app_health_checker.sh
```

Check a website:

```bash
./app_health_checker.sh https://github.com
```

## Test Scenarios

| Test | Expected Result |
|---|---|
| Valid website | UP |
| Invalid domain | DOWN |
| HTTP 404 page | DOWN |

## Automation

Cron is configured to execute the health checker every 5 minutes.

## Monitoring Logs

Monitoring results are stored in:

```text
logs/health.log
```

## Author
P T Pliza Anup Kumar
