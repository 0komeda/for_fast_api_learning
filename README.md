# for_fast_api_learning

FastAPI の学習用プロジェクト。

## 起動

```bash
docker compose up --build
```

- 動作確認: http://localhost:8000/hello
- APIの一覧と試し打ち: http://localhost:8000/docs

Docker を使わない場合（Python 3.14 と Poetry が必要）:

```bash
poetry install
poetry run uvicorn api.main:app --reload
```

テスト: `poetry run pytest`

技術選定の理由と変更の経緯は [docs/tech-selection.md](docs/tech-selection.md) を参照。
