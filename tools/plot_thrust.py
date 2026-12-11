#!/usr/bin/env python3
"""Fit the rotor thrust coefficient from the bench test in experiments/simulink_ros/PWMThrust.m.

Model: T = k_T * omega^2 (least squares through the origin).
Usage: python3 tools/plot_thrust.py  ->  docs/media/thrust_fit.png
"""
import pathlib
import re

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import numpy as np

ROOT = pathlib.Path(__file__).resolve().parents[1]
src = (ROOT / "experiments" / "simulink_ros" / "PWMThrust.m").read_text(encoding="utf-8", errors="ignore")
w = np.array([float(v) for v in re.search(r"v_ang=\[([^\]]+)\]", src).group(1).split()])       # rad/s
grams = np.array([float(v) for v in re.search(r"empuje=\[([^\]]+)\]", src).group(1).split()])  # g
T = grams * 0.0098066                                                                          # N

w2 = w ** 2
kT = (w2 @ T) / (w2 @ w2)
res = T - kT * w2
r2 = 1 - (res @ res) / ((T - T.mean()) @ (T - T.mean()))

BG, FG, AMBER, CYAN, GRID = "#07111D", "#DCE6F0", "#F2A900", "#4CC3E8", "#22344A"
plt.rcParams.update({"text.color": FG, "axes.labelcolor": FG, "xtick.color": FG,
                     "ytick.color": FG, "axes.edgecolor": GRID, "font.size": 11})
fig, ax = plt.subplots(figsize=(8, 4.6), facecolor=BG)
ax.set_facecolor(BG)
ws = np.linspace(0, w.max() * 1.03, 200)
ax.plot(ws, kT * ws ** 2, color=AMBER, lw=2.2, label=rf"fit  $T = k_T\,\omega^2$,  $k_T = {kT/10**np.floor(np.log10(kT)):.3f}\times10^{{{int(np.floor(np.log10(kT)))}}}$ N·s²  ($R^2$ = {r2:.4f})")
ax.scatter(w, T, color=CYAN, s=34, zorder=3, label=f"bench measurements ({len(w)} points)")
ax.set_xlabel(r"rotor speed $\omega$ [rad/s]")
ax.set_ylabel("thrust T [N]")
ax.set_title("Rotor thrust characterization, single motor-propeller bench test", color=FG, fontsize=12)
ax.grid(color=GRID, lw=0.6)
ax.legend(facecolor=BG, edgecolor=GRID, labelcolor=FG, fontsize=9.5, loc="upper left")
fig.tight_layout()
out = ROOT / "docs" / "media" / "thrust_fit.png"
fig.savefig(out, dpi=150, facecolor=BG)
print(f"k_T = {kT:.4e} N s^2,  R^2 = {r2:.4f}  ->  {out}")
