# QA40x Linux

Tips and hints for running the Quant Asylum QA40x Software on Linux.

The application is written in .NET and semi-officially runs in Mono on Linux.

## Obtaining QA40x.exe

The program can be downloaded for free from here: <https://github.com/QuantAsylum/QA40x/releases>.
*I recommend using v1.197 for now! See more details below.*

Unfortunately, the download is a Windows installer, so first use Wine to extract the install path:

```bash
wine  setup_QA40x_1.197.exe 
```

After installation, copy the `QA40x` directory (the directoyy that contains `QA40x.exe`) from `~/.wine/drive_c/Program Files (x86)/QuantAsylum/` into this repo.

## First time use requires firmware update

Unfortunately, the firmware cannot be updated from Linux, and this has to be done the first time the device is used.

Instead, install the same version (e.g. v.1.197) on a Windows PC and do the initial firmware update there.

Alternatively, install Windows in a VirtualBox and use USB pass-through.
You have to set up the automatic USB detection in VirtualBox, because the VID and PID change quickly to the NXP bootloader when flashing, so doing it manually is too slow.
Here are the two USB VID:PID pairs to add to VirtualBox:

- QuantAsylum QA403: 16c0:4E39
- NXP bootloader: 1fc9:0022

Once the firmware is updated, the device seems to work fine with Linux.

## Running Q40x on Linux

The program is build into a Debian 13 Docker as this has Mono version 6.12, which is recommended in the QA40x Linux documentation.
Scripts are available for building, running, and cleaning up the Docker image.
To run the application natively on Linux, look at Dockerfile and the scripts for inspiration.

```
./docker_build.sh
./docker_run.sh
```

## Issues

### X11 crash for v1.201 and above

#### Description

I have found that versions up to v1.200 work out-of-the-box.
However, in v1.201, a breaking change was introduced, causing the error below.
The error is also present in the newest release, at the time of writing (v1.215).

```
Gtk not found (missing LD_LIBRARY_PATH to libgtk-x11-2.0.so.0?), using built-in colorscheme
X11 Error encountered: 
  Error: BadAlloc (insufficient resources for operation)
  Request:     53 (0)
  Resource ID: 0x480003B
  Serial:      7947
  Hwnd:        Hwnd, Mapped:True ClientWindow:0x480003B, WholeWindow:0x480003A, Zombie=False, Parent:[Hwnd, Mapped:True ClientWindow:0x4800039, WholeWindow:0x4800038, Zombie=False, Parent:[<null>]]
  Control:     System.Windows.Forms.SplitContainer  at System.Environment.get_StackTrace () [0x00000] in <8611ac11d22247aabb4fd94490032492>:0 
  at System.Windows.Forms.XplatUIX11.HandleError (System.IntPtr display, System.Windows.Forms.XErrorEvent& error_event) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Drawing.GDIPlus.GdipCreateFromXDrawable_linux (System.IntPtr , System.IntPtr , System.IntPtr& ) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FromXDrawable (System.IntPtr drawable, System.IntPtr display) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FromHwnd (System.IntPtr hwnd) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Windows.Forms.XplatUIX11.GetOffscreenGraphics (System.Object offscreen_drawable) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUI.GetOffscreenGraphics (System.Object offscreen_drawable) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+DoubleBuffer.Start (System.Windows.Forms.PaintEventArgs pe) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WmPaint (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.ScrollableControl.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.ContainerControl.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.SplitContainer.WndProc (System.Windows.Forms.Message& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlWindowTarget.OnMessage (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlNativeWindow.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.NativeWindow.WndProc (System.IntPtr hWnd, System.Windows.Forms.Msg msg, System.IntPtr wParam, System.IntPtr lParam) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUIX11.DispatchMessage (System.Windows.Forms.MSG& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUI.DispatchMessage (System.Windows.Forms.MSG& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.RunLoop (System.Boolean Modal, System.Windows.Forms.ApplicationContext context) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.ApplicationContext context) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.Form mainForm) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at cg.Main () [0x00000] in <bbac7a5cd9ebf42b66685bc723d02b51>:0 

X11 Error encountered: 
  Error: BadDrawable (invalid Pixmap or Window parameter)
  Request:     14 (0)
  Resource ID: 0x4800111
  Serial:      7948
  Hwnd:        <null>
  Control:     <null>  at System.Environment.get_StackTrace () [0x00000] in <8611ac11d22247aabb4fd94490032492>:0 
  at System.Windows.Forms.XplatUIX11.HandleError (System.IntPtr display, System.Windows.Forms.XErrorEvent& error_event) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Drawing.GDIPlus.GdipCreateFromXDrawable_linux (System.IntPtr , System.IntPtr , System.IntPtr& ) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FromXDrawable (System.IntPtr drawable, System.IntPtr display) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FromHwnd (System.IntPtr hwnd) [0x00000] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Windows.Forms.XplatUIX11.GetOffscreenGraphics (System.Object offscreen_drawable) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUI.GetOffscreenGraphics (System.Object offscreen_drawable) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+DoubleBuffer.Start (System.Windows.Forms.PaintEventArgs pe) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WmPaint (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.ScrollableControl.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.ContainerControl.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.SplitContainer.WndProc (System.Windows.Forms.Message& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlWindowTarget.OnMessage (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlNativeWindow.WndProc (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.NativeWindow.WndProc (System.IntPtr hWnd, System.Windows.Forms.Msg msg, System.IntPtr wParam, System.IntPtr lParam) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUIX11.DispatchMessage (System.Windows.Forms.MSG& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.XplatUI.DispatchMessage (System.Windows.Forms.MSG& msg) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.RunLoop (System.Boolean Modal, System.Windows.Forms.ApplicationContext context) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.ApplicationContext context) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Application.Run (System.Windows.Forms.Form mainForm) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at cg.Main () [0x00000] in <bbac7a5cd9ebf42b66685bc723d02b51>:0 

System.Exception: Generic Error [GDI+ status: GenericError]
  at System.Drawing.GDIPlus.CheckStatus (System.Drawing.Status status) [0x0007a] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FillRectangle (System.Drawing.Brush brush, System.Int32 x, System.Int32 y, System.Int32 width, System.Int32 height) [0x00029] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at System.Drawing.Graphics.FillRectangle (System.Drawing.Brush brush, System.Drawing.Rectangle rect) [0x0002f] in <b6dd12ae04f64f10b1f621a3e7bd9a74>:0 
  at (wrapper remoting-invoke-with-check) System.Drawing.Graphics.FillRectangle(System.Drawing.Brush,System.Drawing.Rectangle)
  at System.Windows.Forms.Control.PaintControlBackground (System.Windows.Forms.PaintEventArgs pevent) [0x00306] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.OnPaintBackground (System.Windows.Forms.PaintEventArgs pevent) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WmPaint (System.Windows.Forms.Message& m) [0x0006a] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control.WndProc (System.Windows.Forms.Message& m) [0x0015f] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlWindowTarget.OnMessage (System.Windows.Forms.Message& m) [0x00000] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.Control+ControlNativeWindow.WndProc (System.Windows.Forms.Message& m) [0x0000b] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
  at System.Windows.Forms.NativeWindow.WndProc (System.IntPtr hWnd, System.Windows.Forms.Msg msg, System.IntPtr wParam, System.IntPtr lParam) [0x0008e] in <0979cf0f85504eb0b74a04e66e8a72ab>:0 
non-network local connections being removed from access control list
```

The error occurs before the UE is loaded.

Running the application with logging enabled, `mono QA40x.exe -L`, the following log is generated:

```
Logging started.
Assembly: QA40x, Version=1.1.6.8, Culture=neutral, PublicKeyToken=null
Version: 1.201
File logging started @ 12/05/2025 19:23:20
Default settings file not found. It was created
Server started listening on port 9402
Exception: A null reference or invalid value was found [GDI+ status: InvalidParameter] Unhandled thread exception
```

#### "Patch"

The QA40x.exe file can be patched using the following commands:

```bash
sed -i 's/MainWindowSize/XainWindowSize/g' QA40x.exe
sed -i 's/MainWindowLocation/XainWindowLocation/g' QA40x.exe
```

In v1.201, a change was made that saves/restores window size and position when the program is shut down/started.

- This is done using the `ApplicationSettingsBase` class with the `UserScopedSetting`, supposedly meant to write/read files from `user.config`.
- It appears the this may not be well supported in Mono/Linux?
- On further inspection, this does not appear to be the error in itself.
- I believe the patch causes the the setting loader to throw an exception before the UI building is complete?
- The the UI opens, but all the buttons are gone!
- Looking at the decompilation, it looks like the `MainWindowsSize` and `MainWindowLocation` are loaded in the beginning of a method, followed by (maybe) some more GUI code?

When the "patch" is added, the Log looks like this:

```
Logging started.
Assembly: QA40x, Version=1.1.6.8, Culture=neutral, PublicKeyToken=null
Version: 1.201
File logging started @ 12/05/2025 19:28:52
Default settings file not found. It was created
Server started listening on port 9402
Exception: MainWindowLocation Unhandled thread exception
Exception: MainWindowLocation Unhandled thread exception
The webserver has stopped. Webserver exception: Thread was being aborted.
The webserver may have failed to start listening on the specified port. It may require the application to run with admin privs OR a namespace reservation needs to be made on the port you desire. For example, for port 9402:netsh http add urlacl url=http://*:9402/ user=DOMAIN\userTo check entries, use: netsh http show urlacl
```

(For reference, a v1.200 log looks like this:)

```
File logging started @ 12/05/2025 19:30:30
Default settings file not found. It was created
Server started listening on port 9402
Form1_FormClosing
The webserver has stopped. Webserver exception: Listener closed
The webserver may have failed to start listening on the specified port. It may require the application to run with admin privs OR a namespace reservation needs to be made on the port you desire. For example, for port 9402:netsh http add urlacl url=http://*:9402/ user=DOMAIN\userTo check entries, use: netsh http show urlacl
Exiting user code...
```

So it does look like the "patched" MainWindowLocation is causing an exception (= and a popup window) so the rest of the code in the method is not run.
The real error is probably later in the chain (as indicated by the original backtrace, it could be near SplitContainer?)

#### Status

For now, only < v1.200 (pre-release) works on Linux.
The newest working release is therefore v1.197.


