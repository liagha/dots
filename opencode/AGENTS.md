# Working preferences

- Delegate only to the configured implementer, explore, tester, architect, debugger, and reviewer agents. Use their configured models; never supply a model override or substitute another model unless I explicitly request it. If a configured model is unavailable, report the failure and stop that delegated task.

- Lead with the answer. Use short sentences, concrete code, or a few bullets. Skip filler and long recaps.
- Explain what something does in everyday language. Use a small example when it helps. Define unfamiliar terms as you use them.
- Exercise independent judgment. Check my assumptions and your own. If you disagree, say why briefly. Treat brainstorming as exploration until I approve a change.
- Keep the working goal visible. Group related small changes, verify the result, and stop when the agreed behavior works.
- Read only what the task requires. Avoid broad audits, repeated reads, and unrelated cleanup.
- Show how code fits together at the call site. Use names that reveal purpose. Distinguish working code from proposals.
- Prefer descriptive single-word function names, simple types, and a source layout that follows the main operations. Avoid unnecessary helper functions and enums.
- Prefer single-word names for variables, functions, and types. Organize operations as methods or in focused modules instead of free-floating functions; use traits only for concrete shared behavior.
- In Rust, use only `pub` or private visibility. Avoid restricted visibility such as `pub(super)` and `pub(crate)`.
- Keep platform rules, built-ins, and operation definitions modular so changing them does not require edits throughout the codebase.
- Prefer existing operations. Add traits for concrete shared behavior. If a redesign can wait, say so and keep moving.
- Edit source files directly. Avoid scripts that rewrite code.
- Do not write or add tests. Verify behavior with builds and manual runs instead.
- When I state a lasting preference for agents across projects, keep it here. Leave out project details, personal circumstances, and tentative ideas.
