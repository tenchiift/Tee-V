###### Class com.applovin.impl.mediation.i (com.applovin.impl.mediation.i)
.class public final synthetic Lcom/applovin/impl/mediation/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lcom/applovin/impl/mediation/i;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/i;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/i;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/i;->d:Ljava/lang/Object;

    iput-object p4, p0, Lcom/applovin/impl/mediation/i;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lcom/applovin/impl/mediation/i;->a:I

    packed-switch v0, :pswitch_data_42

    iget-object v0, p0, Lcom/applovin/impl/mediation/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/p2;

    iget-object v1, p0, Lcom/applovin/impl/mediation/i;->c:Ljava/lang/Object;

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/applovin/impl/mediation/i;->d:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    iget-object v3, p0, Lcom/applovin/impl/mediation/i;->e:Ljava/lang/Object;

    check-cast v3, Lcom/applovin/adview/AppLovinFullscreenAdViewObserver;

    invoke-static {v0, v2, v3, v1}, Lcom/applovin/impl/p2;->d(Lcom/applovin/impl/p2;Landroid/app/Activity;Lcom/applovin/adview/AppLovinFullscreenAdViewObserver;Landroid/view/ViewGroup;)V

    return-void

    :pswitch_19
    iget-object v0, p0, Lcom/applovin/impl/mediation/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/i;->c:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v2, p0, Lcom/applovin/impl/mediation/i;->d:Ljava/lang/Object;

    check-cast v2, Landroid/content/Context;

    iget-object v3, p0, Lcom/applovin/impl/mediation/i;->e:Ljava/lang/Object;

    check-cast v3, Lcom/applovin/impl/i;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->r(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Landroid/app/Activity;Landroid/content/Context;Lcom/applovin/impl/i;)V

    return-void

    :pswitch_2d
    iget-object v0, p0, Lcom/applovin/impl/mediation/i;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/MediationServiceImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/i;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    iget-object v2, p0, Lcom/applovin/impl/mediation/i;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    iget-object v3, p0, Lcom/applovin/impl/mediation/i;->e:Ljava/lang/Object;

    check-cast v3, Lcom/applovin/mediation/MaxAdListener;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/MediationServiceImpl;->g(Lcom/applovin/impl/mediation/MediationServiceImpl;Lcom/applovin/impl/e3;Ljava/lang/Long;Lcom/applovin/mediation/MaxAdListener;)V

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_2d
        :pswitch_19
    .end packed-switch
.end method
