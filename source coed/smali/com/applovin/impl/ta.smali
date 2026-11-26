###### Class com.applovin.impl.ta (com.applovin.impl.ta)
.class public final synthetic Lcom/applovin/impl/ta;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcom/applovin/impl/ta;->a:I

    iput-object p2, p0, Lcom/applovin/impl/ta;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/ta;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/ta;->a:I

    packed-switch v0, :pswitch_data_2a

    iget-object v0, p0, Lcom/applovin/impl/ta;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/g;

    iget-object v1, p0, Lcom/applovin/impl/ta;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {v0, v1}, Lcom/applovin/impl/y1;->j(Lcom/applovin/impl/adview/g;Ljava/lang/Runnable;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/ta;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/o;

    iget-object v1, p0, Lcom/applovin/impl/ta;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/o;->b(Lcom/applovin/impl/sdk/o;Ljava/lang/Long;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/ta;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/p2;

    iget-object v1, p0, Lcom/applovin/impl/ta;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/p2;->b(Lcom/applovin/impl/p2;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    nop

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method
