#!/usr/bin/env bash

ca_policies=$(az rest --url "https://graph.microsoft.com/v1.0/identity/conditionalAccess/policies" \
  | jq -r '.value[] | [.displayName, .state] | @csv' \
  | sort -t',' -k1,1)

max_name=1   # length of "Name"
max_state=1  # length of "State"

while IFS=',' read -r name state; do
    name=${name#\"}; name=${name%\"}
    state=${state#\"}; state=${state%\"}

    (( ${#name}  > max_name  )) && max_name=${#name}
    (( ${#state} > max_state )) && max_state=${#state}
done <<< "$ca_policies"

# Header
printf "| %-*s | %-*s |\n" "$max_name" "Name" "$max_state" "State"
printf "|-%-*s-|-%-*s-|\n" "$max_name" "$(printf '%*s' "$max_name" '' | tr ' ' '-')" \
                           "$max_state" "$(printf '%*s' "$max_state" '' | tr ' ' '-')"

# Rows
while IFS=',' read -r name state; do
    name=${name#\"}; name=${name%\"}
    state=${state#\"}; state=${state%\"}

    printf "| %-*s | %-*s |\n" "$max_name" "$name" "$max_state" "$state"
done <<< "$ca_policies"