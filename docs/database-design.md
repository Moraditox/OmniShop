# Diseño de Base de Datos OmniShop

## Diagrama Entidad-Relación

```mermaid
erDiagram
    USERS ||--o{ ORDERS : places
    USERS ||--o{ REVIEWS : writes
    USERS {
        int id PK
        string username
        string email
        string password_hash
        string role
        datetime created_at
    }

    CATEGORIES ||--o{ PRODUCTS : contains
    CATEGORIES {
        int id PK
        string name
        string slug
        int parent_id FK
    }

    PRODUCTS ||--o{ ORDER_ITEMS : contains
    PRODUCTS ||--o{ REVIEWS : has
    PRODUCTS {
        int id PK
        string name
        string slug
        string description
        decimal price
        int stock
        int category_id FK
        string image_url
        boolean active
        datetime created_at
    }

    ORDERS ||--o{ ORDER_ITEMS : includes
    ORDERS {
        int id PK
        int user_id FK
        decimal total_amount
        string status
        string shipping_address
        datetime created_at
    }

    ORDER_ITEMS {
        int id PK
        int order_id FK
        int product_id FK
        int quantity
        decimal unit_price
    }

    REVIEWS {
        int id PK
        int user_id FK
        int product_id FK
        int rating
        string comment
        datetime created_at
    }
```
