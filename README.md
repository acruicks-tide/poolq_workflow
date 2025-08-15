# poolq_workflow

This repository contains the poolq_singular.sh and concat_lanes.sh scripts which were modified from the HPC and GCP VM versions for interoperability with WDL workflows, the WDL script, and the Dockerfile. When adjusting the pipeline, note that the concat_lanes.sh input are position dependent - fq_dir must be specified first since the parameter parsing was not done in a robust manner. The poolq_singular.sh parsing is more robust. The docker image used in the workflow is to be taken from the public Quay repository and any future builds should be pushed there as well for consistency. Please make a PR on the Github repo for any changes. The docker image must be specifically noted via the digest SHA256 signature for unknown reasons (it seems like Terra is caching an earlier version that is not in the manifest after updating the latest tag in the Quay repository). As such, any change to the docker image necessitates an update to the WDL script. The code for Poolq3 is public under the BSD 3-Clause license and the code produced here is similarly licensed.

Docker image build command example:

```
docker buildx build --platform linux/amd64,linux/arm64 -t quay.io/acruicks_tide/poolq-workflow:latest --push .
```

Quay [link](https://quay.io/repository/acruicks_tide/poolq-workflow).
