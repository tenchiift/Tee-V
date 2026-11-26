###### Class com.applovin.impl.mediation.ads.g (com.applovin.impl.mediation.ads.g)
.class public final synthetic Lcom/applovin/impl/mediation/ads/g;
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

    iput p5, p0, Lcom/applovin/impl/mediation/ads/g;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/ads/g;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/ads/g;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/ads/g;->e:Ljava/lang/Object;

    iput-object p4, p0, Lcom/applovin/impl/mediation/ads/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lcom/applovin/impl/mediation/ads/g;->a:I

    packed-switch v0, :pswitch_data_46

    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/g;->c:Ljava/lang/Object;

    check-cast v0, Lg6/u$a;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/g;->d:Ljava/lang/Object;

    check-cast v1, Lg6/u;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/g;->e:Ljava/lang/Object;

    check-cast v2, Lg6/k;

    iget-object v3, p0, Lcom/applovin/impl/mediation/ads/g;->b:Ljava/lang/Object;

    check-cast v3, Lg6/n;

    iget v4, v0, Lg6/u$a;->a:I

    iget-object v0, v0, Lg6/u$a;->b:Lg6/q$a;

    invoke-interface {v1, v4, v0, v2, v3}, Lg6/u;->v(ILg6/q$a;Lg6/k;Lg6/n;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/g;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/g;->d:Ljava/lang/Object;

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/g;->e:Ljava/lang/Object;

    check-cast v2, Landroidx/lifecycle/k;

    iget-object v3, p0, Lcom/applovin/impl/mediation/ads/g;->b:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/h;->a(Lcom/applovin/impl/mediation/h;Landroid/view/ViewGroup;Landroidx/lifecycle/k;Landroid/app/Activity;)V

    return-void

    :pswitch_31
    iget-object v0, p0, Lcom/applovin/impl/mediation/ads/g;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/ads/g;->d:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/ads/g;->e:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/applovin/impl/mediation/ads/g;->b:Ljava/lang/Object;

    check-cast v3, Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->m(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void

    nop

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_31
        :pswitch_1d
    .end packed-switch
.end method
