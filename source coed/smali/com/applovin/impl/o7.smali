###### Class com.applovin.impl.o7 (com.applovin.impl.o7)
.class public Lcom/applovin/impl/o7;
.super Lcom/applovin/impl/g2;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 3

    sget-object v0, Lcom/applovin/impl/f2$b;->d:Lcom/applovin/impl/f2$b;

    invoke-direct {p0, p1, v0}, Lcom/applovin/impl/g2;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/f2$b;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/f2;)V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/applovin/impl/g2;->d(Lcom/applovin/impl/f2;Ljava/util/Map;)V

    return-void
.end method
