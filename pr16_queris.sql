DELETE FROM `market`.`customers` WHERE (`id_customer` = '5');

INSERT INTO `market`.`books` (`title`, `genre`, `price`, `weight`, `pages_count`, `publish_year`, `id_author`) VALUES ('Все о даче', 'другое', '6000.00', '0.300', '300', '2022', '3');

INSERT INTO `market`.`orders` (`order_date`, `id_customer`) VALUES ('2021-05-12 14:20:47', '3');

