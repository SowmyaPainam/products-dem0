namespace demo;
entity products
{
    key Id : Integer;
    Name : String;
    Price : Decimal(9,2);
    qty : Integer;
    order : Association to orders 
}
entity orders{
    key orderId : Integer;
    orderDate : Date;
    Id : Integer;
    product : Association to products on product.Id = Id;
    Quantity : Integer;
    amount : Decimal;

}