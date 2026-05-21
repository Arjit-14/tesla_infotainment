pragma Singleton

import QtQuick 2.15
import QtPositioning

QtObject {
    property var destinations: Object.keys(savedRoutes)

    property var savedRoutes: ({
            "Cubbon Park": [
                // Segment 1: Hosur Road (Christ University to Dairy Circle)
                QtPositioning.coordinate(12.9344, 77.6057),
                QtPositioning.coordinate(12.9348, 77.6052),
                QtPositioning.coordinate(12.9353, 77.6046),
                QtPositioning.coordinate(12.9358, 77.6040),
                QtPositioning.coordinate(12.9364, 77.6033),
                QtPositioning.coordinate(12.9369, 77.6027),
                QtPositioning.coordinate(12.9373, 77.6022), // Dairy Circle Flyover

                // Segment 2: Hosur Road North (Dairy Circle to Adugodi)
                QtPositioning.coordinate(12.9380, 77.6022),
                QtPositioning.coordinate(12.9388, 77.6022),
                QtPositioning.coordinate(12.9395, 77.6022),
                QtPositioning.coordinate(12.9403, 77.6023),
                QtPositioning.coordinate(12.9411, 77.6023),
                QtPositioning.coordinate(12.9419, 77.6023),
                QtPositioning.coordinate(12.9427, 77.6023), // Adugodi Junction

                // Segment 3: Hosur Road North (Adugodi to Richmond Town/Johnson Market)
                QtPositioning.coordinate(12.9436, 77.6022),
                QtPositioning.coordinate(12.9446, 77.6021),
                QtPositioning.coordinate(12.9456, 77.6020),
                QtPositioning.coordinate(12.9466, 77.6018),
                QtPositioning.coordinate(12.9475, 77.6017),
                QtPositioning.coordinate(12.9482, 77.6016), // Johnson Market Area
                QtPositioning.coordinate(12.9495, 77.6015),
                QtPositioning.coordinate(12.9508, 77.6013),
                QtPositioning.coordinate(12.9521, 77.6012),
                QtPositioning.coordinate(12.9531, 77.6011),
                QtPositioning.coordinate(12.9541, 77.6009),

                // Segment 4: Approaching Richmond Circle
                QtPositioning.coordinate(12.9556, 77.6007),
                QtPositioning.coordinate(12.9571, 77.6005),
                QtPositioning.coordinate(12.9586, 77.6002),
                QtPositioning.coordinate(12.9602, 77.6000),
                QtPositioning.coordinate(12.9615, 77.5997),
                QtPositioning.coordinate(12.9628, 77.5994),
                QtPositioning.coordinate(12.9642, 77.5991), // Richmond Circle Entry

                // Segment 5: Kasturba Road (Richmond Circle to Cubbon Park)
                QtPositioning.coordinate(12.9648, 77.5987),
                QtPositioning.coordinate(12.9654, 77.5982),
                QtPositioning.coordinate(12.9660, 77.5978),
                QtPositioning.coordinate(12.9666, 77.5973),
                QtPositioning.coordinate(12.9673, 77.5968), // Near Kanteerava Stadium
                QtPositioning.coordinate(12.9680, 77.5965),
                QtPositioning.coordinate(12.9687, 77.5961),
                QtPositioning.coordinate(12.9694, 77.5958),
                QtPositioning.coordinate(12.9701, 77.5955),
                QtPositioning.coordinate(12.9710, 77.5951),
                QtPositioning.coordinate(12.9720, 77.5947),
                QtPositioning.coordinate(12.9734, 77.5943), // Visvesvaraya Museum
                QtPositioning.coordinate(12.9740, 77.5940),
                QtPositioning.coordinate(12.9745, 77.5938),
                QtPositioning.coordinate(12.9751, 77.5935),
                QtPositioning.coordinate(12.9757, 77.5933)  // Cubbon Park Gates
            ],

            "Lalbagh": [
                // Segment 1: Hosur Road to Dairy Circle
                QtPositioning.coordinate(12.9344, 77.6057),
                QtPositioning.coordinate(12.9348, 77.6052),
                QtPositioning.coordinate(12.9353, 77.6046),
                QtPositioning.coordinate(12.9358, 77.6040),
                QtPositioning.coordinate(12.9364, 77.6033),
                QtPositioning.coordinate(12.9369, 77.6027),
                QtPositioning.coordinate(12.9373, 77.6022), // Dairy Circle

                // Segment 2: Marigowda Road (Curving West towards NIMHANS)
                QtPositioning.coordinate(12.9376, 77.6017),
                QtPositioning.coordinate(12.9379, 77.6012),
                QtPositioning.coordinate(12.9382, 77.6007),
                QtPositioning.coordinate(12.9385, 77.6003),
                QtPositioning.coordinate(12.9388, 77.5998),
                QtPositioning.coordinate(12.9392, 77.5991),
                QtPositioning.coordinate(12.9396, 77.5984),
                QtPositioning.coordinate(12.9400, 77.5977),
                QtPositioning.coordinate(12.9404, 77.5970),
                QtPositioning.coordinate(12.9407, 77.5964), // NIMHANS Campus Curve

                // Segment 3: Marigowda Road (Continuing North-West towards Siddapura)
                QtPositioning.coordinate(12.9411, 77.5956),
                QtPositioning.coordinate(12.9415, 77.5948),
                QtPositioning.coordinate(12.9419, 77.5940),
                QtPositioning.coordinate(12.9424, 77.5932),
                QtPositioning.coordinate(12.9429, 77.5925),
                QtPositioning.coordinate(12.9434, 77.5918),
                QtPositioning.coordinate(12.9439, 77.5911),
                QtPositioning.coordinate(12.9444, 77.5905),
                QtPositioning.coordinate(12.9450, 77.5898), // Ashoka Pillar Junction Area

                // Segment 4: Siddapura Road to Lalbagh Perimeter
                QtPositioning.coordinate(12.9454, 77.5891),
                QtPositioning.coordinate(12.9458, 77.5885),
                QtPositioning.coordinate(12.9463, 77.5877),
                QtPositioning.coordinate(12.9468, 77.5869),
                QtPositioning.coordinate(12.9472, 77.5862), // Lalbagh East Wall Alignment
                QtPositioning.coordinate(12.9476, 77.5860),
                QtPositioning.coordinate(12.9480, 77.5858),
                QtPositioning.coordinate(12.9484, 77.5856),
                QtPositioning.coordinate(12.9488, 77.5854),
                QtPositioning.coordinate(12.9492, 77.5852),

                // Segment 5: Following Lalbagh Double Road Perimeter
                QtPositioning.coordinate(12.9495, 77.5851),
                QtPositioning.coordinate(12.9497, 77.5850),
                QtPositioning.coordinate(12.9499, 77.5850),
                QtPositioning.coordinate(12.9501, 77.5849),
                QtPositioning.coordinate(12.9503, 77.5849),
                QtPositioning.coordinate(12.9505, 77.5849),
                QtPositioning.coordinate(12.9507, 77.5849),
                QtPositioning.coordinate(12.9509, 77.5849),
                QtPositioning.coordinate(12.9510, 77.5849),
                QtPositioning.coordinate(12.9511, 77.5849)  // Lalbagh Double Road Gate
            ],

            "Electronic City": [
                // Segment 1: Hosur Road Southbound (Christ University to Silk Board)
                QtPositioning.coordinate(12.9344, 77.6057),
                QtPositioning.coordinate(12.9330, 77.6069),
                QtPositioning.coordinate(12.9315, 77.6082),
                QtPositioning.coordinate(12.9300, 77.6095), // Madiwala Police Station Area
                QtPositioning.coordinate(12.9285, 77.6108),
                QtPositioning.coordinate(12.9270, 77.6121),
                QtPositioning.coordinate(12.9250, 77.6140), // St. John's Hospital Checkpoint
                QtPositioning.coordinate(12.9235, 77.6152),
                QtPositioning.coordinate(12.9220, 77.6165),
                QtPositioning.coordinate(12.9200, 77.6180), // Koramangala Outpost
                QtPositioning.coordinate(12.9185, 77.6198),
                QtPositioning.coordinate(12.9175, 77.6212), // Central Silk Board Junction

                // Segment 2: Entering BETL (Elevated Tollway)
                QtPositioning.coordinate(12.9165, 77.6220),
                QtPositioning.coordinate(12.9150, 77.6232),
                QtPositioning.coordinate(12.9130, 77.6250), // Tollway Ramp Ascent
                QtPositioning.coordinate(12.9110, 77.6268),
                QtPositioning.coordinate(12.9090, 77.6285),
                QtPositioning.coordinate(12.9070, 77.6302),
                QtPositioning.coordinate(12.9050, 77.6320), // Passing Bommanahalli
                QtPositioning.coordinate(12.9030, 77.6332),
                QtPositioning.coordinate(12.9010, 77.6344),
                QtPositioning.coordinate(12.8990, 77.6356),
                QtPositioning.coordinate(12.8970, 77.6368),
                QtPositioning.coordinate(12.8950, 77.6380), // Garvebhavipalya Overpass

                // Segment 3: Mid-Tollway Cruising (Straightening South)
                QtPositioning.coordinate(12.8925, 77.6387),
                QtPositioning.coordinate(12.8900, 77.6395),
                QtPositioning.coordinate(12.8875, 77.6402),
                QtPositioning.coordinate(12.8850, 77.6410), // Kudlu Gate Flyover Section
                QtPositioning.coordinate(12.8825, 77.6420),
                QtPositioning.coordinate(12.8800, 77.6430),
                QtPositioning.coordinate(12.8775, 77.6440),
                QtPositioning.coordinate(12.8750, 77.6450), // Singasandra
                QtPositioning.coordinate(12.8725, 77.6465),
                QtPositioning.coordinate(12.8700, 77.6480),
                QtPositioning.coordinate(12.8675, 77.6495),

                // Segment 4: Approaching Electronic City
                QtPositioning.coordinate(12.8650, 77.6510), // Hosa Road Junction Below
                QtPositioning.coordinate(12.8625, 77.6532),
                QtPositioning.coordinate(12.8600, 77.6555),
                QtPositioning.coordinate(12.8575, 77.6577),
                QtPositioning.coordinate(12.8550, 77.6600), // Elevated Toll Plaza / Descent
                QtPositioning.coordinate(12.8540, 77.6611),
                QtPositioning.coordinate(12.8530, 77.6622),
                QtPositioning.coordinate(12.8520, 77.6634),
                QtPositioning.coordinate(12.8510, 77.6645),
                QtPositioning.coordinate(12.8500, 77.6657),
                QtPositioning.coordinate(12.8490, 77.6668),
                QtPositioning.coordinate(12.8480, 77.6680), // Entering Phase 1 Arterials
                QtPositioning.coordinate(12.8475, 77.6687),
                QtPositioning.coordinate(12.8470, 77.6695),
                QtPositioning.coordinate(12.8464, 77.6711)  // Infosys Drive Core Area
            ]
        })
}
