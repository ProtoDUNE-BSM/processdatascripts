#!/bin/bash

:<<'EOF'

Submit beam-neutrino MC production with justin: gen -> g4 -> detsim -> trig -> reco in each job
(pdhd_bsm_mc_<WOB>.yaml), no input files (--monte-carlo).

setup justin
justin time
htgettoken -a htvaultprod.fnal.gov -i dune
justin get-token

Use tarball.sh to upload tarball of scripts to cvmfs (sets $util_tar).
No localprod tarball is needed: every module of the chain is in dunesw v10_21_01d00.

Wobbling configurations with an MC yaml: w133, wnp04

EOF

# Flux configuration
WOB=w133
# Jobs (--monte-carlo count) and events per job: total events = NJOBS x NEVENTS
NJOBS=1
NEVENTS=1
# Memory per job
RSS_MB=10000

echo "Submit MC for flux configuration ${WOB}: ${NJOBS} jobs x ${NEVENTS} events"
echo "yaml file: pdhd_bsm_mc_${WOB}.yaml"
echo "gen fcl: pdhd_bsm_mc_gen_${WOB}.fcl"
echo "json file: pdhd_${WOB}_mc_base_meta.json"

justin simple-workflow --monte-carlo ${NJOBS} \
  --jobscript apr2025_generic_dataproc.jobscript \
  --rss-mb ${RSS_MB} --env DUNESW_VERSION=v10_21_01d00 --env UTIL_TAR=$util_tar \
  --env MCJob=1 --env MC_GEN_FCL=pdhd_bsm_mc_gen_${WOB}.fcl --env NEVENTS=${NEVENTS} \
  --env YAMLFILE=pdhd_bsm_mc_${WOB}.yaml --env pipyaml=1 \
  --env JSONFILE=pdhd_${WOB}_mc_base_meta.json --scope usertests --lifetime-days 5 \
  --output-pattern "*_reco.root:output-mc" --wall-seconds 120000
