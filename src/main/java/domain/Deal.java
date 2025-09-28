package domain;

public class Deal {
    private Long id;
    private Long typeId;
    private Long placeId;
    private Long currencyId;
    private String number;
    private String tiker;
    private String order;
    private Double quantity;
    private Double price;
    private Double totalCost;
    private String trader;
    private Double commition;

    public Deal() {}

    public Deal(Long id, Long typeId, Long placeId, Long currencyId, String number, String tiker, String order,
                Double quantity, Double price, Double totalCost, String trader, Double commition) {
        this.id = id;
        this.typeId = typeId;
        this.placeId = placeId;
        this.currencyId = currencyId;
        this.number = number;
        this.tiker = tiker;
        this.order = order;
        this.quantity = quantity;
        this.price = price;
        this.totalCost = totalCost;
        this.trader = trader;
        this.commition = commition;
    }

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getTypeId() { return typeId; }
    public void setTypeId(Long typeId) { this.typeId = typeId; }

    public Long getPlaceId() { return placeId; }
    public void setPlaceId(Long placeId) { this.placeId = placeId; }

    public Long getCurrencyId() { return currencyId; }
    public void setCurrencyId(Long currencyId) { this.currencyId = currencyId; }

    public String getNumber() { return number; }
    public void setNumber(String number) { this.number = number; }

    public String getTiker() { return tiker; }
    public void setTiker(String tiker) { this.tiker = tiker; }

    public String getOrder() { return order; }
    public void setOrder(String order) { this.order = order; }

    public Double getQuantity() { return quantity; }
    public void setQuantity(Double quantity) { this.quantity = quantity; }

    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }

    public Double getTotalCost() { return totalCost; }
    public void setTotalCost(Double totalCost) { this.totalCost = totalCost; }

    public String getTrader() { return trader; }
    public void setTrader(String trader) { this.trader = trader; }

    public Double getCommition() { return commition; }
    public void setCommition(Double commition) { this.commition = commition; }

    @Override
    public String toString() {
        return "Deal{id=" + id +
               ", typeId=" + typeId +
               ", placeId=" + placeId +
               ", currencyId=" + currencyId +
               ", number='" + number + '\'' +
               ", tiker='" + tiker + '\'' +
               ", order='" + order + '\'' +
               ", quantity=" + quantity +
               ", price=" + price +
               ", totalCost=" + totalCost +
               ", trader='" + trader + '\'' +
               ", commition=" + commition +
               '}';
    }
}
