# RubyCrud Patient Manager

This is a simple Sinatra-based web application for managing patients. It consumes a .NET Header API.

## Prerequisites

- **Windows**: You need Ruby installed.
  1.  Download **Ruby+Devkit** (e.g., version 3.2.x or 3.3.x) from [RubyInstaller](https://rubyinstaller.org/downloads/).
  2.  Run the installer. keep the default options checked.
  3.  At the end, a terminal window will open ("ridk install"). Press `ENTER` to install the complete development toolchain (MSYS2).

## Setup

1.  Open your terminal (PowerShell or Command Prompt).
2.  Navigate to the project folder:
    ```powershell
    cd d:\Projetos\RubyCrud
    ```
3.  Install dependencies:
    ```powershell
    gem install bundler
    bundle install
    ```

## Running the Application

1.  Ensure your **Backend API** is running at `http://localhost:5132`.
2.  Start the Ruby application:
    ```powershell
    ruby app.rb
    ```
3.  Access the application in your browser at:
    [http://localhost:4567](http://localhost:4567)

## Troubleshooting

- **Net::ReadTimeout**: If you see this error, your backend API might be stopped or hanging. The application is configured to wait 120 seconds for a response.
- **Gem not found**: Run `bundle install` again to ensure all libraries are installed.
