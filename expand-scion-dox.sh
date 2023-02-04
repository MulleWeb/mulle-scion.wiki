#! /usr/bin/env mulle-bash

# grab all files

if [ ! -d "../mulle-scion/dox" ]
then
   echo "mulle-scion repo must be a sibling of this folder" 1>&2
   exit 1
fi

# stop on failure

dstdir="${PWD}"

(
   cd "../mulle-scion/dox"
   for file in [[:alpha:]]*.scion
   do
      name="`basename "${file}" .scion`.md"

      echo "*** ${name} ***"
      echo
      mulle-scion "${file}" properties.plist "${dstdir}/${name}"
      inplace_sed "${dstdir}/${name}" -e 's|\](/|](|g' \
                                      -e 's|\](\(.*\)\.scion|](\1|g' \
                                      -e 's|\?wrapper=_wrapper||g'
      echo
   done
)

