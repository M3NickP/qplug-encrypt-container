#!/bin/bash

# Plugin Encryption Script
# Encrypts all .qplug files in the /plugin directory using the Q-SYS plugin encryption tool

# Path to the plugin encryption tool
PLUGIN_TOOL="/app/PluginEncryptionTool-main/release/plugin_tool_release.exe"

# Plugin directory path
PLUGIN_DIR="/plugin"

# Check if any .qplug files exist in the plugin directory
qplug_files=("$PLUGIN_DIR"/*.qplug)

# Check if the glob pattern matched any actual files (not just the literal "*.qplug")
if [ ! -e "${qplug_files[0]}" ]; then
    echo "No plugins in the work folder"
    exit 0
fi

echo "Found ${#qplug_files[@]} plugin file(s) to encrypt"

# Loop through each .qplug file and encrypt it
for input_file in "${qplug_files[@]}"; do
    # Skip if it's the literal "*.qplug" (no files found)
    if [ ! -e "$input_file" ]; then
        continue
    fi
    
    # Get the full path to the input file
    input_path=$(realpath "$input_file")
    
    # Create output filename by replacing .qplug with .qplugx in the same directory
    output_file="${input_file%.qplug}.qplugx"
    output_path=$(realpath "$output_file")
    
    echo "Encrypting: $input_file -> $output_file"
    
    # Run the encryption tool via Wine, suppressing Wine warnings
    # Redirect stderr to filter out Wine/Vulcan warnings
    if wine "$PLUGIN_TOOL" encrypt "$input_path" "$output_path" 2>/dev/null; then
        echo "Successfully encrypted: $input_file"
    else
        echo "Error: Failed to encrypt $input_file"
        exit 1
    fi
done

echo "Encryption process completed"
