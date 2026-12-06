//------------------------------------------------
//	Add unique constraints
//------------------------------------------------

CREATE CONSTRAINT artist_id_unique IF NOT EXISTS
FOR (a:Artist)
REQUIRE a.artistId IS UNIQUE;

CREATE CONSTRAINT artwork_id_unique IF NOT EXISTS
FOR (aw:Artwork)
REQUIRE aw.artworkId IS UNIQUE;

CREATE CONSTRAINT subject_id_unique IF NOT EXISTS
FOR (s:Subject)
REQUIRE s.subjectId IS UNIQUE;

CREATE CONSTRAINT medium_id_unique IF NOT EXISTS
FOR (m:Medium)
REQUIRE m.mediumId IS UNIQUE;

//------------------------------------------------
//	Create Artists nodes 
//------------------------------------------------

MERGE (a: Artist {artistId: "A1"})
SET a.name = "Diane Arbus"
SET a.gender = "Female"
SET a.birthplace = "New York";

MERGE (a: Artist {artistId: "A2"})
SET a.name = "Helen Frankenthaler"
SET a.gender = "Female"
SET a.birthplace = "New York";

MERGE (a: Artist {artistId: "A3"})
SET a.name = "Robert Mapplethorpe"
SET a.gender = "Male"
SET a.birthplace = "New York";

MERGE (a: Artist {artistId: "A4"})
SET a.name = "Sir Edward Coley Burne-Jones, Bt"
SET a.gender = "Male"
SET a.birthplace = "London";

MERGE (a: Artist {artistId: "A5"})
SET a.name = "Joseph Mallord William Turner"
SET a.gender = "Female"
SET a.birthplace = "London";


//------------------------------------------------
//	Create Artworks nodes
//------------------------------------------------

MERGE (aw:Artwork {artworkId: "AW1"})
SET aw.title = "Bishop by the Sea, Santa Barbara, Cal. 1964";

MERGE (aw:Artwork {artworkId: "AW2"})
SET aw.title = "Albino Sword Swallower at a Carnival, Md. 1970";

MERGE (aw:Artwork {artworkId: "AW3"})
SET aw.title = "Honey";

MERGE (aw:Artwork {artworkId: "AW4"})
SET aw.title = "Patti Smith";

MERGE (aw:Artwork {artworkId: "AW5"})
SET aw.title = "Smutty";

MERGE (aw:Artwork {artworkId: "AW6"})
SET aw.title = "Marianne Faithfull";

MERGE (aw:Artwork {artworkId: "AW7"})
SET aw.title = "A Young Man in Curlers at Home on West 20th Street, N.Y.C. 1966";

MERGE (aw:Artwork {artworkId: "AW8"})
SET aw.title = "The King and Queen of a Senior Citizen’s Dance, N.Y.C. 1970";

MERGE (aw:Artwork {artworkId: "AW9"})
SET aw.title = "42nd Street Movie Theatre Audience, N.Y.C. 1958";

MERGE (aw:Artwork {artworkId: "AW10"})
SET aw.title = "Henry Geldzahler";

MERGE (aw:Artwork {artworkId: "AW11"})
SET aw.title = "Brice Marden";

MERGE (aw:Artwork {artworkId: "AW12"})
SET aw.title = "Clothespinned Mouth";

MERGE (aw:Artwork {artworkId: "AW13"})
SET aw.title = "Study for Tile of the ‘Story of Beauty and the Beast’. Verso: Study for ‘Wine of Circe’";

MERGE (aw:Artwork {artworkId: "AW14"})
SET aw.title = "Folly Bridge and Bacon’s Tower, Oxford";

MERGE (aw:Artwork {artworkId: "AW15"})
SET aw.title = "A Sailing Boat";

MERGE (aw:Artwork {artworkId: "AW16"})
SET aw.title = "Eton College from the River";

MERGE (aw:Artwork {artworkId: "AW17"})
SET aw.title = "The Hot Wells, Clifton";

MERGE (aw:Artwork {artworkId: "AW18"})
SET aw.title = "Study of a Cloudy Sunset Sky over Dark Sea, with a Ship in Sunlight";

MERGE (aw:Artwork {artworkId: "AW19"})
SET aw.title = "Westminster Bridge, with the Abbey Seen across the River";

MERGE (aw:Artwork {artworkId: "AW20"})
SET aw.title = "Sunset at Sea, with a Lighthouse and Ship";

//------------------------------------------------
//	Create Subject nodes
//------------------------------------------------

MERGE (s: Subject {subjectId: "S1"})
SET s.name = "Royalty";

MERGE (s: Subject {subjectId: "S2"})
SET s.name = "Arms raised";

MERGE (s: Subject {subjectId: "S3"})
SET s.name = "Sea monsters";

MERGE (s: Subject {subjectId: "S4"})
SET s.name = "Boats";

//------------------------------------------------
//	Create Medium nodes
//------------------------------------------------

MERGE (m: Medium {mediumId: "M1"})
SET m.name = "Photograph";

MERGE (m: Medium {mediumId: "M2"})
SET m.name = "Gelatin silver print";

MERGE (m: Medium {mediumId: "M3"})
SET m.name = "Paper";

MERGE (m: Medium {mediumId: "M4"})
SET m.name = "Graphite";

MERGE (m: Medium {mediumId: "M5"})
SET m.name = "Pen";

MERGE (m: Medium {mediumId: "M6"})
SET m.name = "Ink";

MERGE (m: Medium {mediumId: "M7"})
SET m.name = "Watercolour";

MERGE (m: Medium {mediumId: "M8"})
SET m.name = "Gouache";

//------------------------------------------------
//	Add relationships (CREATED_BY)
//------------------------------------------------

MATCH (aw:Artwork {artworkId: "AW1"}), (a: Artist {artistId: "A1"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW2"}), (a: Artist {artistId: "A1"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW3"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW4"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW5"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW6"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW7"}), (a: Artist {artistId: "A1"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW8"}), (a: Artist {artistId: "A1"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW9"}), (a: Artist {artistId: "A1"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW10"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW11"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW12"}), (a: Artist {artistId: "A3"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW13"}), (a: Artist {artistId: "A4"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW14"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW15"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW16"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW17"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW18"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW19"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

MATCH (aw:Artwork {artworkId: "AW20"}), (a: Artist {artistId: "A5"})
MERGE (aw)-[r:CREATED_BY]->(a);

//------------------------------------------------
//	Add relationships (CREATED)
//------------------------------------------------

MATCH (a: Artist {artistId: "A1"}),(aw:Artwork {artworkId: "AW1"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A1"}),(aw:Artwork {artworkId: "AW2"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW3"})
MERGE (a)-[r:CREATED]->(aw);

MATCH  (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW4"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW5"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW6"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A1"}),(aw:Artwork {artworkId: "AW7"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A1"}),(aw:Artwork {artworkId: "AW8"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A1"}),(aw:Artwork {artworkId: "AW9"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW10"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW11"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A3"}),(aw:Artwork {artworkId: "AW12"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A4"}),(aw:Artwork {artworkId: "AW13"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW14"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW15"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW16"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW17"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW18"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW19"})
MERGE (a)-[r:CREATED]->(aw);

MATCH (a: Artist {artistId: "A5"}),(aw:Artwork {artworkId: "AW20"})
MERGE (a)-[r:CREATED]->(aw);

//------------------------------------------------
//	Add relationships (USES)
//------------------------------------------------

MATCH (aw:Artwork {artworkId: "AW1"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW1"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW2"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW2"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW3"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW3"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW4"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW4"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW5"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW5"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW6"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW6"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW7"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW7"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW8"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW8"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW9"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW9"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW10"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW10"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW11"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW11"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW12"}), (m: Medium {mediumId: "M1"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW12"}), (m: Medium {mediumId: "M2"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW13"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW13"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW14"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW14"}), (m: Medium {mediumId: "M5"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW14"}), (m: Medium {mediumId: "M6"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW14"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW15"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW15"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW15"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW16"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW16"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW16"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW16"}), (m: Medium {mediumId: "M8"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW17"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW17"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW17"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW18"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW18"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW18"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW18"}), (m: Medium {mediumId: "M8"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW19"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW19"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW19"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);

MATCH (aw:Artwork {artworkId: "AW20"}), (m: Medium {mediumId: "M3"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW20"}), (m: Medium {mediumId: "M4"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW20"}), (m: Medium {mediumId: "M7"})
MERGE (aw)-[r:USES]->(m);
MATCH (aw:Artwork {artworkId: "AW20"}), (m: Medium {mediumId: "M8"})
MERGE (aw)-[r:USES]->(m);

//------------------------------------------------
//	Add relationships (FEATURES)
//------------------------------------------------

MATCH (aw:Artwork {artworkId: "AW1"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW7"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW9"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW10"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW11"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW12"}), (s: Subject {subjectId: "S1"})
MERGE (aw)-[r:FEATURES]->(s);

MATCH (aw:Artwork {artworkId: "AW1"}), (s: Subject {subjectId: "S2"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW3"}), (s: Subject {subjectId: "S2"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW4"}), (s: Subject {subjectId: "S2"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW5"}), (s: Subject {subjectId: "S2"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW6"}), (s: Subject {subjectId: "S2"})
MERGE (aw)-[r:FEATURES]->(s);

MATCH (aw:Artwork {artworkId: "AW7"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW15"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW16"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW17"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW18"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW19"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);
MATCH (aw:Artwork {artworkId: "AW20"}), (s: Subject {subjectId: "S4"})
MERGE (aw)-[r:FEATURES]->(s);

