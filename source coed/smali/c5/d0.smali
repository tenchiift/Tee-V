###### Class c5.d0 (c5.d0)
.class public final synthetic Lc5/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/o$a;
.implements Lq/a;
.implements Lcom/applovin/impl/u4$b;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lc5/d0;->a:I

    iput-object p1, p0, Lc5/d0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(ZLjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/u4$a;

    invoke-static {v0, p1, p2, p3}, Lcom/applovin/impl/u4;->c(Lcom/applovin/impl/u4$a;ZLjava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lc5/d0;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->x(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;Lcom/applovin/impl/j5;)Ljava/util/Map;

    move-result-object p1

    return-object p1

    :pswitch_10
    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/ad/b;

    check-cast p1, Lcom/applovin/impl/j5;

    invoke-static {v0, p1}, Lcom/applovin/impl/sdk/ad/b;->A(Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/j5;)Ljava/util/List;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_10
    .end packed-switch
.end method

.method public b(Landroid/view/Display;)V
    .registers 7

    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Le7/i;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Landroid/view/Display;->getRefreshRate()F

    move-result p1

    float-to-double v1, p1

    const-wide v3, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v3, v1

    double-to-long v1, v3

    iput-wide v1, v0, Le7/i;->j:J

    const-wide/16 v3, 0x50

    mul-long v1, v1, v3

    const-wide/16 v3, 0x64

    div-long/2addr v1, v3

    iput-wide v1, v0, Le7/i;->k:J

    return-void

    :cond_21
    const-string p1, "VideoFrameReleaseHelper"

    const-string v1, "Unable to query display refresh rate"

    invoke-static {p1, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, v0, Le7/i;->j:J

    iput-wide v1, v0, Le7/i;->k:J

    return-void
.end method

.method public invoke(Ljava/lang/Object;)V
    .registers 3

    iget v0, p0, Lc5/d0;->a:I

    packed-switch v0, :pswitch_data_1c

    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/f1;

    check-cast p1, Lc5/g1$b;

    invoke-interface {p1, v0}, Lc5/g1$b;->m(Lc5/f1;)V

    return-void

    :pswitch_f
    iget-object v0, p0, Lc5/d0;->b:Ljava/lang/Object;

    check-cast v0, Lc5/e1;

    check-cast p1, Lc5/g1$b;

    iget v0, v0, Lc5/e1;->m:I

    invoke-interface {p1, v0}, Lc5/g1$b;->g(I)V

    return-void

    nop

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_f
    .end packed-switch
.end method
