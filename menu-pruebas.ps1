Clear-Host

do {

    Write-Host "====================================="
    Write-Host "   MENU DE PRUEBAS - PRACTICA 11"
    Write-Host "====================================="
    Write-Host ""
    Write-Host "[1] Prueba 11.1 - Aislamiento de red"
    Write-Host "[2] Prueba 11.2 - DNS interno Docker"
    Write-Host "[3] Prueba 11.3 - Tunel SSH"
    Write-Host "[4] Prueba 11.4 - Persistencia"
    Write-Host "[5] Probar nginx"
    Write-Host "[0] Salir"
    Write-Host ""

    $opcion = Read-Host "Selecciona una opcion"

    switch ($opcion) {

        "1" {
            Write-Host ""
            Write-Host "=== PRUEBA 11.1 - Aislamiento de red ==="
            Write-Host ""
            Write-Host "Verificando PostgreSQL (puerto 5432)..."
            Test-NetConnection localhost -Port 5432
            Write-Host ""
            Write-Host "Verificando pgAdmin (puerto 5050)..."
            Test-NetConnection localhost -Port 5050
            Write-Host ""
            Write-Host "Nota esperada: PostgreSQL (5432) dara False (aislado)."
            Write-Host "pgAdmin (5050) dara True a nivel local (127.0.0.1), pero sigue aislado de IPs externas."
            Pause
        }

        "2" {
            Write-Host ""
            Write-Host "=== PRUEBA 11.2 - DNS interno Docker ==="
            Write-Host ""
            Write-Host "Entrando al contenedor nginx..."
            Write-Host "Una vez dentro ejecuta:"
            Write-Host "  apk add iputils"
            Write-Host "  ping -c 4 postgres"
            Write-Host "  ping -c 4 app"
            Write-Host "  exit"
            Write-Host ""
            docker exec -it p11_nginx sh
            Pause
        }

        "3" {
            Write-Host ""
            Write-Host "=== PRUEBA 11.3 - Tunel SSH ==="
            Write-Host ""
            Write-Host "Abre una terminal nueva y ejecuta:"
            Write-Host ""
            Write-Host "  ssh -L 9090:localhost:5050 hanse@localhost"
            Write-Host ""
            Write-Host "NOTA: El tunel enlaza tu puerto 9090 al puerto 5050 del anfitrion,"
            Write-Host "el cual a su vez enruta internamente hacia el contenedor pgAdmin."
            Write-Host ""
            Write-Host "Luego abre el navegador en:"
            Write-Host "  http://localhost:9090"
            Write-Host ""
            Write-Host "Credenciales pgAdmin:"
            Write-Host "  Correo:   admin@practica.com"
            Write-Host "  Password: admin123"
            Write-Host ""
            Pause
        }

        "4" {
            Write-Host ""
            Write-Host "=== PRUEBA 11.4 - Persistencia ==="
            Write-Host ""
            Write-Host "Deteniendo stack..."
            docker compose down
            Write-Host ""
            Write-Host "Levantando stack de nuevo..."
            docker compose up -d
            Write-Host ""
            Write-Host "Estado de contenedores:"
            docker ps
            Write-Host ""
            Write-Host "Resultado esperado:"
            Write-Host "  - postgres aparece como healthy"
            Write-Host "  - pgadmin inicia despues de postgres"
            Write-Host "  - volumen postgres_data conserva los datos"
            Pause
        }

        "5" {
            Write-Host ""
            Write-Host "=== NGINX ==="
            Write-Host ""
            Write-Host "Abriendo navegador en http://localhost:8080 ..."
            Start-Process "http://localhost:8080"
            Pause
        }

        "0" {
            Write-Host ""
            Write-Host "Saliendo..."
        }

        default {
            Write-Host ""
            Write-Host "Opcion invalida"
            Pause
        }
    }

} while ($opcion -ne "0")