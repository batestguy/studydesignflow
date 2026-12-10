"""Render the shared trial screening stage with pycohortflow 0.2.0."""

import csv
import sys
from importlib.metadata import version
from pathlib import Path

import matplotlib

matplotlib.use("Agg")

from matplotlib import pyplot as plt
from pycohortflow import plot_cfd


def draw_screening(input_path, output_path):
    with input_path.open(newline="", encoding="utf-8") as source:
        rows = [
            {key: int(value) for key, value in row.items()}
            for row in csv.DictReader(source)
        ]

    screened = sum(row["n"] for row in rows)
    allocated = sum(row["n"] for row in rows if row["included"])
    ineligible = sum(row["n"] for row in rows if not row["elig"])
    withdrew = sum(row["n"] for row in rows if not row["consent"])
    assert (screened, allocated, ineligible, withdrew) == (612, 596, 13, 3)

    # The documented interface is linear. Render the shared screening portion.
    steps = [
        {"heading": "Patients assessed", "N": screened},
        {
            "heading": "Randomised",
            "N": allocated,
            "exclusion_description": f"Ineligible ({ineligible}), withdrew consent ({withdrew})",
        },
    ]
    figure, _ = plot_cfd(steps, figure_title="Trial screening")
    figure.savefig(output_path, dpi=130)
    plt.close(figure)
    print(f"pycohortflow {version('pycohortflow')}: screening (612, 16, 596)")


if __name__ == "__main__":
    draw_screening(Path(sys.argv[1]), Path(sys.argv[2]))
