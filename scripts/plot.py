# /// script
# dependencies = [
#   "matplotlib>=3.9",
#   "numpy>=2.0",
# ]
# requires-python = ">=3.12"
# ///
"""論文用の図を figures/ に生成する例。実行: uv run scripts/plot.py"""

from pathlib import Path
from typing import Final

import matplotlib as mpl
import matplotlib.pyplot as plt
import numpy as np

FIG_DIR: Final = Path(__file__).resolve().parent.parent / "figures"

# Type 42 (TrueType) でフォントを PDF に埋め込む。既定の Type 3 は日本語で不具合が出やすい
mpl.rcParams["pdf.fonttype"] = 42
mpl.rcParams["font.family"] = ["Yu Gothic", "Meiryo", "sans-serif"]


def plot_example(path: Path) -> None:
    """日本語ラベル付きのベクター図を保存する。"""
    x = np.linspace(0, 2 * np.pi, 200)
    fig, ax = plt.subplots(figsize=(4, 2.5))
    ax.plot(x, np.sin(x), label="正弦波")
    ax.set_xlabel("位相 [rad]")
    ax.set_ylabel("振幅")
    ax.legend()
    fig.tight_layout()
    fig.savefig(path)
    plt.close(fig)


def main() -> None:
    FIG_DIR.mkdir(exist_ok=True)
    plot_example(FIG_DIR / "example.pdf")


if __name__ == "__main__":
    main()
