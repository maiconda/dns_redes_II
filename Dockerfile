# 1. Imagem Base: Começamos com a imagem oficial do BIND9
FROM ubuntu/bind9:latest

# 2. Instalação de Ferramentas (Opcional, mas recomendado para Labs):
# Atualiza os repositórios e instala utilitários de rede (ping, dig) e editor de texto (nano)
# Isso ajuda muito se tivermos erros e precisarmos de entrar no contentor para testar.
RUN apt-get update && apt-get install -y \
    dnsutils \
    iputils-ping \
    nano \
    && rm -rf /var/lib/apt/lists/*

# 3. Copiar as Configurações:
# Substituímos o ficheiro de configuração local do BIND pelo nosso
COPY config/named.conf.local /etc/bind/named.conf.local
COPY config/named.conf.options /etc/bind/named.conf.options

# Copiamos os ficheiros de zona (A nossa "Agenda de Contatos")
# NOTA: Estes dois ficheiros abaixo ainda não existem, vamos criá-los a seguir.
COPY config/db.angelcorp.com.br /etc/bind/db.angelcorp.com.br
COPY config/db.10.0.0 /etc/bind/db.10.0.0