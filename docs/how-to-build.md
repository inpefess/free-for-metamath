# How to verify proofs and build their representations locally

Every change pushed to this repository is verified and built by
private Docker-based actions located in the `.github/actions` folder.
To run the same pipeline locally, first build the necessary images:

```sh
./build-images.sh
```

and then run verifiers:

```sh
./verify.sh
```

To build HTML representation of the code:

```sh
./build-html.sh
```

You can now open `[logic]/build/html/index.html` in your browser
(replace `[logic]` by classical or relevant).

To build PDF representation of the code (requires `pdflatex`):

```sh
./build-pdf.sh
```

You can now open `[logic]/build/tex/main.pdf`.
