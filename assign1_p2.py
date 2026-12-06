import pymongo
import re

# Set up the connection to mongod
client = pymongo.MongoClient()

# Get the tate database
db = client.tate

# Get the collections
artworks_collection = db.artworks
artists_collection = db.artists

# Display instructions
print('Please indicate your search criteria for artist')

# Display prompts and ask for inputs
prompt = input("Indicate an artist name in 'Surname, Firstname' format (e.g. Abrahams, Ivor): ")

# Store relevant artist information
artist_res=artists_collection.find_one({'mda':prompt})
artist_name = artist_res['fc']
artist_gender = artist_res['gender']
artist_birth_place = artist_res['birth']['place']['name']
artist_birth_year = artist_res['birthYear']

# Declare artist's movements string
artist_movements = ''

# If no movement is found, display "N/A"
if len(artist_res['movements']) == 0:
    artist_movements = 'N/A'
# If 1 movement is found, display the movement name
elif len(artist_res['movements']) == 1:
    artist_movements = artist_res['movements'][0]['name']
# If more than 1 movement are found, display the movement names separated by a comma and a space
else:
    mov_list = []
    for movement in artist_res['movements']:
        mov_list.append(movement['name'])
    artist_movements = ', '.join(mov_list)



# Declare a list of artwork results
artworks_res = []

# Declare artwork string
artist_artworks = ''

# For each artwork result found using information from prompt
for i in artworks_collection.find({'$and': [{"contributors.mda": prompt},
                                            {"contributors.role": {'$in': ["artist"]}}
                                            # {"contributors.role": {'$in': ["artist", "attributed to"]}}
                                            ]}):
    # Append each result to list
    artworks_res.append(i['title'])

# If no artwork is found, display "N/A"
if len(artworks_res) == 0:
    artist_artworks = 'N/A'
# If 1 artwork is found, display the artwork name
elif len(artworks_res) == 1:
    artist_artworks = artworks_res[0]
# If more than 1 artwork are found, display the artwork names separated by a return
else:
    art_list = []
    for artwork in artworks_res:
        art_list.append(artwork)
    # Since some titles are labels as "blank", "not known", ..., uncomment lines below to remove unknown titles from results
    # art_list = [artwork for artwork in art_list if not re.match(r".*blank.*",artwork)]
    # art_list = [artwork for artwork in art_list if not re.match(r".*Blank.*", artwork)]
    # art_list = [artwork for artwork in art_list if not re.match(r".*title not known.*", artwork)]
    # art_list = [artwork for artwork in art_list if not re.match(r".*inscription by Turner.*", artwork)]
    # art_list = [artwork for artwork in art_list if not re.match(r".*\?.*", artwork)]
    artist_artworks = '\n '.join(art_list)

# Display relevant information
print('\n')
print('Full name: ',artist_name)
print('Gender: ',artist_gender)
print('Birth place: ',artist_birth_place)
print('Birth year: ',artist_birth_year)
print('List of movements (N/A if none): ',artist_movements)
print("List of artworks (N/A if none): ", artist_artworks)
