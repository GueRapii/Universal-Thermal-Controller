#!/system/bin/sh
# Launch the dashboard in the default browser
am start -a android.intent.action.VIEW -d "http://localhost:8080" > /dev/null 2>&1