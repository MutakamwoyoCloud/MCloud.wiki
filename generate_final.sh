#!/bin/bash


pandoc -t html5 --css pandoc_github.css repercusiones.md                                                                            \
                                        discussions.md                                                                              \
                                        bibliografia.md                                                                             \
                                        -o memoria_final.pdf                                                                               