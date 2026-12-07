/*
Geometry
در نوع داده ای geometry 
کره زمین یک سطح صاف به صورت دو بعدی در نظر گرفته میشود و
انحنای کره زمین در نظر گرفته نمی شود که در این حالت فاصله بین دو نقطه یک خط مستقیم است.

Geography
این نوع داده­های مکانی را با استفاده از سیستم مختصات بیضوی نمایش می­دهد
.که برای محاسبات انحنای کره زمین نیز در نظر گرفته می­شود.
پس فاصله ­ی دو نقطه ای که با این نوع داده­ای به دست میاوریم بیشتر از نوع داده­ای
geometry است زیرا انحنای کره زمین که بخشی از یک دایره است رو هم محاسبه کرده است
.

Point
LineString
Polygon
MultiPoint
MultiLineString
MultiPolygon
 

 spatial reference id:
 WGS=4326 (gps (google map))
 Web Mercator=3857  (bing)
 Local CArtesion=0  (Diagrams, geometry)


-- MultiPoint   مانند شعبات یک فروشگاه
-- MultiLineString  مانند جاده های یک شهر
--MultiPolygon  شهرهای یک استان
-- Li


*/

select geometry::STPointFromText('point(36.2605 59.6168)',0) as geometry_point_mashad
select geometry::STPolyFromText('polygon((0 0, 3 4, 9 2, 7 -1,0 0))',0) as geometry_polygon
select geometry::STLineFromText('LINESTRING(0 0, 10 10, 20 5)', 0) as geometry_lines

select geography::STGeomFromText('point(35.700000000 51.340000000)',4619) as geography_point_tehran
select geography::STPolyFromText('polygon((0 0, 3 4, 9 2, 7 -1,0 0))',4619) as geography_polygon

-- برای اینکه در spatial results روی نقشه جغرافیا هم درست نشان دهد جهت نقاط چندضلعی باید پادساعتگرد باشد
--------------------------------------------------


select *,g.GeoLocation.ToString() as geostring , g.GeoShape.ToString()  as shapestring
, g.GeoLocation.Long as longitude,g.GeoLocation.Lat as latitude
from SpatialGeoLocation g
where locationid in(5)
--where LocationName='tehran'


/*

CREATE TABLE [dbo].[SpatialGeoLocation](
	[LocationId] [int] IDENTITY(1,1) NOT NULL,
	[GeographyName] [nvarchar](50) NULL,
	[GeoLocation] [geography] NULL,
	[GeoShape] [geometry] NULL,
	[Address] [nvarchar](200) NULL,
	[Latitude] [decimal](12, 9) NULL,
	[Longitude] [decimal](12, 9) NULL)


-- geometry_point
INSERT INTO SpatialGeoLocation (GeographyName,GeoShape)  
VALUES ('point','point(10 20)');  


-- geometry_lines
INSERT INTO SpatialGeoLocation (GeographyName,GeoShape)  
VALUES ('Lines','LINESTRING(0 0, 10 10, 20 5)');  

-- geometry_shape
INSERT INTO SpatialGeoLocation (GeographyName,GeoShape)  
VALUES ('polygon',geometry::STPolyFromText('polygon((0 0, 3 4, 9 2, 7 -1,0 0))',0));  

-- geography_point_tehran
INSERT INTO SpatialGeoLocation (GeographyName,geolocation)  
VALUES ('geography_point_tehran',geography::STGeomFromText('point(35.700000000 51.340000000)',4326));  

--geography_iran
INSERT INTO SpatialGeoLocation (GeographyName,geolocation)  
VALUES ('geography_polygon_iran', geography::STPolyFromText('polygon((35.700 51.340,27.1865 56.2778, 36.2605 59.6168, 35.700 51.340))',4326)); 

*/