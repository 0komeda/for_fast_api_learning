FROM python:3.14-slim
ENV PYTHONUNBUFFERED=1

WORKDIR /src

RUN pip install --no-cache-dir "poetry>=2,<3"

# 仮想環境は /src の外に置く（/src は手元のフォルダで上書きされるため）
ENV POETRY_VIRTUALENVS_PATH=/opt/venvs

COPY pyproject.toml poetry.lock ./
RUN poetry install --no-root

ENTRYPOINT ["poetry", "run", "uvicorn", "api.main:app", "--host", "0.0.0.0", "--reload"]
