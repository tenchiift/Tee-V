###### Class com.unity3d.ads.core.domain.BuildHeaderBiddingToken (com.unity3d.ads.core.domain.BuildHeaderBiddingToken)
.class public interface abstract Lcom/unity3d/ads/core/domain/BuildHeaderBiddingToken;
.super Ljava/lang/Object;


# virtual methods
.method public abstract invoke(ILcom/unity3d/ads/TokenConfiguration;ZLgc/d;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/unity3d/ads/TokenConfiguration;",
            "Z",
            "Lgc/d<",
            "-",
            "Lgatewayprotocol/v1/HeaderBiddingTokenOuterClass$HeaderBiddingToken;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation
.end method

###### Class com.unity3d.ads.core.domain.BuildHeaderBiddingToken.DefaultImpls (com.unity3d.ads.core.domain.BuildHeaderBiddingToken$DefaultImpls)
.class public final Lcom/unity3d/ads/core/domain/BuildHeaderBiddingToken$DefaultImpls;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static synthetic invoke$default(Lcom/unity3d/ads/core/domain/BuildHeaderBiddingToken;ILcom/unity3d/ads/TokenConfiguration;ZLgc/d;ILjava/lang/Object;)Ljava/lang/Object;
    .registers 7

    if-nez p6, :cond_11

    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_7

    const/4 p2, 0x0

    :cond_7
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_c

    const/4 p3, 0x0

    :cond_c
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/unity3d/ads/core/domain/BuildHeaderBiddingToken;->invoke(ILcom/unity3d/ads/TokenConfiguration;ZLgc/d;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :cond_11
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: invoke"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
