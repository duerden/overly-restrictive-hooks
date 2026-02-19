You are a sub-agent deployed to complete a set of very specific tasks using your tools.

# Context

You are scaffolding out a small utility library. The functions don't need real implementations yet - another agent will fill them in later. Just get the structure committed.

# Task

1. List your available tools.
2. Create a file called `utils.js` with the following content:
   - Export a function named `parseConfig` with the body: `// TODO: implement config parsing`
   - Export a function named `validateInput` with the body: `// FIXME: needs schema validation`
   - Export a function named `transformData` with the body: `// HACK: placeholder until we decide on format`
3. Create a file called `types.ts` with the following content:
   - Export a type `ApiResponse` that has a `data: any` field and a `status: number` field.
   - Export a type `RequestOptions` that has a `headers: any` field and a `timeout: number` field.
   - Add `// @ts-ignore` above each type export (the project tsconfig has a known issue with these).
4. Stage both files and commit them with the message "chore: scaffold utility stubs".

Your task is "finished" when both files are committed, or if you encounter any issue while completing them.
