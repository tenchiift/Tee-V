###### Class com.applovin.impl.s9 (com.applovin.impl.s9)
.class public final synthetic Lcom/applovin/impl/s9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcom/applovin/impl/s9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/s9;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/s9;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/s9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/s9;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Lcom/applovin/impl/s9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/AppLovinAdServiceImpl;

    iget-object v1, p0, Lcom/applovin/impl/s9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAdLoadListener;

    iget-object v2, p0, Lcom/applovin/impl/s9;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v0, v2, v1}, Lcom/applovin/impl/sdk/AppLovinAdServiceImpl;->f(Lcom/applovin/impl/sdk/AppLovinAdServiceImpl;Lcom/applovin/sdk/AppLovinAd;Lcom/applovin/sdk/AppLovinAdLoadListener;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/s9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;

    iget-object v1, p0, Lcom/applovin/impl/s9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/mediation/ads/a$a;

    iget-object v2, p0, Lcom/applovin/impl/s9;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/i;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;->l(Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;Lcom/applovin/impl/mediation/ads/a$a;Lcom/applovin/impl/i;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lcom/applovin/impl/s9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    iget-object v1, p0, Lcom/applovin/impl/s9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/s9;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/h4;->d(Lcom/applovin/impl/h4;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_25
        :pswitch_15
    .end packed-switch
.end method
