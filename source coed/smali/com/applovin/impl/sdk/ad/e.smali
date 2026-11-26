###### Class com.applovin.impl.sdk.ad.e (com.applovin.impl.sdk.ad.e)
.class public final synthetic Lcom/applovin/impl/sdk/ad/e;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Ld7/o$a;
.implements Ld7/o$b;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ld5/b$a;Le7/q;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/applovin/impl/sdk/ad/e;->a:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/sdk/ad/e;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ld7/i;)V
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/e;->a:Ljava/lang/Object;

    check-cast v0, Li5/h;

    check-cast p1, Lc5/g1$b;

    new-instance v1, Lc5/g1$c;

    invoke-direct {v1, p2}, Lc5/g1$c;-><init>(Ld7/i;)V

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->i(Lc5/g1;Lc5/g1$c;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/e;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->B(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/e;->a:Ljava/lang/Object;

    check-cast v0, Le7/q;

    check-cast p1, Ld5/b;

    invoke-interface {p1}, Ld5/b;->r0()V

    iget v0, v0, Le7/q;->a:I

    invoke-interface {p1}, Ld5/b;->l0()V

    return-void
.end method
