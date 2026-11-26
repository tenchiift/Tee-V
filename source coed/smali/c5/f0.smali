###### Class c5.f0 (c5.f0)
.class public final synthetic Lc5/f0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/f0;->a:I

    iput-object p1, p0, Lc5/f0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lc5/f0;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lc5/f0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->A(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lc5/f0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->w(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_10
    .end packed-switch
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 4

    iget v0, p0, Lc5/f0;->a:I

    packed-switch v0, :pswitch_data_20

    iget-object v0, p0, Lc5/f0;->b:Ljava/lang/Object;

    check-cast v0, Li5/h;

    check-cast p1, Lc5/g1$b;

    iget-object v1, v0, Li5/h;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, v0, Li5/h;->q:Lb7/g;

    invoke-interface {p1, v1, v0}, Lc5/g1$b;->C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V

    return-void

    :pswitch_13
    iget-object v0, p0, Lc5/f0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget-object v0, v0, Lc5/e1;->n:Lc5/f1;

    invoke-interface {p1, v0}, Lc5/g1$b;->m(Lc5/f1;)V

    return-void

    nop

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_13
    .end packed-switch
.end method
