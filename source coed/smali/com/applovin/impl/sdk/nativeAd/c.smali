###### Class com.applovin.impl.sdk.nativeAd.c (com.applovin.impl.sdk.nativeAd.c)
.class public final synthetic Lcom/applovin/impl/sdk/nativeAd/c;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Lh5/e;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/sdk/nativeAd/c;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lc5/t0;)Lcom/google/android/exoplayer2/drm/e;
    .registers 2

    iget-object p1, p0, Lcom/applovin/impl/sdk/nativeAd/c;->a:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/exoplayer2/drm/e;

    return-object p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/sdk/nativeAd/c;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->w(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
