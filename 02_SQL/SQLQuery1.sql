use Cairo_Metro


/*اعرض عدد المحطات في كل خط، مع اسم الخط*/
SELECT
    l.line_name,
    COUNT(sl.station_id) AS station_count
FROM Lines l
JOIN Station_Lines sl ON sl.line_id = l.line_id
GROUP BY l.line_id, l.line_name
ORDER BY l.line_id;


/*احسب متوسط التأخير لكل خط.*/
SELECT
    l.line_name,
    AVG(t.delay_minutes) AS average_delay
FROM Lines l
JOIN Trips t ON t.line_id = l.line_id
GROUP BY l.line_id, l.line_name;


/*اعرض المحطات التي يتجاوز إجمالي دخول الركاب إليها 50,000 راكب*/

SELECT
    s.station_id,
    s.station_ar,
    SUM(sa.passenger_entries) AS total_entries
FROM Stations s
JOIN Station_Lines sl ON sl.station_id = s.station_id
JOIN Station_Activity sa ON sa.station_line_id = sl.station_line_id
GROUP BY s.station_id, s.station_ar
HAVING SUM(sa.passenger_entries) > 50000
ORDER BY total_entries DESC;



/*اعرض اسم كل محطة والخطوط التي تخدمها باستخدام Stations وStation_Lines وLines*/
SELECT
    s.station_ar,
    s.station_en,
    l.line_name
FROM Stations s
JOIN Station_Lines sl ON sl.station_id = s.station_id
JOIN Lines l ON l.line_id = sl.line_id
ORDER BY s.station_id, l.line_id;


/*اعرض تفاصيل الحوادث مع اسم المحطة والخط المرتبطين بالنشاط الذي وقع فيه الحادث*/
SELECT
    i.incident_id,
    i.incident_type,
    i.resolution_minutes,
    s.station_ar,
    l.line_name,
    sa.date,
    sa.hour
FROM Incidents i
JOIN Station_Activity sa ON sa.activity_id = i.activity_id
JOIN Station_Lines sl ON sl.station_line_id = sa.station_line_id
JOIN Stations s ON s.station_id = sl.station_id
JOIN Lines l ON l.line_id = sl.line_id;

/*اعرض المحطات التي وقع فيها حادث واحد على الأقل*/
SELECT DISTINCT
    s.station_id,
    s.station_ar
FROM Incidents i
JOIN Station_Activity sa ON sa.activity_id = i.activity_id
JOIN Station_Lines sl ON sl.station_line_id = sa.station_line_id
JOIN Stations s ON s.station_id = sl.station_id;

