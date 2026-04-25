#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HELPER_SCRIPT="$SCRIPT_DIR/UsuarioActual.sh"

cleanup() {
    rm -f "$HELPER_SCRIPT"
}
trap cleanup EXIT

show_cover() {
    clear
    cat <<'EOF'
==============================================
            SCRIPT LESTER ESQUIVEL
==============================================
Carnet: 0909-23-2662
Nombre: Lester Alexander Esquivel Xepuxtian
Carrera: Ing. en Sistemas
Curso: Sistemas Operativos 2
Archivo principal: LesterEsquivel.sh
Funcion: Crear un script auxiliar para mostrar
         el usuario autenticado y resolver un
         problema matematico con condiciones.
==============================================
EOF
}

create_helper_script() {
    cat > "$HELPER_SCRIPT" <<'EOF'
#!/usr/bin/env bash
printf '\nUsuario autenticado en el sistema: %s\n' "$(whoami)"
printf 'Equipo: %s\n' "$(hostname)"
exec bash
EOF
    chmod +x "$HELPER_SCRIPT"
}

open_helper_terminal() {
    local helper_command
    printf -v helper_command '%q' "$HELPER_SCRIPT"

    if command -v x-terminal-emulator >/dev/null 2>&1; then
        x-terminal-emulator -e bash -lc "$helper_command"
        return 0
    fi

    if command -v gnome-terminal >/dev/null 2>&1; then
        gnome-terminal -- bash -lc "$helper_command"
        return 0
    fi

    if command -v konsole >/dev/null 2>&1; then
        konsole -e bash -lc "$helper_command"
        return 0
    fi

    if command -v xterm >/dev/null 2>&1; then
        xterm -e bash -lc "$helper_command"
        return 0
    fi

    printf '\nNo se encontro un emulador de terminal compatible para abrir UsuarioActual.sh.\n'
    printf 'El script fue creado en: %s\n' "$HELPER_SCRIPT"
}

solve_problem() {
    local numero_mayor=9.6
    local numero_menor=2.4
    local suma
    local mitad_del_mayor
    local doble_del_menor

    suma=$(awk 'BEGIN { printf "%.1f", 9.6 + 2.4 }')
    mitad_del_mayor=$(awk 'BEGIN { printf "%.1f", 9.6 / 2 }')
    doble_del_menor=$(awk 'BEGIN { printf "%.1f", 2.4 * 2 }')

    printf '\nResolucion del enunciado matematico:\n'
    printf 'La suma de dos numeros es 12 y la mitad de uno es el doble del otro.\n'
    printf 'Numeros encontrados: %.1f y %.1f\n' "$numero_mayor" "$numero_menor"
    printf 'Comprobacion: %.1f + %.1f = %s\n' "$numero_mayor" "$numero_menor" "$suma"
    printf 'Mitad del mayor: %s\n' "$mitad_del_mayor"
    printf 'Doble del menor: %s\n' "$doble_del_menor"

    if awk 'BEGIN { exit !('"$numero_mayor"' < 15 && '"$numero_menor"' < 15) }'; then
        printf 'ambos numeros son menores que 15\n'
    elif awk 'BEGIN { exit !('"$numero_mayor"' > 15 && '"$numero_menor"' > 15) }'; then
        printf 'ambos numeros son mayores que 15\n'
    fi
}

main() {
    show_cover
    printf '\nCreando script auxiliar...\n'
    create_helper_script
    printf 'Script auxiliar creado: %s\n' "$HELPER_SCRIPT"
    open_helper_terminal
    solve_problem
    printf '\nEl script auxiliar se eliminara al cerrar LesterEsquivel.sh.\n'
}

main "$@"
