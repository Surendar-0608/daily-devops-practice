# Day 1 - Linux File Permissions

## Commands practiced

### 1. Check permissions
ls -l
- Shows permissions in format: rwxr-xr-x
- r=read, w=write, x=execute
- Order: owner | group | others

### 2. Change permissions - chmod
chmod 755 filename.sh
- 7 = owner (rwx)
- 5 = group (r-x)
- 5 = others (r-x)

chmod u+x script.sh    # add execute for owner
chmod g-w file.txt     # remove write for group
chmod o=r file.txt     # set others to read only

### 3. Change ownership - chown
chown user:group filename
chown suren:suren daily-devops-practice/

### 4. Numeric permission reference
4 = read
2 = write
1 = execute
(add them up: 7=rwx, 6=rw-, 5=r-x, 4=r--)

## Notes
- Default file permission: 644
- Default folder permission: 755
- Only owner or root can chmod/chown a file

