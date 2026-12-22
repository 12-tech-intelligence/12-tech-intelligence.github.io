# 12 Tech Intelligence website

Live at https://12-tech-intelligence.github.io/. Static site on GitHub Pages, no build step.

| Path | Content |
|---|---|
| `index.html`, `en/index.html` | Home page, French (default) and English |
| `support/`, `en/support/` | Who does what, site setup, maintenance, alerts |
| `simulation/` | 3D clinic simulation, in French. Values are in the `CONFIG` block at the top |
| `assets/three/` | Three.js 0.188.0 (MIT licence), hosted here so the simulation needs no other server |
| `404.html` | Page shown for a wrong address |

The monthly report, the simulation incidents and the three-year comparison use made-up data.

## Keeping the site up

Run these checks before and after each change:

```
bash scripts/check-links.sh
bash scripts/check-live.sh
```

To undo a bad change: `git revert <commit>`, then `git push`. GitHub Pages publishes the previous version again.
