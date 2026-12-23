```bash
kubectl create namespace hegit  # falls noch nicht vorhanden

htpasswd -c .htpasswd git
kubectl -n hegit create secret generic git-htpasswd \
  --from-file=.htpasswd=.htpasswd
rm .htpasswd
```