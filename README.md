# Mosaico de Impresión

Aplicación de escritorio para Linux Mint que permite colocar una o varias imágenes en una grilla, previsualizar el resultado, exportarlo a PDF e imprimirlo.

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

## Instalación en Linux Mint

Descargá el repositorio como ZIP o clonalo. Dentro de la carpeta, ejecutá:

```bash
chmod +x instalar.sh
./instalar.sh
```

El instalador puede pedir la contraseña de administrador solamente si necesita instalar `python3-pyqt5`.

Después aparecerá **Mosaico de Impresión** en el menú de aplicaciones.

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

## Estructura del código

- `mosaico_impresion.py`: lanzador de la aplicación.
- `fuente/parte_*.pyfrag`: código fuente completo, conservado en orden.
- `instalar.sh`: instalación para el usuario actual.
- `ejecutar.sh`: ejecución portable.
- `desinstalar.sh`: eliminación de la instalación local.
- `mosaico-impresion.svg`: icono de la aplicación.

El lanzador concatena los fragmentos en memoria y ejecuta exactamente el mismo código probado en la versión 1.0.0.

## Licencia

El proyecto se publica con licencia MIT.
