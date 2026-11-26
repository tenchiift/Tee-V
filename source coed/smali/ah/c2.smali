###### Class ah.c2 (ah.c2)
.class public final synthetic Lah/c2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/c2;->a:I

    iput-object p1, p0, Lah/c2;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lah/c2;->a:I

    packed-switch v0, :pswitch_data_48

    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/google/android/exoplayer2/source/dash/DashMediaSource;->y(Z)V

    return-void

    :pswitch_e
    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/fragment/app/FragmentManager;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_19
    if-ge v2, v1, :cond_27

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v3}, Landroidx/fragment/app/FragmentManager$k;->d()V

    goto :goto_19

    :cond_27
    return-void

    :pswitch_28
    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;

    invoke-static {v0}, Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;->c(Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;)V

    return-void

    :pswitch_30
    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/m;

    invoke-static {v0}, Lcom/applovin/impl/sdk/m;->a(Lcom/applovin/impl/sdk/m;)V

    return-void

    :pswitch_38
    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    invoke-static {v0}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->n(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;)V

    return-void

    :pswitch_40
    iget-object v0, p0, Lah/c2;->b:Ljava/lang/Object;

    check-cast v0, Lah/l5;

    invoke-virtual {v0}, Lah/l5;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_40
        :pswitch_38
        :pswitch_30
        :pswitch_28
        :pswitch_e
    .end packed-switch
.end method
