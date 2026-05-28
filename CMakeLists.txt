cmake_minimum_required(VERSION 3.10)
project(AlgoEnsamblador LANGUAGES ASM_NASM)

# Crear el ejecutable directamente desde el archivo .asm
add_executable(programa main.asm)

# Le indicamos al enlazador (ld) que no use las librerías por defecto de C
target_link_options(programa PRIVATE "-nostdlib")
