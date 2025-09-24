FROM node:10

WORKDIR /usr/src/app

# package.json と tsconfig.json をコピー
COPY package.json tsconfig.json ./

# ts-node も一緒にインストール
RUN npm install --save-dev ts-node

# 依存関係インストール
RUN npm install

# ソースをコピー
COPY src ./src

# デフォルトで ts-node を実行できるようにする
ENTRYPOINT ["npx", "ts-node"]