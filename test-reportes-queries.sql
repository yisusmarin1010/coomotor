-- ============================================
-- QUERIES DE PRUEBA PARA REPORTES Y ANALYTICS
-- Sistema de Regalos Navideños COOMOTOR
-- ============================================

-- 1. ESTADÍSTICAS GENERALES
-- ============================================
SELECT 
    (SELECT COUNT(*) FROM usuarios WHERE estado = 'activo' AND rol IN ('empleado', 'conductor')) as totalEmpleados,
    (SELECT COUNT(*) FROM hijos WHERE estado = 'activo') as totalHijos,
    (SELECT COUNT(*) FROM postulaciones_hijos) as totalPostulaciones,
    (SELECT COUNT(*) FROM postulaciones_hijos WHERE estado_postulacion = 'pendiente') as postulacionesPendientes,
    (SELECT COUNT(*) FROM postulaciones_hijos WHERE estado_postulacion = 'aprobada') as postulacionesAprobadas,
    (SELECT COUNT(*) FROM postulaciones_hijos WHERE estado_postulacion = 'rechazada') as postulacionesRechazadas,
    (SELECT COUNT(*) FROM postulaciones_hijos WHERE estado_postulacion = 'entregado') as regalosEntregados,
    (SELECT COUNT(*) FROM contactos) as totalContactos,
    (SELECT COUNT(*) FROM contactos WHERE estado = 'pendiente') as contactosPendientes;

-- 2. DISTRIBUCIÓN POR TIPO DE CONDUCTOR
-- ============================================
SELECT 
    u.tipo_conductor,
    u.subtipo_conductor,
    COUNT(DISTINCT u.id) as total_empleados,
    COUNT(DISTINCT h.id) as total_hijos,
    COUNT(DISTINCT p.id) as total_postulaciones,
    COUNT(DISTINCT CASE WHEN p.estado_postulacion = 'aprobada' THEN p.id END) as postulaciones_aprobadas,
    COUNT(DISTINCT CASE WHEN p.estado_postulacion = 'entregado' THEN p.id END) as regalos_entregados,
    -- Calcular porcentaje de efectividad
    CASE 
        WHEN COUNT(DISTINCT p.id) > 0 
        THEN CAST(COUNT(DISTINCT CASE WHEN p.estado_postulacion = 'aprobada' THEN p.id END) * 100.0 / COUNT(DISTINCT p.id) AS DECIMAL(5,2))
        ELSE 0 
    END as porcentaje_efectividad
FROM usuarios u
LEFT JOIN hijos h ON u.id = h.usuario_id AND h.estado = 'activo'
LEFT JOIN postulaciones_hijos p ON h.id = p.hijo_id
WHERE u.rol IN ('empleado', 'conductor') AND u.estado = 'activo'
GROUP BY u.tipo_conductor, u.subtipo_conductor
ORDER BY total_empleados DESC;

-- 3. ESTADÍSTICAS DE EDAD DE HIJOS
-- ============================================
SELECT 
    DATEDIFF(YEAR, h.fecha_nacimiento, GETDATE()) as edad,
    COUNT(*) as cantidad,
    COUNT(CASE WHEN p.id IS NOT NULL THEN 1 END) as con_postulacion,
    COUNT(CASE WHEN p.estado_postulacion = 'aprobada' THEN 1 END) as aprobadas,
    COUNT(CASE WHEN p.estado_postulacion = 'entregado' THEN 1 END) as entregadas,
    -- Porcentaje de cobertura
    CASE 
        WHEN COUNT(*) > 0 
        THEN CAST(COUNT(CASE WHEN p.id IS NOT NULL THEN 1 END) * 100.0 / COUNT(*) AS DECIMAL(5,2))
        ELSE 0 
    END as porcentaje_cobertura
FROM hijos h
LEFT JOIN postulaciones_hijos p ON h.id = p.hijo_id
WHERE h.estado = 'activo'
GROUP BY DATEDIFF(YEAR, h.fecha_nacimiento, GETDATE())
HAVING DATEDIFF(YEAR, h.fecha_nacimiento, GETDATE()) <= 12
ORDER BY edad;

-- 4. MÉTRICAS DE TIEMPO DE RESPUESTA
-- ============================================
SELECT 
    -- Promedios
    AVG(DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion)) as promedio_horas_aprobacion,
    MIN(DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion)) as minimo_horas_aprobacion,
    MAX(DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion)) as maximo_horas_aprobacion,
    
    -- Tiempo de entrega
    AVG(DATEDIFF(HOUR, p.fecha_aprobacion, p.fecha_entrega)) as promedio_horas_entrega,
    
    -- Distribución temporal
    COUNT(CASE WHEN DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) <= 24 THEN 1 END) as aprobadas_24h,
    COUNT(CASE WHEN DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) > 24 
               AND DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) <= 48 THEN 1 END) as aprobadas_48h,
    COUNT(CASE WHEN DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) > 48 THEN 1 END) as aprobadas_mas_48h,
    
    -- Porcentajes
    CAST(COUNT(CASE WHEN DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) <= 24 THEN 1 END) * 100.0 
         / COUNT(*) AS DECIMAL(5,2)) as porcentaje_24h,
    CAST(COUNT(CASE WHEN DATEDIFF(HOUR, p.fecha_postulacion, p.fecha_aprobacion) > 48 THEN 1 END) * 100.0 
         / COUNT(*) AS DECIMAL(5,2)) as porcentaje_mas_48h
FROM postulaciones_hijos p
WHERE p.estado_postulacion IN ('aprobada', 'entregado')
AND p.fecha_aprobacion IS NOT NULL;

-- 5. TIMELINE DE POSTULACIONES (ÚLTIMOS 30 DÍAS)
-- ============================================
SELECT 
    CAST(p.fecha_postulacion AS DATE) as fecha,
    COUNT(*) as total_postulaciones,
    COUNT(CASE WHEN p.estado_postulacion = 'aprobada' THEN 1 END) as aprobadas,
    COUNT(CASE WHEN p.estado_postulacion = 'rechazada' THEN 1 END) as rechazadas,
    COUNT(CASE WHEN p.estado_postulacion = 'pendiente' THEN 1 END) as pendientes,
    COUNT(CASE WHEN p.estado_postulacion = 'entregado' THEN 1 END) as entregadas
FROM postulaciones_hijos p
WHERE p.fecha_postulacion >= DATEADD(DAY, -30, GETDATE())
GROUP BY CAST(p.fecha_postulacion AS DATE)
ORDER BY fecha DESC;

-- 6. ANALYTICS DE CONTACTOS
-- ============================================
SELECT 
    tipo_contacto,
    prioridad,
    estado,
    COUNT(*) as cantidad,
    AVG(DATEDIFF(HOUR, fecha_creacion, fecha_respuesta)) as promedio_horas_respuesta,
    -- Porcentaje del total
    CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM contactos) AS DECIMAL(5,2)) as porcentaje_total
FROM contactos
GROUP BY tipo_contacto, prioridad, estado
ORDER BY cantidad DESC;

-- 7. TOP 5 EMPLEADOS CON MÁS HIJOS
-- ============================================
SELECT TOP 5
    u.nombres + ' ' + u.apellidos as empleado,
    u.tipo_conductor,
    u.subtipo_conductor,
    COUNT(DISTINCT h.id) as total_hijos,
    COUNT(DISTINCT p.id) as total_postulaciones,
    COUNT(DISTINCT CASE WHEN p.estado_postulacion = 'aprobada' THEN p.id END) as postulaciones_aprobadas
FROM usuarios u
LEFT JOIN hijos h ON u.id = h.usuario_id AND h.estado = 'activo'
LEFT JOIN postulaciones_hijos p ON h.id = p.hijo_id
WHERE u.rol IN ('empleado', 'conductor') AND u.estado = 'activo'
GROUP BY u.id, u.nombres, u.apellidos, u.tipo_conductor, u.subtipo_conductor
ORDER BY total_hijos DESC;

-- 8. RESUMEN POR ESTADO DE POSTULACIÓN
-- ============================================
SELECT 
    estado_postulacion,
    COUNT(*) as cantidad,
    CAST(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM postulaciones_hijos) AS DECIMAL(5,2)) as porcentaje,
    MIN(fecha_postulacion) as primera_postulacion,
    MAX(fecha_postulacion) as ultima_postulacion
FROM postulaciones_hijos
GROUP BY estado_postulacion
ORDER BY cantidad DESC;

-- 9. ANÁLISIS DE COBERTURA POR TIPO DE CONDUCTOR
-- ============================================
SELECT 
    u.tipo_conductor,
    COUNT(DISTINCT u.id) as total_empleados,
    COUNT(DISTINCT h.id) as total_hijos,
    COUNT(DISTINCT CASE WHEN p.id IS NOT NULL THEN h.id END) as hijos_con_postulacion,
    -- Porcentaje de cobertura
    CASE 
        WHEN COUNT(DISTINCT h.id) > 0 
        THEN CAST(COUNT(DISTINCT CASE WHEN p.id IS NOT NULL THEN h.id END) * 100.0 / COUNT(DISTINCT h.id) AS DECIMAL(5,2))
        ELSE 0 
    END as porcentaje_cobertura,
    -- Promedio de hijos por empleado
    CASE 
        WHEN COUNT(DISTINCT u.id) > 0 
        THEN CAST(COUNT(DISTINCT h.id) * 1.0 / COUNT(DISTINCT u.id) AS DECIMAL(5,2))
        ELSE 0 
    END as promedio_hijos_por_empleado
FROM usuarios u
LEFT JOIN hijos h ON u.id = h.usuario_id AND h.estado = 'activo'
LEFT JOIN postulaciones_hijos p ON h.id = p.hijo_id
WHERE u.rol IN ('empleado', 'conductor') AND u.estado = 'activo'
GROUP BY u.tipo_conductor
ORDER BY total_empleados DESC;

-- 10. ACTIVIDAD RECIENTE (ÚLTIMOS 7 DÍAS)
-- ============================================
SELECT 
    'Nuevos Empleados' as tipo_actividad,
    COUNT(*) as cantidad,
    CAST(fecha_registro AS DATE) as fecha
FROM usuarios
WHERE fecha_registro >= DATEADD(DAY, -7, GETDATE())
AND rol IN ('empleado', 'conductor')
GROUP BY CAST(fecha_registro AS DATE)

UNION ALL

SELECT 
    'Nuevos Hijos' as tipo_actividad,
    COUNT(*) as cantidad,
    CAST(fecha_registro AS DATE) as fecha
FROM hijos
WHERE fecha_registro >= DATEADD(DAY, -7, GETDATE())
GROUP BY CAST(fecha_registro AS DATE)

UNION ALL

SELECT 
    'Nuevas Postulaciones' as tipo_actividad,
    COUNT(*) as cantidad,
    CAST(fecha_postulacion AS DATE) as fecha
FROM postulaciones_hijos
WHERE fecha_postulacion >= DATEADD(DAY, -7, GETDATE())
GROUP BY CAST(fecha_postulacion AS DATE)

ORDER BY fecha DESC, tipo_actividad;

-- ============================================
-- QUERIES DE VERIFICACIÓN
-- ============================================

-- Verificar integridad de datos
SELECT 
    'Usuarios sin hijos' as verificacion,
    COUNT(*) as cantidad
FROM usuarios u
LEFT JOIN hijos h ON u.id = h.usuario_id AND h.estado = 'activo'
WHERE u.rol IN ('empleado', 'conductor') 
AND u.estado = 'activo'
AND h.id IS NULL

UNION ALL

SELECT 
    'Hijos sin postulación' as verificacion,
    COUNT(*) as cantidad
FROM hijos h
LEFT JOIN postulaciones_hijos p ON h.id = p.hijo_id
WHERE h.estado = 'activo'
AND p.id IS NULL

UNION ALL

SELECT 
    'Postulaciones sin aprobador' as verificacion,
    COUNT(*) as cantidad
FROM postulaciones_hijos
WHERE estado_postulacion = 'aprobada'
AND aprobado_por IS NULL

UNION ALL

SELECT 
    'Hijos mayores de 12 años' as verificacion,
    COUNT(*) as cantidad
FROM hijos
WHERE DATEDIFF(YEAR, fecha_nacimiento, GETDATE()) > 12
AND estado = 'activo';

-- ============================================
-- FIN DE QUERIES DE PRUEBA
-- ============================================
