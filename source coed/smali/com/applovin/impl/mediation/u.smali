###### Class com.applovin.impl.mediation.u (com.applovin.impl.mediation.u)
.class public final synthetic Lcom/applovin/impl/mediation/u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcom/applovin/impl/mediation/u;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/u;->c:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/u;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/u;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/mediation/u;->a:I

    packed-switch v0, :pswitch_data_3c

    iget-object v0, p0, Lcom/applovin/impl/mediation/u;->c:Ljava/lang/Object;

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/applovin/impl/mediation/u;->b:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/applovin/impl/mediation/u;->d:Ljava/lang/Object;

    check-cast v2, Landroidx/fragment/app/b$a;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->endViewTransition(Landroid/view/View;)V

    iget-object v0, v2, Landroidx/fragment/app/b$a;->c:Landroidx/fragment/app/b$b;

    iget-object v0, v0, Landroidx/fragment/app/b$f;->a:Landroidx/fragment/app/h$c;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/h$c;->c(Landroidx/fragment/app/h$a;)V

    return-void

    :pswitch_1c
    iget-object v0, p0, Lcom/applovin/impl/mediation/u;->c:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/ads/IUnityAdsLoadListener;

    iget-object v1, p0, Lcom/applovin/impl/mediation/u;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/u;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Throwable;

    invoke-static {v0, v1, v2}, Lcom/unity3d/ads/UnityAds;->c(Lcom/unity3d/ads/IUnityAdsLoadListener;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void

    :pswitch_2c
    iget-object v0, p0, Lcom/applovin/impl/mediation/u;->c:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/h;

    iget-object v1, p0, Lcom/applovin/impl/mediation/u;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/applovin/impl/mediation/u;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Runnable;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/mediation/h;->r(Lcom/applovin/impl/mediation/h;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_2c
        :pswitch_1c
    .end packed-switch
.end method
