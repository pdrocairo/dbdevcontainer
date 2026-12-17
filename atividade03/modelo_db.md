# Sinapse: Modelo de Dados

Plataforma de montagem de PCs e comparação de preços.
TADS · IFRN Campus Natal Central

## Identificação da equipe

- Pedro Cairo
- Savio Franca
- Ricardo Neves
- Samuel Grasso
- Julio Cesar
- Mateus Irineu

## Diagrama Relacional

```mermaid
erDiagram
    PERFIL ||--|| USUARIO : cadastra
    PERFIL ||--o{ SELECIONA : ""
    APP_DE_INTERESSE ||--o{ SELECIONA : ""
    TUTORIAL ||--|{ PASSOS : possui
    USUARIO ||--o{ ACESSA : ""
    PASSOS ||--o{ ACESSA : ""
    ITEM ||--o{ COMPOE : ""
    MONTAGEM ||--o{ COMPOE : ""
    USUARIO ||--o{ FAVORITA_ITEM : ""
    ITEM ||--o{ FAVORITA_ITEM : ""
    USUARIO ||--o{ FAVORITA_MONTAGEM : ""
    MONTAGEM ||--o{ FAVORITA_MONTAGEM : ""
    ITEM ||--o{ OFERECE : ""
    OFERTA ||--o{ OFERECE : ""
    OFERTA ||--o{ ENVIA : ""
    FORNECEDOR ||--o{ ENVIA : ""

    PERFIL {
        int id_perfil PK
        varchar tipo_perfil
        decimal orcamento_min
        decimal orcamento_max
        timestamp dt_criacao
    }
    USUARIO {
        int id_usuario PK
        varchar telefone
        varchar email
        varchar nome
        varchar cidade
        char estado
        timestamp dt_cadastro
        date dt_nasc
        int id_perfil FK
    }
    APP_DE_INTERESSE {
        int id_app PK
        text requisito
        varchar nome
        text descricao
    }
    TUTORIAL {
        int id_tutorial PK
        varchar video_link
        varchar objetivo
        varchar tema
        date data
    }
    PASSOS {
        int numero_passo PK
        text descricao
        varchar imagem
        varchar video_link
        varchar titulo
        int id_tutorial FK
    }
    ITEM {
        int id_item PK
        varchar nome
        varchar tipo
        decimal preco_total
        boolean notificar_promo
        varchar imagem
    }
    MONTAGEM {
        int id_montagem PK
        varchar nome
        text descricao
        timestamp dt_criacao
    }
    OFERTA {
        int id_oferta PK
        varchar nome
        varchar tipo
        text descricao
        decimal preco
        varchar imagem
    }
    FORNECEDOR {
        int id_fornecedor PK
        varchar nome
        varchar link_site
    }
    SELECIONA {
        int id_perfil PK, FK
        int id_app PK, FK
    }
    ACESSA {
        int id_usuario PK, FK
        int numero_passo PK, FK
    }
    COMPOE {
        int id_item PK, FK
        int id_montagem PK, FK
    }
    FAVORITA_ITEM {
        int id_usuario PK, FK
        int id_item PK, FK
    }
    FAVORITA_MONTAGEM {
        int id_usuario PK, FK
        int id_montagem PK, FK
    }
    OFERECE {
        int id_item PK, FK
        int id_oferta PK, FK
    }
    ENVIA {
        int id_oferta PK, FK
        int id_fornecedor PK, FK
    }
```

### Esquema relacional

Legenda: **PK** = chave primária, **FK** = chave estrangeira.

- PERFIL (id_perfil PK, tipo_perfil, orcamento_min, orcamento_max, dt_criacao)
- USUARIO (id_usuario PK, telefone, email, nome, cidade, estado, dt_cadastro, dt_nasc, id_perfil FK)
- APP_DE_INTERESSE (id_app PK, requisito, nome, descricao)
- TUTORIAL (id_tutorial PK, video_link, objetivo, tema, data)
- PASSOS (numero_passo PK, descricao, imagem, video_link, titulo, id_tutorial FK)
- ITEM (id_item PK, nome, tipo, preco_total, notificar_promo, imagem)
- MONTAGEM (id_montagem PK, nome, descricao, dt_criacao)
- OFERTA (id_oferta PK, nome, tipo, descricao, preco, imagem)
- FORNECEDOR (id_fornecedor PK, nome, link_site)
- SELECIONA (id_perfil PK FK, id_app PK FK)
- ACESSA (id_usuario PK FK, numero_passo PK FK)
- COMPOE (id_item PK FK, id_montagem PK FK)
- FAVORITA_ITEM (id_usuario PK FK, id_item PK FK)
- FAVORITA_MONTAGEM (id_usuario PK FK, id_montagem PK FK)
- OFERECE (id_item PK FK, id_oferta PK FK)
- ENVIA (id_oferta PK FK, id_fornecedor PK FK)

## Dicionário de Dados

São 16 tabelas: 9 entidades e 7 associativas. Os tipos seguem o mapeamento padrão dos campos do Django.

### PERFIL

Perfil de uso definido no questionário, com a faixa de orçamento do usuário.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_perfil | Identificador único do perfil | INT | PK, Identity |
| tipo_perfil | Tipo de uso (jogos, trabalho, estudos) | VARCHAR(50) | NOT NULL |
| orcamento_min | Orçamento mínimo do usuário | DECIMAL(10,2) | NOT NULL, CHECK >= 0 |
| orcamento_max | Orçamento máximo do usuário | DECIMAL(10,2) | NOT NULL, CHECK >= orcamento_min |
| dt_criacao | Data e hora de criação do perfil | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP |

Relação 1:1 com USUARIO: cada usuário cadastra um único perfil.

### USUARIO

Informações cadastrais dos usuários da plataforma.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_usuario | Identificador único do usuário | INT | PK, Identity |
| telefone | Contato telefônico do usuário | VARCHAR(15) | NULL |
| email | Endereço de correio eletrônico | VARCHAR(254) | NOT NULL |
| nome | Nome completo do usuário | VARCHAR(150) | NOT NULL |
| cidade | Cidade de residência | VARCHAR(100) | NOT NULL |
| estado | Sigla da Unidade Federativa | CHAR(2) | NOT NULL |
| dt_cadastro | Data e hora do cadastro | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP |
| dt_nasc | Data de nascimento do usuário | DATE | NOT NULL |
| id_perfil | Perfil do usuário | INT | NOT NULL, FK → PERFIL, UNIQUE |

id_perfil é FK obrigatória e única, o que garante a relação 1:1 com PERFIL.

### APP_DE_INTERESSE

Catálogo de aplicativos que o usuário pretende usar no computador.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_app | Identificador único do aplicativo | INT | PK, Identity |
| requisito | Requisitos mínimos para rodar | TEXT | NOT NULL |
| nome | Nome do aplicativo | VARCHAR(100) | NOT NULL |
| descricao | Descrição do aplicativo | TEXT | NOT NULL |

Orienta a sugestão de componentes a partir dos requisitos de cada aplicativo.

### TUTORIAL

Tutoriais de montagem e manutenção disponíveis na plataforma.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_tutorial | Identificador único do tutorial | INT | PK, Identity |
| video_link | URL do vídeo do tutorial | VARCHAR(200) | NULL |
| objetivo | Objetivo do tutorial | VARCHAR(255) | NOT NULL |
| tema | Tema geral do tutorial | VARCHAR(100) | NOT NULL |
| data | Data de publicação | DATE | NOT NULL, DEFAULT CURRENT_DATE |

Cada tutorial é composto por um ou mais registros em PASSOS.

### PASSOS

Etapas que compõem cada tutorial.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| numero_passo | Identificador único do passo | INT | PK, Identity |
| descricao | Instruções detalhadas do passo | TEXT | NOT NULL |
| imagem | Imagem ilustrativa do passo | VARCHAR(100) | NULL |
| video_link | URL de vídeo do passo | VARCHAR(200) | NULL |
| titulo | Título do passo | VARCHAR(150) | NOT NULL |
| id_tutorial | Tutorial ao qual o passo pertence | INT | NOT NULL, FK → TUTORIAL |

Relação N:1 com TUTORIAL por meio da FK obrigatória id_tutorial.

### ITEM

Componentes e produtos de hardware exibidos e comparados na plataforma.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_item | Identificador único do item | INT | PK, Identity |
| nome | Nome do item | VARCHAR(150) | NOT NULL |
| tipo | Categoria (processador, placa de vídeo) | VARCHAR(50) | NOT NULL |
| preco_total | Preço de referência do item | DECIMAL(10,2) | NOT NULL, CHECK >= 0 |
| notificar_promo | Notificação de promoção ativa | BOOLEAN | NOT NULL, DEFAULT FALSE |
| imagem | Imagem do item | VARCHAR(100) | NOT NULL |

notificar_promo indica se o usuário quer ser avisado sobre promoções do item.

### MONTAGEM

Montagens de computador criadas na plataforma.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_montagem | Identificador único da montagem | INT | PK, Identity |
| nome | Nome da montagem | VARCHAR(100) | NOT NULL |
| descricao | Descrição da montagem | TEXT | NULL |
| dt_criacao | Data e hora de criação | TIMESTAMP | NOT NULL, DEFAULT CURRENT_TIMESTAMP |

Os itens de cada montagem são registrados em COMPOE.

### OFERTA

Ofertas enviadas pelos fornecedores, usadas na comparação de preços.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_oferta | Identificador único da oferta | INT | PK, Identity |
| nome | Nome da oferta | VARCHAR(150) | NOT NULL |
| tipo | Tipo da oferta (promoção, cupom, kit) | VARCHAR(50) | NOT NULL |
| descricao | Descrição da oferta | TEXT | NOT NULL |
| preco | Preço do item nesta oferta | DECIMAL(10,2) | NOT NULL, CHECK >= 0 |
| imagem | Imagem da oferta | VARCHAR(100) | NULL |

Ligada a ITEM por meio de OFERECE e a FORNECEDOR por meio de ENVIA.

### FORNECEDOR

Lojas e fornecedores que publicam ofertas na plataforma.

| Coluna | Descrição | Tipo | Restrições |
|---|---|---|---|
| id_fornecedor | Identificador único do fornecedor | INT | PK, Identity |
| nome | Nome do fornecedor | VARCHAR(150) | NOT NULL |
| link_site | URL do site do fornecedor | VARCHAR(200) | NOT NULL, UNIQUE |

link_site aponta para a página da loja.

### Tabelas associativas (relacionamentos N:N)

Todas as colunas são INT, NOT NULL, fazem parte da PK composta e são FK para a tabela de origem, com ON DELETE CASCADE. A FK id_tutorial de PASSOS também usa ON DELETE CASCADE.

| Tabela | Colunas (PK + FK) | Registra |
|---|---|---|
| SELECIONA | id_perfil → PERFIL, id_app → APP_DE_INTERESSE | Apps escolhidos em cada perfil |
| ACESSA | id_usuario → USUARIO, numero_passo → PASSOS | Passos acessados pelo usuário |
| COMPOE | id_item → ITEM, id_montagem → MONTAGEM | Itens de cada montagem |
| FAVORITA_ITEM | id_usuario → USUARIO, id_item → ITEM | Itens favoritados pelo usuário |
| FAVORITA_MONTAGEM | id_usuario → USUARIO, id_montagem → MONTAGEM | Montagens favoritadas pelo usuário |
| OFERECE | id_item → ITEM, id_oferta → OFERTA | Ofertas disponíveis para cada item |
| ENVIA | id_oferta → OFERTA, id_fornecedor → FORNECEDOR | Fornecedor que enviou cada oferta |
