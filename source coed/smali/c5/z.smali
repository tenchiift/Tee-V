###### Class c5.z (c5.z)
.class public final synthetic Lc5/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lc5/z;->a:I

    iput-object p2, p0, Lc5/z;->b:Ljava/lang/Object;

    iput-object p3, p0, Lc5/z;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    iget v0, p0, Lc5/z;->a:I

    packed-switch v0, :pswitch_data_120

    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsInitializationListener;

    iget-object v1, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unity3d/services/core/properties/SdkProperties;->b(Lcom/unity3d/ads/IUnityAdsInitializationListener;Ljava/lang/String;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    check-cast v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/utils/ImageViewUtils;->b(Landroid/widget/ImageView;Landroid/graphics/Bitmap;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/MediationServiceImpl$b;

    iget-object v1, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/mediation/MaxAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/MediationServiceImpl$b;->a(Lcom/applovin/impl/mediation/MediationServiceImpl$b;Lcom/applovin/mediation/MaxAd;)V

    return-void

    :pswitch_29
    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    iget-object v1, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v1, Landroid/webkit/WebView;

    invoke-static {v0, v1}, Lcom/applovin/impl/h4;->c(Lcom/applovin/impl/h4;Landroid/webkit/WebView;)V

    return-void

    :pswitch_35
    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/a;

    iget-object v1, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v1, Landroid/webkit/WebView;

    invoke-static {v0, v1}, Lcom/applovin/impl/adview/a;->s(Lcom/applovin/impl/adview/a;Landroid/webkit/WebView;)V

    return-void

    :pswitch_41
    iget-object v0, p0, Lc5/z;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Lc5/i0;

    iget-object v0, p0, Lc5/z;->c:Ljava/lang/Object;

    check-cast v0, Lc5/m0$d;

    iget v2, v1, Lc5/i0;->w:I

    iget v3, v0, Lc5/m0$d;->c:I

    sub-int/2addr v2, v3

    iput v2, v1, Lc5/i0;->w:I

    iget-boolean v3, v0, Lc5/m0$d;->d:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_5c

    iget v3, v0, Lc5/m0$d;->e:I

    iput v3, v1, Lc5/i0;->x:I

    iput-boolean v4, v1, Lc5/i0;->y:Z

    :cond_5c
    iget-boolean v3, v0, Lc5/m0$d;->f:Z

    if-eqz v3, :cond_64

    iget v3, v0, Lc5/m0$d;->g:I

    iput v3, v1, Lc5/i0;->z:I

    :cond_64
    if-nez v2, :cond_11f

    iget-object v2, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-object v2, v2, Lc5/e1;->a:Lc5/q1;

    iget-object v3, v1, Lc5/i0;->E:Lc5/e1;

    iget-object v3, v3, Lc5/e1;->a:Lc5/q1;

    invoke-virtual {v3}, Lc5/q1;->p()Z

    move-result v3

    if-nez v3, :cond_81

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v3

    if-eqz v3, :cond_81

    const/4 v3, -0x1

    iput v3, v1, Lc5/i0;->F:I

    const-wide/16 v5, 0x0

    iput-wide v5, v1, Lc5/i0;->G:J

    :cond_81
    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v3

    const/4 v5, 0x0

    if-nez v3, :cond_bd

    move-object v3, v2

    check-cast v3, Lc5/i1;

    iget-object v3, v3, Lc5/i1;->i:[Lc5/q1;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v6

    iget-object v7, v1, Lc5/i0;->l:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v6, v7, :cond_9f

    const/4 v6, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v6, 0x0

    :goto_a0
    invoke-static {v6}, Ld7/a;->d(Z)V

    const/4 v6, 0x0

    :goto_a4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_bd

    iget-object v7, v1, Lc5/i0;->l:Ljava/util/ArrayList;

    invoke-virtual {v7, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lc5/i0$a;

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lc5/q1;

    iput-object v8, v7, Lc5/i0$a;->b:Lc5/q1;

    add-int/lit8 v6, v6, 0x1

    goto :goto_a4

    :cond_bd
    iget-boolean v3, v1, Lc5/i0;->y:Z

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v3, :cond_10f

    iget-object v3, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-object v3, v3, Lc5/e1;->b:Lg6/q$a;

    iget-object v8, v1, Lc5/i0;->E:Lc5/e1;

    iget-object v8, v8, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v3, v8}, Lg6/p;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e2

    iget-object v3, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-wide v8, v3, Lc5/e1;->d:J

    iget-object v3, v1, Lc5/i0;->E:Lc5/e1;

    iget-wide v10, v3, Lc5/e1;->s:J

    cmp-long v3, v8, v10

    if-eqz v3, :cond_e1

    goto :goto_e2

    :cond_e1
    const/4 v4, 0x0

    :cond_e2
    :goto_e2
    if-eqz v4, :cond_10c

    invoke-virtual {v2}, Lc5/q1;->p()Z

    move-result v3

    if-nez v3, :cond_107

    iget-object v3, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-object v3, v3, Lc5/e1;->b:Lg6/q$a;

    invoke-virtual {v3}, Lg6/p;->a()Z

    move-result v3

    if-eqz v3, :cond_f5

    goto :goto_107

    :cond_f5
    iget-object v3, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-object v6, v3, Lc5/e1;->b:Lg6/q$a;

    iget-wide v7, v3, Lc5/e1;->d:J

    iget-object v3, v6, Lg6/p;->a:Ljava/lang/Object;

    iget-object v6, v1, Lc5/i0;->k:Lc5/q1$b;

    invoke-virtual {v2, v3, v6}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget-wide v2, v6, Lc5/q1$b;->e:J

    add-long/2addr v7, v2

    move-wide v6, v7

    goto :goto_10c

    :cond_107
    :goto_107
    iget-object v2, v0, Lc5/m0$d;->b:Lc5/e1;

    iget-wide v2, v2, Lc5/e1;->d:J

    move-wide v6, v2

    :cond_10c
    :goto_10c
    move-wide v8, v6

    move v6, v4

    goto :goto_111

    :cond_10f
    move-wide v8, v6

    const/4 v6, 0x0

    :goto_111
    iput-boolean v5, v1, Lc5/i0;->y:Z

    iget-object v2, v0, Lc5/m0$d;->b:Lc5/e1;

    iget v4, v1, Lc5/i0;->z:I

    iget v7, v1, Lc5/i0;->x:I

    const/4 v10, -0x1

    const/4 v3, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v10}, Lc5/i0;->f0(Lc5/e1;IIZZIJI)V

    :cond_11f
    return-void

    :pswitch_data_120
    .packed-switch 0x0
        :pswitch_41
        :pswitch_35
        :pswitch_29
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method
