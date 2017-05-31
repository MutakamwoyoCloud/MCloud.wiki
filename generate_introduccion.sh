#!/bin/bash


pandoc -t html5 --css pandoc_github.css Portadav2.md                                                                                \
                                        Agradecimientos.md                                                                          \
                                        Resumen.md Abstract.md                                                                      \
                                        motivacion_introduccion.md                                                                  \
                                        estado_del_arte.md                                                                          \
                                        -o memoria_introduccion.pdf                                                                               