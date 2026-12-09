# YChat

Исходный код в этом репозитории хранится в зашифрованном виде
(`source.tar.enc`, AES-256-CBC). Сайт собирается и публикуется на
GitHub Pages автоматически через GitHub Actions, которая расшифровывает
исходники при сборке, используя секретный ключ `ENCRYPTION_KEY`
(хранится в Settings → Secrets and variables → Actions, в самом
репозитории его нет).

## Как редактировать код локально

```bash
export ENCRYPTION_KEY=<ключ>   # тот же, что в GitHub Actions secret
./scripts/decrypt.sh           # распаковывает исходники в ./src
# ...редактируете файлы в ./src...
./scripts/encrypt.sh           # пересобирает source.tar.enc
git add source.tar.enc
git commit -m "..."
git push
```

Папка `./src` в `.gitignore` — она никогда не коммитится, в репозитории
остаётся только зашифрованный `source.tar.enc`.

Ключ `ENCRYPTION_KEY` никому не передавайте и не публикуйте — без него
расшифровать `source.tar.enc` невозможно.
