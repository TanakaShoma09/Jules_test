#!/bin/bash

# A simple validation script to test the Alice/Bob action programs.

set -e # Exit immediately if a command exits with a non-zero status.

INPUT_COORD="5-5"

# Run Alice_action to get the encoded board
echo "Running Alice_action with input: $INPUT_COORD"
ENCODED_BOARD=$(echo "$INPUT_COORD" | ./Alice_action)

if [ -z "$ENCODED_BOARD" ]; then
    echo "Error: Alice_action produced no output."
    exit 1
fi

# Run Bob_action with the encoded board to get the decoded coordinate
echo "Running Bob_action with the board from Alice..."
DECODED_COORD=$(echo "$ENCODED_BOARD" | ./Bob_action)

if [ -z "$DECODED_COORD" ]; then
    echo "Error: Bob_action produced no output."
    exit 1
fi

# Compare the original input with the final output
echo "Original coordinate: $INPUT_COORD"
echo "Decoded coordinate:  $DECODED_COORD"

if [ "$INPUT_COORD" = "$DECODED_COORD" ]; then
    echo "Success: The decoded coordinate matches the original."
    exit 0
else
    echo "Failure: The decoded coordinate does not match the original."
    exit 1
fi
