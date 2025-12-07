#!/bin/bash
# Script to run the Doctor Assistant application

cd "$(dirname "$0")"

# Run the application
java --module-path openjfx/lib \
     --add-modules javafx.controls,javafx.fxml,javafx.web,javafx.swing,javafx.media \
     -cp "build/classes:lib/j2html-1.2.0.jar:lib/sqlite-jdbc-3.20.0.jar:openjfx/lib/*" \
     drassistant.DrAssistant

echo ""
echo "Application closed."
