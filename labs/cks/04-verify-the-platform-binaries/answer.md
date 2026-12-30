# Verify the platform binaries: one answer

```bash
cd ~/exam-lab/cks/binaries
sha512sum -c ../checksums.txt || true
rm -f kubelet
```
On a Mac, use `shasum -a 512 -c`. Let the tool compare. Two sums that start the same are easy to misread.
