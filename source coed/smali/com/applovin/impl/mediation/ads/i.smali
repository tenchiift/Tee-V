###### Class com.applovin.impl.mediation.ads.i (com.applovin.impl.mediation.ads.i)
.class public final synthetic Lcom/applovin/impl/mediation/ads/i;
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

    iput p4, p0, Lcom/applovin/impl/mediation/ads/i;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/ads/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/i;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/i;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/mediation/ads/i;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/r5;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/i;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/f5;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/i;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/e5$a;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/r5;->e(Lcom/applovin/impl/r5;Lcom/applovin/impl/f5;Lcom/applovin/impl/e5$a;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/i;->b:Ljava/lang/Object;

    check-cast v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/i;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/i;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/u4;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/p8;->b(Landroid/webkit/WebView;Ljava/lang/String;Lcom/applovin/impl/u4;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/i;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/i;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/mediation/MaxAd;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;->d(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;Lcom/applovin/impl/e3;Lcom/applovin/mediation/MaxAd;)V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_25
        :pswitch_15
    .end packed-switch
.end method
