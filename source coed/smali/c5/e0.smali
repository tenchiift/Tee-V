###### Class c5.e0 (c5.e0)
.class public final synthetic Lc5/e0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;
.implements Lt0/t;
.implements Lokhttp3/EventListener$Factory;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/e0;->a:I

    iput-object p1, p0, Lc5/e0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 4

    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/core/webview/WebView;

    invoke-static {v0, p1, p2}, Lcom/unity3d/services/core/webview/WebView;->a(Lcom/unity3d/services/core/webview/WebView;Landroid/view/View;Lt0/x0;)Lt0/x0;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lc5/e0;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->y(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->G(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_10
    .end packed-switch
.end method

.method public create(Lokhttp3/Call;)Lokhttp3/EventListener;
    .registers 3

    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Lokhttp3/EventListener;

    invoke-static {v0, p1}, Lokhttp3/internal/Util;->a(Lokhttp3/EventListener;Lokhttp3/Call;)Lokhttp3/EventListener;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lc5/e0;->a:I

    packed-switch v0, :pswitch_data_22

    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Li5/h;

    check-cast p1, Lc5/g1$b;

    invoke-virtual {v0}, Lc5/e;->c()Lc5/t0;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lc5/g1$b;->R(Lc5/t0;I)V

    return-void

    :pswitch_14
    iget-object v0, p0, Lc5/e0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    invoke-static {v0}, Lc5/i0;->Z(Lc5/e1;)Z

    move-result v0

    invoke-interface {p1, v0}, Lc5/g1$b;->Z(Z)V

    return-void

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
