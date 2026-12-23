# What Are AI Agents

<p align="center">
  <a href="https://www.devoku.com/">
    <img src="assets/banner.webp" alt="what-are-ai-agents" />
  </a>
</p>

[What are AI agents](https://www.devoku.com/ai-agents)? Programs that use an AI model to pick their next step, use tools to take it, and keep going until a job is done. Done well, an AI agent does real work on its own while you do something else, on an always on Devoku computer instead of your laptop.

This repo is a plain explainer for anyone learning the idea, including business owners deciding whether to use one. It covers how agents work, the types, the jobs they take over, and what keeps them running. It also ships `agent-test.sh`, a small bash script that labels any tool or bot on your list as a chatbot, a workflow, a reasoning model or an agent. It needs only bash and awk and calls no model.

## Contents

- [Quickstart](#quickstart)
- [What are AI agents?](#what-are-ai-agents-1)
- [How do AI agents work?](#how-do-ai-agents-work)
- [What types of AI agents are there?](#what-types-of-ai-agents-are-there)
- [What can AI agents do?](#what-can-ai-agents-do)
- [AI agents by department](#ai-agents-by-department)
- [What an agent needs to keep working](#what-an-agent-needs-to-keep-working)
- [How you get an AI agent with Devoku](#how-you-get-an-ai-agent-with-devoku)
- [More on AI agents](#more-on-ai-agents)
- [Run the agent test](#run-the-agent-test)
- [Options](#options)
- [Common errors](#common-errors)
- [Run the tests](#run-the-tests)
- [FAQ](#faq)
- [Price and free trial](#price-and-free-trial)

## Quickstart

```bash
git clone https://github.com/devoku-ai/what-are-ai-agents
cd what-are-ai-agents
./agent-test.sh examples/things.csv
```

The script prints a Markdown table with one row per thing and a verdict in the last column. It exits with code 0 on success and 2 on bad input.

## What are AI agents?

An AI agent is a program that uses an AI model to decide what to do next, then does it with tools such as a browser, files, a terminal or an app's API. A chatbot answers one message and waits. An agent takes a goal and keeps working until the goal is met. AI agents explained at their simplest: a chatbot talks about the work, and an agent does it.

## How do AI agents work?

Every agent runs the same loop. It looks at the situation, decides on a step, takes the step with a tool, checks the result and goes around again.

```text
  goal ──> look ──> decide ──> act ──> check ──┐
            ^                                  │
            └──────────── remember ────────────┘
```

Four parts make the loop work.

| Part | What it does |
|---|---|
| Model | Reads the situation, plans and writes |
| Tools | Lets the agent act on a browser, files, a terminal or an API |
| Rules | Short instructions it follows on every run |
| Memory | What it saved last time, so it does not start from zero |

## What types of AI agents are there?

Agents in AI are an older idea than chatbots. Classic textbooks sort them by how much they think before acting.

| Type | How it decides | Example |
|---|---|---|
| Simple reflex | A fixed condition then an action | Archive any email from a no reply address |
| Model based | Keeps a picture of the world and updates it | A watcher that remembers last week's competitor prices |
| Goal based | Picks steps that move toward a goal | Get every overdue invoice paid |
| Utility based | Weighs options and takes the best trade off | Balance supplier price against delivery time |
| Learning | Improves its rules from past results | Rewrites its own notes after a failed run |

Most AI powered agents in business sit in the goal based row with a memory added.

## What can AI agents do?

They take over work that repeats, follows a pattern and has a result you can check. That means reading and sorting inboxes, watching prices and sites, entering and matching invoices, drafting replies for approval, running tests, and filing reports. They struggle with work that has no written rules, so write the rules down first.

## AI agents by department

There are more than a hundred published job examples. Each one has a before and after line, and these lines are the vendor's own claims about the time saved. A sample by department:

| Department | Job | Instead of | You spend |
|---|---|---|---|
| Finance | Collections | Days of chasing | Minutes on late payments |
| Finance | Invoice entry | Hours of keying supplier invoices | Minutes on the invoices |
| Sales | Quote follow ups | Remembering who owes a reply | Seconds on follow ups |
| Sales | Meeting recaps | Writing notes up after a call | Seconds on the notes |
| Marketing | Competitor prices | Checking pages by hand | Minutes repricing |
| Support | Shared inbox | Reading every email first | Seconds routing an email |
| Support | Returns | Checking return windows by hand | Seconds on returns |
| Ecommerce | Reordering | Checking reorder levels every morning | Seconds on stock |
| Engineering | Tests | Reading failures at breakfast | Minutes on overnight tests |
| Engineering | Dependency updates | A week of security alerts | Minutes merging |
| HR | Staff rota | Building one every week | Minutes approving a rota |
| Operations | Tender reading | Reading hundreds of pages | Minutes deciding on a bid |
| Real estate | Deal screening | Scrolling portals at night | Seconds on a new listing |

The full list is in the [use case library](https://www.devoku.com/use-cases/). For a build walkthrough, see [how to build an AI agent](https://www.devoku.com/blog/how-to-build-an-ai-agent/).

## What an agent needs to keep working

An agent that works while you sleep needs four things around the model. Take one away and the job stops being reliable.

| Need | Why it matters | How it is covered |
|---|---|---|
| A computer that stays on | A laptop sleeps and the agent stops | Every agent runs on an always on Devoku computer, and one computer can run many agents |
| Memory | Without it every run starts from zero | Files, tools, logins and learned steps stay on the computer between runs. The Brain holds the rules and knowledge you teach it |
| A schedule | Someone has to start the job | The Automator runs a job on a schedule you set |
| Supervision | A stuck run is found a day later | A supervisor agent watches another agent and restarts a run that stalls |

You can build all four yourself on a server you manage. That works for one agent and a person who likes it. The cost shows up around the fifth agent.

| Where it runs | Always on | Setup work | Fits |
|---|---|---|---|
| Your laptop | Only while the lid is open | Low | Testing and one off tasks |
| A server or Mac mini you manage | Yes | High: updates, security, backups | People who like managing hardware |
| A managed cloud computer | Yes | Low | Scheduled jobs and teams |

## How you get an AI agent with Devoku

1. **Describe the job in chat.** Say what goes in, what should come out and how you will know it worked.
2. **Choose the engine.** Use Devoku Jet, or bring your own Claude Code, Codex or Cursor key with no AI markup.
3. **It runs and reports back.** The agent writes its own scripts, schedules itself with the Automator and posts a summary in chat.
4. **A person can check it.** Watch the agent's browser live, read the run record, and add a supervisor. On a team, Owners, Admins and Managers can open a member's agent workspace and see what ran.

Start with one job and read only access, then widen it once you trust the results. The [FAQ](https://www.devoku.com/faq/) covers limits, regions and data in detail.

## More on AI agents

Go deeper on one part of the stack.

| Topic | Page |
|---|---|
| Build an AI agent | [AI agent builder](https://www.devoku.com/ai-agents/builder/) |
| Agents that run without you | [Autonomous AI agents](https://www.devoku.com/ai-agents/autonomous/) |
| Sites with no API | [Browser AI agents](https://www.devoku.com/ai-agents/browser/) |
| What agents remember | [AI agent memory](https://www.devoku.com/ai-agents/memory/) |
| Agents that watch agents | [AI agent supervisors](https://www.devoku.com/ai-agents/supervisor/) |
| Agents for a team | [AI agents for teams](https://www.devoku.com/ai-agents/teams/) |

For the platform overview, see the [agentic AI platform](https://www.devoku.com/agentic-ai-platform/) page.

## Run the agent test

Three things get called agents that are not. The test separates them with four yes or no questions.

1. **Does it pick its own steps?** Or does a person or a flowchart fix them in advance?
2. **Does it use tools?** Can it act on a system, or does it only produce text?
3. **Does it keep memory between runs?**
4. **Does it run unattended?** On a schedule or a trigger, with nobody watching the chat.

| Picks steps | Uses tools | Verdict | Plain meaning |
|---|---|---|---|
| no | no | chatbot | Answers a message and waits |
| no | yes | workflow | A fixed chain of actions, such as a Zapier style flow or a cron job |
| yes | no | reasoning model | Thinks through a problem and cannot touch anything |
| yes | yes | agent | Plans and acts toward a goal |

An agent that keeps memory is an `agent with memory`. One that also runs unattended is an `always on agent`. Workflows are not worse. A nightly backup should be a workflow, because you want it boring and predictable. Reach for an agent when the steps change from run to run.

Each row of the CSV is one thing you want to classify.

```csv
name,picks_steps,uses_tools,keeps_memory,unattended
Competitor price watcher,yes,yes,yes,yes
Nightly backup script,no,yes,no,yes
```

Run it on the sample file:

```bash
./agent-test.sh examples/things.csv
```

```text
| Name | Picks its own steps | Uses tools | Keeps memory | Unattended | Verdict |
|---|---|---|---|---|---|
| Chat window with a language model | no | no | no | no | chatbot |
| Support bot with a fixed FAQ | no | no | no | yes | chatbot |
| Zapier style email to sheet flow | no | yes | no | yes | workflow |
| Nightly backup script | no | yes | no | yes | workflow |
| Reasoning model asked a math question | yes | no | no | no | reasoning model |
| Coding assistant in an editor | yes | yes | no | no | agent |
| Competitor price watcher | yes | yes | yes | yes | always on agent |
| Inbox sorter that drafts replies | yes | yes | yes | no | agent with memory |
| Research agent run once from a prompt | yes | yes | no | no | agent |
| Overdue invoice chaser on a schedule | yes | yes | yes | yes | always on agent |
```

Two things to notice. The support bot runs unattended all day and is still a chatbot, because nothing in it picks a step. And the coding assistant is an agent even though a person is watching, because it plans, edits files and runs commands. Unattended is a level, not a requirement.

Filter to one verdict when your list is long:

```bash
./agent-test.sh examples/things.csv --only "always on agent"
```

```text
| Name | Picks its own steps | Uses tools | Keeps memory | Unattended | Verdict |
|---|---|---|---|---|---|
| Competitor price watcher | yes | yes | yes | yes | always on agent |
| Overdue invoice chaser on a schedule | yes | yes | yes | yes | always on agent |
```

## Options

| Flag | Default | Effect |
|---|---|---|
| `FILE.csv` | required | The list of things to classify |
| `--only VERDICT` | all | Print only rows with this verdict |
| `--help` | | Print usage |

CSV columns:

| Column | Allowed values | Meaning |
|---|---|---|
| `name` | any text without commas | Label shown in the table |
| `picks_steps` | `yes` or `no` | The thing chooses its own steps |
| `uses_tools` | `yes` or `no` | It can act on a system, not only write text |
| `keeps_memory` | `yes` or `no` | It reads what it saved last time |
| `unattended` | `yes` or `no` | It runs on a trigger with nobody watching |

Lines that start with `#` and blank lines are skipped.

## Common errors

| Message | Cause | Fix |
|---|---|---|
| `Cannot read things.csv` | The path is wrong or the file is not readable | Check the path and the working directory |
| `Line 2: answers must be yes or no (bad)` | A cell holds `maybe`, `true` or an empty value | Use `yes` or `no` in all four answer columns |
| `Line 4: expected 5 columns, got 6` | A name contains a comma | Remove the comma from the name |
| `Permission denied` | The script is not executable | Run `chmod +x agent-test.sh` or call it with `bash agent-test.sh` |
| `Usage: agent-test.sh FILE.csv` | No file was passed | Pass the CSV as the first argument |

## Run the tests

```bash
bash tests/run.sh
```

```text
tests 13
pass 13
fail 0
```

## Files

```text
what-are-ai-agents/
  agent-test.sh      classifies things as chatbot, workflow, reasoning model or agent
  examples/
    things.csv       ten sample things across the four verdicts
  tests/
    run.sh           plain bash tests, no network
```

## FAQ

**What are AI agents in simple terms?** Programs that use an AI model to choose their next step, use tools to take it and keep going until a job is done.

**What is the difference between an AI agent and a chatbot?** A chatbot answers one message at a time. An agent works toward a goal across many steps and can act on other systems.

**Are AI powered agents the same as automation?** Not quite. Classic automation follows steps you fixed in advance. An agent chooses the steps as it goes, which is why it can handle work that varies.

**Does an agent need a computer that stays on?** Only if it should work when you are not there. For scheduled or overnight jobs, yes. That is the gap a managed computer fills.

**Can I use agents without coding?** Yes. You describe the job in chat, and the agent writes its own scripts and schedules itself. This repo is for people who want to reason about the idea in code.

**Is the verdict an official standard?** No. It is a practical split into four buckets that makes product claims easy to check. Change the rules in the `awk` block if your team draws the lines elsewhere.

## Price and free trial

Devoku plans start from $39 a month for one computer, or $29 a month when billed every 6 months. One computer runs many agents, so each agent you add lowers the cost per agent. Check the [pricing page](https://www.devoku.com/pricing/) for current sizes and terms.

[Start free trial](https://app.devoku.com/)

## Related repositories

- [agentic-ai-solutions](https://github.com/devoku-ai/agentic-ai-solutions): rank business tasks for agent fit and simulate what a supervisor is worth.
- [ai-agent-automation](https://github.com/devoku-ai/ai-agent-automation): lint scheduled agent job specs and plan runs, skips and cost.
- [agentic-ai-governance](https://github.com/devoku-ai/agentic-ai-governance): check an agent action log against a permission policy and score the controls.
- [custom-ai-agents](https://github.com/devoku-ai/custom-ai-agents): set up a custom agent in 8 steps, with a script that writes its first instructions.
- [no-code-ai-agent-builder](https://github.com/devoku-ai/no-code-ai-agent-builder): score an agent job brief and build a first agent step by step.

## Contributing

Pull requests are welcome. Add a sample row that the test labels wrongly, a verdict for a case the four questions miss, or a test for an edge case in the CSV. Keep the script on bash and awk only.

## License

MIT. The code and analysis in this repo are original to it.
