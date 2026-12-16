# DEFINE PATH
dir1=${PWD}

# START FRESH
rm -rf _site;

# BUILD WEBSITE
quarto render

# CLEAN UP 
cd _site; for i in $(find  ./ -name .DS_Store); do rm $i; done; cd "$dir1"

# SET CORRECT PERMISSIONS FOR ALL FILES 
for i in $(find _site -type f); do chmod 644 $i; done
for i in $(find _site -type d); do chmod 755 $i; done


# PUSH WEBSITE TO GU DOMAINS 
printf 'Would you like to push to GU domains? (y/n)? '
read answer
if [ "$answer" != "${answer#[Yy]}" ] ;then 
    # NOTE: no --delete on purpose. Older project folders (rocketecon/, nnproject/, ...) live only on the server.
    rsync -alvr _site/* normanwg@georgetown.dooo.host.reclaimhosting.com:/home/normanwg/public_html/
else
    echo NOT PUSHING TO GU DOMAINS!
fi
