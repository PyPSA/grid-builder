from typing import Any, Literal


def _deep_merge(base: dict[str, Any], override: dict[str, Any]) -> dict[str, Any]:
    """Merge nested dictionaries without mutating either input."""
    merged = base.copy()
    for key, value in override.items():
        if isinstance(value, dict) and isinstance(merged.get(key), dict):
            merged[key] = _deep_merge(merged[key], value)
        else:
            merged[key] = value
    return merged


def read_yaml(path: str) -> dict[str, Any]:
    """Read a YAML file and return its contents as a dictionary."""
    with open(path, "r") as f:
        return yaml.safe_load(f)


def load_config_regions():
    regions_index = read_yaml(workflow.source_path("../internal/regions/index.yaml"))

    config_regions = {"regions": {}}
    for region in regions_index:
        region_file = workflow.source_path(f"../internal/regions/config.{region}.yaml")
        config_regions["regions"][region] = read_yaml(region_file)
    return config_regions
