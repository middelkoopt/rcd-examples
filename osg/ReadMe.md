# Zero One OSG

Running jobs on OSG

## Setup
Get accounts and a project.
  * https://connect.osg-htc.org/

## Set default project

Set a default project (brings up project selector)
```bash
connect project
```

Submit simple job
```bash
( cd htc-job-one ; condor_submit job.submit )
condor_q
condor_q $USER
condor_history $USER
```

Submit Apptainer
```bash
( cd htc-job-apptainer ; envsubst < job-template.submit > local.submit ; condor_submit local.submit )
condor_q $USER
condor_history -limit 1 -long $USER
```

Remove All Jobs
```bash
condor_rm $USER
```

Use pre-build singularity
```bash
singularity shell /cvmfs/singularity.opensciencegrid.org/opensciencegrid/osgvo-ubuntu-20.04:latest
```

Production mappings
```
apptainer shell \
            --home $PWD:/srv \
            --pwd /srv \
            --bind /cvmfs \
            --scratch /var/tmp \
            --scratch /tmp \
            --contain --ipc --pid \
            /cvmfs/singularity.opensciencegrid.org/opensciencegrid/osgvo-ubuntu-20.04:latest/
```

Build container
Stashcache aggresivly caches so do not re-use version numbers
```bash
apptainer build container.sif container.def
mv container.sif /protected/$USER/container-v1.sif
```
