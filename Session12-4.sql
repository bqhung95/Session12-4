-- Tạo bảng orders (đơn hàng)
DROP TABLE IF EXISTS s12.products CASCADE;
DROP TABLE IF EXISTS s12.orders CASCADE;
create table s12.products (
            product_id SERIAL PRIMARY KEY,
            name VARCHAR(100),
            price numeric(10,2),
            stock INT
);
create table s12.orders (
            order_id SERIAL PRIMARY KEY,
            product_id INT REFERENCES s12.products(product_id),
            quantity INT,
            total_amount NUMERIC
);

INSERT INTO s12.products (name, price, stock) VALUES
          ('Laptop Dell XPS 13', 1899.99, 50),
          ('iPhone 15 Pro Max', 1199.00, 120),
          ('Samsung Galaxy S24 Ultra', 1299.99, 85),
          ('Tai nghe Sony WH-1000XM5', 399.00, 200),
          ('Bàn phím cơ Logitech MX', 149.50, 45),
          ('Chuột không dây Razer Basilisk', 79.99, 75),
          ('Màn hình LG 27 inch 4K', 449.00, 30),
          ('Ổ cứng SSD Samsung 1TB', 129.90, 150),
          ('Loa Bluetooth JBL Charge 5', 179.00, 95),
          ('Webcam Logitech C920', 89.99, 60),
          ('Sạc dự phòng Anker 20000mAh', 49.99, 180),
          ('CPU Intel Core i9-13900K', 589.00, 25),
          ('RAM Kingston 32GB DDR5', 159.00, 40),
          ('Card đồ họa RTX 4070', 599.99, 15),
          ('USB Type-C 128GB', 19.99, 500);

select * from s12.products;





create or replace function check_total_amount_after_insert()
returns trigger as $$
declare product_price NUMERIC(10,2);
begin
    select price into product_price
    from s12.products
    where product_id = new.product_id
    for update;

    -- Kiểm tra nếu sản phẩm không tồn tại
    IF product_price IS NULL THEN
        RAISE EXCEPTION 'Sản phẩm với ID % không tồn tại', new.product_id;
    END IF;

    new.total_amount := product_price * new.quantity;

    return new;

end;
$$ language plpgsql;

create trigger trg_check_total_amount_after_insert
before insert on s12.orders
for each row
execute function check_total_amount_after_insert();

INSERT INTO s12.orders (product_id, quantity) VALUES
    (1, 20); -- Laptop Dell XPS 13

select * from s12.orders;





