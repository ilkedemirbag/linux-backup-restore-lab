
# Linux Backup and Restore Lab

I backed up a sample HTML page on Ubuntu Server, restored it to a
separate directory, and compared it with the original.

## Reproduce the test

```bash
tar -czf site-backup.tar.gz index.html
tar -tzf site-backup.tar.gz
mkdir -p restored
tar -xzf site-backup.tar.gz -C restored
cmp index.html restored/index.html
echo $?
```

## Test result

The archive contained `index.html`. After restoration, `cmp` returned
exit code `0`, confirming that the files were byte-for-byte identical.

This test covers a local file restore inside one Ubuntu VM.
