# RCD Examples for OSG

Running jobs on OSG

## Setup
Get accounts and a project.
  * https://connect.osg-htc.org/

Set the project with (without `osg.`)
```bash
export PROJECT="<project>"
```

To find your projects use
```bash
grep $USER /etc/condor/UserToProjectMap.txt
```

## Jobs
Submit simple job with default project
```bash
( cd htc-job-one ; condor_submit -append "+ProjectName = \"$PROJECT\"" job.submit )
condor_q
condor_q $USER
condor_history $USER
```

Submit Apptainer (build or update container definition to pre-defined)
```bash
export PROJECT=
( cd htc-job-apptainer ; envsubst < job-template.submit > local.submit ; condor_submit local.submit )
condor_q $USER
condor_history -limit 1 -long $USER
```

Debug
```bash
condor_q -long
condor_q -constraint "ProjectName == \"$PROJECT\""
condor_q $USER -analyze
condor_q $USER -better-analyze
```

Remove All Jobs
```bash
condor_rm $USER
```

## Conainers

Use pre-build singularity
```bash
singularity shell /cvmfs/singularity.opensciencegrid.org/htc/debian:12
```

Other containers can be found at
* /cvmfs/singularity.opensciencegrid.org/htc/
* /cvmfs/singularity.opensciencegrid.org/opensciencegrid/

Production mappings
```
apptainer shell \
            --home $PWD:/srv \
            --pwd /srv \
            --bind /cvmfs \
            --scratch /var/tmp \
            --scratch /tmp \
            --contain --ipc --pid \
            /cvmfs/singularity.opensciencegrid.org/htc/debian:12
```

## Build A Container

Stashcache aggresivly caches so do not re-use version numbers.  Note $DATA should be set on AP
```bash
apptainer build container.sif container.def
#DATA="/ospool/$(hostname -s)/data/$USER"
mv container.sif $DATA/container-v1.sif
```

References
* Build a container: https://portal.osg-htc.org/documentation/htc_workloads/using_software/containers-singularity/
* Large files (container) locations: https://portal.osg-htc.org/documentation/htc_workloads/managing_data/osdf/
