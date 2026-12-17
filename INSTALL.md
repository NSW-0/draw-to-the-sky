# Install on a new Windows computer

For a computer that has nothing installed yet. You need internet for the setup, but not for using the app afterwards.
You do **not** need Visual Studio, VS Code or Git.

## 1. Install Python

1. Open <https://www.python.org/downloads/windows/>
2. Find the newest **Python 3.13** version in the list and click **Windows installer (64-bit)**.
3. Open the downloaded file. **First tick "Add python.exe to PATH"** at the bottom of the window.
4. Click **Install Now**, and **Yes** if Windows asks for permission.
5. When it says **Setup was successful**, click **Close**.

## 2. Download the project

1. Open <https://github.com/NSW-0/draw-to-the-sky>
2. Click **Code → Download ZIP**.
3. Right-click the ZIP and choose **Extract All**. Don't run the app from inside the ZIP.

## 3. Install the packages (once)

1. Open the extracted folder, the one that contains `server.py`.
   (It may be inside another folder with the same name.)
2. Click the address bar at the top of the window, type `cmd` and press Enter.
3. In the black window, check Python:

   ```
   python --version
   ```

   It should print something like `Python 3.13.x`.
4. Install the packages:

   ```
   python -m pip install -r requirements.txt
   ```

## 4. Add the pictures (optional)

The pictures are not on GitHub. Without them the app works, but the backgrounds are plain black.
Put your own pictures in the `static` folder with exactly these names:

| File | Used for |
|---|---|
| `static/space.jpg` | big-screen background |
| `static/phone_bg.jpg` | phone background |

## 5. Start the app

In the same window, type:

```
python server.py
```

Or double-click `start.bat`. The Sky page and the QR page open by themselves.

For a **Draw to the Sky** shortcut with the star icon (on the Desktop and in this folder), double-click
`make-shortcut.bat` once. Run it again if you move the folder.

- If the **firewall** asks, tick **Private networks** and click **Allow**. Otherwise the phone can't connect.
- Connect the phone to the **same Wi-Fi** as the computer and scan the QR code.
- Keep the black window open while you use the app. Press **Ctrl+C** in it to stop.

Next time, only this step is needed.

## If something goes wrong

| Problem | What to do |
|---|---|
| `python` is not recognized, or the Microsoft Store opens | Run the Python installer again → **Modify** → **Next** → tick **Add Python to environment variables**. Then open a **new** cmd window. |
| `requirements.txt` can't be found | You are in the wrong folder. Open the folder that contains `server.py` and start `cmd` from there. |
| "Windows protected your PC" when opening `start.bat` | Click **More info → Run anyway**. |
| "DLL load failed" | Install Microsoft's free [Visual C++ Redistributable (x64)](https://aka.ms/vs/17/release/vc_redist.x64.exe), then try again. |
| The phone can't open the page | See [section 4 of the README](README.md#4-if-the-phone-cannot-open-the-page). |

Before an event, send one test drawing from the phone to check that everything works.
