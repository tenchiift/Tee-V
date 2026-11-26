###### Class ah.o2 (ah.o2)
.class public final synthetic Lah/o2;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Authenticator;
.implements Ld7/o$a;
.implements Lq/a;
.implements Lt0/t;
.implements Lu0/d;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ld5/b$a;Ljava/lang/Object;J)V
    .registers 5

    const/4 p1, 0x5

    iput p1, p0, Lah/o2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lah/o2;->b:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/o2;->a:I

    iput-object p1, p0, Lah/o2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 4

    iget-object v0, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;

    invoke-static {v0, p1, p2}, Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;->b(Lcom/unity3d/ads/adplayer/AndroidWebViewContainer;Landroid/view/View;Lt0/x0;)Lt0/x0;

    move-result-object p1

    return-object p1
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lah/o2;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->u(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/g;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->r(Lcom/applovin/impl/sdk/ad/g;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x2
        :pswitch_10
    .end packed-switch
.end method

.method public authenticate(Lokhttp3/Route;Lokhttp3/Response;)Lokhttp3/Request;
    .registers 6

    iget-object p1, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast p1, Lcc/j;

    invoke-virtual {p2}, Lokhttp3/Response;->request()Lokhttp3/Request;

    move-result-object p2

    invoke-virtual {p2}, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;

    move-result-object p2

    iget-object v0, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p1, p1, Lcc/j;->b:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-static {v0, p1, v1, v2, v1}, Lokhttp3/Credentials;->basic$default(Ljava/lang/String;Ljava/lang/String;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Proxy-Authorization"

    invoke-virtual {p2, v0, p1}, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method public b(Landroid/view/View;)Z
    .registers 8

    iget-object p1, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;

    sget v0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->h:I

    iget-object v0, p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->d:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    if-eqz v0, :cond_2b

    iget-boolean v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->b:Z

    iget v2, v0, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->N:I

    const/4 v3, 0x6

    const/4 v4, 0x3

    const/4 v5, 0x4

    if-ne v2, v5, :cond_18

    if-nez v1, :cond_16

    goto :goto_26

    :cond_16
    const/4 v3, 0x3

    goto :goto_26

    :cond_18
    if-ne v2, v4, :cond_1f

    if-nez v1, :cond_1d

    goto :goto_26

    :cond_1d
    const/4 v3, 0x4

    goto :goto_26

    :cond_1f
    iget-boolean p1, p1, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->e:Z

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    const/4 v4, 0x4

    :goto_25
    move v3, v4

    :goto_26
    invoke-virtual {v0, v3}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->E(I)V

    const/4 p1, 0x1

    return p1

    :cond_2b
    const/4 p1, 0x0

    return p1
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lah/o2;->a:I

    packed-switch v0, :pswitch_data_18

    check-cast p1, Ld5/b;

    invoke-interface {p1}, Ld5/b;->c()V

    return-void

    :pswitch_b
    iget-object v0, p0, Lah/o2;->b:Ljava/lang/Object;

    check-cast v0, Lc5/i0;

    check-cast p1, Lc5/g1$b;

    iget-object v0, v0, Lc5/i0;->C:Lc5/g1$a;

    invoke-interface {p1, v0}, Lc5/g1$b;->w(Lc5/g1$a;)V

    return-void

    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_b
    .end packed-switch
.end method
