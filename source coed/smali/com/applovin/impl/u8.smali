###### Class com.applovin.impl.u8 (com.applovin.impl.u8)
.class public final synthetic Lcom/applovin/impl/u8;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Lcom/applovin/impl/v0$c;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/u8;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/v0$b;)V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/u8;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/v0;

    invoke-static {v0, p1}, Lcom/applovin/impl/v0;->a(Lcom/applovin/impl/v0;Lcom/applovin/impl/v0$b;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/u8;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/a3;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/a3;->x(Lcom/applovin/impl/a3;Lcom/applovin/impl/j5;)Landroid/os/Bundle;

    move-result-object p1

    return-object p1
.end method
