#!/bin/bash


pandoc -t html5 --css pandoc_github.css casos_de_uso.md 																			\
										repercusiones.md                                                                            \
                                        discussions.md                                                                              \
                                        bibliografia.md                                                                             \
                                        -o memoria_final.pdf                                                                               