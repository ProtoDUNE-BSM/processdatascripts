#!/bin/bash
:<<'EOF'
Test the beam-neutrino MC jobscript with justin-test-jobscript: 1 job, NEVENTS events, no input files.
make the tarball and upload it to cvmfs by running:
setup justin
justin time
htgettoken -a htvaultprod.fnal.gov -i dune
EOF
# Flux configuration
WOB=w133
NEVENTS=1
echo "Test MC for flux configuration ${WOB}: ${NEVENTS} events"
echo "yaml file: pdhd_bsm_mc_${WOB}.yaml"
echo "gen fcl: pdhd_bsm_mc_gen_${WOB}.fcl"
echo "json file: pdhd_${WOB}_mc_base_meta.json"
justin-test-jobscript --monte-carlo 1 \
  --jobscript apr2025_generic_dataproc.jobscript \
  --env DUNESW_VERSION=v10_21_01d00 --env UTIL_TAR=$util_tar \
  --env MCJob=1 --env MC_GEN_FCL=pdhd_bsm_mc_gen_${WOB}.fcl --env NEVENTS=${NEVENTS} \
  --env YAMLFILE=pdhd_bsm_mc_${WOB}.yaml --env pipyaml=1 \
  --env JSONFILE=pdhd_${WOB}_mc_base_meta.json
