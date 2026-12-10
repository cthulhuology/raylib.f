\ Requires ffi.f (full SysV struct ABI) loaded first.
\ Bootstrap the package manager (need) if we're being built standalone.
[defined] need 0= [if]
   $HOME zcount pad zplace  s" /forth/curl.f/pkg.f" pad zappend  pad zcount included
[then]
need cthulhuology/ffi.f/ffi.f

PACKAGE raylib
LIBRARY libraylib.so
PRIVATE

need cthulhuology/raylib.f/linux/raylib_structs.f

\ Callbacks to hook some internal Module

\ Window-related Module
FUNCTION: InitWindow                       ( i i a -- )             \ Initialize window and OpenGL context : int width, int height, const char *title
FUNCTION: CloseWindow                      ( -- )                   \ Close window and unload OpenGL context : void
FUNCTION: WindowShouldClose                ( -- i )                 \ Check if application should close (KEY_ESCAPE pressed or windows close icon clicked) : void
FUNCTION: IsWindowReady                    ( -- i )                 \ Check if window has been initialized successfully : void
FUNCTION: IsWindowFullscreen               ( -- i )                 \ Check if window is currently fullscreen : void
FUNCTION: IsWindowHidden                   ( -- i )                 \ Check if window is currently hidden : void
FUNCTION: IsWindowMinimized                ( -- i )                 \ Check if window is currently minimized : void
FUNCTION: IsWindowMaximized                ( -- i )                 \ Check if window is currently maximized : void
FUNCTION: IsWindowFocused                  ( -- i )                 \ Check if window is currently focused : void
FUNCTION: IsWindowResized                  ( -- i )                 \ Check if window has been resized last frame : void
FUNCTION: IsWindowState                    ( u -- i )               \ Check if one specific window flag is enabled : unsigned int flag
FUNCTION: SetWindowState                   ( u -- )                 \ Set window configuration state using flags : unsigned int flags
FUNCTION: ClearWindowState                 ( u -- )                 \ Clear window configuration state flags : unsigned int flags
FUNCTION: ToggleFullscreen                 ( -- )                   \ Toggle window state: fullscreen/windowed, resizes monitor to match window resolution : void
FUNCTION: ToggleBorderlessWindowed         ( -- )                   \ Toggle window state: borderless windowed, resizes window to match monitor resolution : void
FUNCTION: MaximizeWindow                   ( -- )                   \ Set window state: maximized, if resizable : void
FUNCTION: MinimizeWindow                   ( -- )                   \ Set window state: minimized, if resizable : void
FUNCTION: RestoreWindow                    ( -- )                   \ Set window state: not minimized/maximized : void
FUNCTION: SetWindowIcon                    ( {24} -- )              \ Set icon for window (single image, RGBA 32bit) : Image image
FUNCTION: SetWindowIcons                   ( a i -- )               \ Set icon for window (multiple images, RGBA 32bit) : Image *images, int count
FUNCTION: SetWindowTitle                   ( a -- )                 \ Set title for window : const char *title
FUNCTION: SetWindowPosition                ( i i -- )               \ Set window position on screen : int x, int y
FUNCTION: SetWindowMonitor                 ( i -- )                 \ Set monitor for the current window : int monitor
FUNCTION: SetWindowMinSize                 ( i i -- )               \ Set window minimum dimensions (for FLAG_WINDOW_RESIZABLE) : int width, int height
FUNCTION: SetWindowMaxSize                 ( i i -- )               \ Set window maximum dimensions (for FLAG_WINDOW_RESIZABLE) : int width, int height
FUNCTION: SetWindowSize                    ( i i -- )               \ Set window dimensions : int width, int height
FUNCTION: SetWindowOpacity                 ( %f -- )                \ Set window opacity [0.0f..1.0f] : float opacity
FUNCTION: SetWindowFocused                 ( -- )                   \ Set window focused : void
FUNCTION: GetWindowHandle                  ( -- a )                 \ Get native window handle : void
FUNCTION: GetScreenWidth                   ( -- i )                 \ Get current screen width : void
FUNCTION: GetScreenHeight                  ( -- i )                 \ Get current screen height : void
FUNCTION: GetRenderWidth                   ( -- i )                 \ Get current render width (it considers HiDPI) : void
FUNCTION: GetRenderHeight                  ( -- i )                 \ Get current render height (it considers HiDPI) : void
FUNCTION: GetMonitorCount                  ( -- i )                 \ Get number of connected monitors : void
FUNCTION: GetCurrentMonitor                ( -- i )                 \ Get current monitor where window is placed : void
FUNCTION: GetMonitorPosition               ( i -- {%8} )            \ Get specified monitor position : int monitor
FUNCTION: GetMonitorWidth                  ( i -- i )               \ Get specified monitor width (current video mode used by monitor) : int monitor
FUNCTION: GetMonitorHeight                 ( i -- i )               \ Get specified monitor height (current video mode used by monitor) : int monitor
FUNCTION: GetMonitorPhysicalWidth          ( i -- i )               \ Get specified monitor physical width in millimetres : int monitor
FUNCTION: GetMonitorPhysicalHeight         ( i -- i )               \ Get specified monitor physical height in millimetres : int monitor
FUNCTION: GetMonitorRefreshRate            ( i -- i )               \ Get specified monitor refresh rate : int monitor
FUNCTION: GetWindowPosition                ( -- {%8} )              \ Get window position XY on monitor : void
FUNCTION: GetWindowScaleDPI                ( -- {%8} )              \ Get window scale DPI factor : void
FUNCTION: GetMonitorName                   ( i -- a )               \ Get the human-readable, UTF-8 encoded name of the specified monitor : int monitor
FUNCTION: SetClipboardText                 ( a -- )                 \ Set clipboard text content : const char *text
FUNCTION: GetClipboardText                 ( -- a )                 \ Get clipboard text content : void
FUNCTION: GetClipboardImage                ( -- {24} )              \ Get clipboard image content : void
FUNCTION: EnableEventWaiting               ( -- )                   \ Enable waiting for events on EndDrawing(), no automatic event polling : void
FUNCTION: DisableEventWaiting              ( -- )                   \ Disable waiting for events on EndDrawing(), automatic events polling : void

\ Cursor-related Module
FUNCTION: ShowCursor                       ( -- )                   \ Shows cursor : void
FUNCTION: HideCursor                       ( -- )                   \ Hides cursor : void
FUNCTION: IsCursorHidden                   ( -- i )                 \ Check if cursor is not visible : void
FUNCTION: EnableCursor                     ( -- )                   \ Enables cursor (unlock cursor) : void
FUNCTION: DisableCursor                    ( -- )                   \ Disables cursor (lock cursor) : void
FUNCTION: IsCursorOnScreen                 ( -- i )                 \ Check if cursor is on the screen : void

\ Drawing-related Module
FUNCTION: ClearBackground                  ( u -- )                 \ Set background color (framebuffer clear color) : Color color
FUNCTION: BeginDrawing                     ( -- )                   \ Setup canvas (framebuffer) to start drawing : void
FUNCTION: EndDrawing                       ( -- )                   \ End canvas drawing and swap buffers (double buffering) : void
FUNCTION: BeginMode2D                      ( {24} -- )              \ Begin 2D mode with custom camera (2D) : Camera2D camera
FUNCTION: EndMode2D                        ( -- )                   \ Ends 2D mode with custom camera : void
FUNCTION: BeginMode3D                      ( {44} -- )              \ Begin 3D mode with custom camera (3D) : Camera3D camera
FUNCTION: EndMode3D                        ( -- )                   \ Ends 3D mode and returns to default 2D orthographic mode : void
FUNCTION: BeginTextureMode                 ( {44} -- )              \ Begin drawing to render texture : RenderTexture2D target
FUNCTION: EndTextureMode                   ( -- )                   \ Ends drawing to render texture : void
FUNCTION: BeginShaderMode                  ( {16} -- )              \ Begin custom shader drawing : Shader shader
FUNCTION: EndShaderMode                    ( -- )                   \ End custom shader drawing (use default shader) : void
FUNCTION: BeginBlendMode                   ( i -- )                 \ Begin blending mode (alpha, additive, multiplied, subtract, custom) : int mode
FUNCTION: EndBlendMode                     ( -- )                   \ End blending mode (reset to default: alpha blending) : void
FUNCTION: BeginScissorMode                 ( i i i i -- )           \ Begin scissor mode (define screen area for following drawing) : int x, int y, int width, int height
FUNCTION: EndScissorMode                   ( -- )                   \ End scissor mode : void
FUNCTION: BeginVrStereoMode                ( {304} -- )             \ Begin stereo rendering (requires VR simulator) : VrStereoConfig config
FUNCTION: EndVrStereoMode                  ( -- )                   \ End stereo rendering (requires VR simulator) : void

\ VR stereo config Module for VR simulator
FUNCTION: LoadVrStereoConfig               ( {60} -- {304} )        \ Load VR stereo config for VR simulator device parameters : VrDeviceInfo device
FUNCTION: UnloadVrStereoConfig             ( {304} -- )             \ Unload VR stereo config : VrStereoConfig config

\ Shader management Module
FUNCTION: LoadShader                       ( a a -- {16} )          \ Load shader from files and bind default locations : const char *vsFileName, const char *fsFileName
FUNCTION: LoadShaderFromMemory             ( a a -- {16} )          \ Load shader from code strings and bind default locations : const char *vsCode, const char *fsCode
FUNCTION: IsShaderValid                    ( {16} -- i )            \ Check if a shader is valid (loaded on GPU) : Shader shader
FUNCTION: GetShaderLocation                ( {16} a -- i )          \ Get shader uniform location : Shader shader, const char *uniformName
FUNCTION: GetShaderLocationAttrib          ( {16} a -- i )          \ Get shader attribute location : Shader shader, const char *attribName
FUNCTION: SetShaderValue                   ( {16} i a i -- )        \ Set shader uniform value : Shader shader, int locIndex, const void *value, int uniformType
FUNCTION: SetShaderValueV                  ( {16} i a i i -- )      \ Set shader uniform value vector : Shader shader, int locIndex, const void *value, int uniformType, int count
FUNCTION: SetShaderValueMatrix             ( {16} i {64} -- )       \ Set shader uniform value (matrix 4x4) : Shader shader, int locIndex, Matrix mat
FUNCTION: SetShaderValueTexture            ( {16} i {20} -- )       \ Set shader uniform value for texture (sampler2d) : Shader shader, int locIndex, Texture2D texture
FUNCTION: UnloadShader                     ( {16} -- )              \ Unload shader from GPU memory (VRAM) : Shader shader

\ Screen-space-related Module
FUNCTION: GetScreenToWorldRay              ( {%8} {44} -- {24} )    \ Get a ray trace from screen position (i.e mouse) : Vector2 position, Camera camera
FUNCTION: GetScreenToWorldRayEx            ( {%8} {44} i i -- {24} ) \ Get a ray trace from screen position (i.e mouse) in a viewport : Vector2 position, Camera camera, int width, int height
FUNCTION: GetWorldToScreen                 ( {%12} {44} -- {%8} )   \ Get the screen space position for a 3d world space position : Vector3 position, Camera camera
FUNCTION: GetWorldToScreenEx               ( {%12} {44} i i -- {%8} ) \ Get size position for a 3d world space position : Vector3 position, Camera camera, int width, int height
FUNCTION: GetWorldToScreen2D               ( {%8} {24} -- {%8} )    \ Get the screen space position for a 2d camera world space position : Vector2 position, Camera2D camera
FUNCTION: GetScreenToWorld2D               ( {%8} {24} -- {%8} )    \ Get the world space position for a 2d camera screen space position : Vector2 position, Camera2D camera
FUNCTION: GetCameraMatrix                  ( {44} -- {64} )         \ Get camera transform matrix (view matrix) : Camera camera
FUNCTION: GetCameraMatrix2D                ( {24} -- {64} )         \ Get camera 2d transform matrix : Camera2D camera

\ Timing-related Module
FUNCTION: SetTargetFPS                     ( i -- )                 \ Set target FPS (maximum) : int fps
FUNCTION: GetFrameTime                     ( -- %f )                \ Get time in seconds for last frame drawn (delta time) : void
FUNCTION: GetTime                          ( -- %%d )               \ Get elapsed time in seconds since InitWindow() : void
FUNCTION: GetFPS                           ( -- i )                 \ Get current FPS : void

\ Custom frame control Module

\ NOTE: Those Module are intended for advanced users that want full control over the frame processing
FUNCTION: SwapScreenBuffer                 ( -- )                   \ Swap back buffer with front buffer (screen drawing) : void
FUNCTION: PollInputEvents                  ( -- )                   \ Register all input events : void
FUNCTION: WaitTime                         ( %%d -- )               \ Wait for some time (halt program execution) : double seconds

\ Random values generation Module
FUNCTION: SetRandomSeed                    ( u -- )                 \ Set the seed for the random number generator : unsigned int seed
FUNCTION: GetRandomValue                   ( i i -- i )             \ Get a random value between min and max (both included) : int min, int max
FUNCTION: LoadRandomSequence               ( u i i -- a )           \ Load random values sequence, no values repeated : unsigned int count, int min, int max
FUNCTION: UnloadRandomSequence             ( a -- )                 \ Unload random values sequence : int *sequence

\ Misc. Module
FUNCTION: TakeScreenshot                   ( a -- )                 \ Takes a screenshot of current screen (filename extension defines format) : const char *fileName
FUNCTION: SetConfigFlags                   ( u -- )                 \ Setup init configuration flags (view FLAGS) : unsigned int flags
FUNCTION: OpenURL                          ( a -- )                 \ Open URL with default system browser (if available) : const char *url

\ NOTE: Following Module implemented in module [utils]
FUNCTION: TraceLog                         ( i a -- )               \ Show trace log messages (LOG_DEBUG, LOG_INFO, LOG_WARNING, LOG_ERROR...) : int logLevel, const char *text, ...
FUNCTION: SetTraceLogLevel                 ( i -- )                 \ Set the current threshold (minimum) log level : int logLevel
FUNCTION: MemAlloc                         ( u -- a )               \ Internal memory allocator : unsigned int size
FUNCTION: MemRealloc                       ( a u -- a )             \ Internal memory reallocator : void *ptr, unsigned int size
FUNCTION: MemFree                          ( a -- )                 \ Internal memory free : void *ptr
FUNCTION: SetTraceLogCallback              ( a -- )                 \ Set custom trace log : TraceLogCallback callback
FUNCTION: SetLoadFileDataCallback          ( a -- )                 \ Set custom file binary data loader : LoadFileDataCallback callback
FUNCTION: SetSaveFileDataCallback          ( a -- )                 \ Set custom file binary data saver : SaveFileDataCallback callback
FUNCTION: SetLoadFileTextCallback          ( a -- )                 \ Set custom file text data loader : LoadFileTextCallback callback
FUNCTION: SetSaveFileTextCallback          ( a -- )                 \ Set custom file text data saver : SaveFileTextCallback callback

\ Files management Module
FUNCTION: LoadFileData                     ( a a -- a )             \ Load file data as byte array (read) : const char *fileName, int *dataSize
FUNCTION: UnloadFileData                   ( a -- )                 \ Unload file data allocated by LoadFileData() : unsigned char *data
FUNCTION: SaveFileData                     ( a a i -- i )           \ Save data to file from byte array (write), returns true on success : const char *fileName, void *data, int dataSize
FUNCTION: ExportDataAsCode                 ( a i a -- i )           \ Export data to code (.h), returns true on success : const unsigned char *data, int dataSize, const char *fileName
FUNCTION: LoadFileText                     ( a -- a )               \ Load text data from file (read), returns a '\0' terminated string : const char *fileName
FUNCTION: UnloadFileText                   ( a -- )                 \ Unload file text data allocated by LoadFileText() : char *text
FUNCTION: SaveFileText                     ( a a -- i )             \ Save text data to file (write), string must be '\0' terminated, returns true on success : const char *fileName, char *text

\ File system Module
FUNCTION: FileExists                       ( a -- i )               \ Check if file exists : const char *fileName
FUNCTION: DirectoryExists                  ( a -- i )               \ Check if a directory path exists : const char *dirPath
FUNCTION: IsFileExtension                  ( a a -- i )             \ Check file extension (including point: .png, .wav) : const char *fileName, const char *ext
FUNCTION: GetFileLength                    ( a -- i )               \ Get file length in bytes (NOTE: GetFileSize() conflicts with windows.h) : const char *fileName
FUNCTION: GetFileExtension                 ( a -- a )               \ Get pointer to extension for a filename string (includes dot: '.png') : const char *fileName
FUNCTION: GetFileName                      ( a -- a )               \ Get pointer to filename for a path string : const char *filePath
FUNCTION: GetFileNameWithoutExt            ( a -- a )               \ Get filename string without extension (uses static string) : const char *filePath
FUNCTION: GetDirectoryPath                 ( a -- a )               \ Get full path for a given fileName with path (uses static string) : const char *filePath
FUNCTION: GetPrevDirectoryPath             ( a -- a )               \ Get previous directory path for a given path (uses static string) : const char *dirPath
FUNCTION: GetWorkingDirectory              ( -- a )                 \ Get current working directory (uses static string) : void
FUNCTION: GetApplicationDirectory          ( -- a )                 \ Get the directory of the running application (uses static string) : void
FUNCTION: MakeDirectory                    ( a -- i )               \ Create directories (including full path requested), returns 0 on success : const char *dirPath
FUNCTION: ChangeDirectory                  ( a -- i )               \ Change working directory, return true on success : const char *dir
FUNCTION: IsPathFile                       ( a -- i )               \ Check if a given path is a file or a directory : const char *path
FUNCTION: IsFileNameValid                  ( a -- i )               \ Check if fileName is valid for the platform/OS : const char *fileName
FUNCTION: LoadDirectoryFiles               ( a -- {16} )            \ Load directory filepaths : const char *dirPath
FUNCTION: LoadDirectoryFilesEx             ( a a i -- {16} )        \ Load directory filepaths with extension filtering and recursive directory scan. Use 'DIR' in the filter string to include directories in the result : const char *basePath, const char *filter, bool scanSubdirs
FUNCTION: UnloadDirectoryFiles             ( {16} -- )              \ Unload filepaths : FilePathList files
FUNCTION: IsFileDropped                    ( -- i )                 \ Check if a file has been dropped into window : void
FUNCTION: LoadDroppedFiles                 ( -- {16} )              \ Load dropped filepaths : void
FUNCTION: UnloadDroppedFiles               ( {16} -- )              \ Unload dropped filepaths : FilePathList files
FUNCTION: GetFileModTime                   ( a -- a )               \ Get file modification time (last write time) : const char *fileName
FUNCTION: CompressData                     ( a i a -- a )           \ Compress data (DEFLATE algorithm), memory must be MemFree() : const unsigned char *data, int dataSize, int *compDataSize
FUNCTION: DecompressData                   ( a i a -- a )           \ Decompress data (DEFLATE algorithm), memory must be MemFree() : const unsigned char *compData, int compDataSize, int *dataSize
FUNCTION: EncodeDataBase64                 ( a i a -- a )           \ Encode data to Base64 string, memory must be MemFree() : const unsigned char *data, int dataSize, int *outputSize
FUNCTION: DecodeDataBase64                 ( a a -- a )             \ Decode Base64 string data, memory must be MemFree() : const unsigned char *data, int *outputSize
FUNCTION: ComputeCRC32                     ( a i -- u )             \ Compute CRC32 hash code : unsigned char *data, int dataSize
FUNCTION: ComputeMD5                       ( a i -- a )             \ Compute MD5 hash code, returns static int[4] (16 bytes) : unsigned char *data, int dataSize
FUNCTION: ComputeSHA1                      ( a i -- a )             \ Compute SHA1 hash code, returns static int[5] (20 bytes) : unsigned char *data, int dataSize
FUNCTION: LoadAutomationEventList          ( a -- {16} )            \ Load automation events list from file, NULL for empty list, capacity = MAX_AUTOMATION_EVENTS : const char *fileName
FUNCTION: UnloadAutomationEventList        ( {16} -- )              \ Unload automation events list from file : AutomationEventList list
FUNCTION: ExportAutomationEventList        ( {16} a -- i )          \ Export automation events list as text file : AutomationEventList list, const char *fileName
FUNCTION: SetAutomationEventList           ( a -- )                 \ Set automation event list to record to : AutomationEventList *list
FUNCTION: SetAutomationEventBaseFrame      ( i -- )                 \ Set automation event internal base frame to start recording : int frame
FUNCTION: StartAutomationEventRecording    ( -- )                   \ Start recording automation events (AutomationEventList must be set) : void
FUNCTION: StopAutomationEventRecording     ( -- )                   \ Stop recording automation events : void
FUNCTION: PlayAutomationEvent              ( {24} -- )              \ Play a recorded automation event : AutomationEvent event

\ Input-related Module: keyboard
FUNCTION: IsKeyPressed                     ( i -- i )               \ Check if a key has been pressed once : int key
FUNCTION: IsKeyPressedRepeat               ( i -- i )               \ Check if a key has been pressed again : int key
FUNCTION: IsKeyDown                        ( i -- i )               \ Check if a key is being pressed : int key
FUNCTION: IsKeyReleased                    ( i -- i )               \ Check if a key has been released once : int key
FUNCTION: IsKeyUp                          ( i -- i )               \ Check if a key is NOT being pressed : int key
FUNCTION: GetKeyPressed                    ( -- i )                 \ Get key pressed (keycode), call it multiple times for keys queued, returns 0 when the queue is empty : void
FUNCTION: GetCharPressed                   ( -- i )                 \ Get char pressed (unicode), call it multiple times for chars queued, returns 0 when the queue is empty : void
FUNCTION: SetExitKey                       ( i -- )                 \ Set a custom key to exit program (default is ESC) : int key

\ Input-related Module: gamepads
FUNCTION: IsGamepadAvailable               ( i -- i )               \ Check if a gamepad is available : int gamepad
FUNCTION: GetGamepadName                   ( i -- a )               \ Get gamepad internal name id : int gamepad
FUNCTION: IsGamepadButtonPressed           ( i i -- i )             \ Check if a gamepad button has been pressed once : int gamepad, int button
FUNCTION: IsGamepadButtonDown              ( i i -- i )             \ Check if a gamepad button is being pressed : int gamepad, int button
FUNCTION: IsGamepadButtonReleased          ( i i -- i )             \ Check if a gamepad button has been released once : int gamepad, int button
FUNCTION: IsGamepadButtonUp                ( i i -- i )             \ Check if a gamepad button is NOT being pressed : int gamepad, int button
FUNCTION: GetGamepadButtonPressed          ( -- i )                 \ Get the last gamepad button pressed : void
FUNCTION: GetGamepadAxisCount              ( i -- i )               \ Get gamepad axis count for a gamepad : int gamepad
FUNCTION: GetGamepadAxisMovement           ( i i -- %f )            \ Get axis movement value for a gamepad axis : int gamepad, int axis
FUNCTION: SetGamepadMappings               ( a -- i )               \ Set internal gamepad mappings (SDL_GameControllerDB) : const char *mappings
FUNCTION: SetGamepadVibration              ( i %f %f %f -- )        \ Set gamepad vibration for both motors (duration in seconds) : int gamepad, float leftMotor, float rightMotor, float duration

\ Input-related Module: mouse
FUNCTION: IsMouseButtonPressed             ( i -- i )               \ Check if a mouse button has been pressed once : int button
FUNCTION: IsMouseButtonDown                ( i -- i )               \ Check if a mouse button is being pressed : int button
FUNCTION: IsMouseButtonReleased            ( i -- i )               \ Check if a mouse button has been released once : int button
FUNCTION: IsMouseButtonUp                  ( i -- i )               \ Check if a mouse button is NOT being pressed : int button
FUNCTION: GetMouseX                        ( -- i )                 \ Get mouse position X : void
FUNCTION: GetMouseY                        ( -- i )                 \ Get mouse position Y : void
FUNCTION: GetMousePosition                 ( -- {%8} )              \ Get mouse position XY : void
FUNCTION: GetMouseDelta                    ( -- {%8} )              \ Get mouse delta between frames : void
FUNCTION: SetMousePosition                 ( i i -- )               \ Set mouse position XY : int x, int y
FUNCTION: SetMouseOffset                   ( i i -- )               \ Set mouse offset : int offsetX, int offsetY
FUNCTION: SetMouseScale                    ( %f %f -- )             \ Set mouse scaling : float scaleX, float scaleY
FUNCTION: GetMouseWheelMove                ( -- %f )                \ Get mouse wheel movement for X or Y, whichever is larger : void
FUNCTION: GetMouseWheelMoveV               ( -- {%8} )              \ Get mouse wheel movement for both X and Y : void
FUNCTION: SetMouseCursor                   ( i -- )                 \ Set mouse cursor : int cursor

\ Input-related Module: touch
FUNCTION: GetTouchX                        ( -- i )                 \ Get touch position X for touch point 0 (relative to screen size) : void
FUNCTION: GetTouchY                        ( -- i )                 \ Get touch position Y for touch point 0 (relative to screen size) : void
FUNCTION: GetTouchPosition                 ( i -- {%8} )            \ Get touch position XY for a touch point index (relative to screen size) : int index
FUNCTION: GetTouchPointId                  ( i -- i )               \ Get touch point identifier for given index : int index
FUNCTION: GetTouchPointCount               ( -- i )                 \ Get number of touch points : void
FUNCTION: SetGesturesEnabled               ( u -- )                 \ Enable a set of gestures using flags : unsigned int flags
FUNCTION: IsGestureDetected                ( u -- i )               \ Check if a gesture have been detected : unsigned int gesture
FUNCTION: GetGestureDetected               ( -- i )                 \ Get latest detected gesture : void
FUNCTION: GetGestureHoldDuration           ( -- %f )                \ Get gesture hold time in seconds : void
FUNCTION: GetGestureDragVector             ( -- {%8} )              \ Get gesture drag vector : void
FUNCTION: GetGestureDragAngle              ( -- %f )                \ Get gesture drag angle : void
FUNCTION: GetGesturePinchVector            ( -- {%8} )              \ Get gesture pinch delta : void
FUNCTION: GetGesturePinchAngle             ( -- %f )                \ Get gesture pinch angle : void
FUNCTION: UpdateCamera                     ( a i -- )               \ Update camera position for selected mode : Camera *camera, int mode
FUNCTION: UpdateCameraPro                  ( a {%12} {%12} %f -- )  \ Update camera movement/rotation : Camera *camera, Vector3 movement, Vector3 rotation, float zoom
FUNCTION: SetShapesTexture                 ( {20} {%16} -- )        \ Set texture and rectangle to be used on shapes drawing : Texture2D texture, Rectangle source
FUNCTION: GetShapesTexture                 ( -- {20} )              \ Get texture that is used for shapes drawing : void
FUNCTION: GetShapesTextureRectangle        ( -- {%16} )             \ Get texture source rectangle that is used for shapes drawing : void

\ Basic shapes drawing Module
FUNCTION: DrawPixel                        ( i i u -- )             \ Draw a pixel using geometry [Can be slow, use with care] : int posX, int posY, Color color
FUNCTION: DrawPixelV                       ( {%8} u -- )            \ Draw a pixel using geometry (Vector version) [Can be slow, use with care] : Vector2 position, Color color
FUNCTION: DrawLine                         ( i i i i u -- )         \ Draw a line : int startPosX, int startPosY, int endPosX, int endPosY, Color color
FUNCTION: DrawLineV                        ( {%8} {%8} u -- )       \ Draw a line (using gl lines) : Vector2 startPos, Vector2 endPos, Color color
FUNCTION: DrawLineEx                       ( {%8} {%8} %f u -- )    \ Draw a line (using triangles/quads) : Vector2 startPos, Vector2 endPos, float thick, Color color
FUNCTION: DrawLineStrip                    ( a i u -- )             \ Draw lines sequence (using gl lines) : const Vector2 *points, int pointCount, Color color
FUNCTION: DrawLineBezier                   ( {%8} {%8} %f u -- )    \ Draw line segment cubic-bezier in-out interpolation : Vector2 startPos, Vector2 endPos, float thick, Color color
FUNCTION: DrawCircle                       ( i i %f u -- )          \ Draw a color-filled circle : int centerX, int centerY, float radius, Color color
FUNCTION: DrawCircleSector                 ( {%8} %f %f %f i u -- ) \ Draw a piece of a circle : Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color
FUNCTION: DrawCircleSectorLines            ( {%8} %f %f %f i u -- ) \ Draw circle sector outline : Vector2 center, float radius, float startAngle, float endAngle, int segments, Color color
FUNCTION: DrawCircleGradient               ( i i %f u u -- )        \ Draw a gradient-filled circle : int centerX, int centerY, float radius, Color inner, Color outer
FUNCTION: DrawCircleV                      ( {%8} %f u -- )         \ Draw a color-filled circle (Vector version) : Vector2 center, float radius, Color color
FUNCTION: DrawCircleLines                  ( i i %f u -- )          \ Draw circle outline : int centerX, int centerY, float radius, Color color
FUNCTION: DrawCircleLinesV                 ( {%8} %f u -- )         \ Draw circle outline (Vector version) : Vector2 center, float radius, Color color
FUNCTION: DrawEllipse                      ( i i %f %f u -- )       \ Draw ellipse : int centerX, int centerY, float radiusH, float radiusV, Color color
FUNCTION: DrawEllipseLines                 ( i i %f %f u -- )       \ Draw ellipse outline : int centerX, int centerY, float radiusH, float radiusV, Color color
FUNCTION: DrawRing                         ( {%8} %f %f %f %f i u -- ) \ Draw ring : Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color
FUNCTION: DrawRingLines                    ( {%8} %f %f %f %f i u -- ) \ Draw ring outline : Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, Color color
FUNCTION: DrawRectangle                    ( i i i i u -- )         \ Draw a color-filled rectangle : int posX, int posY, int width, int height, Color color
FUNCTION: DrawRectangleV                   ( {%8} {%8} u -- )       \ Draw a color-filled rectangle (Vector version) : Vector2 position, Vector2 size, Color color
FUNCTION: DrawRectangleRec                 ( {%16} u -- )           \ Draw a color-filled rectangle : Rectangle rec, Color color
FUNCTION: DrawRectanglePro                 ( {%16} {%8} %f u -- )   \ Draw a color-filled rectangle with pro parameters : Rectangle rec, Vector2 origin, float rotation, Color color
FUNCTION: DrawRectangleGradientV           ( i i i i u u -- )       \ Draw a vertical-gradient-filled rectangle : int posX, int posY, int width, int height, Color top, Color bottom
FUNCTION: DrawRectangleGradientH           ( i i i i u u -- )       \ Draw a horizontal-gradient-filled rectangle : int posX, int posY, int width, int height, Color left, Color right
FUNCTION: DrawRectangleGradientEx          ( {%16} u u u u -- )     \ Draw a gradient-filled rectangle with custom vertex colors : Rectangle rec, Color topLeft, Color bottomLeft, Color topRight, Color bottomRight
FUNCTION: DrawRectangleLines               ( i i i i u -- )         \ Draw rectangle outline : int posX, int posY, int width, int height, Color color
FUNCTION: DrawRectangleLinesEx             ( {%16} %f u -- )        \ Draw rectangle outline with extended parameters : Rectangle rec, float lineThick, Color color
FUNCTION: DrawRectangleRounded             ( {%16} %f i u -- )      \ Draw rectangle with rounded edges : Rectangle rec, float roundness, int segments, Color color
FUNCTION: DrawRectangleRoundedLines        ( {%16} %f i u -- )      \ Draw rectangle lines with rounded edges : Rectangle rec, float roundness, int segments, Color color
FUNCTION: DrawRectangleRoundedLinesEx      ( {%16} %f i %f u -- )   \ Draw rectangle with rounded edges outline : Rectangle rec, float roundness, int segments, float lineThick, Color color
FUNCTION: DrawTriangle                     ( {%8} {%8} {%8} u -- )  \ Draw a color-filled triangle (vertex in counter-clockwise order!) : Vector2 v1, Vector2 v2, Vector2 v3, Color color
FUNCTION: DrawTriangleLines                ( {%8} {%8} {%8} u -- )  \ Draw triangle outline (vertex in counter-clockwise order!) : Vector2 v1, Vector2 v2, Vector2 v3, Color color
FUNCTION: DrawTriangleFan                  ( a i u -- )             \ Draw a triangle fan defined by points (first vertex is the center) : const Vector2 *points, int pointCount, Color color
FUNCTION: DrawTriangleStrip                ( a i u -- )             \ Draw a triangle strip defined by points : const Vector2 *points, int pointCount, Color color
FUNCTION: DrawPoly                         ( {%8} i %f %f u -- )    \ Draw a regular polygon (Vector version) : Vector2 center, int sides, float radius, float rotation, Color color
FUNCTION: DrawPolyLines                    ( {%8} i %f %f u -- )    \ Draw a polygon outline of n sides : Vector2 center, int sides, float radius, float rotation, Color color
FUNCTION: DrawPolyLinesEx                  ( {%8} i %f %f %f u -- ) \ Draw a polygon outline of n sides with extended parameters : Vector2 center, int sides, float radius, float rotation, float lineThick, Color color

\ Splines drawing Module
FUNCTION: DrawSplineLinear                 ( a i %f u -- )          \ Draw spline: Linear, minimum 2 points : const Vector2 *points, int pointCount, float thick, Color color
FUNCTION: DrawSplineBasis                  ( a i %f u -- )          \ Draw spline: B-Spline, minimum 4 points : const Vector2 *points, int pointCount, float thick, Color color
FUNCTION: DrawSplineCatmullRom             ( a i %f u -- )          \ Draw spline: Catmull-Rom, minimum 4 points : const Vector2 *points, int pointCount, float thick, Color color
FUNCTION: DrawSplineBezierQuadratic        ( a i %f u -- )          \ Draw spline: Quadratic Bezier, minimum 3 points (1 control point): [p1, c2, p3, c4...] : const Vector2 *points, int pointCount, float thick, Color color
FUNCTION: DrawSplineBezierCubic            ( a i %f u -- )          \ Draw spline: Cubic Bezier, minimum 4 points (2 control points): [p1, c2, c3, p4, c5, c6...] : const Vector2 *points, int pointCount, float thick, Color color
FUNCTION: DrawSplineSegmentLinear          ( {%8} {%8} %f u -- )    \ Draw spline segment: Linear, 2 points : Vector2 p1, Vector2 p2, float thick, Color color
FUNCTION: DrawSplineSegmentBasis           ( {%8} {%8} {%8} {%8} %f u -- ) \ Draw spline segment: B-Spline, 4 points : Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color
FUNCTION: DrawSplineSegmentCatmullRom      ( {%8} {%8} {%8} {%8} %f u -- ) \ Draw spline segment: Catmull-Rom, 4 points : Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float thick, Color color
FUNCTION: DrawSplineSegmentBezierQuadratic ( {%8} {%8} {%8} %f u -- ) \ Draw spline segment: Quadratic Bezier, 2 points, 1 control point : Vector2 p1, Vector2 c2, Vector2 p3, float thick, Color color
FUNCTION: DrawSplineSegmentBezierCubic     ( {%8} {%8} {%8} {%8} %f u -- ) \ Draw spline segment: Cubic Bezier, 2 points, 2 control points : Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float thick, Color color

\ Spline segment point evaluation Module, for a given t [0.0f .. 1.0f]
FUNCTION: GetSplinePointLinear             ( {%8} {%8} %f -- {%8} ) \ Get (evaluate) spline point: Linear : Vector2 startPos, Vector2 endPos, float t
FUNCTION: GetSplinePointBasis              ( {%8} {%8} {%8} {%8} %f -- {%8} ) \ Get (evaluate) spline point: B-Spline : Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t
FUNCTION: GetSplinePointCatmullRom         ( {%8} {%8} {%8} {%8} %f -- {%8} ) \ Get (evaluate) spline point: Catmull-Rom : Vector2 p1, Vector2 p2, Vector2 p3, Vector2 p4, float t
FUNCTION: GetSplinePointBezierQuad         ( {%8} {%8} {%8} %f -- {%8} ) \ Get (evaluate) spline point: Quadratic Bezier : Vector2 p1, Vector2 c2, Vector2 p3, float t
FUNCTION: GetSplinePointBezierCubic        ( {%8} {%8} {%8} {%8} %f -- {%8} ) \ Get (evaluate) spline point: Cubic Bezier : Vector2 p1, Vector2 c2, Vector2 c3, Vector2 p4, float t

\ Basic shapes collision detection Module
FUNCTION: CheckCollisionRecs               ( {%16} {%16} -- i )     \ Check collision between two rectangles : Rectangle rec1, Rectangle rec2
FUNCTION: CheckCollisionCircles            ( {%8} %f {%8} %f -- i ) \ Check collision between two circles : Vector2 center1, float radius1, Vector2 center2, float radius2
FUNCTION: CheckCollisionCircleRec          ( {%8} %f {%16} -- i )   \ Check collision between circle and rectangle : Vector2 center, float radius, Rectangle rec
FUNCTION: CheckCollisionCircleLine         ( {%8} %f {%8} {%8} -- i ) \ Check if circle collides with a line created betweeen two points [p1] and [p2] : Vector2 center, float radius, Vector2 p1, Vector2 p2
FUNCTION: CheckCollisionPointRec           ( {%8} {%16} -- i )      \ Check if point is inside rectangle : Vector2 point, Rectangle rec
FUNCTION: CheckCollisionPointCircle        ( {%8} {%8} %f -- i )    \ Check if point is inside circle : Vector2 point, Vector2 center, float radius
FUNCTION: CheckCollisionPointTriangle      ( {%8} {%8} {%8} {%8} -- i ) \ Check if point is inside a triangle : Vector2 point, Vector2 p1, Vector2 p2, Vector2 p3
FUNCTION: CheckCollisionPointLine          ( {%8} {%8} {%8} i -- i ) \ Check if point belongs to line created between two points [p1] and [p2] with defined margin in pixels [threshold] : Vector2 point, Vector2 p1, Vector2 p2, int threshold
FUNCTION: CheckCollisionPointPoly          ( {%8} a i -- i )        \ Check if point is within a polygon described by array of vertices : Vector2 point, const Vector2 *points, int pointCount
FUNCTION: CheckCollisionLines              ( {%8} {%8} {%8} {%8} a -- i ) \ Check the collision between two lines defined by two points each, returns collision point by reference : Vector2 startPos1, Vector2 endPos1, Vector2 startPos2, Vector2 endPos2, Vector2 *collisionPoint
FUNCTION: GetCollisionRec                  ( {%16} {%16} -- {%16} ) \ Get collision rectangle for two rectangles collision : Rectangle rec1, Rectangle rec2

\ Image loading Module

\ NOTE: These Module do not require GPU access
FUNCTION: LoadImage                        ( a -- {24} )            \ Load image from file into CPU memory (RAM) : const char *fileName
FUNCTION: LoadImageRaw                     ( a i i i i -- {24} )    \ Load image from RAW file data : const char *fileName, int width, int height, int format, int headerSize
FUNCTION: LoadImageAnim                    ( a a -- {24} )          \ Load image sequence from file (frames appended to image.data) : const char *fileName, int *frames
FUNCTION: LoadImageAnimFromMemory          ( a a i a -- {24} )      \ Load image sequence from memory buffer : const char *fileType, const unsigned char *fileData, int dataSize, int *frames
FUNCTION: LoadImageFromMemory              ( a a i -- {24} )        \ Load image from memory buffer, fileType refers to extension: i.e. '.png' : const char *fileType, const unsigned char *fileData, int dataSize
FUNCTION: LoadImageFromTexture             ( {20} -- {24} )         \ Load image from GPU texture data : Texture2D texture
FUNCTION: LoadImageFromScreen              ( -- {24} )              \ Load image from screen buffer and (screenshot) : void
FUNCTION: IsImageValid                     ( {24} -- i )            \ Check if an image is valid (data and parameters) : Image image
FUNCTION: UnloadImage                      ( {24} -- )              \ Unload image from CPU memory (RAM) : Image image
FUNCTION: ExportImage                      ( {24} a -- i )          \ Export image data to file, returns true on success : Image image, const char *fileName
FUNCTION: ExportImageToMemory              ( {24} a a -- a )        \ Export image to memory buffer : Image image, const char *fileType, int *fileSize
FUNCTION: ExportImageAsCode                ( {24} a -- i )          \ Export image as code file defining an array of bytes, returns true on success : Image image, const char *fileName

\ Image generation Module
FUNCTION: GenImageColor                    ( i i u -- {24} )        \ Generate image: plain color : int width, int height, Color color
FUNCTION: GenImageGradientLinear           ( i i i u u -- {24} )    \ Generate image: linear gradient, direction in degrees [0..360], 0=Vertical gradient : int width, int height, int direction, Color start, Color end
FUNCTION: GenImageGradientRadial           ( i i %f u u -- {24} )   \ Generate image: radial gradient : int width, int height, float density, Color inner, Color outer
FUNCTION: GenImageGradientSquare           ( i i %f u u -- {24} )   \ Generate image: square gradient : int width, int height, float density, Color inner, Color outer
FUNCTION: GenImageChecked                  ( i i i i u u -- {24} )  \ Generate image: checked : int width, int height, int checksX, int checksY, Color col1, Color col2
FUNCTION: GenImageWhiteNoise               ( i i %f -- {24} )       \ Generate image: white noise : int width, int height, float factor
FUNCTION: GenImagePerlinNoise              ( i i i i %f -- {24} )   \ Generate image: perlin noise : int width, int height, int offsetX, int offsetY, float scale
FUNCTION: GenImageCellular                 ( i i i -- {24} )        \ Generate image: cellular algorithm, bigger tileSize means bigger cells : int width, int height, int tileSize
FUNCTION: GenImageText                     ( i i a -- {24} )        \ Generate image: grayscale image from text data : int width, int height, const char *text

\ Image manipulation Module
FUNCTION: ImageCopy                        ( {24} -- {24} )         \ Create an image duplicate (useful for transformations) : Image image
FUNCTION: ImageFromImage                   ( {24} {%16} -- {24} )   \ Create an image from another image piece : Image image, Rectangle rec
FUNCTION: ImageFromChannel                 ( {24} i -- {24} )       \ Create an image from a selected channel of another image (GRAYSCALE) : Image image, int selectedChannel
FUNCTION: ImageText                        ( a i u -- {24} )        \ Create an image from text (default font) : const char *text, int fontSize, Color color
FUNCTION: ImageTextEx                      ( {48} a %f %f u -- {24} ) \ Create an image from text (custom sprite font) : Font font, const char *text, float fontSize, float spacing, Color tint
FUNCTION: ImageFormat                      ( a i -- )               \ Convert image data to desired format : Image *image, int newFormat
FUNCTION: ImageToPOT                       ( a u -- )               \ Convert image to POT (power-of-two) : Image *image, Color fill
FUNCTION: ImageCrop                        ( a {%16} -- )           \ Crop an image to a defined rectangle : Image *image, Rectangle crop
FUNCTION: ImageAlphaCrop                   ( a %f -- )              \ Crop image depending on alpha value : Image *image, float threshold
FUNCTION: ImageAlphaClear                  ( a u %f -- )            \ Clear alpha channel to desired color : Image *image, Color color, float threshold
FUNCTION: ImageAlphaMask                   ( a {24} -- )            \ Apply alpha mask to image : Image *image, Image alphaMask
FUNCTION: ImageAlphaPremultiply            ( a -- )                 \ Premultiply alpha channel : Image *image
FUNCTION: ImageBlurGaussian                ( a i -- )               \ Apply Gaussian blur using a box blur approximation : Image *image, int blurSize
FUNCTION: ImageKernelConvolution           ( a a i -- )             \ Apply custom square convolution kernel to image : Image *image, const float *kernel, int kernelSize
FUNCTION: ImageResize                      ( a i i -- )             \ Resize image (Bicubic scaling algorithm) : Image *image, int newWidth, int newHeight
FUNCTION: ImageResizeNN                    ( a i i -- )             \ Resize image (Nearest-Neighbor scaling algorithm) : Image *image, int newWidth,int newHeight
FUNCTION: ImageResizeCanvas                ( a i i i i u -- )       \ Resize canvas and fill with color : Image *image, int newWidth, int newHeight, int offsetX, int offsetY, Color fill
FUNCTION: ImageMipmaps                     ( a -- )                 \ Compute all mipmap levels for a provided image : Image *image
FUNCTION: ImageDither                      ( a i i i i -- )         \ Dither image data to 16bpp or lower (Floyd-Steinberg dithering) : Image *image, int rBpp, int gBpp, int bBpp, int aBpp
FUNCTION: ImageFlipVertical                ( a -- )                 \ Flip image vertically : Image *image
FUNCTION: ImageFlipHorizontal              ( a -- )                 \ Flip image horizontally : Image *image
FUNCTION: ImageRotate                      ( a i -- )               \ Rotate image by input angle in degrees (-359 to 359) : Image *image, int degrees
FUNCTION: ImageRotateCW                    ( a -- )                 \ Rotate image clockwise 90deg : Image *image
FUNCTION: ImageRotateCCW                   ( a -- )                 \ Rotate image counter-clockwise 90deg : Image *image
FUNCTION: ImageColorTint                   ( a u -- )               \ Modify image color: tint : Image *image, Color color
FUNCTION: ImageColorInvert                 ( a -- )                 \ Modify image color: invert : Image *image
FUNCTION: ImageColorGrayscale              ( a -- )                 \ Modify image color: grayscale : Image *image
FUNCTION: ImageColorContrast               ( a %f -- )              \ Modify image color: contrast (-100 to 100) : Image *image, float contrast
FUNCTION: ImageColorBrightness             ( a i -- )               \ Modify image color: brightness (-255 to 255) : Image *image, int brightness
FUNCTION: ImageColorReplace                ( a u u -- )             \ Modify image color: replace color : Image *image, Color color, Color replace
FUNCTION: LoadImageColors                  ( {24} -- a )            \ Load color data from image as a Color array (RGBA - 32bit) : Image image
FUNCTION: LoadImagePalette                 ( {24} i a -- a )        \ Load colors palette from image as a Color array (RGBA - 32bit) : Image image, int maxPaletteSize, int *colorCount
FUNCTION: UnloadImageColors                ( a -- )                 \ Unload color data loaded with LoadImageColors() : Color *colors
FUNCTION: UnloadImagePalette               ( a -- )                 \ Unload colors palette loaded with LoadImagePalette() : Color *colors
FUNCTION: GetImageAlphaBorder              ( {24} %f -- {%16} )     \ Get image alpha border rectangle : Image image, float threshold
FUNCTION: GetImageColor                    ( {24} i i -- u )        \ Get image pixel color at (x, y) position : Image image, int x, int y

\ Image drawing Module

\ NOTE: Image software-rendering Module (CPU)
FUNCTION: ImageClearBackground             ( a u -- )               \ Clear image background with given color : Image *dst, Color color
FUNCTION: ImageDrawPixel                   ( a i i u -- )           \ Draw pixel within an image : Image *dst, int posX, int posY, Color color
FUNCTION: ImageDrawPixelV                  ( a {%8} u -- )          \ Draw pixel within an image (Vector version) : Image *dst, Vector2 position, Color color
FUNCTION: ImageDrawLine                    ( a i i i i u -- )       \ Draw line within an image : Image *dst, int startPosX, int startPosY, int endPosX, int endPosY, Color color
FUNCTION: ImageDrawLineV                   ( a {%8} {%8} u -- )     \ Draw line within an image (Vector version) : Image *dst, Vector2 start, Vector2 end, Color color
FUNCTION: ImageDrawLineEx                  ( a {%8} {%8} i u -- )   \ Draw a line defining thickness within an image : Image *dst, Vector2 start, Vector2 end, int thick, Color color
FUNCTION: ImageDrawCircle                  ( a i i i u -- )         \ Draw a filled circle within an image : Image *dst, int centerX, int centerY, int radius, Color color
FUNCTION: ImageDrawCircleV                 ( a {%8} i u -- )        \ Draw a filled circle within an image (Vector version) : Image *dst, Vector2 center, int radius, Color color
FUNCTION: ImageDrawCircleLines             ( a i i i u -- )         \ Draw circle outline within an image : Image *dst, int centerX, int centerY, int radius, Color color
FUNCTION: ImageDrawCircleLinesV            ( a {%8} i u -- )        \ Draw circle outline within an image (Vector version) : Image *dst, Vector2 center, int radius, Color color
FUNCTION: ImageDrawRectangle               ( a i i i i u -- )       \ Draw rectangle within an image : Image *dst, int posX, int posY, int width, int height, Color color
FUNCTION: ImageDrawRectangleV              ( a {%8} {%8} u -- )     \ Draw rectangle within an image (Vector version) : Image *dst, Vector2 position, Vector2 size, Color color
FUNCTION: ImageDrawRectangleRec            ( a {%16} u -- )         \ Draw rectangle within an image : Image *dst, Rectangle rec, Color color
FUNCTION: ImageDrawRectangleLines          ( a {%16} i u -- )       \ Draw rectangle lines within an image : Image *dst, Rectangle rec, int thick, Color color
FUNCTION: ImageDrawTriangle                ( a {%8} {%8} {%8} u -- ) \ Draw triangle within an image : Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color
FUNCTION: ImageDrawTriangleEx              ( a {%8} {%8} {%8} u u u -- ) \ Draw triangle with interpolated colors within an image : Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color c1, Color c2, Color c3
FUNCTION: ImageDrawTriangleLines           ( a {%8} {%8} {%8} u -- ) \ Draw triangle outline within an image : Image *dst, Vector2 v1, Vector2 v2, Vector2 v3, Color color
FUNCTION: ImageDrawTriangleFan             ( a a i u -- )           \ Draw a triangle fan defined by points within an image (first vertex is the center) : Image *dst, Vector2 *points, int pointCount, Color color
FUNCTION: ImageDrawTriangleStrip           ( a a i u -- )           \ Draw a triangle strip defined by points within an image : Image *dst, Vector2 *points, int pointCount, Color color
FUNCTION: ImageDraw                        ( a {24} {%16} {%16} u -- ) \ Draw a source image within a destination image (tint applied to source) : Image *dst, Image src, Rectangle srcRec, Rectangle dstRec, Color tint
FUNCTION: ImageDrawText                    ( a a i i i u -- )       \ Draw text (using default font) within an image (destination) : Image *dst, const char *text, int posX, int posY, int fontSize, Color color
FUNCTION: ImageDrawTextEx                  ( a {48} a {%8} %f %f u -- ) \ Draw text (custom sprite font) within an image (destination) : Image *dst, Font font, const char *text, Vector2 position, float fontSize, float spacing, Color tint

\ Texture loading Module

\ NOTE: These Module require GPU access
FUNCTION: LoadTexture                      ( a -- {20} )            \ Load texture from file into GPU memory (VRAM) : const char *fileName
FUNCTION: LoadTextureFromImage             ( {24} -- {20} )         \ Load texture from image data : Image image
FUNCTION: LoadTextureCubemap               ( {24} i -- {20} )       \ Load cubemap from image, multiple image cubemap layouts supported : Image image, int layout
FUNCTION: LoadRenderTexture                ( i i -- {44} )          \ Load texture for rendering (framebuffer) : int width, int height
FUNCTION: IsTextureValid                   ( {20} -- i )            \ Check if a texture is valid (loaded in GPU) : Texture2D texture
FUNCTION: UnloadTexture                    ( {20} -- )              \ Unload texture from GPU memory (VRAM) : Texture2D texture
FUNCTION: IsRenderTextureValid             ( {44} -- i )            \ Check if a render texture is valid (loaded in GPU) : RenderTexture2D target
FUNCTION: UnloadRenderTexture              ( {44} -- )              \ Unload render texture from GPU memory (VRAM) : RenderTexture2D target
FUNCTION: UpdateTexture                    ( {20} a -- )            \ Update GPU texture with new data : Texture2D texture, const void *pixels
FUNCTION: UpdateTextureRec                 ( {20} {%16} a -- )      \ Update GPU texture rectangle with new data : Texture2D texture, Rectangle rec, const void *pixels

\ Texture configuration Module
FUNCTION: GenTextureMipmaps                ( a -- )                 \ Generate GPU mipmaps for a texture : Texture2D *texture
FUNCTION: SetTextureFilter                 ( {20} i -- )            \ Set texture scaling filter mode : Texture2D texture, int filter
FUNCTION: SetTextureWrap                   ( {20} i -- )            \ Set texture wrapping mode : Texture2D texture, int wrap

\ Texture drawing Module
FUNCTION: DrawTexture                      ( {20} i i u -- )        \ Draw a Texture2D : Texture2D texture, int posX, int posY, Color tint
FUNCTION: DrawTextureV                     ( {20} {%8} u -- )       \ Draw a Texture2D with position defined as Vector2 : Texture2D texture, Vector2 position, Color tint
FUNCTION: DrawTextureEx                    ( {20} {%8} %f %f u -- ) \ Draw a Texture2D with extended parameters : Texture2D texture, Vector2 position, float rotation, float scale, Color tint
FUNCTION: DrawTextureRec                   ( {20} {%16} {%8} u -- ) \ Draw a part of a texture defined by a rectangle : Texture2D texture, Rectangle source, Vector2 position, Color tint
FUNCTION: DrawTexturePro                   ( {20} {%16} {%16} {%8} %f u -- ) \ Draw a part of a texture defined by a rectangle with 'pro' parameters : Texture2D texture, Rectangle source, Rectangle dest, Vector2 origin, float rotation, Color tint
FUNCTION: DrawTextureNPatch                ( {20} {36} {%16} {%8} %f u -- ) \ Draws a texture (or part of it) that stretches or shrinks nicely : Texture2D texture, NPatchInfo nPatchInfo, Rectangle dest, Vector2 origin, float rotation, Color tint

\ Color/pixel related Module
FUNCTION: ColorIsEqual                     ( u u -- i )             \ Check if two colors are equal : Color col1, Color col2
FUNCTION: Fade                             ( u %f -- u )            \ Get color with alpha applied, alpha goes from 0.0f to 1.0f : Color color, float alpha
FUNCTION: ColorToInt                       ( u -- i )               \ Get hexadecimal value for a Color (0xRRGGBBAA) : Color color
FUNCTION: ColorNormalize                   ( u -- {%16} )           \ Get Color normalized as float [0..1] : Color color
FUNCTION: ColorFromNormalized              ( {%16} -- u )           \ Get Color from normalized values [0..1] : Vector4 normalized
FUNCTION: ColorToHSV                       ( u -- {%12} )           \ Get HSV values for a Color, hue [0..360], saturation/value [0..1] : Color color
FUNCTION: ColorFromHSV                     ( %f %f %f -- u )        \ Get a Color from HSV values, hue [0..360], saturation/value [0..1] : float hue, float saturation, float value
FUNCTION: ColorTint                        ( u u -- u )             \ Get color multiplied with another color : Color color, Color tint
FUNCTION: ColorBrightness                  ( u %f -- u )            \ Get color with brightness correction, brightness factor goes from -1.0f to 1.0f : Color color, float factor
FUNCTION: ColorContrast                    ( u %f -- u )            \ Get color with contrast correction, contrast values between -1.0f and 1.0f : Color color, float contrast
FUNCTION: ColorAlpha                       ( u %f -- u )            \ Get color with alpha applied, alpha goes from 0.0f to 1.0f : Color color, float alpha
FUNCTION: ColorAlphaBlend                  ( u u u -- u )           \ Get src alpha-blended into dst color with tint : Color dst, Color src, Color tint
FUNCTION: ColorLerp                        ( u u %f -- u )          \ Get color lerp interpolation between two colors, factor [0.0f..1.0f] : Color color1, Color color2, float factor
FUNCTION: GetColor                         ( u -- u )               \ Get Color structure from hexadecimal value : unsigned int hexValue
FUNCTION: GetPixelColor                    ( a i -- u )             \ Get Color from a source pixel pointer of certain format : void *srcPtr, int format
FUNCTION: SetPixelColor                    ( a u i -- )             \ Set color formatted into destination pixel pointer : void *dstPtr, Color color, int format
FUNCTION: GetPixelDataSize                 ( i i i -- i )           \ Get pixel data size in bytes for certain format : int width, int height, int format

\ Font loading/unloading Module
FUNCTION: GetFontDefault                   ( -- {48} )              \ Get the default Font : void
FUNCTION: LoadFont                         ( a -- {48} )            \ Load font from file into GPU memory (VRAM) : const char *fileName
FUNCTION: LoadFontEx                       ( a i a i -- {48} )      \ Load font from file with extended parameters, use NULL for codepoints and 0 for codepointCount to load the default character set, font size is provided in pixels height : const char *fileName, int fontSize, int *codepoints, int codepointCount
FUNCTION: LoadFontFromImage                ( {24} u i -- {48} )     \ Load font from Image (XNA style) : Image image, Color key, int firstChar
FUNCTION: LoadFontFromMemory               ( a a i i a i -- {48} )  \ Load font from memory buffer, fileType refers to extension: i.e. '.ttf' : const char *fileType, const unsigned char *fileData, int dataSize, int fontSize, int *codepoints, int codepointCount
FUNCTION: IsFontValid                      ( {48} -- i )            \ Check if a font is valid (font data loaded, WARNING: GPU texture not checked) : Font font
FUNCTION: LoadFontData                     ( a i i a i i -- a )     \ Load font data for further use : const unsigned char *fileData, int dataSize, int fontSize, int *codepoints, int codepointCount, int type
FUNCTION: GenImageFontAtlas                ( a a i i i i -- {24} )  \ Generate image font atlas using chars info : const GlyphInfo *glyphs, Rectangle **glyphRecs, int glyphCount, int fontSize, int padding, int packMethod
FUNCTION: UnloadFontData                   ( a i -- )               \ Unload font chars info data (RAM) : GlyphInfo *glyphs, int glyphCount
FUNCTION: UnloadFont                       ( {48} -- )              \ Unload font from GPU memory (VRAM) : Font font
FUNCTION: ExportFontAsCode                 ( {48} a -- i )          \ Export font as code file, returns true on success : Font font, const char *fileName

\ Text drawing Module
FUNCTION: DrawFPS                          ( i i -- )               \ Draw current FPS : int posX, int posY
FUNCTION: DrawText                         ( a i i i u -- )         \ Draw text (using default font) : const char *text, int posX, int posY, int fontSize, Color color
FUNCTION: DrawTextEx                       ( {48} a {%8} %f %f u -- ) \ Draw text using font and additional parameters : Font font, const char *text, Vector2 position, float fontSize, float spacing, Color tint
FUNCTION: DrawTextPro                      ( {48} a {%8} {%8} %f %f %f u -- ) \ Draw text using Font and pro parameters (rotation) : Font font, const char *text, Vector2 position, Vector2 origin, float rotation, float fontSize, float spacing, Color tint
FUNCTION: DrawTextCodepoint                ( {48} i {%8} %f u -- )  \ Draw one character (codepoint) : Font font, int codepoint, Vector2 position, float fontSize, Color tint
FUNCTION: DrawTextCodepoints               ( {48} a i {%8} %f %f u -- ) \ Draw multiple character (codepoint) : Font font, const int *codepoints, int codepointCount, Vector2 position, float fontSize, float spacing, Color tint

\ Text font info Module
FUNCTION: SetTextLineSpacing               ( i -- )                 \ Set vertical line spacing when drawing with line-breaks : int spacing
FUNCTION: MeasureText                      ( a i -- i )             \ Measure string width for default font : const char *text, int fontSize
FUNCTION: MeasureTextEx                    ( {48} a %f %f -- {%8} ) \ Measure string size for Font : Font font, const char *text, float fontSize, float spacing
FUNCTION: GetGlyphIndex                    ( {48} i -- i )          \ Get glyph index position in font for a codepoint (unicode character), fallback to '?' if not found : Font font, int codepoint
FUNCTION: GetGlyphInfo                     ( {48} i -- {40} )       \ Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found : Font font, int codepoint
FUNCTION: GetGlyphAtlasRec                 ( {48} i -- {%16} )      \ Get glyph rectangle in font atlas for a codepoint (unicode character), fallback to '?' if not found : Font font, int codepoint

\ Text codepoints management Module (unicode characters)
FUNCTION: LoadUTF8                         ( a i -- a )             \ Load UTF-8 text encoded from codepoints array : const int *codepoints, int length
FUNCTION: UnloadUTF8                       ( a -- )                 \ Unload UTF-8 text encoded from codepoints array : char *text
FUNCTION: LoadCodepoints                   ( a a -- a )             \ Load all codepoints from a UTF-8 text string, codepoints count returned by parameter : const char *text, int *count
FUNCTION: UnloadCodepoints                 ( a -- )                 \ Unload codepoints data from memory : int *codepoints
FUNCTION: GetCodepointCount                ( a -- i )               \ Get total number of codepoints in a UTF-8 encoded string : const char *text
FUNCTION: GetCodepoint                     ( a a -- i )             \ Get next codepoint in a UTF-8 encoded string, 0x3f('?') is returned on failure : const char *text, int *codepointSize
FUNCTION: GetCodepointNext                 ( a a -- i )             \ Get next codepoint in a UTF-8 encoded string, 0x3f('?') is returned on failure : const char *text, int *codepointSize
FUNCTION: GetCodepointPrevious             ( a a -- i )             \ Get previous codepoint in a UTF-8 encoded string, 0x3f('?') is returned on failure : const char *text, int *codepointSize
FUNCTION: CodepointToUTF8                  ( i a -- a )             \ Encode one codepoint into UTF-8 byte array (array length returned as parameter) : int codepoint, int *utf8Size

\ Text strings management Module (no UTF-8 strings, only byte chars)
FUNCTION: TextCopy                         ( a a -- i )             \ Copy one string to another, returns bytes copied : char *dst, const char *src
FUNCTION: TextIsEqual                      ( a a -- i )             \ Check if two text string are equal : const char *text1, const char *text2
FUNCTION: TextLength                       ( a -- u )               \ Get text length, checks for '\0' ending : const char *text
FUNCTION: TextFormat                       ( a -- a )               \ Text formatting with variables (sprintf() style) : const char *text, ...
FUNCTION: TextSubtext                      ( a i i -- a )           \ Get a piece of a text string : const char *text, int position, int length
FUNCTION: TextReplace                      ( a a a -- a )           \ Replace text string (WARNING: memory must be freed!) : const char *text, const char *replace, const char *by
FUNCTION: TextInsert                       ( a a i -- a )           \ Insert text in a position (WARNING: memory must be freed!) : const char *text, const char *insert, int position
FUNCTION: TextJoin                         ( a i a -- a )           \ Join text strings with delimiter : const char **textList, int count, const char *delimiter
FUNCTION: TextSplit                        ( a a a -- *a )          \ Split text into multiple strings : const char *text, char delimiter, int *count
FUNCTION: TextAppend                       ( a a a -- )             \ Append text at specific position and move cursor! : char *text, const char *append, int *position
FUNCTION: TextFindIndex                    ( a a -- i )             \ Find first text occurrence within a string : const char *text, const char *find
FUNCTION: TextToUpper                      ( a -- a )               \ Get upper case version of provided string : const char *text
FUNCTION: TextToLower                      ( a -- a )               \ Get lower case version of provided string : const char *text
FUNCTION: TextToPascal                     ( a -- a )               \ Get Pascal case notation version of provided string : const char *text
FUNCTION: TextToSnake                      ( a -- a )               \ Get Snake case notation version of provided string : const char *text
FUNCTION: TextToCamel                      ( a -- a )               \ Get Camel case notation version of provided string : const char *text
FUNCTION: TextToInteger                    ( a -- i )               \ Get integer value from text (negative values not supported) : const char *text
FUNCTION: TextToFloat                      ( a -- %f )              \ Get float value from text (negative values not supported) : const char *text

\ Basic geometric 3D shapes drawing Module
FUNCTION: DrawLine3D                       ( {%12} {%12} u -- )     \ Draw a line in 3D world space : Vector3 startPos, Vector3 endPos, Color color
FUNCTION: DrawPoint3D                      ( {%12} u -- )           \ Draw a point in 3D space, actually a small line : Vector3 position, Color color
FUNCTION: DrawCircle3D                     ( {%12} %f {%12} %f u -- ) \ Draw a circle in 3D world space : Vector3 center, float radius, Vector3 rotationAxis, float rotationAngle, Color color
FUNCTION: DrawTriangle3D                   ( {%12} {%12} {%12} u -- ) \ Draw a color-filled triangle (vertex in counter-clockwise order!) : Vector3 v1, Vector3 v2, Vector3 v3, Color color
FUNCTION: DrawTriangleStrip3D              ( a i u -- )             \ Draw a triangle strip defined by points : const Vector3 *points, int pointCount, Color color
FUNCTION: DrawCube                         ( {%12} %f %f %f u -- )  \ Draw cube : Vector3 position, float width, float height, float length, Color color
FUNCTION: DrawCubeV                        ( {%12} {%12} u -- )     \ Draw cube (Vector version) : Vector3 position, Vector3 size, Color color
FUNCTION: DrawCubeWires                    ( {%12} %f %f %f u -- )  \ Draw cube wires : Vector3 position, float width, float height, float length, Color color
FUNCTION: DrawCubeWiresV                   ( {%12} {%12} u -- )     \ Draw cube wires (Vector version) : Vector3 position, Vector3 size, Color color
FUNCTION: DrawSphere                       ( {%12} %f u -- )        \ Draw sphere : Vector3 centerPos, float radius, Color color
FUNCTION: DrawSphereEx                     ( {%12} %f i i u -- )    \ Draw sphere with extended parameters : Vector3 centerPos, float radius, int rings, int slices, Color color
FUNCTION: DrawSphereWires                  ( {%12} %f i i u -- )    \ Draw sphere wires : Vector3 centerPos, float radius, int rings, int slices, Color color
FUNCTION: DrawCylinder                     ( {%12} %f %f %f i u -- ) \ Draw a cylinder/cone : Vector3 position, float radiusTop, float radiusBottom, float height, int slices, Color color
FUNCTION: DrawCylinderEx                   ( {%12} {%12} %f %f i u -- ) \ Draw a cylinder with base at startPos and top at endPos : Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color
FUNCTION: DrawCylinderWires                ( {%12} %f %f %f i u -- ) \ Draw a cylinder/cone wires : Vector3 position, float radiusTop, float radiusBottom, float height, int slices, Color color
FUNCTION: DrawCylinderWiresEx              ( {%12} {%12} %f %f i u -- ) \ Draw a cylinder wires with base at startPos and top at endPos : Vector3 startPos, Vector3 endPos, float startRadius, float endRadius, int sides, Color color
FUNCTION: DrawCapsule                      ( {%12} {%12} %f i i u -- ) \ Draw a capsule with the center of its sphere caps at startPos and endPos : Vector3 startPos, Vector3 endPos, float radius, int slices, int rings, Color color
FUNCTION: DrawCapsuleWires                 ( {%12} {%12} %f i i u -- ) \ Draw capsule wireframe with the center of its sphere caps at startPos and endPos : Vector3 startPos, Vector3 endPos, float radius, int slices, int rings, Color color
FUNCTION: DrawPlane                        ( {%12} {%8} u -- )      \ Draw a plane XZ : Vector3 centerPos, Vector2 size, Color color
FUNCTION: DrawRay                          ( {24} u -- )            \ Draw a ray line : Ray ray, Color color
FUNCTION: DrawGrid                         ( i %f -- )              \ Draw a grid (centered at (0, 0, 0)) : int slices, float spacing

\ Model management Module
FUNCTION: LoadModel                        ( a -- {120} )           \ Load model from files (meshes and materials) : const char *fileName
FUNCTION: LoadModelFromMesh                ( {120} -- {120} )       \ Load model from generated mesh (default material) : Mesh mesh
FUNCTION: IsModelValid                     ( {120} -- i )           \ Check if a model is valid (loaded in GPU, VAO/VBOs) : Model model
FUNCTION: UnloadModel                      ( {120} -- )             \ Unload model (including meshes) from memory (RAM and/or VRAM) : Model model
FUNCTION: GetModelBoundingBox              ( {120} -- {24} )        \ Compute model bounding box limits (considers all meshes) : Model model

\ Model drawing Module
FUNCTION: DrawModel                        ( {120} {%12} %f u -- )  \ Draw a model (with texture if set) : Model model, Vector3 position, float scale, Color tint
FUNCTION: DrawModelEx                      ( {120} {%12} {%12} %f {%12} u -- ) \ Draw a model with extended parameters : Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint
FUNCTION: DrawModelWires                   ( {120} {%12} %f u -- )  \ Draw a model wires (with texture if set) : Model model, Vector3 position, float scale, Color tint
FUNCTION: DrawModelWiresEx                 ( {120} {%12} {%12} %f {%12} u -- ) \ Draw a model wires (with texture if set) with extended parameters : Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint
FUNCTION: DrawModelPoints                  ( {120} {%12} %f u -- )  \ Draw a model as points : Model model, Vector3 position, float scale, Color tint
FUNCTION: DrawModelPointsEx                ( {120} {%12} {%12} %f {%12} u -- ) \ Draw a model as points with extended parameters : Model model, Vector3 position, Vector3 rotationAxis, float rotationAngle, Vector3 scale, Color tint
FUNCTION: DrawBoundingBox                  ( {24} u -- )            \ Draw bounding box (wires) : BoundingBox box, Color color
FUNCTION: DrawBillboard                    ( {44} {20} {%12} %f u -- ) \ Draw a billboard texture : Camera camera, Texture2D texture, Vector3 position, float scale, Color tint
FUNCTION: DrawBillboardRec                 ( {44} {20} {%16} {%12} {%8} u -- ) \ Draw a billboard texture defined by source : Camera camera, Texture2D texture, Rectangle source, Vector3 position, Vector2 size, Color tint
FUNCTION: DrawBillboardPro                 ( {44} {20} {%16} {%12} {%12} {%8} {%8} %f u -- ) \ Draw a billboard texture defined by source and rotation : Camera camera, Texture2D texture, Rectangle source, Vector3 position, Vector3 up, Vector2 size, Vector2 origin, float rotation, Color tint

\ Mesh management Module
FUNCTION: UploadMesh                       ( a i -- )               \ Upload mesh vertex data in GPU and provide VAO/VBO ids : Mesh *mesh, bool dynamic
FUNCTION: UpdateMeshBuffer                 ( {120} i a i i -- )     \ Update mesh vertex data in GPU for a specific buffer index : Mesh mesh, int index, const void *data, int dataSize, int offset
FUNCTION: UnloadMesh                       ( {120} -- )             \ Unload mesh data from CPU and GPU : Mesh mesh
FUNCTION: DrawMesh                         ( {120} {40} {64} -- )   \ Draw a 3d mesh with material and transform : Mesh mesh, Material material, Matrix transform
FUNCTION: DrawMeshInstanced                ( {120} {40} a i -- )    \ Draw multiple mesh instances with material and different transforms : Mesh mesh, Material material, const Matrix *transforms, int instances
FUNCTION: GetMeshBoundingBox               ( {120} -- {24} )        \ Compute mesh bounding box limits : Mesh mesh
FUNCTION: GenMeshTangents                  ( a -- )                 \ Compute mesh tangents : Mesh *mesh
FUNCTION: ExportMesh                       ( {120} a -- i )         \ Export mesh data to file, returns true on success : Mesh mesh, const char *fileName
FUNCTION: ExportMeshAsCode                 ( {120} a -- i )         \ Export mesh as code file (.h) defining multiple arrays of vertex attributes : Mesh mesh, const char *fileName

\ Mesh generation Module
FUNCTION: GenMeshPoly                      ( i %f -- {120} )        \ Generate polygonal mesh : int sides, float radius
FUNCTION: GenMeshPlane                     ( %f %f i i -- {120} )   \ Generate plane mesh (with subdivisions) : float width, float length, int resX, int resZ
FUNCTION: GenMeshCube                      ( %f %f %f -- {120} )    \ Generate cuboid mesh : float width, float height, float length
FUNCTION: GenMeshSphere                    ( %f i i -- {120} )      \ Generate sphere mesh (standard sphere) : float radius, int rings, int slices
FUNCTION: GenMeshHemiSphere                ( %f i i -- {120} )      \ Generate half-sphere mesh (no bottom cap) : float radius, int rings, int slices
FUNCTION: GenMeshCylinder                  ( %f %f i -- {120} )     \ Generate cylinder mesh : float radius, float height, int slices
FUNCTION: GenMeshCone                      ( %f %f i -- {120} )     \ Generate cone/pyramid mesh : float radius, float height, int slices
FUNCTION: GenMeshTorus                     ( %f %f i i -- {120} )   \ Generate torus mesh : float radius, float size, int radSeg, int sides
FUNCTION: GenMeshKnot                      ( %f %f i i -- {120} )   \ Generate trefoil knot mesh : float radius, float size, int radSeg, int sides
FUNCTION: GenMeshHeightmap                 ( {24} {%12} -- {120} )  \ Generate heightmap mesh from image data : Image heightmap, Vector3 size
FUNCTION: GenMeshCubicmap                  ( {24} {%12} -- {120} )  \ Generate cubes-based map mesh from image data : Image cubicmap, Vector3 cubeSize

\ Material loading/unloading Module
FUNCTION: LoadMaterials                    ( a a -- a )             \ Load materials from model file : const char *fileName, int *materialCount
FUNCTION: LoadMaterialDefault              ( -- {40} )              \ Load default material (Supports: DIFFUSE, SPECULAR, NORMAL maps) : void
FUNCTION: IsMaterialValid                  ( {40} -- i )            \ Check if a material is valid (shader assigned, map textures loaded in GPU) : Material material
FUNCTION: UnloadMaterial                   ( {40} -- )              \ Unload material from GPU memory (VRAM) : Material material
FUNCTION: SetMaterialTexture               ( a i {20} -- )          \ Set texture for a material map type (MATERIAL_MAP_DIFFUSE, MATERIAL_MAP_SPECULAR...) : Material *material, int mapType, Texture2D texture
FUNCTION: SetModelMeshMaterial             ( a i i -- )             \ Set material for a mesh : Model *model, int meshId, int materialId

\ Model animations loading/unloading Module
FUNCTION: LoadModelAnimations              ( a a -- a )             \ Load model animations from file : const char *fileName, int *animCount
FUNCTION: UpdateModelAnimation             ( {120} {56} i -- )      \ Update model animation pose (CPU) : Model model, ModelAnimation anim, int frame
FUNCTION: UpdateModelAnimationBones        ( {120} {56} i -- )      \ Update model animation mesh bone matrices (GPU skinning) : Model model, ModelAnimation anim, int frame
FUNCTION: UnloadModelAnimation             ( {56} -- )              \ Unload animation data : ModelAnimation anim
FUNCTION: UnloadModelAnimations            ( a i -- )               \ Unload animation array data : ModelAnimation *animations, int animCount
FUNCTION: IsModelAnimationValid            ( {120} {56} -- i )      \ Check model animation skeleton match : Model model, ModelAnimation anim

\ Collision detection Module
FUNCTION: CheckCollisionSpheres            ( {%12} %f {%12} %f -- i ) \ Check collision between two spheres : Vector3 center1, float radius1, Vector3 center2, float radius2
FUNCTION: CheckCollisionBoxes              ( {24} {24} -- i )       \ Check collision between two bounding boxes : BoundingBox box1, BoundingBox box2
FUNCTION: CheckCollisionBoxSphere          ( {24} {%12} %f -- i )   \ Check collision between box and sphere : BoundingBox box, Vector3 center, float radius
FUNCTION: GetRayCollisionSphere            ( {24} {%12} %f -- {32} ) \ Get collision info between ray and sphere : Ray ray, Vector3 center, float radius
FUNCTION: GetRayCollisionBox               ( {24} {24} -- {32} )    \ Get collision info between ray and box : Ray ray, BoundingBox box
FUNCTION: GetRayCollisionMesh              ( {24} {120} {64} -- {32} ) \ Get collision info between ray and mesh : Ray ray, Mesh mesh, Matrix transform
FUNCTION: GetRayCollisionTriangle          ( {24} {%12} {%12} {%12} -- {32} ) \ Get collision info between ray and triangle : Ray ray, Vector3 p1, Vector3 p2, Vector3 p3
FUNCTION: GetRayCollisionQuad              ( {24} {%12} {%12} {%12} {%12} -- {32} ) \ Get collision info between ray and quad : Ray ray, Vector3 p1, Vector3 p2, Vector3 p3, Vector3 p4

\ Audio device management Module
FUNCTION: InitAudioDevice                  ( -- )                   \ Initialize audio device and context : void
FUNCTION: CloseAudioDevice                 ( -- )                   \ Close the audio device and context : void
FUNCTION: IsAudioDeviceReady               ( -- i )                 \ Check if audio device has been initialized successfully : void
FUNCTION: SetMasterVolume                  ( %f -- )                \ Set master volume (listener) : float volume
FUNCTION: GetMasterVolume                  ( -- %f )                \ Get master volume (listener) : void

\ Wave/Sound loading/unloading Module
FUNCTION: LoadWave                         ( a -- {24} )            \ Load wave data from file : const char *fileName
FUNCTION: LoadWaveFromMemory               ( a a i -- {24} )        \ Load wave from memory buffer, fileType refers to extension: i.e. '.wav' : const char *fileType, const unsigned char *fileData, int dataSize
FUNCTION: IsWaveValid                      ( {24} -- i )            \ Checks if wave data is valid (data loaded and parameters) : Wave wave
FUNCTION: LoadSound                        ( a -- {40} )            \ Load sound from file : const char *fileName
FUNCTION: LoadSoundFromWave                ( {24} -- {40} )         \ Load sound from wave data : Wave wave
FUNCTION: LoadSoundAlias                   ( {40} -- {40} )         \ Create a new sound that shares the same sample data as the source sound, does not own the sound data : Sound source
FUNCTION: IsSoundValid                     ( {40} -- i )            \ Checks if a sound is valid (data loaded and buffers initialized) : Sound sound
FUNCTION: UpdateSound                      ( {40} a i -- )          \ Update sound buffer with new data : Sound sound, const void *data, int sampleCount
FUNCTION: UnloadWave                       ( {24} -- )              \ Unload wave data : Wave wave
FUNCTION: UnloadSound                      ( {40} -- )              \ Unload sound : Sound sound
FUNCTION: UnloadSoundAlias                 ( {40} -- )              \ Unload a sound alias (does not deallocate sample data) : Sound alias
FUNCTION: ExportWave                       ( {24} a -- i )          \ Export wave data to file, returns true on success : Wave wave, const char *fileName
FUNCTION: ExportWaveAsCode                 ( {24} a -- i )          \ Export wave sample data to code (.h), returns true on success : Wave wave, const char *fileName

\ Wave/Sound management Module
FUNCTION: PlaySound                        ( {40} -- )              \ Play a sound : Sound sound
FUNCTION: StopSound                        ( {40} -- )              \ Stop playing a sound : Sound sound
FUNCTION: PauseSound                       ( {40} -- )              \ Pause a sound : Sound sound
FUNCTION: ResumeSound                      ( {40} -- )              \ Resume a paused sound : Sound sound
FUNCTION: IsSoundPlaying                   ( {40} -- i )            \ Check if a sound is currently playing : Sound sound
FUNCTION: SetSoundVolume                   ( {40} %f -- )           \ Set volume for a sound (1.0 is max level) : Sound sound, float volume
FUNCTION: SetSoundPitch                    ( {40} %f -- )           \ Set pitch for a sound (1.0 is base level) : Sound sound, float pitch
FUNCTION: SetSoundPan                      ( {40} %f -- )           \ Set pan for a sound (0.5 is center) : Sound sound, float pan
FUNCTION: WaveCopy                         ( {24} -- {24} )         \ Copy a wave to a new wave : Wave wave
FUNCTION: WaveCrop                         ( a i i -- )             \ Crop a wave to defined frames range : Wave *wave, int initFrame, int finalFrame
FUNCTION: WaveFormat                       ( a i i i -- )           \ Convert wave data to desired format : Wave *wave, int sampleRate, int sampleSize, int channels
FUNCTION: LoadWaveSamples                  ( {24} -- a )            \ Load samples data from wave as a 32bit float data array : Wave wave
FUNCTION: UnloadWaveSamples                ( a -- )                 \ Unload samples data loaded with LoadWaveSamples() : float *samples

\ Music management Module
FUNCTION: LoadMusicStream                  ( a -- {56} )            \ Load music stream from file : const char *fileName
FUNCTION: LoadMusicStreamFromMemory        ( a a i -- {56} )        \ Load music stream from data : const char *fileType, const unsigned char *data, int dataSize
FUNCTION: IsMusicValid                     ( {56} -- i )            \ Checks if a music stream is valid (context and buffers initialized) : Music music
FUNCTION: UnloadMusicStream                ( {56} -- )              \ Unload music stream : Music music
FUNCTION: PlayMusicStream                  ( {56} -- )              \ Start music playing : Music music
FUNCTION: IsMusicStreamPlaying             ( {56} -- i )            \ Check if music is playing : Music music
FUNCTION: UpdateMusicStream                ( {56} -- )              \ Updates buffers for music streaming : Music music
FUNCTION: StopMusicStream                  ( {56} -- )              \ Stop music playing : Music music
FUNCTION: PauseMusicStream                 ( {56} -- )              \ Pause music playing : Music music
FUNCTION: ResumeMusicStream                ( {56} -- )              \ Resume playing paused music : Music music
FUNCTION: SeekMusicStream                  ( {56} %f -- )           \ Seek music to a position (in seconds) : Music music, float position
FUNCTION: SetMusicVolume                   ( {56} %f -- )           \ Set volume for music (1.0 is max level) : Music music, float volume
FUNCTION: SetMusicPitch                    ( {56} %f -- )           \ Set pitch for a music (1.0 is base level) : Music music, float pitch
FUNCTION: SetMusicPan                      ( {56} %f -- )           \ Set pan for a music (0.5 is center) : Music music, float pan
FUNCTION: GetMusicTimeLength               ( {56} -- %f )           \ Get music time length (in seconds) : Music music
FUNCTION: GetMusicTimePlayed               ( {56} -- %f )           \ Get current music time played (in seconds) : Music music

\ AudioStream management Module
FUNCTION: LoadAudioStream                  ( u u u -- {32} )        \ Load audio stream (to stream raw audio pcm data) : unsigned int sampleRate, unsigned int sampleSize, unsigned int channels
FUNCTION: IsAudioStreamValid               ( {32} -- i )            \ Checks if an audio stream is valid (buffers initialized) : AudioStream stream
FUNCTION: UnloadAudioStream                ( {32} -- )              \ Unload audio stream and free memory : AudioStream stream
FUNCTION: UpdateAudioStream                ( {32} a i -- )          \ Update audio stream buffers with data : AudioStream stream, const void *data, int frameCount
FUNCTION: IsAudioStreamProcessed           ( {32} -- i )            \ Check if any audio stream buffers requires refill : AudioStream stream
FUNCTION: PlayAudioStream                  ( {32} -- )              \ Play audio stream : AudioStream stream
FUNCTION: PauseAudioStream                 ( {32} -- )              \ Pause audio stream : AudioStream stream
FUNCTION: ResumeAudioStream                ( {32} -- )              \ Resume audio stream : AudioStream stream
FUNCTION: IsAudioStreamPlaying             ( {32} -- i )            \ Check if audio stream is playing : AudioStream stream
FUNCTION: StopAudioStream                  ( {32} -- )              \ Stop audio stream : AudioStream stream
FUNCTION: SetAudioStreamVolume             ( {32} %f -- )           \ Set volume for audio stream (1.0 is max level) : AudioStream stream, float volume
FUNCTION: SetAudioStreamPitch              ( {32} %f -- )           \ Set pitch for audio stream (1.0 is base level) : AudioStream stream, float pitch
FUNCTION: SetAudioStreamPan                ( {32} %f -- )           \ Set pan for audio stream (0.5 is centered) : AudioStream stream, float pan
FUNCTION: SetAudioStreamBufferSizeDefault  ( i -- )                 \ Default size for new audio streams : int size
FUNCTION: SetAudioStreamCallback           ( {32} a -- )            \ Audio thread callback to request new data : AudioStream stream, AudioCallback callback
FUNCTION: AttachAudioStreamProcessor       ( {32} a -- )            \ Attach audio stream processor to stream, receives the samples as 'float' : AudioStream stream, AudioCallback processor
FUNCTION: DetachAudioStreamProcessor       ( {32} a -- )            \ Detach audio stream processor from stream : AudioStream stream, AudioCallback processor
FUNCTION: AttachAudioMixedProcessor        ( a -- )                 \ Attach audio stream processor to the entire audio pipeline, receives the samples as 'float' : AudioCallback processor
FUNCTION: DetachAudioMixedProcessor        ( a -- )                 \ Detach audio stream processor from the entire audio pipeline : AudioCallback processor

\ rlgl -- same shared library as raylib
\ Immediate mode
FUNCTION: rlBegin                          ( i -- )                 \ Initialize drawing mode (how to organize vertex)
FUNCTION: rlEnd                            ( -- )                   \ Finish vertex providing
FUNCTION: rlVertex2f                       ( %f %f -- )             \ Define one vertex (position) - 2 float
FUNCTION: rlVertex3f                       ( %f %f %f -- )          \ Define one vertex (position) - 3 float
FUNCTION: rlTexCoord2f                     ( %f %f -- )             \ Define one vertex (texture coord) - 2 float
FUNCTION: rlNormal3f                       ( %f %f %f -- )          \ Define one vertex (normal) - 3 float
FUNCTION: rlColor4ub                       ( i i i i -- )           \ Define one vertex (color) - 4 byte
FUNCTION: rlColor3f                        ( %f %f %f -- )          \ Define one vertex (color) - 3 float
FUNCTION: rlColor4f                        ( %f %f %f %f -- )       \ Define one vertex (color) - 4 float
FUNCTION: rlSetTexture                     ( u -- )                 \ Set texture for next batch rendering
FUNCTION: rlCheckRenderBatchLimit          ( i -- i )               \ Check buffer overflow for vertex count
FUNCTION: rlDrawRenderBatchActive          ( -- )                   \ Update and draw default internal render batch

\ rlgl matrix stack
FUNCTION: rlMatrixMode                     ( i -- )                 \ Choose the current matrix to be transformed
FUNCTION: rlPushMatrix                     ( -- )                   \ Push the current matrix to stack
FUNCTION: rlPopMatrix                      ( -- )                   \ Pop latest inserted matrix from stack
FUNCTION: rlLoadIdentity                   ( -- )                   \ Reset current matrix to identity matrix
FUNCTION: rlTranslatef                     ( %f %f %f -- )          \ Multiply current matrix by a translation matrix
FUNCTION: rlRotatef                        ( %f %f %f %f -- )       \ Multiply current matrix by a rotation matrix (angle, x, y, z)
FUNCTION: rlScalef                         ( %f %f %f -- )          \ Multiply current matrix by a scaling matrix

\ rlgl blend mode
FUNCTION: rlSetBlendMode                   ( i -- )                 \ Set blending mode
FUNCTION: rlSetBlendFactors                ( i i i -- )             \ Set blending mode factor and equation

\ rlgl shader/texture state
FUNCTION: rlGetShaderIdDefault             ( -- u )                 \ Get default shader id
FUNCTION: rlEnableShader                   ( u -- )                 \ Enable shader program
FUNCTION: rlDisableShader                  ( -- )                   \ Disable shader program
FUNCTION: rlEnableTexture                  ( u -- )                 \ Enable texture
FUNCTION: rlDisableTexture                 ( -- )                   \ Disable texture
FUNCTION: rlEnableTextureCubemap           ( u -- )                 \ Enable texture cubemap
FUNCTION: rlDisableTextureCubemap          ( -- )                   \ Disable texture cubemap
FUNCTION: rlActiveTextureSlot              ( i -- )                 \ Select and activate a texture slot
FUNCTION: rlSetUniformSampler              ( i u -- )               \ Set shader value sampler

\ rlgl depth/color/culling state
FUNCTION: rlDisableBackfaceCulling         ( -- )                   \ Disable backface culling
FUNCTION: rlEnableBackfaceCulling          ( -- )                   \ Enable backface culling
FUNCTION: rlDisableDepthMask               ( -- )                   \ Disable depth write (depth mask)
FUNCTION: rlEnableDepthMask                ( -- )                   \ Enable depth write (depth mask)
FUNCTION: rlEnableDepthTest                ( -- )                   \ Enable depth test
FUNCTION: rlDisableDepthTest               ( -- )                   \ Disable depth test
FUNCTION: rlEnableColorBlend               ( -- )                   \ Enable color blending
FUNCTION: rlDisableColorBlend              ( -- )                   \ Disable color blending
FUNCTION: rlEnableScissorTest              ( -- )                   \ Enable scissor test
FUNCTION: rlDisableScissorTest             ( -- )                   \ Disable scissor test
FUNCTION: rlScissor                        ( i i i i -- )           \ Scissor test

\ rlgl framebuffer
FUNCTION: rlLoadFramebuffer                ( -- u )                 \ Load an empty framebuffer
FUNCTION: rlUnloadFramebuffer              ( u -- )                 \ Delete framebuffer from GPU
FUNCTION: rlEnableFramebuffer              ( u -- )                 \ Activate framebuffer (fbo id)
FUNCTION: rlDisableFramebuffer             ( -- )                   \ Activate default framebuffer
FUNCTION: rlFramebufferAttach              ( u u i i i -- )         \ Attach texture/renderbuffer to a framebuffer
FUNCTION: rlFramebufferComplete            ( u -- i )               \ Verify framebuffer is complete
FUNCTION: rlBindFramebuffer                ( i u -- )               \ Bind framebuffer
FUNCTION: rlActiveDrawBuffers              ( i -- )                 \ Activate multiple draw color buffers
FUNCTION: rlBlitFramebuffer                ( i i i i i i i i i -- ) \ Blit active framebuffer to destination: srcX srcY srcW srcH dstX dstY dstW dstH mask

\ rlgl texture management
FUNCTION: rlLoadTexture                    ( a i i i i -- u )       \ Load texture data into GPU
FUNCTION: rlLoadTextureDepth               ( i i i -- u )           \ Load depth texture/renderbuffer
FUNCTION: rlUnloadTexture                  ( u -- )                 \ Unload texture from GPU memory

\ rlgl draw commands
FUNCTION: rlLoadDrawQuad                   ( -- )                   \ Load and draw a quad
FUNCTION: rlClearScreenBuffers             ( -- )                   \ Clear color and depth buffers
FUNCTION: rlClearColor                     ( i i i i -- )           \ Clear color buffer with color (r g b a bytes)
FUNCTION: rlViewport                       ( i i i i -- )           \ Set the viewport area

\ rlgl matrix retrieval/set
FUNCTION: rlGetMatrixModelview             ( -- {64} )              \ Get internal modelview matrix
FUNCTION: rlGetMatrixProjection            ( -- {64} )              \ Get internal projection matrix
FUNCTION: rlSetMatrixModelview             ( {64} -- )              \ Set a custom modelview matrix
FUNCTION: rlSetMatrixProjection            ( {64} -- )              \ Set a custom projection matrix

\ rlgl shader uniforms
FUNCTION: rlGetLocationUniform             ( u a -- i )             \ Get shader location uniform
FUNCTION: rlSetUniform                     ( i a i i -- )           \ Set shader value uniform

\ rlgl vertex buffers
FUNCTION: rlLoadVertexBuffer               ( a i i -- u )           \ Load a vertex buffer (data, size, dynamic)
FUNCTION: rlEnableVertexArray              ( u -- i )               \ Enable vertex array (VAO)
FUNCTION: rlDisableVertexArray             ( -- )                   \ Disable vertex array (VAO)
FUNCTION: rlEnableVertexAttribute          ( u -- )                 \ Enable vertex attribute index
FUNCTION: rlDisableVertexAttribute         ( u -- )                 \ Disable vertex attribute index
FUNCTION: rlSetVertexAttribute             ( u i i i i a -- )       \ Set vertex attribute (index, compSize, type, normalized, stride, ptr)
FUNCTION: rlUnloadVertexBuffer             ( u -- )                 \ Unload vertex buffer from GPU

PUBLIC
: /raylib raylib +order ;
: Vector2, ( F: x y -- ) swap sf, sf, ;
: Vector2: ( F: x y -- ) create Vector2, ; immediate
: Vector2! ( a F: x y -- ) dup |sf| + sf! sf! ;

: Vector3, ( F: x y z -- ) frot sf, fswap sf, sf, ;  
: Vector3: ( F: x y z -- ) create Vector3, ; immediate
: Vector3! ( a F: x y z -- ) 
	dup |sf| 2* + sf!
	dup |sf| + sf!
	sf! ;
: Vector3@ ( a -- F: x y z ) dup sf@ dup |sf| + sf@ |sf| 2* + sf@ ;
: Vector3+ ( a F: x y z -- ) 
	dup |sf| 2* + sf@ f+ dup |sf| 2* + sf!
	dup |sf| + sf@ f+ dup |sf| + sf!
	dup sf@ f+ sf! ;

\ common methods
: .x sf@ ;		: .x! sf! ;
: .y |sf| + sf@ ;	: .y! |sf| + sf! ;
: .z |sf| 2* + sf@ ;	: .z! |sf| 2* + sf! ;

: BoundingBox, Vector3, Vector3, ;
: BoundingBox: create BoundingBox, ; immediate
: BoundingBox! ( box F: xmin ymin zmin xmax ymax zmax -- ) 
	dup |sf| 5 * + sf!	\ zmax
	dup |sf| 4 * + sf!	\ ymax
	dup |sf| 3 * + sf!	\ xmax
	dup |sf| 2* + sf!	\ zmin
	dup |sf| + sf!		\ ymin
	sf! ;			\ xmin
 
\ Camera construction
: Camera: ( -- ) create ; immediate
: :Camera.position ( F: x y z -- ) Vector3, ;   : Camera.position ( a -- a ) ;
: :Camera.target ( F: x y z -- ) Vector3, ;	: Camera.target   ( a -- a' ) |sf| 3 * + ;
: :Camera.up ( F: x y z -- ) Vector3, ;		: Camera.up       ( a -- a' ) |sf| 6 * + ;
: :Camera.fovy ( F: f -- ) sf, ;		: Camera.fovy	  ( a -- a' ) |sf| 9 * + ;
: :Camera.proj ( i -- ) , ;			: Camera.proj     ( a -- a' ) |sf| 10 * + ;

need cthulhuology/raylib.f/linux/raylib_enums.f

: Color: ( abgr -- ) create l, does> l@ ; immediate

: .red $ff and ;			: .red! $ff and or ;
: .green $ff00 and 8 rshift ;		: .green! 8 lshift $ff00 and or ;
: .blue $ff0000 and 16 rshift ;		: .blue! 16 lshift $ff0000 and or ;
: .alpha $ff000000 and 24 rshift ;	: .alpha! 24 lshift $ff000000 and or ;

: RGBA ( r g b a -- color )
   24 lshift swap 16 lshift or swap 8 lshift or or ;

200 200 200 255 RGBA CONSTANT LIGHTGRAY
130 130 130 255 RGBA CONSTANT GRAY
 80  80  80 255 RGBA CONSTANT DARKGRAY
253 249   0 255 RGBA CONSTANT YELLOW
255 203   0 255 RGBA CONSTANT GOLD
255 161   0 255 RGBA CONSTANT ORANGE
255 109 194 255 RGBA CONSTANT PINK
230  41  55 255 RGBA CONSTANT RED
190  33  55 255 RGBA CONSTANT MAROON
  0 228  48 255 RGBA CONSTANT GREEN
  0 158  47 255 RGBA CONSTANT LIME
  0 117  44 255 RGBA CONSTANT DARKGREEN
102 191 255 255 RGBA CONSTANT SKYBLUE
  0 121 241 255 RGBA CONSTANT BLUE
  0  82 172 255 RGBA CONSTANT DARKBLUE
200 122 255 255 RGBA CONSTANT PURPLE
135  60 190 255 RGBA CONSTANT VIOLET
112  31 126 255 RGBA CONSTANT DARKPURPLE
211 176 131 255 RGBA CONSTANT BEIGE
127 106  79 255 RGBA CONSTANT BROWN
 76  63  47 255 RGBA CONSTANT DARKBROWN
255 255 255 255 RGBA CONSTANT WHITE
  0   0   0 255 RGBA CONSTANT BLACK
  0   0   0   0 RGBA CONSTANT TRANSPARENT   \ raylib BLANK; do not hide Forth BLANK
255   0 255 255 RGBA CONSTANT MAGENTA
245 245 245 255 RGBA CONSTANT RAYWHITE

: float: ( F: f -- ) create sf, does> sf@ ; immediate

\ key constants
 0 CONSTANT KEY_NULL			\ Key: NULL, used for no key pressed
39 CONSTANT KEY_APOSTROPHE		\ Key: '
44 CONSTANT KEY_COMMA			\ Key: ,
45 CONSTANT KEY_MINUS			\ Key: -
46 CONSTANT KEY_PERIOD			\ Key: .
47 CONSTANT KEY_SLASH			\ Key: /
48 CONSTANT KEY_ZERO			\ Key: 0
49 CONSTANT KEY_ONE			\ Key: 1
50 CONSTANT KEY_TWO			\ Key: 2
51 CONSTANT KEY_THREE			\ Key: 3
52 CONSTANT KEY_FOUR			\ Key: 4
53 CONSTANT KEY_FIVE			\ Key: 5
54 CONSTANT KEY_SIX			\ Key: 6
55 CONSTANT KEY_SEVEN			\ Key: 7
56 CONSTANT KEY_EIGHT			\ Key: 8
57 CONSTANT KEY_NINE			\ Key: 9
59 CONSTANT KEY_SEMICOLON		\ Key: ;
61 CONSTANT KEY_EQUAL			\ Key: =
65 CONSTANT KEY_A			\ Key: A | a
66 CONSTANT KEY_B			\ Key: B | b
67 CONSTANT KEY_C			\ Key: C | c
68 CONSTANT KEY_D			\ Key: D | d
69 CONSTANT KEY_E			\ Key: E | e
70 CONSTANT KEY_F			\ Key: F | f
71 CONSTANT KEY_G			\ Key: G | g
72 CONSTANT KEY_H			\ Key: H | h
73 CONSTANT KEY_I			\ Key: I | i
74 CONSTANT KEY_J			\ Key: J | j
75 CONSTANT KEY_K			\ Key: K | k
76 CONSTANT KEY_L			\ Key: L | l
77 CONSTANT KEY_M			\ Key: M | m
78 CONSTANT KEY_N			\ Key: N | n
79 CONSTANT KEY_O			\ Key: O | o
80 CONSTANT KEY_P			\ Key: P | p
81 CONSTANT KEY_Q			\ Key: Q | q
82 CONSTANT KEY_R			\ Key: R | r
83 CONSTANT KEY_S			\ Key: S | s
84 CONSTANT KEY_T			\ Key: T | t
85 CONSTANT KEY_U			\ Key: U | u
86 CONSTANT KEY_V			\ Key: V | v
87 CONSTANT KEY_W			\ Key: W | w
88 CONSTANT KEY_X			\ Key: X | x
89 CONSTANT KEY_Y			\ Key: Y | y
90 CONSTANT KEY_Z			\ Key: Z | z
91 CONSTANT KEY_LEFT_BRACKET		\ Key: [
92 CONSTANT KEY_BACKSLASH		\ Key: '\'
93 CONSTANT KEY_RIGHT_BRACKET		\ Key: ]
96 CONSTANT KEY_GRAVE			\ Key: `
32 CONSTANT KEY_SPACE			\ Key: Space
256 CONSTANT KEY_ESCAPE			\ Key: Esc
257 CONSTANT KEY_ENTER			\ Key: Enter
258 CONSTANT KEY_TAB			\ Key: Tab
259 CONSTANT KEY_BACKSPACE		\ Key: Backspace
260 CONSTANT KEY_INSERT			\ Key: Ins
261 CONSTANT KEY_DELETE			\ Key: Del
262 CONSTANT KEY_RIGHT			\ Key: Cursor right
263 CONSTANT KEY_LEFT			\ Key: Cursor left
264 CONSTANT KEY_DOWN			\ Key: Cursor down
265 CONSTANT KEY_UP			\ Key: Cursor up
266 CONSTANT KEY_PAGE_UP		\ Key: Page up
267 CONSTANT KEY_PAGE_DOWN		\ Key: Page down
268 CONSTANT KEY_HOME			\ Key: Home
269 CONSTANT KEY_END			\ Key: End
280 CONSTANT KEY_CAPS_LOCK		\ Key: Caps lock
281 CONSTANT KEY_SCROLL_LOCK		\ Key: Scroll down
282 CONSTANT KEY_NUM_LOCK		\ Key: Num lock
283 CONSTANT KEY_PRINT_SCREEN		\ Key: Print screen
284 CONSTANT KEY_PAUSE			\ Key: Pause
290 CONSTANT KEY_F1			\ Key: F1
291 CONSTANT KEY_F2			\ Key: F2
292 CONSTANT KEY_F3			\ Key: F3
293 CONSTANT KEY_F4			\ Key: F4
294 CONSTANT KEY_F5			\ Key: F5
295 CONSTANT KEY_F6			\ Key: F6
296 CONSTANT KEY_F7			\ Key: F7
297 CONSTANT KEY_F8			\ Key: F8
298 CONSTANT KEY_F9			\ Key: F9
299 CONSTANT KEY_F10			\ Key: F10
300 CONSTANT KEY_F11			\ Key: F11
301 CONSTANT KEY_F12			\ Key: F12
340 CONSTANT KEY_LEFT_SHIFT		\ Key: Shift left
341 CONSTANT KEY_LEFT_CONTROL		\ Key: Control left
342 CONSTANT KEY_LEFT_ALT		\ Key: Alt left
343 CONSTANT KEY_LEFT_SUPER		\ Key: Super left
344 CONSTANT KEY_RIGHT_SHIFT		\ Key: Shift right
345 CONSTANT KEY_RIGHT_CONTROL		\ Key: Control right
346 CONSTANT KEY_RIGHT_ALT		\ Key: Alt right
347 CONSTANT KEY_RIGHT_SUPER		\ Key: Super right
348 CONSTANT KEY_KB_MENU		\ Key: KB menu
320 CONSTANT KEY_KP_0			\ Key: Keypad 0
321 CONSTANT KEY_KP_1			\ Key: Keypad 1
322 CONSTANT KEY_KP_2			\ Key: Keypad 2
323 CONSTANT KEY_KP_3			\ Key: Keypad 3
324 CONSTANT KEY_KP_4			\ Key: Keypad 4
325 CONSTANT KEY_KP_5			\ Key: Keypad 5
326 CONSTANT KEY_KP_6			\ Key: Keypad 6
327 CONSTANT KEY_KP_7			\ Key: Keypad 7
328 CONSTANT KEY_KP_8			\ Key: Keypad 8
329 CONSTANT KEY_KP_9			\ Key: Keypad 9
330 CONSTANT KEY_KP_DECIMAL		\ Key: Keypad .
331 CONSTANT KEY_KP_DIVIDE		\ Key: Keypad /
332 CONSTANT KEY_KP_MULTIPLY		\ Key: Keypad *
333 CONSTANT KEY_KP_SUBTRACT		\ Key: Keypad -
334 CONSTANT KEY_KP_ADD			\ Key: Keypad +
335 CONSTANT KEY_KP_ENTER		\ Key: Keypad Enter
336 CONSTANT KEY_KP_EQUAL		\ Key: Keypad =
4 CONSTANT KEY_BACK			\ Key: Android back button
5 CONSTANT KEY_MENU			\ Key: Android menu button
24 CONSTANT KEY_VOLUME_UP		\ Key: Android volume up button
25 CONSTANT KEY_VOLUME_DOWN		\ Key: Android volume down button

: down IsKeyDown 1 and ;		\ booleans only set the low nibbles
: up   IsKeyUp   1 and ;

END-PACKAGE
