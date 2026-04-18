Tengo un script en Python (el que aparece a continuación) que me ayuda a organizar mis fotos de repuestos de vehículos y generar un catálogo en CSV. Necesito que me expliques paso a paso cómo debo usar este script en mi computadora, considerando que mi carpeta de fotos se llama "fotos_repuestos" y que los nombres de mis archivos no siguen un patrón fijo (algunos tienen nombres genéricos como "IMG_001.jpg").

Tu tarea es:

1. Explicarme cómo instalar las dependencias necesarias (pandas, pathlib, etc.).
2. Mostrarme cómo ejecutar el script y qué opciones debo elegir (renombrar manualmente o usar el patrón existente).
3. Indicarme cómo modificar el script si mis nombres de archivo ya tienen un formato específico (por ejemplo, "marca_modelo_año_repuesto.jpg").
4. Explicarme qué hacer después de generar el catalogo.csv: cómo importarlo a Google Sheets, cómo obtener URLs públicas de mis fotos (subiéndolas a Google Drive) y cómo vincular cada fila con su imagen.
5. Finalmente, darme un ejemplo de cómo conectar esa hoja de cálculo con n8n para que el chatbot busque y muestre la foto correcta.

El script es el siguiente:

import os
import re
import pandas as pd
from pathlib import Path

# ==================================================
# CONFIGURACIÓN INICIAL (cambia según tu caso)
# ==================================================
CARPETA_FOTOS = "./fotos_repuestos"   # Ruta donde están las imágenes
ARCHIVO_SALIDA = "catalogo.csv"       # Nombre del catálogo generado
SEPARADOR = "_"                       # Carácter que separa campos en el nombre
# Orden esperado en el nombre del archivo (pon None si no quieres un campo)
CAMPOS_NOMBRE = ["marca", "modelo", "año", "repuesto", "codigo"]

# Si tus archivos no siguen un patrón fijo, puedes definir una función personalizada
# para extraer la información de cada archivo.
def extraer_info_desde_nombre(archivo):
    """
    Dado un nombre de archivo (sin extensión), devuelve un diccionario con
    los campos: marca, modelo, año, repuesto, codigo.
    """
    nombre_sin_ext = Path(archivo).stem
    partes = nombre_sin_ext.split(SEPARADOR)
    
    # Si el número de partes no coincide, rellena con None
    info = {}
    for i, campo in enumerate(CAMPOS_NOMBRE):
        if i < len(partes):
            info[campo] = partes[i].strip().lower()
        else:
            info[campo] = None
    return info

# ==================================================
# FUNCIÓN PARA RENOMBRAR ARCHIVOS (opcional)
# ==================================================
def renombrar_archivos_interactivo():
    """
    Permite renombrar cada archivo manualmente introduciendo los valores.
    Solo ejecuta si tus fotos no tienen un nombre informativo.
    """
    archivos = [f for f in os.listdir(CARPETA_FOTOS) if f.lower().endswith(('.png', '.jpg', '.jpeg', '.webp'))]
    for archivo in archivos:
        print(f"\nArchivo actual: {archivo}")
        marca = input("Marca: ")
        modelo = input("Modelo: ")
        año = input("Año: ")
        repuesto = input("Repuesto: ")
        codigo = input("Código (opcional): ")
        nuevo_nombre = f"{marca}{SEPARADOR}{modelo}{SEPARADOR}{año}{SEPARADOR}{repuesto}"
        if codigo:
            nuevo_nombre += f"{SEPARADOR}{codigo}"
        nuevo_nombre += Path(archivo).suffix
        os.rename(os.path.join(CARPETA_FOTOS, archivo),
                  os.path.join(CARPETA_FOTOS, nuevo_nombre))
        print(f"Renombrado a: {nuevo_nombre}")

# ==================================================
# FUNCIÓN PRINCIPAL: GENERAR CATÁLOGO
# ==================================================
def generar_catalogo():
    # Verificar que la carpeta existe
    if not os.path.exists(CARPETA_FOTOS):
        print(f"La carpeta {CARPETA_FOTOS} no existe.")
        return

    # Obtener lista de archivos de imagen
    archivos = [f for f in os.listdir(CARPETA_FOTOS) if f.lower().endswith(('.png', '.jpg', '.jpeg', '.webp'))]
    if not archivos:
        print("No se encontraron imágenes en la carpeta.")
        return

    # Preguntar si se quiere renombrar primero
    resp = input("¿Deseas renombrar los archivos manualmente? (s/n): ").lower()
    if resp == 's':
        renombrar_archivos_interactivo()
        # Volver a leer la lista después de renombrar
        archivos = [f for f in os.listdir(CARPETA_FOTOS) if f.lower().endswith(('.png', '.jpg', '.jpeg', '.webp'))]

    # Lista para almacenar los registros del catálogo
    registros = []

    for archivo in archivos:
        ruta_completa = os.path.join(CARPETA_FOTOS, archivo)
        info = extraer_info_desde_nombre(archivo)
        
        # Construir el registro
        registro = {
            "archivo": archivo,
            "ruta_local": ruta_completa,   # Luego reemplazarás por URL pública
            "marca": info.get("marca"),
            "modelo": info.get("modelo"),
            "año": info.get("año"),
            "repuesto": info.get("repuesto"),
            "codigo": info.get("codigo"),
            "url_imagen": ""                # Lo llenarás manualmente o con un script para subir a Drive
        }
        registros.append(registro)

    # Crear DataFrame y guardar como CSV
    df = pd.DataFrame(registros)
    df.to_csv(ARCHIVO_SALIDA, index=False, encoding='utf-8')
    print(f"\n✅ Catálogo generado: {ARCHIVO_SALIDA}")
    print(f"Total de repuestos procesados: {len(registros)}")
    print("\nAbre este archivo en Google Sheets y luego agrega las URLs públicas de tus fotos en la columna 'url_imagen'.")

# ==================================================
# EJECUTAR
# ==================================================
if __name__ == "__main__":
    generar_catalogo()