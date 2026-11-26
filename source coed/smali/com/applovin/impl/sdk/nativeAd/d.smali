###### Class com.applovin.impl.sdk.nativeAd.d (com.applovin.impl.sdk.nativeAd.d)
.class public final synthetic Lcom/applovin/impl/sdk/nativeAd/d;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Ld7/o$a;
.implements Lx5/i$f;


# instance fields
.field public final synthetic a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/sdk/nativeAd/d;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)I
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/sdk/nativeAd/d;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/Format;

    check-cast p1, Lx5/e;

    :try_start_6
    invoke-virtual {p1, v0}, Lx5/e;->c(Lcom/google/android/exoplayer2/Format;)Z

    move-result p1
    :try_end_a
    .catch Lx5/i$b; {:try_start_6 .. :try_end_a} :catch_b

    return p1

    :catch_b
    const/4 p1, -0x1

    return p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/sdk/nativeAd/d;->a:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->q(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/sdk/nativeAd/d;->a:Ljava/lang/Object;

    check-cast v0, Lc5/q1;

    check-cast p1, Lc5/g1$b;

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->x(Lc5/q1;I)V

    return-void
.end method
