@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for ONLINESHOP'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_ONLINESHOP_NEW
  provider contract transactional_query
  as projection on ZR_ONLINESHOP_NEW
  association [1..1] to ZR_ONLINESHOP_NEW as _BaseEntity on $projection.OrderUuid = _BaseEntity.OrderUuid
{
    key OrderUuid,
    OrderId,
    Ordereditem,
    Deliverydate,
    Creationdate,
    LocalCreatedBy,
    LocalCreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt,
    _BaseEntity
}
