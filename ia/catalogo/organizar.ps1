$origen = "C:\Users\cardo\OneDrive\Desktop\ia estudio\ia\fotos"
$destino = "C:\Users\cardo\OneDrive\Desktop\ia estudio\ia\fotos_organizadas"
$csv_path = "C:\Users\cardo\OneDrive\Desktop\ia estudio\ia\catalogo\catalogo_repuestos_final.csv"

if (-not (Test-Path $destino)) {
    New-Item -ItemType Directory -Path $destino
}

$data = @(
    @("WhatsApp Image 2026-04-17 at 11.48.22 AM (1).jpeg", "honda_civic_2012_terminal_de_direccion_1.jpeg", "honda", "civic", "2012", "terminal de direccion", ""),
    @("WhatsApp Image 2026-04-17 at 11.48.22 AM (2).jpeg", "honda_civic_2012_terminal_de_direccion_2.jpeg", "honda", "civic", "2012", "terminal de direccion", ""),
    @("WhatsApp Image 2026-04-17 at 11.48.22 AM (3).jpeg", "honda_civic_2012_terminal_de_direccion_3.jpeg", "honda", "civic", "2012", "terminal de direccion", ""),
    @("WhatsApp Image 2026-04-17 at 11.48.22 AM.jpeg", "honda_crv_2007_buje_barra_estabilizadora_51306-SWA-A02.jpeg", "honda", "cr-v", "2007", "buje barra estabilizadora", "51306-SWA-A02"),
    @("WhatsApp Image 2026-04-17 at 11.48.23 AM.jpeg", "honda_civic_2012_buje_tijera_51391-TR0-305.jpeg", "honda", "civic", "2012", "buje tijera", "51391-TR0-305"),
    @("WhatsApp Image 2026-04-17 at 11.48.31 AM.jpeg", "honda_civic_2006_buje_tijera_51392-SNA-903.jpeg", "honda", "civic", "2006", "buje tijera", "51392-SNA-903"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM (1).jpeg", "honda_crv_2012_tijera_derecha_51360-T0A-A01.jpeg", "honda", "cr-v", "2012", "tijera derecha", "51360-T0A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM (2).jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM (3).jpeg", "honda_civic_1996_buje_tijera_superior_51455-S04-023.jpeg", "honda", "civic", "1996", "buje tijera superior", "51455-S04-023"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM (4).jpeg", "honda_crv_2012_soporte_derecho_50820-T0A-A01.jpeg", "honda", "cr-v", "2012", "soporte motor derecho", "50820-T0A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM (5).jpeg", "honda_crv_2007_soporte_derecho_50820-SWG-T01.jpeg", "honda", "cr-v", "2007", "soporte motor derecho", "50820-SWG-T01"),
    @("WhatsApp Image 2026-04-17 at 11.48.32 AM.jpeg", "honda_crv_2012_tijera_derecha_51360-T0A-A01_2.jpeg", "honda", "cr-v", "2012", "tijera derecha", "51360-T0A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM (1).jpeg", "honda_crv_1997_tijera_derecha_51350-S10-A00.jpeg", "honda", "cr-v", "1997", "tijera derecha", "51350-S10-A00"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM (2).jpeg", "honda_civic_2006_tijera_inferior_51360-SNA-A03.jpeg", "honda", "civic", "2006", "tijera inferior", "51360-SNA-A03"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM (3).jpeg", "honda_accord_1994_polea_cigueñal_13810-P0A-003.jpeg", "honda", "accord", "1994", "polea cigueñal", "13810-P0A-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM (4).jpeg", "honda_crv_2012_deposito_auxiliar_19101-R5A-A00.jpeg", "honda", "cr-v", "2012", "deposito auxiliar radiador", "19101-R5A-A00"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM (5).jpeg", "honda_civic_1996_tanque_auxiliar_19101-P13-000.jpeg", "honda", "civic", "1996", "tanque auxiliar radiador", "19101-P13-000"),
    @("WhatsApp Image 2026-04-17 at 11.48.33 AM.jpeg", "honda_accord_1994_polea_cigueñal_13810-P0A-003_2.jpeg", "honda", "accord", "1994", "polea cigueñal", "13810-P0A-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (1).jpeg", "honda_crv_2002_sensor_map_37830-P0G-S00.jpeg", "honda", "cr-v", "2002", "sensor map", "37830-P0G-S00"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (2).jpeg", "honda_civic_2006_deposito_auxiliar_19101-RNA-A01.jpeg", "honda", "civic", "2006", "deposito auxiliar radiador", "19101-RNA-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (3).jpeg", "honda_civic_2012_polea_loca_31190-RX0-A02.jpeg", "honda", "civic", "2012", "polea loca", "31190-RX0-A02"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (4).jpeg", "honda_generic_sensor_temperatura_2.jpeg", "honda", "generic", "", "sensor temperatura", ""),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (5).jpeg", "honda_civic_2001_sensor_detonacion_30530-PPL-A01.jpeg", "honda", "civic", "2001", "sensor detonación knock", "30530-PPL-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM (6).jpeg", "honda_crv_2007_valvula_vvt_15830-RBB-003.jpeg", "honda", "cr-v", "2007", "valvula vvt control aceite", "15830-RBB-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.34 AM.jpeg", "honda_civic_2012_polea_loca_31190-RX0-A02_2.jpeg", "honda", "civic", "2012", "polea loca", "31190-RX0-A02"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM (1).jpeg", "honda_civic_2006_estopera_cigueñal_91212-R1A-A01.jpeg", "honda", "civic", "2006", "estopera cigueñal delantera", "91212-R1A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM (2).jpeg", "honda_accord_2003_bujia_iridium_9807B-561BW.jpeg", "honda", "accord", "2003", "bujia iridium", "9807B-561BW"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM (3).jpeg", "honda_civic_2006_polea_loca_31190-RNA-003.jpeg", "honda", "civic", "2006", "polea loca", "31190-RNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM (4).jpeg", "honda_civic_2001_sensor_oxigeno_36531-PLM-306.jpeg", "honda", "civic", "2001", "sensor oxigeno", "36531-PLM-306"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM (5).jpeg", "honda_civic_2001_sensor_tps_16400-P06-A11.jpeg", "honda", "civic", "2001", "sensor tps posicion mariposa", "16400-P06-A11"),
    @("WhatsApp Image 2026-04-17 at 11.48.35 AM.jpeg", "honda_generic_sensor_temperatura_3.jpeg", "honda", "generic", "", "sensor temperatura", ""),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM (1).jpeg", "honda_civic_2006_bobina_encendido_30520-RNA-A01.jpeg", "honda", "civic", "2006", "bobina encendido", "30520-RNA-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM (2).jpeg", "honda_crv_2002_bobina_encendido_30520-PNA-007.jpeg", "honda", "cr-v", "2002", "bobina encendido", "30520-PNA-007"),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM (3).jpeg", "honda_civic_1996_bobina_encendido_30500-P01-003.jpeg", "honda", "civic", "1996", "bobina encendido interna", "30500-P01-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM (4).jpeg", "honda_civic_2001_bobina_encendido_30520-PVJ-A01.jpeg", "honda", "civic", "2001", "bobina encendido", "30520-PVJ-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM (5).jpeg", "honda_crv_2012_bobina_encendido_30520-R1A-A01.jpeg", "honda", "cr-v", "2012", "bobina encendido", "30520-R1A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.36 AM.jpeg", "honda_civic_2006_bobina_encendido_30520-RNA-A01_2.jpeg", "honda", "civic", "2006", "bobina encendido", "30520-RNA-A01"),
    @("WhatsApp Image 2026-04-17 at 11.48.37 AM (1).jpeg", "honda_crv_2002_sensor_golpeteo_30530-PNA-003.jpeg", "honda", "cr-v", "2002", "sensor golpeteo knock", "30530-PNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.48.37 AM.jpeg", "honda_crv_2002_sensor_golpeteo_30530-PNA-003_2.jpeg", "honda", "cr-v", "2002", "sensor golpeteo knock", "30530-PNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.52.30 AM.jpeg", "honda_crv_2012_filtro_aire_17220-R5A-A00.jpeg", "honda", "cr-v", "2012", "filtro aire", "17220-R5A-A00"),
    @("WhatsApp Image 2026-04-17 at 11.52.31 AM.jpeg", "honda_civic_2006_filtro_aire_17220-RNA-A00.jpeg", "honda", "civic", "2006", "filtro aire", "17220-RNA-A00"),
    @("WhatsApp Image 2026-04-17 at 11.52.35 AM.jpeg", "honda_civic_2012_filtro_aire_17220-R1A-A01.jpeg", "honda", "civic", "2012", "filtro aire", "17220-R1A-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.36 AM.jpeg", "honda_fit_2006_filtro_aire_17220-PWA-J10.jpeg", "honda", "fit", "2006", "filtro aire", "17220-PWA-J10"),
    @("WhatsApp Image 2026-04-17 at 11.52.37 AM.jpeg", "honda_civic_2001_filtro_aire_17220-PLC-000.jpeg", "honda", "civic", "2001", "filtro aire", "17220-PLC-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.39 AM.jpeg", "honda_civic_1996_filtro_aire_17220-P2A-005.jpeg", "honda", "civic", "1996", "filtro aire", "17220-P2A-005"),
    @("WhatsApp Image 2026-04-17 at 11.52.40 AM (1).jpeg", "honda_crv_2007_filtro_aire_17220-RZA-000.jpeg", "honda", "cr-v", "2007", "filtro aire", "17220-RZA-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.40 AM.jpeg", "honda_crv_2002_filtro_aire_17220-PNA-003.jpeg", "honda", "cr-v", "2002", "filtro aire", "17220-PNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.52.41 AM (1).jpeg", "honda_civic_1988_empacadura_camara_12251-PM7-000.jpeg", "honda", "civic", "1988", "empacadura camara", "12251-PM7-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.41 AM (2).jpeg", "honda_civic_1996_empacadura_camara_12251-P2J-004.jpeg", "honda", "civic", "1996", "empacadura camara", "12251-P2J-004"),
    @("WhatsApp Image 2026-04-17 at 11.52.41 AM.jpeg", "honda_civic_1988_empacadura_camara_12251-PM7-000_2.jpeg", "honda", "civic", "1988", "empacadura camara", "12251-PM7-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.42 AM (1).jpeg", "honda_crv_2002_tensor_correa_31170-PNA-003.jpeg", "honda", "cr-v", "2002", "tensor correa alternador", "31170-PNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.52.42 AM (2).jpeg", "honda_civic_2001_tensor_correa_31170-PNA-003.jpeg", "honda", "civic", "2001", "tensor correa alternador", "31170-PNA-003"),
    @("WhatsApp Image 2026-04-17 at 11.52.42 AM.jpeg", "honda_civic_1996_punta_tripoide_44011-ST7-950.jpeg", "honda", "civic", "1996", "punta de tripoide", "44011-ST7-950"),
    @("WhatsApp Image 2026-04-17 at 11.52.43 AM (1).jpeg", "honda_civic_1992_manguera_agua_19508-P08-000.jpeg", "honda", "civic", "1992", "manguera agua", "19508-P08-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.43 AM (2).jpeg", "honda_crv_2007_empacadura_valvulas_12341-RTA-000.jpeg", "honda", "cr-v", "2007", "empacadura tapa valvulas", "12341-RTA-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.43 AM.jpeg", "honda_civic_2001_terminal_axial_53010-S5A-003.jpeg", "honda", "civic", "2001", "terminal axial", "53010-S5A-003"),
    @("WhatsApp Image 2026-04-17 at 11.52.44 AM (1).jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033_2.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.52.44 AM (2).jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033_3.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.52.44 AM.jpeg", "honda_crv_2007_empacadura_valvulas_12341-RTA-000_2.jpeg", "honda", "cr-v", "2007", "empacadura tapa valvulas", "12341-RTA-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.45 AM (1).jpeg", "honda_civic_2001_soporte_derecho_50820-S5A-A04.jpeg", "honda", "civic", "2001", "soporte motor derecho", "50820-S5A-A04"),
    @("WhatsApp Image 2026-04-17 at 11.52.45 AM (2).jpeg", "honda_civic_2012_soporte_derecho_50820-TS6-H01.jpeg", "honda", "civic", "2012", "soporte motor derecho", "50820-TS6-H01"),
    @("WhatsApp Image 2026-04-17 at 11.52.45 AM (3).jpeg", "honda_civic_1996_soporte_izquierdo_50805-S04-000.jpeg", "honda", "civic", "1996", "soporte motor izquierdo", "50805-S04-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.45 AM.jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033_4.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.52.46 AM (1).jpeg", "honda_civic_2012_soporte_derecho_50820-TS6-H01_2.jpeg", "honda", "civic", "2012", "soporte motor derecho", "50820-TS6-H01"),
    @("WhatsApp Image 2026-04-17 at 11.52.46 AM (2).jpeg", "honda_civic_2012_tanque_expansion_19101-RX0-A00.jpeg", "honda", "civic", "2012", "tanque de expansión", "19101-RX0-A00"),
    @("WhatsApp Image 2026-04-17 at 11.52.46 AM.jpeg", "honda_accord_2008_soporte_delantero_50830-TA0-A01.jpeg", "honda", "accord", "2008", "soporte motor delantero", "50830-TA0-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.47 AM (1).jpeg", "honda_civic_2012_soporte_inferior_50890-TR0-A81.jpeg", "honda", "civic", "2012", "soporte motor inferior", "50890-TR0-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.47 AM (2).jpeg", "honda_civic_2012_soporte_inferior_50890-TR0-A81_2.jpeg", "honda", "civic", "2012", "soporte motor inferior", "50890-TR0-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.47 AM (3).jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033_5.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.52.47 AM.jpeg", "honda_civic_2012_soporte_inferior_50890-TR0-A81_3.jpeg", "honda", "civic", "2012", "soporte motor inferior", "50890-TR0-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.48 AM (1).jpeg", "honda_civic_2012_soporte_derecho_50820-TS6-H01_3.jpeg", "honda", "civic", "2012", "soporte motor derecho", "50820-TS6-H01"),
    @("WhatsApp Image 2026-04-17 at 11.52.48 AM (2).jpeg", "honda_civic_2006_soporte_derecho_50820-SNA-033_6.jpeg", "honda", "civic", "2006", "soporte motor derecho", "50820-SNA-033"),
    @("WhatsApp Image 2026-04-17 at 11.52.48 AM.jpeg", "honda_accord_2008_soporte_delantero_50830-TA0-A01_2.jpeg", "honda", "accord", "2008", "soporte motor delantero", "50830-TA0-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (1).jpeg", "honda_civic_2006_soporte_izquierdo_50850-SNA-A81.jpeg", "honda", "civic", "2006", "soporte motor izquierdo", "50850-SNA-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (2).jpeg", "honda_civic_2001_manguera_aire_17228-PLM-000.jpeg", "honda", "civic", "2001", "manguera purificador aire", "17228-PLM-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (3).jpeg", "honda_civic_2001_manguera_aire_17228-PLM-000_2.jpeg", "honda", "civic", "2001", "manguera purificador aire", "17228-PLM-000"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (4).jpeg", "honda_civic_1996_soporte_trasero_50810-S04-J82.jpeg", "honda", "civic", "1996", "soporte motor trasero", "50810-S04-J82"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (5).jpeg", "honda_civic_2006_soporte_izquierdo_50850-SNA-A81_2.jpeg", "honda", "civic", "2006", "soporte motor izquierdo", "50850-SNA-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM (6).jpeg", "honda_civic_2012_soporte_inferior_50890-TR0-A81_4.jpeg", "honda", "civic", "2012", "soporte motor inferior", "50890-TR0-A81"),
    @("WhatsApp Image 2026-04-17 at 11.52.49 AM.jpeg", "honda_accord_2008_soporte_delantero_50830-TA0-A01_3.jpeg", "honda", "accord", "2008", "soporte motor delantero", "50830-TA0-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.50 AM (1).jpeg", "honda_civic_2016_soporte_derecho_50820-TBA-A01.jpeg", "honda", "civic", "2016", "soporte motor derecho", "50820-TBA-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.50 AM (2).jpeg", "honda_accord_2013_soporte_derecho_50820-T2F-A01.jpeg", "honda", "accord", "2013", "soporte motor derecho", "50820-T2F-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.50 AM (3).jpeg", "honda_accord_2013_soporte_derecho_50820-T2F-A01_2.jpeg", "honda", "accord", "2013", "soporte motor derecho", "50820-T2F-A01"),
    @("WhatsApp Image 2026-04-17 at 11.52.50 AM.jpeg", "honda_civic_2016_soporte_derecho_50820-TBA-A01_2.jpeg", "honda", "civic", "2016", "soporte motor derecho", "50820-TBA-A01")
)

$csv_lines = @("archivo,marca,modelo,año,repuesto,codigo,url_imagen")

foreach ($item in $data) {
    $orig = $item[0]
    $nuevo = $item[1]
    $marca = $item[2]
    $modelo = $item[3]
    $anio = $item[4]
    $repuesto = $item[5]
    $codigo = $item[6]

    $path_orig = Join-Path $origen $orig
    $path_nuevo = Join-Path $destino $nuevo

    if (Test-Path $path_orig) {
        Copy-Item -Path $path_orig -Destination $path_nuevo -Force
        $linea = "$nuevo,$marca,$modelo,$anio,$repuesto,$codigo,"
        $csv_lines += $linea
    } else {
        Write-Host "No se encontro $orig"
    }
}

$csv_lines | Out-File -FilePath $csv_path -Encoding utf8 -Force
Write-Host "Procesamiento completado. Archivo CSV generado en $csv_path"

