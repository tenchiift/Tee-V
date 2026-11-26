###### Class com.applovin.impl.sdk.ad.g (com.applovin.impl.sdk.ad.g)
.class public final synthetic Lcom/applovin/impl/sdk/ad/g;
.super Ljava/lang/Object;

# interfaces
.implements Lq/a;
.implements Lcom/applovin/sdk/AppLovinSdk$SdkInitializationListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/sdk/ad/g;->a:I

    iput-object p1, p0, Lcom/applovin/impl/sdk/ad/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lcom/applovin/impl/sdk/ad/g;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/g;->b:Ljava/lang/Object;

    check-cast v0, Lc5/y;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->v(Lc5/y;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lcom/applovin/impl/sdk/ad/g;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lorg/json/JSONArray;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->z(Lcom/applovin/impl/sdk/ad/b;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_10
    .end packed-switch
.end method

.method public onSdkInitialized(Lcom/applovin/sdk/AppLovinSdkConfiguration;)V
    .registers 3

    iget-object p1, p0, Lcom/applovin/impl/sdk/ad/g;->b:Ljava/lang/Object;

    check-cast p1, Lxf/a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lxf/a;->c:Z

    return-void
.end method
