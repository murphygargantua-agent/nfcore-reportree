nextflow {}

// nf-core reportree pipeline
// This pipeline uses the nf-core reportree module for pathogen genetic cluster analysis
// via ReporTree. See modules/nf-core/reportree/README.md for usage details.

include { REPORTREE } from 'modules/nf-core/reportree'

process {
    container = "docker.io/insapathogenomics/reportree:v2.7.2"
}

params {
    modules_testdata_base_path = "$baseDir/tests/data"
}