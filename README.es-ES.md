

# LEDs de Retroiluminación del Teclado - con Wayland y Systemd 


Este servicio busca los LEDs de retroiluminación del teclado 
desde su carpeta de Wayland y los fuerza
a encenderse periódicamente.

[Versión en español - LEEME.md](LEEME.md)


## Descarga

Abra una terminal de Bash y descargue el repositorio, copiando y pegando estos comandos:

```bash
git clone https://github.com/alejrot/led-wayland.git
cd led-wayland
```

o simplemente descargue el repositorio como un archivo .zip y extráigalo.

## Cómo instalar


Copie y pegue estos comandos en la terminal
dentro de la carpeta del proyecto:

```bash
sudo chmod +x install.sh
sudo ./install.sh
```

## Activar/Desactivar los LEDs
 
Para encender o apagar los LEDs, ejecute:

```bash 
sudo /opt/led-wayland/switching.sh  
```

No requiere la contraseña de `sudo`.
Este comando se puede agregar a los atajos de teclado para un mejor uso.


## Cómo desinstalar

Ejecute estas líneas de código en Bash para eliminar
la carpeta del sistema y los archivos de configuración:

```bash
sudo chmod +x uninstall.sh 
sudo ./uninstall.sh
```


## Referencias:

[Encender la retroiluminación/LEDs del teclado en Wayland (alternativa a xset led 3)](https://gist.github.com/ps1dr3x/b15c62eafb388ddf8bb7d3896d1a1cee)
