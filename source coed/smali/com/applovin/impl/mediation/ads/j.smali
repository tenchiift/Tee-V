###### Class com.applovin.impl.mediation.ads.j (com.applovin.impl.mediation.ads.j)
.class public final synthetic Lcom/applovin/impl/mediation/ads/j;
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

    iput p4, p0, Lcom/applovin/impl/mediation/ads/j;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/ads/j;->a:I

    packed-switch v0, :pswitch_data_6a

    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lg6/u$a;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Lg6/u;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Lg6/n;

    iget v3, v0, Lg6/u$a;->a:I

    iget-object v0, v0, Lg6/u$a;->b:Lg6/q$a;

    invoke-interface {v1, v3, v0, v2}, Lg6/u;->Y(ILg6/q$a;Lg6/n;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsShowListener;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v0, v1, v2}, Lcom/unity3d/ads/UnityAds;->a(Lcom/unity3d/ads/IUnityAdsShowListener;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :pswitch_29
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/adview/AppLovinAdViewEventListener;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/adview/AppLovinAdView;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/v2;->E(Lcom/applovin/adview/AppLovinAdViewEventListener;Lcom/applovin/sdk/AppLovinAd;Lcom/applovin/adview/AppLovinAdView;)V

    return-void

    :pswitch_39
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/l;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Landroid/widget/ImageView;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/utils/ImageViewUtils;->f(Lcom/applovin/impl/sdk/l;Landroid/graphics/Bitmap;Landroid/widget/ImageView;)V

    return-void

    :pswitch_49
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n8;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/network/e;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/sdk/AppLovinPostbackListener;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/n8;->g(Lcom/applovin/impl/n8;Lcom/applovin/impl/sdk/network/e;Lcom/applovin/sdk/AppLovinPostbackListener;)V

    return-void

    :pswitch_59
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/j;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/j;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/j;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/mediation/MaxError;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;->b(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl$b;Ljava/lang/String;Lcom/applovin/mediation/MaxError;)V

    return-void

    nop

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_59
        :pswitch_49
        :pswitch_39
        :pswitch_29
        :pswitch_19
    .end packed-switch
.end method
