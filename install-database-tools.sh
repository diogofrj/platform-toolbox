#!/bin/bash
#by: @diogo-fernandes_enterprise @diogofrj 🐙"
set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

# Welcome Message
echo ""
echo -e "${GREEN}🗄️  Instalando ferramentas de administração de banco de dados${NC}"
echo ""
echo -e "${YELLOW}Pré-requisitos:${NC}"
echo " 1 - Java (OpenJDK 11+) - Para Liquibase"
echo " 2 - Python3 + pip - Para SQLAlchemy e outras ferramentas Python"
echo " 3 - curl + wget"
echo " 4 - unzip"
echo ""
echo -e "${YELLOW}Database Migration Tools:${NC}"
echo " 10 - Liquibase 🔄 (Database Migration Tool)"
echo " 11 - Flyway 🕊️ (Database Migration Tool)"
echo " 12 - Alembic 🐍 (Python Database Migration Tool)"
echo ""
echo -e "${YELLOW}PostgreSQL Tools:${NC}"
echo " 20 - PostgreSQL Client (psql) 🐘"
echo " 21 - pgAdmin4 🔧 (PostgreSQL Administration Tool)"
echo " 22 - pg_dump/pg_restore utilities"
echo " 23 - pgbench (PostgreSQL Benchmark Tool)"
echo " 24 - PostgREST 🌐 (REST API for PostgreSQL)"
echo ""
echo -e "${YELLOW}SQL Server Tools:${NC}"
echo " 30 - SQL Server Command Line Tools (sqlcmd) 🖥️"
echo " 31 - Azure Data Studio 📊"
echo " 32 - mssql-tools 🔧"
echo ""
echo -e "${YELLOW}MySQL/MariaDB Tools:${NC}"
echo " 40 - MySQL Client 🐬"
echo " 41 - MySQL Workbench 🎨"
echo " 42 - MariaDB Client"
echo " 43 - phpMyAdmin 🌐"
echo ""
echo -e "${YELLOW}Oracle Tools:${NC}"
echo " 50 - Oracle Instant Client 🏛️"
echo " 51 - SQLPlus"
echo ""
echo -e "${YELLOW}MongoDB Tools:${NC}"
echo " 60 - MongoDB CLI (mongosh) 🍃"
echo " 61 - MongoDB Compass 🧭"
echo " 62 - MongoDB Database Tools"
echo ""
echo -e "${YELLOW}Redis Tools:${NC}"
echo " 70 - Redis CLI 🔴"
echo " 71 - RedisInsight 👁️"
echo ""
echo -e "${YELLOW}Multi-Database Tools:${NC}"
echo " 80 - DBeaver 🦫 (Universal Database Tool)"
echo " 81 - DataGrip CLI Tools 🎯"
echo " 82 - Beekeeper Studio 🐝"
echo " 83 - TablePlus 📊"
echo ""
echo -e "${YELLOW}Database Utilities:${NC}"
echo " 90 - usql 🔗 (Universal SQL CLI)"
echo " 91 - litecli 💎 (SQLite CLI with auto-completion)"
echo " 92 - mycli 🐬 (MySQL CLI with auto-completion)"
echo " 93 - pgcli 🐘 (PostgreSQL CLI with auto-completion)"
echo " 94 - Adminer 🌐 (Web-based Database Management)"
echo " 95 - SQLite Browser 🔍"
echo ""
echo -e "${YELLOW}Opções de Instalação em Grupo:${NC}"
echo " 100 - Instalar TODOS os pré-requisitos"
echo " 101 - Instalar TODAS as ferramentas de Migration"
echo " 102 - Instalar TODAS as ferramentas PostgreSQL"
echo " 103 - Instalar TODAS as ferramentas SQL Server"
echo " 104 - Instalar TODAS as ferramentas MySQL/MariaDB"
echo " 105 - Instalar TODAS as ferramentas Oracle"
echo " 106 - Instalar TODAS as ferramentas MongoDB"
echo " 107 - Instalar TODAS as ferramentas Redis"
echo " 108 - Instalar TODAS as ferramentas Multi-Database"
echo " 109 - Instalar TODAS as Database Utilities"
echo " 999 - Instalar TODAS as ferramentas de banco de dados"
echo ""

read -p "Digite o número correspondente à sua escolha: " tool_choice

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Funções de instalação dos pré-requisitos
install_java() {
    echo -e "${GREEN}Instalando OpenJDK 11...${NC}"
    sudo apt-get update
    sudo apt-get install openjdk-11-jdk -y
    
    # Verifica a instalação
    if java -version 2>&1 | grep -q "openjdk"; then
        echo -e "${GREEN}Java instalado com sucesso!${NC}"
        java -version
    else
        echo -e "${RED}Erro na instalação do Java${NC}"
        return 1
    fi
}

install_python_prerequisites() {
    echo -e "${GREEN}Instalando Python3 e pip...${NC}"
    sudo apt-get update
    sudo apt-get install python3 python3-pip python3-venv python3-dev -y
    echo -e "${GREEN}Python3 e pip instalados com sucesso!${NC}"
}

install_curl_wget() {
    echo -e "${GREEN}Instalando curl e wget...${NC}"
    sudo apt-get install curl wget -y
    echo -e "${GREEN}curl e wget instalados com sucesso!${NC}"
}

install_unzip() {
    echo -e "${GREEN}Instalando unzip...${NC}"
    sudo apt-get install unzip -y
    echo -e "${GREEN}unzip instalado com sucesso!${NC}"
}

install_all_prerequisites() {
    echo -e "${GREEN}Instalando todos os pré-requisitos...${NC}"
    install_java
    install_python_prerequisites
    install_curl_wget
    install_unzip
    echo -e "${GREEN}Todos os pré-requisitos foram instalados com sucesso!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Database Migration Tools

install_liquibase() {
    echo -e "${GREEN}Instalando Liquibase...${NC}"
    
    # Verifica se Java está instalado
    if ! command -v java &> /dev/null; then
        echo -e "${YELLOW}Java não encontrado. Instalando Java primeiro...${NC}"
        install_java
    fi
    
    # Obtém a última versão do Liquibase
    LATEST_VERSION=$(curl -s https://api.github.com/repos/liquibase/liquibase/releases/latest | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')
    
    if [ -z "$LATEST_VERSION" ]; then
        echo -e "${RED}Erro ao obter a versão mais recente do Liquibase${NC}"
        return 1
    fi

    echo -e "${YELLOW}Baixando Liquibase versão ${LATEST_VERSION}...${NC}"
    
    # Download direto da fonte oficial
    cd /tmp
    curl -LO "https://github.com/liquibase/liquibase/releases/download/v${LATEST_VERSION}/liquibase-${LATEST_VERSION}.zip"
    
    # Cria diretório de instalação
    sudo mkdir -p /opt/liquibase
    sudo unzip "liquibase-${LATEST_VERSION}.zip" -d /opt/liquibase/
    
    # Cria link simbólico
    sudo ln -sf /opt/liquibase/liquibase /usr/local/bin/liquibase
    sudo chmod +x /usr/local/bin/liquibase
    
    # Limpa arquivos temporários
    rm -f "liquibase-${LATEST_VERSION}.zip"
    
    echo -e "${GREEN}Liquibase ${LATEST_VERSION} instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: liquibase --version${NC}"
    echo -e "${YELLOW}Documentação: https://docs.liquibase.com/${NC}"
}

install_flyway() {
    echo -e "${GREEN}Instalando Flyway...${NC}"
    
    # Verifica se Java está instalado
    if ! command -v java &> /dev/null; then
        echo -e "${YELLOW}Java não encontrado. Instalando Java primeiro...${NC}"
        install_java
    fi
    
    # Obtém a última versão do Flyway
    LATEST_VERSION=$(curl -s https://api.github.com/repos/flyway/flyway/releases/latest | grep '"tag_name":' | sed -E 's/.*"flyway-([^"]+)".*/\1/')
    
    if [ -z "$LATEST_VERSION" ]; then
        echo -e "${RED}Erro ao obter a versão mais recente do Flyway${NC}"
        return 1
    fi

    echo -e "${YELLOW}Baixando Flyway versão ${LATEST_VERSION}...${NC}"
    
    cd /tmp
    curl -LO "https://repo1.maven.org/maven2/org/flywaydb/flyway-commandline/${LATEST_VERSION}/flyway-commandline-${LATEST_VERSION}-linux-x64.tar.gz"
    
    # Extrai e instala
    sudo mkdir -p /opt/flyway
    sudo tar -xzf "flyway-commandline-${LATEST_VERSION}-linux-x64.tar.gz" -C /opt/flyway/ --strip-components=1
    
    # Cria link simbólico
    sudo ln -sf /opt/flyway/flyway /usr/local/bin/flyway
    sudo chmod +x /usr/local/bin/flyway
    
    # Limpa arquivos temporários
    rm -f "flyway-commandline-${LATEST_VERSION}-linux-x64.tar.gz"
    
    echo -e "${GREEN}Flyway ${LATEST_VERSION} instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: flyway -version${NC}"
}

install_alembic() {
    echo -e "${GREEN}Instalando Alembic...${NC}"
    
    # Verifica se Python está instalado
    if ! command -v python3 &> /dev/null; then
        echo -e "${YELLOW}Python3 não encontrado. Instalando Python3 primeiro...${NC}"
        install_python_prerequisites
    fi
    
    # Instala Alembic e SQLAlchemy
    pip3 install --user alembic sqlalchemy psycopg2-binary pymysql
    
    echo -e "${GREEN}Alembic instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: alembic --version${NC}"
}

install_all_migration_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas de Migration...${NC}"
    install_liquibase
    install_flyway
    install_alembic
    echo -e "${GREEN}Todas as ferramentas de Migration foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# PostgreSQL Tools

install_postgresql_client() {
    echo -e "${GREEN}Instalando PostgreSQL Client...${NC}"
    
    # Adiciona o repositório oficial do PostgreSQL
    sudo sh -c 'echo "deb http://apt.postgresql.org/pub/repos/apt $(lsb_release -cs)-pgdg main" > /etc/apt/sources.list.d/pgdg.list'
    wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | sudo apt-key add -
    sudo apt-get update
    
    # Instala o cliente PostgreSQL
    sudo apt-get install postgresql-client-16 postgresql-contrib -y
    
    echo -e "${GREEN}PostgreSQL Client instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: psql --version${NC}"
}

install_pgadmin4() {
    echo -e "${GREEN}Instalando pgAdmin4...${NC}"
    
    # Adiciona a chave de assinatura
    curl -fsS https://www.pgadmin.org/static/packages_pgadmin_org.pub | sudo gpg --dearmor -o /usr/share/keyrings/packages-pgadmin-org.gpg
    
    # Adiciona o repositório
    sudo sh -c 'echo "deb [signed-by=/usr/share/keyrings/packages-pgadmin-org.gpg] https://ftp.postgresql.org/pub/pgadmin/pgadmin4/apt/$(lsb_release -cs) pgadmin4 main" > /etc/apt/sources.list.d/pgadmin4.list'
    
    sudo apt update
    sudo apt install pgadmin4-desktop -y
    
    echo -e "${GREEN}pgAdmin4 instalado com sucesso!${NC}"
}

install_pg_utilities() {
    echo -e "${GREEN}Instalando utilitários PostgreSQL (pg_dump, pg_restore, etc.)...${NC}"
    
    # Instala ferramentas adicionais do PostgreSQL
    sudo apt-get install postgresql-client-common postgresql-common -y
    
    echo -e "${GREEN}Utilitários PostgreSQL instalados com sucesso!${NC}"
    echo -e "${YELLOW}Ferramentas disponíveis: pg_dump, pg_restore, createdb, dropdb, etc.${NC}"
}

install_pgbench() {
    echo -e "${GREEN}Instalando pgbench...${NC}"
    
    # pgbench geralmente vem com o postgresql-contrib
    sudo apt-get install postgresql-contrib -y
    
    echo -e "${GREEN}pgbench instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para usar: pgbench --help${NC}"
}

install_postgrest() {
    echo -e "${GREEN}Instalando PostgREST...${NC}"
    
    # Obtém a última versão do PostgREST
    LATEST_VERSION=$(curl -s https://api.github.com/repos/PostgREST/postgrest/releases/latest | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')
    
    if [ -z "$LATEST_VERSION" ]; then
        echo -e "${RED}Erro ao obter a versão mais recente do PostgREST${NC}"
        return 1
    fi

    echo -e "${YELLOW}Baixando PostgREST versão ${LATEST_VERSION}...${NC}"
    
    cd /tmp
    curl -LO "https://github.com/PostgREST/postgrest/releases/download/v${LATEST_VERSION}/postgrest-v${LATEST_VERSION}-linux-static-x64.tar.xz"
    
    # Extrai e instala
    tar -xf "postgrest-v${LATEST_VERSION}-linux-static-x64.tar.xz"
    sudo mv postgrest /usr/local/bin/
    sudo chmod +x /usr/local/bin/postgrest
    
    # Limpa arquivos temporários
    rm -f "postgrest-v${LATEST_VERSION}-linux-static-x64.tar.xz"
    
    echo -e "${GREEN}PostgREST ${LATEST_VERSION} instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: postgrest --version${NC}"
}

install_all_postgresql_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas PostgreSQL...${NC}"
    install_postgresql_client
    install_pgadmin4
    install_pg_utilities
    install_pgbench
    install_postgrest
    echo -e "${GREEN}Todas as ferramentas PostgreSQL foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# SQL Server Tools

install_sqlcmd() {
    echo -e "${GREEN}Instalando SQL Server Command Line Tools (sqlcmd)...${NC}"
    
    # Adiciona a chave de assinatura da Microsoft
    curl https://packages.microsoft.com/keys/microsoft.asc | sudo apt-key add -
    
    # Adiciona o repositório da Microsoft
    curl https://packages.microsoft.com/config/ubuntu/$(lsb_release -rs)/prod.list | sudo tee /etc/apt/sources.list.d/msprod.list
    
    sudo apt-get update
    
    # Instala as ferramentas SQL Server
    sudo ACCEPT_EULA=Y apt-get install mssql-tools18 unixodbc-dev -y
    
    # Adiciona ao PATH
    echo 'export PATH="$PATH:/opt/mssql-tools18/bin"' >> ~/.bashrc
    echo 'export PATH="$PATH:/opt/mssql-tools18/bin"' >> ~/.zshrc
    
    echo -e "${GREEN}SQL Server Command Line Tools instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: /opt/mssql-tools18/bin/sqlcmd -?${NC}"
    echo -e "${YELLOW}Execute 'source ~/.bashrc' ou reinicie o terminal para usar sqlcmd${NC}"
}

install_azure_data_studio() {
    echo -e "${GREEN}Instalando Azure Data Studio...${NC}"
    
    cd /tmp
    
    # Baixa o pacote .deb do Azure Data Studio
    curl -L https://go.microsoft.com/fwlink/?linkid=2282284 -o azuredatastudio-linux.deb
    
    # Instala o pacote
    sudo dpkg -i azuredatastudio-linux.deb || sudo apt-get install -f -y
    
    # Limpa arquivo temporário
    rm -f azuredatastudio-linux.deb
    
    echo -e "${GREEN}Azure Data Studio instalado com sucesso!${NC}"
}

install_mssql_tools() {
    echo -e "${GREEN}Instalando mssql-tools completo...${NC}"
    
    # Instala sqlcmd se ainda não estiver instalado
    install_sqlcmd
    
    # Instala ODBC driver para SQL Server
    sudo ACCEPT_EULA=Y apt-get install msodbcsql18 -y
    
    echo -e "${GREEN}mssql-tools instalado com sucesso!${NC}"
}

install_all_sqlserver_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas SQL Server...${NC}"
    install_sqlcmd
    install_azure_data_studio
    install_mssql_tools
    echo -e "${GREEN}Todas as ferramentas SQL Server foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# MySQL/MariaDB Tools

install_mysql_client() {
    echo -e "${GREEN}Instalando MySQL Client...${NC}"
    
    sudo apt-get update
    sudo apt-get install mysql-client -y
    
    echo -e "${GREEN}MySQL Client instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: mysql --version${NC}"
}

install_mysql_workbench() {
    echo -e "${GREEN}Instalando MySQL Workbench...${NC}"
    
    sudo apt-get update
    sudo apt-get install mysql-workbench -y
    
    echo -e "${GREEN}MySQL Workbench instalado com sucesso!${NC}"
}

install_mariadb_client() {
    echo -e "${GREEN}Instalando MariaDB Client...${NC}"
    
    sudo apt-get update
    sudo apt-get install mariadb-client -y
    
    echo -e "${GREEN}MariaDB Client instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: mariadb --version${NC}"
}

install_phpmyadmin() {
    echo -e "${GREEN}Instalando phpMyAdmin...${NC}"
    
    sudo apt-get update
    sudo apt-get install phpmyadmin -y
    
    echo -e "${GREEN}phpMyAdmin instalado com sucesso!${NC}"
    echo -e "${YELLOW}Configure um servidor web (Apache/Nginx) para usar o phpMyAdmin${NC}"
}

install_all_mysql_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas MySQL/MariaDB...${NC}"
    install_mysql_client
    install_mysql_workbench
    install_mariadb_client
    install_phpmyadmin
    echo -e "${GREEN}Todas as ferramentas MySQL/MariaDB foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Oracle Tools

install_oracle_instant_client() {
    echo -e "${GREEN}Instalando Oracle Instant Client...${NC}"
    
    cd /tmp
    
    # Baixa Oracle Instant Client
    wget https://download.oracle.com/otn_software/linux/instantclient/2340000/instantclient-basic-linux.x64-23.4.0.24.05.zip
    wget https://download.oracle.com/otn_software/linux/instantclient/2340000/instantclient-sqlplus-linux.x64-23.4.0.24.05.zip
    
    # Cria diretório de instalação
    sudo mkdir -p /opt/oracle
    
    # Extrai os arquivos
    sudo unzip instantclient-basic-linux.x64-23.4.0.24.05.zip -d /opt/oracle/
    sudo unzip instantclient-sqlplus-linux.x64-23.4.0.24.05.zip -d /opt/oracle/
    
    # Configura as variáveis de ambiente
    echo 'export ORACLE_HOME=/opt/oracle/instantclient_23_4' >> ~/.bashrc
    echo 'export PATH=$PATH:$ORACLE_HOME' >> ~/.bashrc
    echo 'export LD_LIBRARY_PATH=$ORACLE_HOME:$LD_LIBRARY_PATH' >> ~/.bashrc
    
    echo 'export ORACLE_HOME=/opt/oracle/instantclient_23_4' >> ~/.zshrc
    echo 'export PATH=$PATH:$ORACLE_HOME' >> ~/.zshrc
    echo 'export LD_LIBRARY_PATH=$ORACLE_HOME:$LD_LIBRARY_PATH' >> ~/.zshrc
    
    # Instala dependências
    sudo apt-get install libaio1 -y
    
    # Limpa arquivos temporários
    rm -f instantclient-*.zip
    
    echo -e "${GREEN}Oracle Instant Client instalado com sucesso!${NC}"
    echo -e "${YELLOW}Execute 'source ~/.bashrc' ou reinicie o terminal${NC}"
}

install_sqlplus() {
    echo -e "${GREEN}SQLPlus já foi instalado com o Oracle Instant Client${NC}"
    echo -e "${YELLOW}Para usar: sqlplus username/password@hostname:port/service_name${NC}"
}

install_all_oracle_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas Oracle...${NC}"
    install_oracle_instant_client
    install_sqlplus
    echo -e "${GREEN}Todas as ferramentas Oracle foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# MongoDB Tools

install_mongodb_cli() {
    echo -e "${GREEN}Instalando MongoDB CLI (mongosh)...${NC}"
    
    # Adiciona a chave pública do MongoDB
    curl -fsSL https://pgp.mongodb.com/server-7.0.asc | sudo gpg -o /usr/share/keyrings/mongodb-server-7.0.gpg --dearmor
    
    # Adiciona o repositório MongoDB
    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
    
    sudo apt-get update
    sudo apt-get install mongodb-mongosh -y
    
    echo -e "${GREEN}MongoDB CLI (mongosh) instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: mongosh --version${NC}"
}

install_mongodb_compass() {
    echo -e "${GREEN}Instalando MongoDB Compass...${NC}"
    
    cd /tmp
    
    # Baixa MongoDB Compass
    curl -L https://downloads.mongodb.com/compass/mongodb-compass_1.44.4_amd64.deb -o mongodb-compass.deb
    
    # Instala o pacote
    sudo dpkg -i mongodb-compass.deb || sudo apt-get install -f -y
    
    # Limpa arquivo temporário
    rm -f mongodb-compass.deb
    
    echo -e "${GREEN}MongoDB Compass instalado com sucesso!${NC}"
}

install_mongodb_database_tools() {
    echo -e "${GREEN}Instalando MongoDB Database Tools...${NC}"
    
    sudo apt-get install mongodb-database-tools -y
    
    echo -e "${GREEN}MongoDB Database Tools instalado com sucesso!${NC}"
    echo -e "${YELLOW}Ferramentas disponíveis: mongodump, mongorestore, mongoexport, mongoimport, etc.${NC}"
}

install_all_mongodb_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas MongoDB...${NC}"
    install_mongodb_cli
    install_mongodb_compass
    install_mongodb_database_tools
    echo -e "${GREEN}Todas as ferramentas MongoDB foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Redis Tools

install_redis_cli() {
    echo -e "${GREEN}Instalando Redis CLI...${NC}"
    
    sudo apt-get update
    sudo apt-get install redis-tools -y
    
    echo -e "${GREEN}Redis CLI instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: redis-cli --version${NC}"
}

install_redis_insight() {
    echo -e "${GREEN}Instalando RedisInsight...${NC}"
    
    cd /tmp
    
    # Baixa RedisInsight
    curl -L https://download.redislabs.com/redisinsight/latest/redisinsight-linux64.tar.gz -o redisinsight.tar.gz
    
    # Extrai e instala
    sudo mkdir -p /opt/redisinsight
    sudo tar -xzf redisinsight.tar.gz -C /opt/redisinsight/ --strip-components=1
    
    # Cria script de inicialização
    cat > /tmp/redisinsight << 'EOF'
#!/bin/bash
cd /opt/redisinsight
./redisinsight
EOF
    
    sudo mv /tmp/redisinsight /usr/local/bin/
    sudo chmod +x /usr/local/bin/redisinsight
    
    # Limpa arquivo temporário
    rm -f redisinsight.tar.gz
    
    echo -e "${GREEN}RedisInsight instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para iniciar: redisinsight${NC}"
    echo -e "${YELLOW}Acesse via browser: http://localhost:8001${NC}"
}

install_all_redis_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas Redis...${NC}"
    install_redis_cli
    install_redis_insight
    echo -e "${GREEN}Todas as ferramentas Redis foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Multi-Database Tools

install_dbeaver() {
    echo -e "${GREEN}Instalando DBeaver...${NC}"
    
    cd /tmp
    
    # Baixa DBeaver
    curl -L https://dbeaver.io/files/dbeaver-ce-latest-linux.gtk.x86_64.tar.gz -o dbeaver.tar.gz
    
    # Extrai e instala
    sudo mkdir -p /opt/dbeaver
    sudo tar -xzf dbeaver.tar.gz -C /opt/dbeaver/ --strip-components=1
    
    # Cria link simbólico
    sudo ln -sf /opt/dbeaver/dbeaver /usr/local/bin/dbeaver
    
    # Limpa arquivo temporário
    rm -f dbeaver.tar.gz
    
    echo -e "${GREEN}DBeaver instalado com sucesso!${NC}"
}

install_datagrip_cli() {
    echo -e "${GREEN}DataGrip CLI Tools não possui versão standalone gratuita${NC}"
    echo -e "${YELLOW}Considere usar DBeaver ou outras alternativas gratuitas${NC}"
}

install_beekeeper_studio() {
    echo -e "${GREEN}Instalando Beekeeper Studio...${NC}"
    
    cd /tmp
    
    # Obtém a URL da versão mais recente
    DOWNLOAD_URL=$(curl -s https://api.github.com/repos/beekeeper-studio/beekeeper-studio/releases/latest | grep '"browser_download_url.*AppImage"' | cut -d '"' -f 4)
    
    if [ -z "$DOWNLOAD_URL" ]; then
        echo -e "${RED}Erro ao obter a URL de download do Beekeeper Studio${NC}"
        return 1
    fi
    
    # Baixa o AppImage
    curl -L "$DOWNLOAD_URL" -o beekeeper-studio.AppImage
    
    # Move para /opt e torna executável
    sudo mkdir -p /opt/beekeeper-studio
    sudo mv beekeeper-studio.AppImage /opt/beekeeper-studio/
    sudo chmod +x /opt/beekeeper-studio/beekeeper-studio.AppImage
    
    # Cria script de inicialização
    cat > /tmp/beekeeper-studio << 'EOF'
#!/bin/bash
/opt/beekeeper-studio/beekeeper-studio.AppImage
EOF
    
    sudo mv /tmp/beekeeper-studio /usr/local/bin/
    sudo chmod +x /usr/local/bin/beekeeper-studio
    
    echo -e "${GREEN}Beekeeper Studio instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para iniciar: beekeeper-studio${NC}"
}

install_tableplus() {
    echo -e "${YELLOW}TablePlus não possui versão oficial para Linux${NC}"
    echo -e "${YELLOW}Considere usar DBeaver ou Beekeeper Studio como alternativas${NC}"
}

install_all_multidb_tools() {
    echo -e "${GREEN}Instalando todas as ferramentas Multi-Database...${NC}"
    install_dbeaver
    install_beekeeper_studio
    echo -e "${GREEN}Todas as ferramentas Multi-Database foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Database Utilities

install_usql() {
    echo -e "${GREEN}Instalando usql (Universal SQL CLI)...${NC}"
    
    # Obtém a última versão do usql
    LATEST_VERSION=$(curl -s https://api.github.com/repos/xo/usql/releases/latest | grep '"tag_name":' | sed -E 's/.*"v([^"]+)".*/\1/')
    
    if [ -z "$LATEST_VERSION" ]; then
        echo -e "${RED}Erro ao obter a versão mais recente do usql${NC}"
        return 1
    fi

    echo -e "${YELLOW}Baixando usql versão ${LATEST_VERSION}...${NC}"
    
    cd /tmp
    curl -LO "https://github.com/xo/usql/releases/download/v${LATEST_VERSION}/usql-${LATEST_VERSION}-linux-amd64.tar.bz2"
    
    # Extrai e instala
    tar -xjf "usql-${LATEST_VERSION}-linux-amd64.tar.bz2"
    sudo mv usql /usr/local/bin/
    sudo chmod +x /usr/local/bin/usql
    
    # Limpa arquivo temporário
    rm -f "usql-${LATEST_VERSION}-linux-amd64.tar.bz2"
    
    echo -e "${GREEN}usql ${LATEST_VERSION} instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: usql --version${NC}"
}

install_litecli() {
    echo -e "${GREEN}Instalando litecli (SQLite CLI with auto-completion)...${NC}"
    
    pip3 install --user litecli
    
    echo -e "${GREEN}litecli instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: litecli --version${NC}"
}

install_mycli() {
    echo -e "${GREEN}Instalando mycli (MySQL CLI with auto-completion)...${NC}"
    
    pip3 install --user mycli
    
    echo -e "${GREEN}mycli instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: mycli --version${NC}"
}

install_pgcli() {
    echo -e "${GREEN}Instalando pgcli (PostgreSQL CLI with auto-completion)...${NC}"
    
    pip3 install --user pgcli
    
    echo -e "${GREEN}pgcli instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para verificar a instalação: pgcli --version${NC}"
}

install_adminer() {
    echo -e "${GREEN}Instalando Adminer...${NC}"
    
    # Cria diretório para Adminer
    sudo mkdir -p /opt/adminer
    
    # Baixa a versão mais recente do Adminer
    sudo curl -L https://www.adminer.org/latest.php -o /opt/adminer/adminer.php
    
    echo -e "${GREEN}Adminer instalado com sucesso!${NC}"
    echo -e "${YELLOW}Para usar, configure um servidor web apontando para /opt/adminer/adminer.php${NC}"
    echo -e "${YELLOW}Ou use: php -S localhost:8080 -t /opt/adminer${NC}"
}

install_sqlite_browser() {
    echo -e "${GREEN}Instalando SQLite Browser...${NC}"
    
    sudo apt-get update
    sudo apt-get install sqlitebrowser -y
    
    echo -e "${GREEN}SQLite Browser instalado com sucesso!${NC}"
}

install_all_db_utilities() {
    echo -e "${GREEN}Instalando todas as Database Utilities...${NC}"
    install_usql
    install_litecli
    install_mycli
    install_pgcli
    install_adminer
    install_sqlite_browser
    echo -e "${GREEN}Todas as Database Utilities foram instaladas!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Função para instalar todas as ferramentas
install_all_db_tools() {
    echo -e "${GREEN}Instalando TODAS as ferramentas de banco de dados...${NC}"
    install_all_prerequisites
    install_all_migration_tools
    install_all_postgresql_tools
    install_all_sqlserver_tools
    install_all_mysql_tools
    install_all_oracle_tools
    install_all_mongodb_tools
    install_all_redis_tools
    install_all_multidb_tools
    install_all_db_utilities
    echo -e "${GREEN}Todas as ferramentas de banco de dados foram instaladas com sucesso!${NC}"
}

#----------------------------------------------------------------------------------------------------------------------------------------------------
# Case statement para executar as instalações
case $tool_choice in
    # Pré-requisitos
    1) install_java ;;
    2) install_python_prerequisites ;;
    3) install_curl_wget ;;
    4) install_unzip ;;

    # Database Migration Tools
    10) install_liquibase ;;
    11) install_flyway ;;
    12) install_alembic ;;

    # PostgreSQL Tools
    20) install_postgresql_client ;;
    21) install_pgadmin4 ;;
    22) install_pg_utilities ;;
    23) install_pgbench ;;
    24) install_postgrest ;;

    # SQL Server Tools
    30) install_sqlcmd ;;
    31) install_azure_data_studio ;;
    32) install_mssql_tools ;;

    # MySQL/MariaDB Tools
    40) install_mysql_client ;;
    41) install_mysql_workbench ;;
    42) install_mariadb_client ;;
    43) install_phpmyadmin ;;

    # Oracle Tools
    50) install_oracle_instant_client ;;
    51) install_sqlplus ;;

    # MongoDB Tools
    60) install_mongodb_cli ;;
    61) install_mongodb_compass ;;
    62) install_mongodb_database_tools ;;

    # Redis Tools
    70) install_redis_cli ;;
    71) install_redis_insight ;;

    # Multi-Database Tools
    80) install_dbeaver ;;
    81) install_datagrip_cli ;;
    82) install_beekeeper_studio ;;
    83) install_tableplus ;;

    # Database Utilities
    90) install_usql ;;
    91) install_litecli ;;
    92) install_mycli ;;
    93) install_pgcli ;;
    94) install_adminer ;;
    95) install_sqlite_browser ;;

    # Instalação em Grupo
    100) install_all_prerequisites ;;
    101) install_all_migration_tools ;;
    102) install_all_postgresql_tools ;;
    103) install_all_sqlserver_tools ;;
    104) install_all_mysql_tools ;;
    105) install_all_oracle_tools ;;
    106) install_all_mongodb_tools ;;
    107) install_all_redis_tools ;;
    108) install_all_multidb_tools ;;
    109) install_all_db_utilities ;;
    999) install_all_db_tools ;;
    
    *) echo -e "${RED}Opção inválida, saindo...${NC}" ;;
esac

echo ""
echo -e "${GREEN}🎉 Instalação concluída!${NC}"
echo -e "${YELLOW}Para aplicar as alterações nas variáveis de ambiente, execute:${NC}"
echo -e "${BLUE}source ~/.bashrc${NC} (para bash)"
echo -e "${BLUE}source ~/.zshrc${NC} (para zsh)"
echo ""
echo -e "${YELLOW}📚 Links úteis:${NC}"
echo -e "• Liquibase: ${BLUE}https://docs.liquibase.com/${NC}"
echo -e "• Flyway: ${BLUE}https://flywaydb.org/documentation/${NC}"
echo -e "• PostgreSQL: ${BLUE}https://www.postgresql.org/docs/${NC}"
echo -e "• MongoDB: ${BLUE}https://docs.mongodb.com/${NC}"
echo -e "• Redis: ${BLUE}https://redis.io/docs/${NC}"
echo ""
