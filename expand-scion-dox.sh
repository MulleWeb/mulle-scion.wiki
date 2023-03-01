#! /usr/bin/env mulle-bash

# grab all files


expand_template()
{
   log_entry "expand_template" "$@"

   local line
   local mode
   local text
   local tmpfile

   mode="echo"

   while IFS=$'\n' read -r line
   do
      case "${mode}" in
         'echo')
            case "${line}" in
               \`\`\`*)
                  mode='grab'
                  text=""
                  sep=""
                  continue
               ;;
            esac
            printf "%s\n" "${line}"
         ;;

         'grab')
            case "${line}" in
               \`\`\`*)
                  cat <<EOF
\`\`\`
${text}
\`\`\`

Output:

\`\`\`
EOF
               log_debug "text: ${text}"

               r_make_tmp_file "expand-scion"
               tmpfile="${RVAL}"
               redirect_exekutor "${tmpfile}" printf "%s\n" "${text}"
               text="`exekutor mulle-scion -I . "${tmpfile}" properties.plist`"
               rm "${tmpfile}"

               printf "%s\n" "${text}"
               printf "\`\`\`\n"
               mode='echo'
               ;;

               ""|*)
                  text="${text}${sep}${line}"
                  sep=$'\n'
               ;;
            esac
         ;;
      esac
   done
}




main()
{
   local OPTION_KEEP_TMP
   local OPTION_COMPILE
   local OPTION_PROTECT

   local outfile

   while [ $# -ne 0 ]
   do
      if options_technical_flags "$1"
      then
         shift
         continue
      fi

      case "$1" in
         # handle other flags here
         -h|--help|help)
            usage
         ;;

         -*)
            fail "Unknown option \"$1\""
         ;;

         *)
            break
         ;;
      esac

      shift
   done

   local dstdir

   if [ ! -d "../mulle-scion/dox" ]
   then
      echo "mulle-scion repo must be a sibling of this folder" 1>&2
      exit 1
   fi


   include "url"

   dstdir="${PWD}"

   (
      cd "../mulle-scion/dox"
      for file in [^_]*.scion
      do
         r_extensionless_basename "${file}"
#         r_url_escaped_path "${file}"
         case "${RVAL}" in
            *Introduction*)
               RVAL="Home"
            ;;
         esac

         name="${RVAL}.md"

         log_info "Creating ${C_RESET_BOLD}${name}"
         expand_template < "${file}" > "${dstdir}/${name}"
      done
   )
}

main "$@"
