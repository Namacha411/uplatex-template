# /// script
# dependencies = [
#   "matplotlib>=3.9",
#   "numpy>=2.0",
# ]
# requires-python = ">=3.12"
# ///
"""論文用の図を figures/ に生成する（グラフは PDF、写真相当は PNG）。"""

from pathlib import Path
from typing import Final

import matplotlib as mpl
import matplotlib.pyplot as plt
import numpy as np

FIG_DIR: Final = Path(__file__).resolve().parent.parent / "figures"

# Type 42 (TrueType) でフォントを PDF に埋め込む。既定の Type 3 は日本語で不具合が出やすい
mpl.rcParams["pdf.fonttype"] = 42
mpl.rcParams["font.family"] = ["Yu Gothic", "Meiryo", "sans-serif"]


def plot_curve(path: Path) -> None:
    """日本語ラベル付きのベクター図を保存する。"""
    x = np.linspace(0, 2 * np.pi, 200)
    fig, ax = plt.subplots(figsize=(4, 2.5))
    ax.plot(x, np.sin(x), label="正弦波")
    ax.plot(x, np.cos(x), label="余弦波")
    ax.set_xlabel("位相 [rad]")
    ax.set_ylabel("振幅")
    ax.legend()
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


def plot_heatmap(path: Path) -> None:
    """写真の代わりにラスター画像を保存する。"""
    rng = np.random.default_rng(0)
    fig, ax = plt.subplots(figsize=(3, 3))
    ax.imshow(rng.random((32, 32)), cmap="viridis")
    ax.set_axis_off()
    fig.savefig(path, dpi=200, bbox_inches="tight")
    plt.close(fig)


def main() -> None:
    FIG_DIR.mkdir(exist_ok=True)
    plot_curve(FIG_DIR / "curve.pdf")
    plot_heatmap(FIG_DIR / "heatmap.png")


if __name__ == "__main__":
    main()
