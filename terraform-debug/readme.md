# Terraform Debugging Notes

Simple, easy-to-follow notes on how to turn on and read [Terraform](https://developer.hashicorp.com/terraform/internals/debugging) logs when something goes wrong.

---

## What This Repo Covers

- How to turn on logs with `TF_LOG`
- How to pick log levels (`TRACE` to `ERROR`)
- How to separate Terraform core logs from provider logs
- How to save logs to a file with `TF_LOG_PATH`
- How logs behave during `plan`, `apply`, and other commands
- How to turn off logging and protect secrets

---

## 1. Turn On Logs with `TF_LOG`

Set `TF_LOG` to print detailed logs to `stderr`.

Levels (most detail to least detail):
1. `TRACE` — Very detailed API and RPC info
2. `DEBUG` — Helpful info for debugging
3. `INFO` — General info
4. `WARN` — Warnings
5. `ERROR` — Errors only

Example:
```bash
export TF_LOG=DEBUG
terraform apply
```

### JSON Logs
You can set `TF_LOG=JSON` to get `TRACE` (or higher) logs in JSON format. Note that HashiCorp says the JSON log format is not stable and can change.

---

## 2. Control Core and Provider Logs Separately

Sometimes you do not want every log at once:
- `TF_LOG_CORE` — Logs from Terraform itself
- `TF_LOG_PROVIDER` — Logs from provider plugins

Example:

```bash
export TF_LOG_CORE=WARN
export TF_LOG_PROVIDER=TRACE
terraform plan

```

3. Save Logs to a File (`TF_LOG_PATH`)
Use `TF_LOG_PATH` to append logs to a file instead of losing them in the terminal.
Important rule:
`TF_LOG_PATH` does not turn on logging by itself.
You must still set `TF_LOG` (or a matching log variable).
Why? `TF_LOG` is the switch and detail level; `TF_LOG_PATH` is only the file destination.
Example:
```bash
export TF_LOG=DEBUG
export TF_LOG_PATH=./terraform-debug.log
terraform apply
```
Read the file after the command finishes:
```bash
cat ./terraform-debug.log
```
---
4. Does It Work on `plan` Too?
Yes. When logging is on, it runs on `terraform plan`, `apply`, `init`, `validate`, `refresh`, and `destroy`.
Only `TF_LOG` set: Logs show live in the terminal while the command runs.
`TF_LOG` + `TF_LOG_PATH` set: The terminal stays cleaner, and logs are appended to the file.
Run logging for just one command:
```bash
TF_LOG=DEBUG TF_LOG_PATH=./plan.log terraform plan
```
---
5. Why Read the Logs?
Find where a command is stuck (timeouts, auth problems, API errors)
See why Terraform plans to change or delete a resource
Share proof with a bug report (for example, on GitHub Gist)
---
6. Turn Off Logging & Stay Safe
Logs can contain sensitive data like tokens or secrets. Turn them off when you finish:
```bash
unset TF_LOG TF_LOG_CORE TF_LOG_PROVIDER TF_LOG_PATH
```
