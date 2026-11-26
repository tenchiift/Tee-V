###### Class pb.b (pb.b)
.class public final Lpb/b;
.super Llb/c;


# instance fields
.field public a:Lnb/a;


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Lkb/d;)V
    .registers 5

    iget-object p2, p0, Lpb/b;->a:Lnb/a;

    invoke-virtual {p2}, Lnb/a;->a()Lcom/google/android/gms/ads/AdRequest;

    move-result-object p2

    new-instance v0, Lpb/a;

    invoke-direct {v0}, Lpb/a;-><init>()V

    invoke-virtual {p0, p3}, Lpb/b;->c(Lkb/d;)Lcom/google/android/gms/ads/AdFormat;

    move-result-object p3

    invoke-static {p1, p3, p2, v0}, Lcom/google/android/gms/ads/query/QueryInfo;->generate(Landroid/content/Context;Lcom/google/android/gms/ads/AdFormat;Lcom/google/android/gms/ads/AdRequest;Lcom/google/android/gms/ads/query/QueryInfoGenerationCallback;)V

    return-void
.end method

.method public final b(Landroid/content/Context;Lkb/d;Lcom/unity3d/scar/adapter/common/a;Lg4/c;)V
    .registers 5

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    const/4 p4, 0x1

    if-eq p3, p4, :cond_16

    const/4 p4, 0x2

    if-eq p3, p4, :cond_13

    const/4 p4, 0x3

    if-eq p3, p4, :cond_10

    const-string p3, ""

    goto :goto_18

    :cond_10
    const-string p3, "gmaScarBiddingBannerSignal"

    goto :goto_18

    :cond_13
    const-string p3, "gmaScarBiddingRewardedSignal"

    goto :goto_18

    :cond_16
    const-string p3, "gmaScarBiddingInterstitialSignal"

    :goto_18
    invoke-virtual {p0, p1, p3, p2}, Lpb/b;->a(Landroid/content/Context;Ljava/lang/String;Lkb/d;)V

    return-void
.end method

.method public final c(Lkb/d;)Lcom/google/android/gms/ads/AdFormat;
    .registers 3

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_16

    const/4 v0, 0x2

    if-eq p1, v0, :cond_13

    const/4 v0, 0x3

    if-eq p1, v0, :cond_10

    sget-object p1, Lcom/google/android/gms/ads/AdFormat;->UNKNOWN:Lcom/google/android/gms/ads/AdFormat;

    return-object p1

    :cond_10
    sget-object p1, Lcom/google/android/gms/ads/AdFormat;->BANNER:Lcom/google/android/gms/ads/AdFormat;

    return-object p1

    :cond_13
    sget-object p1, Lcom/google/android/gms/ads/AdFormat;->REWARDED:Lcom/google/android/gms/ads/AdFormat;

    return-object p1

    :cond_16
    sget-object p1, Lcom/google/android/gms/ads/AdFormat;->INTERSTITIAL:Lcom/google/android/gms/ads/AdFormat;

    return-object p1
.end method
