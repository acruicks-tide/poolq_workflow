## Workflow for renaming (mandatory) and concatenating fastq files (optional), followed by processing with poolq-3.12.
## TIDE Program and Manguso Lab - Broad Institute 
version 1.0

workflow PoolqSingular {
  input {
    File fastq_files_manifest 
    File reference_lane_1
    File reference_lane_2
    File reference_lane_3
    File reference_lane_4
    File conditions_lane_1
    File conditions_lane_2
    File conditions_lane_3
    File conditions_lane_4
    Array[Int] cat_lanes = []
    String prefix = "CACCG"
  }

  Array[File] reference = [
    reference_lane_1,
    reference_lane_2,
    reference_lane_3,
    reference_lane_4
  ]
  
  Array[File] conditions = [
    conditions_lane_1,
    conditions_lane_2,
    conditions_lane_3,
    conditions_lane_4
  ]

  Array[File] fastq_files = read_lines(fastq_files_manifest)

  call concat_lanes {
    input:
      fastq_files = fastq_files,
      cat_lanes = cat_lanes
  } 

  call poolq_singular {
    input:
      fastq_files = concat_lanes.intermediates,
      reference = reference,
      conditions = conditions,
      cat_lanes = cat_lanes,
      prefix = prefix
  }

  output {
    Array[File] poolq_files = poolq_singular.poolq_files
    Array[File] poolq_logs = poolq_singular.poolq_logs
  }
}

task concat_lanes { 

  input {
    Array[File] fastq_files
    Array[Int] cat_lanes
  }

  command <<<
    fq_dir=$(dirname "~{fastq_files[0]}")
    fq_dir="${fq_dir}/"

    /usr/local/bin/concat_lanes.sh \
      --fastq_dir "$fq_dir" \
      --cat_lanes ~{sep=' ' cat_lanes}
  >>>

  output {
    Array[File] intermediates = glob("*_ME*")
  }

  runtime {
    docker: "quay.io/acruicks_tide/poolq-workflow@sha256:a71670aa18383b19782a427a39e73a7c23165013b6bb3df2c98e90e3c385f28d"
    cpu: 2
    memory: "8 GB"
    disks: "local-disk 500 SSD"
  }  
    
}

task poolq_singular {

  input {
    Array[File] fastq_files
    Array[File] reference
    Array[File] conditions
    Array[Int] cat_lanes
    String prefix
  }

  command <<<
    fq_dir=$(dirname "~{fastq_files[0]}")
    fq_dir="${fq_dir}/"

    /usr/local/bin/poolq_singular.sh \
      --fastq_dir "$fq_dir" \
      --reference ~{sep=' ' reference} \
      --conditions ~{sep=' ' conditions} \
      --cat_lanes ~{sep=' ' cat_lanes} \
      --prefix ~{prefix}
  >>>

  output {
    Array[File] poolq_files = glob("*.txt")
    Array[File] poolq_logs = glob("*.log")
  }

  runtime {
    docker: "quay.io/acruicks_tide/poolq-workflow@sha256:a71670aa18383b19782a427a39e73a7c23165013b6bb3df2c98e90e3c385f28d"
    cpu: 2
    memory: "8 GB"
    disks: "local-disk 500 SSD"
  }
}
