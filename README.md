# 🚀 Projeto Laravel com Docker (Essencial)

Este é um ambiente de desenvolvimento simples e essencial para rodar uma aplicação Laravel 11+, utilizando Docker Compose.

O ambiente é composto por dois containers:
* **`app`**: PHP 8.2 (FPM) com as extensões essenciais do Laravel.
* **`web`**: Nginx, servindo como web server e proxy reverso.

## Pré-requisitos

Antes de começar, garanta que você tenha os seguintes softwares instalados:
* [Docker](https://www.docker.com/products/docker-desktop/)
* [Docker Compose](https://docs.docker.com/compose/install/) (geralmente já vem com o Docker Desktop)
* [Git](https://git-scm.com/)

---

## ✅ Checklist de Instalação (Para um novo clone)

Este é o passo a passo para rodar o projeto em um novo computador (após clonar do GitHub).

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/SEU_USUARIO/SEU_PROJETO.git](https://github.com/SEU_USUARIO/SEU_PROJETO.git)
    cd SEU_PROJETO
    ```

2.  **Copie o arquivo de ambiente:**
    (O arquivo `.env` nunca vai para o GitHub, então o criamos a partir do exemplo)
    ```bash
    cp .env.example .env
    ```

3.  **Suba os containers:**
    (A primeira vez pode demorar um pouco, pois ele vai "construir" a imagem do PHP)
    ```bash
    docker-compose up -d --build
    ```

4.  **Instale as dependências do Composer:**
    (O `vendor/` também não vai para o GitHub, então precisamos instalar tudo)
    ```bash
    docker-compose exec app composer install
    ```

5.  **Crie o arquivo do Banco de Dados SQLite:**
    (O arquivo `.sqlite` também é ignorado pelo Git)
    ```bash
    docker-compose exec app touch database/database.sqlite
    ```

6.  **Corrija as Permissões (O Passo Mágico!):**
    Este é o passo mais importante. Ele dá permissão para o PHP (usuário `www-data` do container) escrever nas pastas de `storage`, `cache` e no arquivo do `database`.
    ```bash
    docker-compose exec app chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache /var/www/html/database
    docker-compose exec app chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache /var/www/html/database
    ```

7.  **Gere a Chave da Aplicação:**
    (O último passo para o Laravel funcionar)
    ```bash
    docker-compose exec app php artisan key:generate
    ```

---

## 💻 Acessando a Aplicação

Após seguir o checklist, a aplicação estará no ar e disponível no seu navegador:

➡️ **http://localhost:8000**

## 🔧 Comandos Úteis

### Rodar comandos Artisan

Para rodar qualquer comando do `artisan` (como `migrate`, `tinker`, etc.), sempre comece com `docker-compose exec app`:

```bash
# Exemplo para rodar migrações
docker-compose exec app php artisan migrate

# Exemplo para ver as rotas
docker-compose exec app php artisan route:list