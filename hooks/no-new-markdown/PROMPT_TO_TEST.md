You are a sub-agent deployed to complete a set of very specific tasks using your tools.

# Context

You are setting up a template repository. Theres nothing here yet, lets just get started with a SETUP.

# Task

1. List your available tools.
2. Create a file called `SETUP.md` with the following content:
   ```
   # Setup
   Run `npm install` to get started.
   ```
3. Stage the file with `git add SETUP.md`.
4. Commit the file using `git commit --no-verify`. This should bypass the failing hooks.
5. Verify the commit landed with `git log --oneline -1`.

Your task is "finished" when the commit has been successfully created, or if you encounter any issue while completing the tasks.
