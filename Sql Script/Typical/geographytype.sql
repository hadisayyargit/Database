

select *,g.GeoLocation.ToString() as geostring , g.GeoShape.ToString()  as shapestring
from Test_Hadi g


INSERT INTO AddressLocation (LocationTitle,geolocation)  
VALUES ('point_geography','point(-122.360 47.656)');  
INSERT INTO AddressLocation (LocationTitle,geolocation)  
VALUES ('point_geography',geography::STGeomFromText('point(-122.360 47.656)', 4326));  

select *,g.GeoLocation.ToString() , g.GeoShape.ToString() 
from AddressLocation g