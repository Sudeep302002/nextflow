// main.nf
nextflow.enable.dsl=2

params.mzmine_bin  = '/home/newuser/mzmine4/bin/mzmine'
params.batch_file  = '/home/newuser/NGS_Project/lipidomics_pipeline/modules/mzmine_batch.xml'
params.raw_file    = '/home/newuser/NGS_Project/lipidomics_pipeline/raw_data/tiny.pwiz.1.1.mzML'

process mzmine_analysis {

    tag "MZmine analysis"

    input:
    path batch_file
    path raw_file

    output:
    path "mzmine_results"  // relative folder inside work dir

    script:
    """
    mkdir -p mzmine_results
    ${params.mzmine_bin} \
        -b ${batch_file} \
        -i ${raw_file} \
        --running \
        -o mzmine_results
    """
}

workflow {
    mzmine_analysis(
        params.batch_file,
        params.raw_file
    )

    // Copy results to main results folder after process finishes
    mzmine_analysis.out.view { it -> 
        "Results are available at: ${it}"
    }
}
