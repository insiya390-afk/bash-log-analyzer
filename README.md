# Log Extractor and Organizer

Two Bash scripts that turn a job log into dated reports and sort those reports into date folders.

**No need to run anything to see the results.** Example reports are in [`sample-output/2026-12-28/`](sample-output/2026-12-28/).

## Project structure

```text
.
├── README.md
├── extract.sh             # creates reports from the log
├── organize.sh            # groups dated files into date folders
├── sample_with_ips.log    # sample input
└── sample-output/
    └── 2026-12-28/        # example reports
```

## Scripts

### extract.sh

Reads `sample_with_ips.log` from the folder you give it and writes six reports into the folder you run it from. The date in each report name is the day you run the script, not the date in the log.

### organize.sh

Looks for files with a date (`YYYY-MM-DD`) in their name, and moves each one into a folder named after that date. Other files stay where they are. It does not overwrite existing files, so if a report with the same name is already in the date folder, the new one is not moved.

## Output files

| File | Content |
|---|---|
| `error_<date>_logs.txt` | Every log line with level `ERROR` |
| `warn_<date>_logs.txt` | Every log line with level `WARN` |
| `failure_<date>_logs.txt` | Full log lines with `STATUS=FAILURE` |
| `failed_<date>_jobs.txt` | Job name for each failure (a job can appear more than once) |
| `non_zero_code_<date>_jobs.txt` | Job name and exit code, for exit codes other than 0 |
| `<date>_frequent_client_ips.txt` | The 3 client IP addresses with the most log lines, with their counts |

## Log format

Fields are separated by spaces, with the client IP first:

```text
IP DATE TIME LEVEL JOB_NAME=name STATUS=status EXIT_CODE=number
```

Some lines contain an event or a plain message after the level instead.

## How to run

You need Bash and awk (included with macOS and most Linux systems).

From the project folder:

```bash
mkdir -p output
cd output
bash ../extract.sh ..      # .. is the folder that holds the log
bash ../organize.sh .      # . is the current folder
```

The reports will be in `output/<today's date>/`.

### Arguments

| Script | Argument (optional) | Default |
|---|---|---|
| `extract.sh` | Folder containing `sample_with_ips.log` | `~/downloads/logs` |
| `organize.sh` | Folder to organize | `~/downloads/scripts` |

Put quotes around a folder path that contains spaces:

```bash
bash ../extract.sh "$HOME/my logs"
```

