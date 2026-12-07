# Data Manifest

Keep `data/raw/` immutable: never modify raw source files in place. Generate derived tables into `data/interim/` or `data/processed/`, and record every external dataset below.

| Dataset | Source / URL | License | Acquired | SHA-256 | Location | Notes / PII |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `example_source` | `https://example.org/dataset` | `CC-BY-4.0` | `YYYY-MM-DD` | `<sha256>` | `data/raw/example.parquet` | No PII |
