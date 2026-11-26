###### Class com.applovin.impl.mediation.ads.c (com.applovin.impl.mediation.ads.c)
.class public final synthetic Lcom/applovin/impl/mediation/ads/c;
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

    iput p1, p0, Lcom/applovin/impl/mediation/ads/c;->a:I

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/c;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/c;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/mediation/ads/c;->a:I

    packed-switch v0, :pswitch_data_3e

    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/c;->b:Ljava/lang/Object;

    check-cast v0, Lhb/a;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/c;->c:Ljava/lang/Object;

    check-cast v1, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;

    iget-object v0, v0, Lhb/a;->q:Ldb/b;

    iget-boolean v0, v0, Ldb/b;->e:Z

    if-eqz v0, :cond_16

    invoke-virtual {v1}, Lcom/rubensousa/dpadrecyclerview/DpadRecyclerView;->requestLayout()V

    :cond_16
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->v0()V

    return-void

    :pswitch_1a
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/c;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/sdk/AppLovinAdDisplayListener;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/c;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v0, v1}, Lcom/applovin/impl/v2;->M(Lcom/applovin/sdk/AppLovinAdDisplayListener;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    :pswitch_26
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/c;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/b;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/c;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/b;->a(Lcom/applovin/impl/mediation/b;Lcom/applovin/impl/e3;)V

    return-void

    :pswitch_32
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/c;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/c;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/d3;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;->m(Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;Lcom/applovin/impl/d3;)V

    return-void

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_32
        :pswitch_26
        :pswitch_1a
    .end packed-switch
.end method
