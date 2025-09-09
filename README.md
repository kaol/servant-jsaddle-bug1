Build instructions:

```
nix shell 'gitlab:haskell-wasm/ghc-wasm-meta?host=gitlab.haskell.org'
wasm32-wasi-cabal build --allow-newer
$(wasm32-wasi-ghc --print-libdir)/post-link.mjs --input $(wasm32-wasi-cabal list-bin bug --allow-newer) --output app.wasmexe/ghc_wasm_jsffi.js
ln -s $(wasm32-wasi-cabal list-bin bug --allow-newer) app.wasmexe/
```

Serving the files from your localhost may take some adjustment but
copying everything from under app.wasmexe to a public_html or the like
should work. YMMV. You may need to adjust the port and/or host for the
servant-client call.
