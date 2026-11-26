###### Class com.applovin.impl.mediation.ads.m (com.applovin.impl.mediation.ads.m)
.class public final synthetic Lcom/applovin/impl/mediation/ads/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Lcom/applovin/mediation/MaxAd;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lcom/applovin/mediation/MaxAd;I)V
    .registers 4

    iput p3, p0, Lcom/applovin/impl/mediation/ads/m;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/ads/m;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/m;->c:Lcom/applovin/mediation/MaxAd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/mediation/ads/m;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/m;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/m;->c:Lcom/applovin/mediation/MaxAd;

    check-cast v1, Lcom/applovin/impl/d3;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;->c(Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;Lcom/applovin/impl/d3;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/m;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxNativeAdLoaderImpl$c;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/m;->c:Lcom/applovin/mediation/MaxAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/ads/MaxNativeAdLoaderImpl$c;->a(Lcom/applovin/impl/mediation/ads/MaxNativeAdLoaderImpl$c;Lcom/applovin/mediation/MaxAd;)V

    return-void

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_11
    .end packed-switch
.end method
