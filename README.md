# Tate-Art-Collection-Graph
Tate Art Collection Graph: Neo4j Data Model, Cypher Queries &amp; Artwork Recommendations | Neo4j, Graph Databases

Modelled a sample of the Tate Gallery collection as a property graph in Neo4j (5 artists, 20 artworks, plus the media and subjects linking them) and wrote Cypher queries for three typical questions, including finding watercolours that feature boats.

# CONTEXT
The brief was to build a graph from the Tate data, add whatever extra node types help, and answer questions about artists, subjects and media.

# MY ROLE
I designed the model, wrote the build script, wrote the three queries and the design document.

# WHAT I DID
• Put the artwork at the centre of the model, linked to Artist, Medium and Subject nodes by CREATED_BY, CREATED, USES and FEATURES relationships
• Stored gender and birth place on artists, so questions about them need no joins
• Split compound descriptions such as "watercolour on paper" into separate Medium nodes, so a query can match each part
• Added uniqueness constraints on all four node types before loading
• Wrote queries for: female artists born in New York; artworks featuring royalty, raised arms or sea monsters (matched subjects collected per artwork); other watercolours on paper featuring boats, excluding the one the user likes
• Documented why each node type and relationship exists

# RESULTS
• About 37 nodes: 5 artists, 20 artworks, 4 subjects, 8 media
• Q1: two artists (Diane Arbus, Helen Frankenthaler)
• Q2: 10 artworks tagged Royalty or Arms raised; none for sea monsters, as none was loaded
• Q3: 5 watercolours on paper with boats

# TECH STACK
Neo4j, Cypher, property graph modelling
