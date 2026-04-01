# Validation Checklist

Run this after the full bootstrap and Ansible apply.

## Command Checks

```bash
./scripts/validate.sh
```

## Interactive Checks

- cold boot works
- suspend/resume works
- external display works
- VS Code opens and can search a large repo
- Chrome video playback works
- Docker can build and run a container
- `nvidia-smi` works
- Steam launches
- Postman launches

## Recommended Smoke Tests

```bash
docker run hello-world
go version
rustc --version
python3 --version
poetry --version
java --version
ruby --version
node --version
gcc --version
g++ --version
cmake --version
terraform version
terragrunt --version
packer version
ansible --version
claude --version
code --version
nvidia-smi
```
