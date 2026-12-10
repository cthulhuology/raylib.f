SwiftForth bindings for Raylib
------------------------------

![hello world](https://github.com/cthulhuology/raylib.f/blob/master/hello.png?raw=true)

This is an experimental binding for [raylib](https://github.com/raysan5/raylib) to the [SwiftForth](https://www.forth.com/swiftforth/) FFI.

The implementation is via a quick and dirty ruby script that takes the 597 RLAPI functions and exports
them via the SwiftForth FUNCTION: defining word.  I have tried to preserve the original comments and
provide enough information about the type signatures.

Some gotachs...

- Some structures are passed by value on 64 bit x86, for example Color is passed as a RGBA value in a register

- All of the char\* stuff should take z" strings. However in practice it might be wise to create a strings file

- I've run into some issues with the SwiftForth 4.0.x FFI with some functions, still working through the assembler.

Dependencies / includes
------------------------

`linux/raylib.f` no longer uses hard-coded absolute include paths. It resolves
its dependencies (`ffi.f`, and its own `raylib_structs.f` / `raylib_enums.f` /
`cstruct.f`) through the `need` package manager defined in
[`curl.f`](https://github.com/cthulhuology/curl.f)'s `pkg.f`:

```forth
need cthulhuology/ffi.f/ffi.f
```

`need` prefers a local checkout at `~/forth/<repo>`, otherwise fetches from
github into a `~/.forth-pkg/` cache. If raylib.f is loaded directly (rather than
via another project that already bootstrapped `need`), it bootstraps the package
manager from `~/forth/curl.f/pkg.f` itself — so `~/forth/curl.f` needs to be
checked out. See curl.f's README for details.

Dave Goehrig
