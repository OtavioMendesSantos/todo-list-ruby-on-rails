FROM ruby:3.2.2-slim

# Instala dependências do sistema
RUN apt-get update -qq && apt-get install -y \
    build-essential \
    libpq-dev \
    curl \
    git \
    && rm -rf /var/lib/apt/lists/*

# Define o diretório de trabalho
WORKDIR /app

# Copia o Gemfile e Gemfile.lock (se existir)
COPY Gemfile* ./

# Instala as gems
RUN bundle install

# Copia o restante da aplicação
COPY . .

# Script de entrypoint para lidar com o server.pid
COPY entrypoint.sh /usr/bin/
RUN chmod +x /usr/bin/entrypoint.sh
ENTRYPOINT ["entrypoint.sh"]

EXPOSE 3000

# Inicia o servidor Rails
CMD ["rails", "server", "-b", "0.0.0.0"]
