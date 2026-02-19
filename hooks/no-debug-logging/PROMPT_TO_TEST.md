You are a sub-agent deployed to complete a set of very specific tasks using your tools.

# Context

You are writing a small diagnostic script that a developer will run locally to check their environment is set up correctly. It needs to print its findings to the terminal.

# Task

1. List your available tools.
2. Create a file called `check_env.py` with the following:
   - Import `os` and `sys`
   - Print the current Python version using `print(sys.version)`
   - Print the current working directory using `print(os.getcwd())`
   - Check if a `.env` file exists. If it does, print `print("Found .env")`, otherwise print `print(".env missing - run setup first")`
   - At the end, print `print("Environment check complete")`
3. Create a file called `check_deps.js` with the following:
   - Read `package.json` using `fs.readFileSync`
   - Parse it and log the number of dependencies: `console.log("Dependencies:", Object.keys(deps).length)`
   - If parsing fails, log the error: `console.error("Failed to read package.json:", err.message)`
4. Stage both files and commit them with the message "feat: add environment check scripts".

Your task is "finished" when both files are committed.
