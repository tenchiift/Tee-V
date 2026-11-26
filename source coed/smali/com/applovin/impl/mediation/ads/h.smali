###### Class com.applovin.impl.mediation.ads.h (com.applovin.impl.mediation.ads.h)
.class public final synthetic Lcom/applovin/impl/mediation/ads/h;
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

    iput p1, p0, Lcom/applovin/impl/mediation/ads/h;->a:I

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/h;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/h;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Lcom/applovin/impl/mediation/ads/h;->a:I

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/h;->c:Ljava/lang/Object;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/h;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_72

    check-cast v2, Lnh/m;

    check-cast v1, Lpc/a;

    iget-object v0, v2, Lnh/m;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_16

    goto :goto_31

    :cond_16
    new-instance v3, Lnh/m$a;

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    const-wide/16 v6, 0x14

    add-long/2addr v4, v6

    invoke-direct {v3, v4, v5, v1}, Lnh/m$a;-><init>(JLpc/a;)V

    invoke-virtual {v0, v3}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v2, v2, v0}, Lnh/m;->b(Ljava/lang/Runnable;Ljava/lang/Long;)V

    :goto_31
    return-void

    :pswitch_32
    check-cast v2, Lcom/unity3d/ads/InitializationListener;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/unity3d/services/core/properties/SdkProperties;->c(Lcom/unity3d/ads/InitializationListener;Ljava/lang/String;)V

    return-void

    :pswitch_3a
    check-cast v2, Lcom/unity3d/ads/IUnityAdsInitializationListener;

    check-cast v1, Ljava/lang/Throwable;

    invoke-static {v2, v1}, Lcom/unity3d/ads/UnityAds;->d(Lcom/unity3d/ads/IUnityAdsInitializationListener;Ljava/lang/Throwable;)V

    return-void

    :pswitch_42
    check-cast v2, Lcom/applovin/impl/adview/g;

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {v2, v1}, Lcom/applovin/impl/y1;->d(Lcom/applovin/impl/adview/g;Ljava/lang/Runnable;)V

    return-void

    :pswitch_4a
    check-cast v2, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdEventListener;

    check-cast v1, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAd;

    invoke-static {v2, v1}, Lcom/applovin/impl/v2;->n(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdEventListener;Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAd;)V

    return-void

    :pswitch_52
    check-cast v2, Landroid/widget/ImageView;

    check-cast v1, Landroid/net/Uri;

    invoke-static {v1, v2}, Lcom/applovin/impl/sdk/utils/ImageViewUtils;->e(Landroid/net/Uri;Landroid/widget/ImageView;)V

    return-void

    :pswitch_5a
    check-cast v2, Lcom/applovin/impl/sdk/l;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/applovin/impl/sdk/l;->m(Lcom/applovin/impl/sdk/l;Ljava/lang/String;)V

    return-void

    :pswitch_62
    check-cast v2, Landroid/webkit/WebView;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/applovin/impl/p8;->d(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void

    :pswitch_6a
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;

    check-cast v1, Lcom/applovin/mediation/MaxAd;

    invoke-static {v2, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;->c(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;Lcom/applovin/mediation/MaxAd;)V

    return-void

    :pswitch_data_72
    .packed-switch 0x0
        :pswitch_6a
        :pswitch_62
        :pswitch_5a
        :pswitch_52
        :pswitch_4a
        :pswitch_42
        :pswitch_3a
        :pswitch_32
    .end packed-switch
.end method
