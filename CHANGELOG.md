# Changelog

## nf-core reportree module

### 2.7.2
- Bump to ReporTree v2.7.2 (upstream fixes: integer sample names, empty metadata values in summary generation)
- Switch container to official upstream image `docker.io/insapathogenomics/reportree:v2.7.2` (previous custom `murphygargantua-agent/reportree` tags were never pushed to Docker Hub)
- Fix optional-input guards for Nextflow 26: `TaskPath.toFile().length()` resolves against the launch dir and returns 0, silently dropping all optional inputs; switched to `TaskPath.size()`
- Verified end-to-end through the module (HC analysis on Chlamydia trachomatis zenodo subset, 50 samples): `-m/-a/--analysis` flags passed correctly, all outputs produced with cluster nomenclature codes

### 2.6.1
- Initial nf-core module for ReporTree v2.6.1
- Conda environment with all dependencies
- Docker container built and published
- nf-test tests with stub and basic metadata-only test
- GitHub Actions workflow for automated CI testing
- Unit tests for module structure validation
- Full nf-core module metadata and documentation