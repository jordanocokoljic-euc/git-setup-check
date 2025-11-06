# git-setup-check
A small script to check if you've setup Git commit signing with SSH keys
correctly.

If everything is all good it'll exit with no message, and a zero status.
Otherwise, it'll report that "Commit signing not set up correctly" and exit
with a non-zero status.

## Usage
You can clone and execute, or you can:

```sh
curl -s https://raw.githubusercontent.com/jordanocokoljic-euc/git-setup-check/refs/heads/main/git-setup-check.sh | sh
```
