using {demo} from '../db/schema';

service productsdemoservice {

    entity products as projection on demo.products;

    @UI.HeaderInfo     : {
        TypeName      : 'order product',
        TypeNamePlural: 'orders products',
        Title         : {Value: orderId},
        Description   : {Value: product.Name}
    }
    @UI.LineItem       : [{
        $Type : 'UI.DataField',
        Value: orderId,
        Label: 'Order Id'
    },
   {Value:product.Name,Label:'product Name'}
    ]

        @UI.Facets         : [{
        $Type : 'UI.ReferenceFacet',
        Label : 'General',
        Target: '@UI.Identification'
    }]

    @UI.Identification : [
        {
            Value: orderId,
            Label: 'Order Id'
        },
        {
            Value: orderDate,
            Label: 'Order Date'
        },
        {
            Value: Quantity,
            Label: 'Quantity'
        },
        {
            Value: amount,
            Label: 'Amount'
        },

        {
            Value: Id,
            Label: 'Product Id'
        },
        {
            Value: product.Id,
            Label: 'Id'
        },
        {
            Value: product.Name,
            Label: 'Name'
        },
        {
            Value: product.Price,
            Label: 'price'
        },
        {
            Value: product.qty,
            Label: 'Quatity'
        }
    ]



    @UI.SelectionFields: [
        orderId,
        orderDate
    ]
    entity orders   as projection on demo.orders;

}
