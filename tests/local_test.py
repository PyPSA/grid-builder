"""A collection of heavier tests to run locally.

Useful for debugging or testing new features.

Important things to consider:
 - These tests should be run individually to avoid excessive workloads.
 - Should only be run locally, as they are likely too heavy for Github's CI.
"""

import subprocess
from pathlib import Path

MODULE_PATH = Path(__file__).parents[1]


def test_build_interactive_map():
    """Build the network and its interactive map with the default configuration."""
    assert subprocess.run(
        "snakemake --use-conda --cores 2 results/map.html",
        shell=True,
        check=True,
        cwd=MODULE_PATH,
    )
