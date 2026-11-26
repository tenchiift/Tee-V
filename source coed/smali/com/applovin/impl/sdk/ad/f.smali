###### Class com.applovin.impl.sdk.ad.f (com.applovin.impl.sdk.ad.f)
.class public final synthetic Lcom/applovin/impl/sdk/ad/f;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/applovin/impl/sdk/AppLovinAdBase;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/sdk/AppLovinAdBase;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/sdk/ad/f;->a:I

    iput-object p1, p0, Lcom/applovin/impl/sdk/ad/f;->b:Lcom/applovin/impl/sdk/AppLovinAdBase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lcom/applovin/impl/sdk/ad/f;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/f;->b:Lcom/applovin/impl/sdk/AppLovinAdBase;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->r(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/f;->b:Lcom/applovin/impl/sdk/AppLovinAdBase;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->v(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_10
    .end packed-switch
.end method
