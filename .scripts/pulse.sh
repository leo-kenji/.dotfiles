denoised_microphone="denoised"

pactl load-module module-null-sink sink_name=Application sink_properties=device.description="Application"
pactl load-module module-null-sink sink_name=AppPlusVoice sink_properties=device.description="AppPlusVoice"
pactl load-module module-loopback source=Application.monitor sink=AppPlusVoice

pactl load-module module-loopback source=${denoised_microphone} sink=AppPlusVoice
if [ $? -ne 0 ]; then
    echo "No denoised microphone found, defaulting to default source"
    pactl load-module module-loopback source=@DEFAULT_SOURCE@ sink=AppPlusVoice
fi

pactl load-module module-loopback source=Application.monitor sink=@DEFAULT_SINK@
