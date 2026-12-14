#!/bin/bash

./configure.py --backend=CPU

bazel build --jobs=4 //xla/tools:hlo-opt //xla/hlo/tools:hlo-translate
