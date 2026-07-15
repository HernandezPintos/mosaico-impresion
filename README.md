# Mosaico de Impresión

Aplicación de escritorio para Linux Mint que permite colocar una o varias imágenes en una grilla, previsualizar el resultado, exportarlo a PDF e imprimirlo.

![Interfaz principal](docs/capturas/interfaz-principal.png)

## Funciones

- Repetir una imagen, por ejemplo en una grilla 3 × 3.
- Combinar imágenes diferentes en la misma hoja.
- Repetir cíclicamente varias imágenes hasta completar la grilla.
- Distribuir una colección en varias páginas sin repetir archivos.
- Elegir hojas A5, A4, A3, Carta, Legal, Oficio, Tabloide o medidas personalizadas.
- Configurar orientación, filas, columnas, márgenes y separación.
- Ajustar la imagen completa, rellenar recortando o estirarla.
- Agregar bordes o líneas de corte.
- Arrastrar imágenes desde Nemo o Nautilus.
- Navegar por la vista previa.
- Exportar a PDF a 300 DPI.
- Imprimir mediante el diálogo normal de Linux y CUPS.

## Ejemplos

| Una imagen repetida 3 × 3 | Imágenes diferentes |
|---|---|
| ![Mosaico repetido](docs/capturas/mosaico-repetido-3x3.png) | ![Mosaico variado](docs/capturas/mosaico-imagenes-diferentes.png) |

## Instalación recomendada en Linux Mint

Descargá `Mosaico_Impresion_1.0.0_all.deb` y ejecutá, desde la carpeta de descarga:

```bash
sudo apt install ./Mosaico_Impresion_1.0.0_all.deb
```

Después aparecerá **Mosaico de Impresión** en el menú de aplicaciones.

## Instalación portable

También podés descargar `Mosaico_Impresion_1.0.0_portable.zip`, descomprimirlo y ejecutar:

```bash
chmod +x instalar.sh
./instalar.sh
```

El instalador puede pedir la contraseña de administrador solamente si necesita instalar `python3-pyqt5`.

## Ejecución sin instalar

```bash
sudo apt install python3-pyqt5 qt5-image-formats-plugins
chmod +x ejecutar.sh
./ejecutar.sh
```

## Uso básico

1. Agregá una o varias imágenes.
2. Elegí el tamaño y la orientación de la hoja.
3. Indicá filas y columnas, por ejemplo 3 × 3.
4. Elegí el modo de asignación:
   - **Repetir la primera imagen** para llenar toda la grilla con una sola imagen.
   - **Usar imágenes en orden y repetir el ciclo** para combinar varias imágenes.
   - **Distribuir todas en una o varias páginas** para crear tantas páginas como sean necesarias.
5. Exportá a PDF o imprimí.

## Requisitos

- Linux Mint o una distribución basada en Ubuntu/Debian.
- Python 3.
- PyQt5.
- CUPS para impresión.

## Verificación de descargas

El archivo `SHA256SUMS` contiene la suma SHA-256 del paquete Debian.

```bash
sha256sum -c SHA256SUMS
```

## Código y licencia

El código principal está en `mosaico_impresion.py`. El proyecto se publica con licencia MIT.
