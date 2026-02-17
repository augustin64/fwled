_command_fwled_preexec() {
  fwled power auto
}

_command_fwled_precmd() {
  last_cmd=$?
  if [[ $last_cmd -eq 0 ]]; then
    fwled power green
  else
    fwled power amber
  fi
}

precmd_functions+=(_command_fwled_precmd)
preexec_functions+=(_command_fwled_preexec)
