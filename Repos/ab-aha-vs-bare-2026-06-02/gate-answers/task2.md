# Task 2 (to-do) — maestro answers to the AHA ask gate
1. Where it lives / loader -> Standalone HTML file opened directly in a browser (file://). Vanilla JS + localStorage, no build step.
2. Browser-only or sync -> Browser-only persistence via localStorage. No backend, no sync.
3. Visual style -> Polished but framework-free: clean modern styling, clear visual states for active vs completed, responsive.
4. Persist completion state on reload -> Yes. Serialize both task text AND done-status to localStorage; restore exactly on reload.
