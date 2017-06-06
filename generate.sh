#!/bin/bash


pandoc -t html5 --css pandoc_github.css images_and_figures.md                                                                       \
                                        portada_memoria.md                                                                          \
                                        autorizacion.md                                                                             \
                                        index.md                                                                                    \
                                        Agradecimientos.md                                                                          \
                                        Resumen.md Abstract.md                                                                      \
                                        motivacion_introduccion.md                                                                  \
                                        estado_del_arte.md                                                                          \
                                        descripcion_mcloud_2.md                                                                     \
                                        software_2.md                                                                               \
                                        hardware.md                                                                                 \
                                            material.md Intranet.md                                                                 \
                                        sistema.md                                                                                  \
                                                comunicacion_zonas.md                                                               \
                                                zona_cliente.md                                                                     \
                                                    arquitectura_cliente.md                                                         \
                                                        React-JS_2.md peticiones_component.md result.md                             \
                                                        core_2.md rest_web.md petition_handler.md ftp.md storage.md                 \
                                                zona_provider.md                                                                    \
                                                        provider_architecture.md execution_flow.md Iside.md scheduler.md            \
                                                        modulos.md wikipedia.md vademecum_medicamentos.md vademecum_medicamentos.md \
                                                casos_de_uso.md                                                                     \
                                        repercusiones.md discussions.md                                                             \
                                        sergio.md AlbaMariaMonteroMonte.md JuanJoseMontielCano.md Adrian.md                           \
                                        bibliografia.md                                                                             \
                                        manual.md                                                                                   \
                                        -s -o memoria.pdf   