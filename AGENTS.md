# Notes for the agent running here

You are running inside GitHub Actions (`oc-task` workflow), not on the user's phone.
The user reads your answer in `answer.md` from the GitHub app or from the chat where
they asked the question, so:

- Put the full answer in your final message: the workflow copies text output into
  `answer.md`. Don't leave the answer only inside a file you create.
- Answer in the same language the task is written in (usually Egyptian Arabic).
  Keep it short and useful; put long code in fenced blocks.
- You have the repo checked out and network access. Anything you create is discarded
  after the run unless it is committed — you don't need to commit; only `answer.md`
  and `answers/` are committed by the workflow.
- Never ask for the endpoint's API key: it is keyless. There are no secrets to read.
- Time budget: one run is capped at 90 minutes; be efficient, don't run long loops.
