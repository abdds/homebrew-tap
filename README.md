# tdesk

Manage your tickets, AI coding agents and code reviews from the terminal.

tdesk shows the tickets assigned to you, gives each one its own Git worktree, and runs Codex or Claude Code next to the plan and the diff. It also works without an agent.

## Features

- **Tickets:** Shortcut and GitLab Issues, synced in the background, plus local tickets that live only in tdesk
- **Agents:** several Codex or Claude Code sessions per ticket, saved and resumable
- **Plans:** an implementation graph where each step links to its changes
- **Reviews:** Git diffs with syntax highlighting, and linked merge requests
- **Auto-start:** agents take your To do tickets by themselves, up to the plan or up to the merge request
- **Scheduling:** a saved queue of background tasks that puts urgent tickets first and respects your limit of agents and memory

## Install

On macOS or Linux, with Homebrew:

```sh
brew tap abdds/tap
brew install tdesk
```

On Windows, in PowerShell:

```powershell
irm https://github.com/abdds/homebrew-tap/releases/latest/download/tdesk_windows_amd64.zip -OutFile tdesk.zip
Expand-Archive tdesk.zip
```

Then move `tdesk.exe` to a folder on your PATH. All files are in [Releases](https://github.com/abdds/homebrew-tap/releases). On macOS, prefer Homebrew: a file downloaded in the browser is not signed by Apple, so macOS may block it. Linux and Windows are experimental.

You also need Git. To use agents, install and sign in to `codex` or `claude`. For merge requests, sign in to `glab` or `gh`.

## Start

From a Git repository:

```sh
tdesk init my-project
```

Choose your ticket provider, paste its token and press **s** to start. Tokens are stored in your system keychain. Choose `none` to work with local tickets only, without an account. After that, run `tdesk` from anywhere.

## Main keys

| Key | Action |
| --- | --- |
| Tab | Change panel |
| i | Open the agent chat (Ctrl+Q to leave it) |
| p | Ask the agent to investigate the ticket and write a plan |
| v / f / m | Plan, diff, merge requests |
| Shift+C | Ticket comments |
| o | Open an image from the description or comments |
| Shift+F | Code review findings |
| y | On the plan: approve it, so the agent builds it |
| o | On the diff: open a merge request, or push an update to it |
| n / Shift+N | Create a local ticket, or edit it |
| s | Change the ticket's status |
| Shift+S | Schedule a background task |
| u | Agents, what needs you, and the queue |
| , | Settings |
| ? | All shortcuts |

Before it opens a merge request, tdesk shows what will be committed and asks you to confirm, unless **Skip my review** is on. If a commit or push hook fails, the agent gets the error to fix it, and you confirm again.

## Auto-start

Two settings (**,**), both off by default:

- **Auto-start To do tickets** starts your untouched To do tickets, the most urgent first, as long as there is room. It stops at the plan for your approval.
- **Skip my review** lets agents check the plan and the code instead of you. tdesk then opens the merge request. It needs the automatic code review.

A ticket that is blocked by another one waits until that one's merge request is merged, or it is Done. Then it starts from the newest main. The links come from Shortcut and GitLab; for a local ticket, fill in **Waits for**. You can still start it yourself: tdesk warns you first.

The ticket list shows what waits for you. tdesk moves a ticket to In progress when an agent starts on it and to In review when its merge request opens, also with both settings off.

## Agents and queue

One setting decides how much runs: **Agents working at once**, 4 by default.

- **A ticket's own steps share one place:** plan, code, review and fixes. It keeps its place from step to step, and gives it back when it needs you or its merge request is open.
- **Any other chat** takes one more place, but only while its agent works. Idle chats take none.
- **The last place is reserved for manual chats**, unless the limit is 1.
- **Memory:** nothing new starts while agents use a quarter of your computer's memory, but one agent can always run. Chats that are idle for 5 minutes are closed and reopen with their history.

Press **u** to see the places, the tickets that need an action, and what waits in the queue and why. **←/→** folds a ticket's chats open and closed.

## Background tasks

Press **Shift+S** to give an agent work for later. It runs in the session's real chat, so you can open the ticket to watch, answer or type. Press **u** to see the queue. Tasks for P0 tickets run first, then P1, then the rest, oldest first.

- The queue is saved, so it survives quitting and crashes. It opens paused unless auto-start is on: press **p** there to resume it. **p** also pauses it, and running tasks go on.
- A task that was interrupted continues in the same chat when it can, starting with a check of its unfinished changes.
- When the agent asks something, the task waits for your answer and gives its place to other work.
- A task that cannot run safely is held with a reason, for example when its agent failed. After two failures in a row, such as a usage limit, the queue pauses. **Enter** continues it and **x** cancels it.

## Good to know

- Agents can edit files in the ticket's worktree, so use repositories you trust.
- Ticket data is stored in plain text in `~/.tdesk`. Keep that folder private, and back it up if you use local tickets: it holds the only copy.
- Closing tdesk stops its agents. Their sessions can be resumed later, and unfinished background tasks stay in the queue.

## Development

```sh
go test -race ./...
go run ./tests vet
```

Tests are in `tests/internal/` and mirror the folders in `internal/`. Running `go test ./internal/...` directly finds no tests.

## License

[MIT](LICENSE)
