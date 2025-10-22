# 🧩 Desafio SQL – Views, Permissões e Triggers

Este repositório contém a resolução completa do desafio **"Personalizando acessos com Views e Criando Triggers"**, desenvolvido em **MySQL/MariaDB**.

---

## 📘 Estrutura do Projeto

```
mysql-views-triggers/
├─ README.md
├─ company_lab/
│  ├─ 01_schema.sql
│  ├─ 02_data.sql
│  ├─ 03_views.sql
│  └─ 04_users_grants.sql
└─ ecommerce_lab/
   ├─ 01_schema.sql
   ├─ 02_data.sql
   └─ 03_triggers.sql
```

---

## 🏗️ Parte 1 – Personalizando Acessos com Views

Criação de visões que atendem aos cenários propostos:

1. **vw_emp_por_depto_local** – número de empregados por departamento e localidade.  
2. **vw_departamento_gerente** – lista de departamentos e seus gerentes.  
3. **vw_proj_qtd_empregados** – projetos com maior número de empregados.  
4. **vw_proj_depto_gerente** – lista de projetos, departamentos e gerentes.  
5. **vw_emp_dependentes_gerentes** – empregados com dependentes e se são gerentes.

Além disso, foram criados usuários e permissões conforme o tipo de acesso:

- **u_gerente:** acesso às tabelas base e todas as views.  
- **u_employee:** acesso restrito apenas a views neutras.

> ⚙️ As roles `role_gerente` e `role_employee` foram utilizadas para definir os privilégios de acesso.

---

## 🛒 Parte 2 – Triggers (E-commerce)

Implementação de gatilhos de auditoria para um cenário de e-commerce.

### 🔹 Tabelas principais
- `users` e `users_audit`
- `collaborators` e `collaborators_audit`

### 🔹 Gatilhos criados
1. **trg_before_delete_user** – salva dados no `users_audit` antes da exclusão.  
2. **trg_before_update_collaborator_salary** – audita mudanças no salário base.  
3. **trg_after_insert_collaborator** – registra novas contratações.

---

## 🚀 Execução

Para criar e testar todas as partes:

```bash
source company_lab/01_schema.sql
source company_lab/02_data.sql
source company_lab/03_views.sql
source ompany_lab/04_users_grants.sql

source ecommerce_lab/01_schema.sql
source ecommerce_lab/02_data.sql
source ecommerce_lab/03_triggers.sql
```

---

## ✅ Checklist do Desafio

- [x] Criação completa do banco `company_lab`  
- [x] 5 views criadas e funcionando  
- [x] Roles e permissões aplicadas (compatível com MariaDB)  
- [x] Triggers `before delete`, `before update` e `after insert` implementados  
- [x] Testes de auditoria executados com sucesso

---

## 🧠 Observações Técnicas

- Compatível com **MariaDB**.  
- Segue boas práticas de modelagem, auditoria e segurança.

---

📍 **Autor:** Arthur Gonçalves
📅 **Data:** Outubro/2025  
📚 **Banco de Dados:** MySQL / MariaDB 10+
