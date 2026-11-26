###### Class com.applovin.impl.mediation.k (com.applovin.impl.mediation.k)
.class public final synthetic Lcom/applovin/impl/mediation/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Landroid/app/Activity;I)V
    .registers 7

    iput p6, p0, Lcom/applovin/impl/mediation/k;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/k;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/k;->d:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/k;->e:Ljava/lang/Object;

    iput-object p4, p0, Lcom/applovin/impl/mediation/k;->f:Ljava/lang/Object;

    iput-object p5, p0, Lcom/applovin/impl/mediation/k;->b:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Lcom/applovin/impl/mediation/k;->a:I

    packed-switch v0, :pswitch_data_32

    iget-object v0, p0, Lcom/applovin/impl/mediation/k;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/p2;

    iget-object v1, p0, Lcom/applovin/impl/mediation/k;->d:Ljava/lang/Object;

    check-cast v1, Landroidx/lifecycle/k;

    iget-object v2, p0, Lcom/applovin/impl/mediation/k;->e:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/sdk/AppLovinAd;

    iget-object v3, p0, Lcom/applovin/impl/mediation/k;->f:Ljava/lang/Object;

    check-cast v3, Landroid/view/ViewGroup;

    iget-object v4, p0, Lcom/applovin/impl/mediation/k;->b:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/applovin/impl/p2;->a(Lcom/applovin/impl/p2;Landroidx/lifecycle/k;Lcom/applovin/sdk/AppLovinAd;Landroid/view/ViewGroup;Landroid/app/Activity;)V

    return-void

    :pswitch_1b
    iget-object v0, p0, Lcom/applovin/impl/mediation/k;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/MediationServiceImpl;

    iget-object v1, p0, Lcom/applovin/impl/mediation/k;->d:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    iget-object v2, p0, Lcom/applovin/impl/mediation/k;->e:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    iget-object v3, p0, Lcom/applovin/impl/mediation/k;->f:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    iget-object v4, p0, Lcom/applovin/impl/mediation/k;->b:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/applovin/impl/mediation/MediationServiceImpl;->h(Lcom/applovin/impl/mediation/MediationServiceImpl;Lcom/applovin/impl/e3;Ljava/util/Map;Ljava/util/Map;Landroid/app/Activity;)V

    return-void

    nop

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
