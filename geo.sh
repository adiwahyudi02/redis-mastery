# Redis GEO allows you to store, query, and manipulate geospatial data like latitude and longitude.

# Add locations
GEOADD locations:stores 13.361389 38.115556 "Palermo"
GEOADD locations:stores 15.087269 37.502669 "Catania"

# Get positions
GEOPOS locations:stores "Palermo" "Catania"
# → [[13.361389338970184, 38.115556395496299], [15.087267458438873, 37.50266842333162]]

# Get distance between them (in km)
GEODIST locations:stores "Palermo" "Catania" km
# → 166.2742

# Get locations within 200 km of Palermo
GEOSEARCH locations:stores FROMLONLAT 13.361389 38.115556 BYRADIUS 200 km
# → ["Palermo", "Catania"]

# Get geohash
GEOHASH locations:stores "Palermo"
# → ["sqc8b49rny0"]
