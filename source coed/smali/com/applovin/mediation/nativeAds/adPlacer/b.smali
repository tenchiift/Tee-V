###### Class com.applovin.mediation.nativeAds.adPlacer.b (com.applovin.mediation.nativeAds.adPlacer.b)
.class public final synthetic Lcom/applovin/mediation/nativeAds/adPlacer/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;Ljava/lang/Object;)V
    .registers 5

    iput p2, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->a:I

    iput-object p3, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->c:Ljava/lang/Object;

    iput p1, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->b:I

    iput-object p4, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->a:I

    packed-switch v0, :pswitch_data_34

    iget-object v0, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->c:Ljava/lang/Object;

    check-cast v0, Lmh/p;

    iget-object v1, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->d:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    iget-object v2, v0, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result v2

    if-eqz v2, :cond_24

    iget-object v0, v0, Lmh/p;->j:Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->getSelectedPosition()I

    move-result v0

    iget v2, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->b:I

    if-ne v0, v2, :cond_24

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_24
    return-void

    :pswitch_25
    iget-object v0, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;

    iget-object v1, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->d:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    iget v2, p0, Lcom/applovin/mediation/nativeAds/adPlacer/b;->b:I

    invoke-static {v0, v2, v1}, Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;->b(Lcom/applovin/mediation/nativeAds/adPlacer/MaxAdPlacer;ILjava/util/Collection;)V

    return-void

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_25
    .end packed-switch
.end method
