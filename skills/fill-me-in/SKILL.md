---
name: fill-me-in
description: Catch the person up on the work in this workspace. Gives a detailed review of where the work stands, then a 3-5 sentence plain-words summary of what the feature is. Use for /fill-me-in, "fill me in", "where were we", or "what is this branch".
---

# fill-me-in

The person runs several projects at once and has lost the thread on this one. Get them back up to speed quickly and accurately. They may remember nothing about this workspace, so do not assume any context.

This skill is read-only. Do not edit files, commit, push, or change anything. Only look and report.

## Step 1: Gather the facts

Use what is already in this conversation, then check it against the repo. The conversation can be out of date; the repo is the truth. When they disagree, go with the repo and mention the difference.

Collect:

- **Where we are.** Repo, current branch, and the branch it came from. Find the base with `git symbolic-ref refs/remotes/origin/HEAD`, falling back to `main` or `master`.
- **What was asked for.** The original request in this conversation, the pull request description, a linked ticket, or a plan or spec file in the repo. If a ticket is referenced and a tool to read it is connected, read it.
- **What has been committed.** `git log <base>..HEAD` and `git diff --stat <base>...HEAD`. Read the diff itself where the commit messages are vague.
- **What is uncommitted.** `git status` and `git diff`, plus `git stash list`. Half-finished work usually lives here.
- **The pull request.** `gh pr view` and `gh pr checks` if there is one: open or draft, checks passing or failing, review comments not yet answered.
- **Whether it works.** The latest test, lint and build results. Use results already in the conversation or from the pull request checks. Run the tests yourself only if they are quick and have no side effects. Otherwise say they were not run.
- **Loose ends.** TODO and FIXME comments added on this branch, skipped or failing tests, commented-out code, steps of the plan with no matching work.

If a command fails or a tool is missing, carry on and say what you could not check.

## Step 2: The detailed review

Write for someone reading it cold. Use these headings and leave out any that have nothing to say.

**Where this is**
Repo, branch, base branch, and how far ahead or behind the base it is. One or two lines.

**What was asked for**
The goal, as originally stated, and where you found it.

**Done**
What is finished, grouped by what it achieves, not commit by commit. Name the main files or areas so the person can find them.

**In progress**
Work that is started but not finished, including uncommitted changes. Say what state each piece is in.

**Not started**
What the goal still needs that nobody has touched.

**Does it work**
Tests, lint, build and pull request checks, each as passing, failing or not run. For failures, say what is failing in one line.

**Waiting on you**
Decisions, answers or reviews that only the person can give. Also any review comments addressed to them.

**Risks and loose ends**
Anything likely to bite: failing tests left behind, a migration half applied, the branch drifting from its base, TODOs left in the code.

**Next step**
The one thing to do next, stated as an action. Then at most two that follow it.

Rules for the review:

- Separate what you verified from what you are inferring. Say "the commit message says" or "I did not run this" where that is the case.
- Be specific. "Checkout form validates card fields; error states are not styled yet" beats "form mostly done".
- Do not pad. If the branch has one commit and no open questions, the review is short.
- If there is no work here at all (a clean branch with nothing ahead of the base), say so plainly and stop.

## Step 3: The plain-words summary

Finish with this, under the heading **In plain words**. It comes last so it is the first thing the person sees at the bottom of the chat.

- Three to five sentences.
- Say what the feature is and who it is for, as you would to someone outside the team. What will a user be able to do that they could not do before, or what problem goes away?
- No jargon, no file names, no branch names, no library names.
- The final sentence says where it stands, such as "It is mostly built and waiting on your call about X."
- Describe the feature, not the work. "Members can pause their plan from their phone" rather than "added a pause endpoint and a settings screen".

If the purpose of the work cannot be worked out from the conversation, the commits or the code, say that here instead of guessing, and say what would settle it.
