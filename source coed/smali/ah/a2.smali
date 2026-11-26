###### Class ah.a2 (ah.a2)
.class public final synthetic Lah/a2;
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

    iput p1, p0, Lah/a2;->a:I

    iput-object p2, p0, Lah/a2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/a2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lah/a2;->a:I

    iget-object v1, p0, Lah/a2;->c:Ljava/lang/Object;

    iget-object v2, p0, Lah/a2;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_3a

    check-cast v2, Le7/p;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v2, Le7/p;->b:Lc5/n1$b;

    sget v2, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iget-object v0, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v0}, Ld5/a;->e0()Ld5/b$a;

    move-result-object v2

    new-instance v3, Lcom/applovin/impl/v8;

    invoke-direct {v3, v2, v1}, Lcom/applovin/impl/v8;-><init>(Ld5/b$a;Ljava/lang/String;)V

    const/16 v1, 0x400

    invoke-virtual {v0, v2, v1, v3}, Ld5/a;->f0(Ld5/b$a;ILd7/o$a;)V

    return-void

    :pswitch_24
    check-cast v2, Lcom/unity3d/services/ads/operation/show/ShowOperationState;

    check-cast v1, Lcom/unity3d/ads/UnityAds$UnityAdsShowCompletionState;

    invoke-static {v2, v1}, Lcom/unity3d/services/ads/operation/show/ShowOperationState;->d(Lcom/unity3d/services/ads/operation/show/ShowOperationState;Lcom/unity3d/ads/UnityAds$UnityAdsShowCompletionState;)V

    return-void

    :pswitch_2c
    check-cast v2, Lcom/applovin/sdk/AppLovinBidTokenCollectionListener;

    check-cast v1, Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/applovin/impl/v2;->l(Lcom/applovin/sdk/AppLovinBidTokenCollectionListener;Ljava/lang/String;)V

    return-void

    :pswitch_34
    check-cast v2, Lah/g;

    invoke-virtual {v2, v1}, Lah/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_34
        :pswitch_2c
        :pswitch_24
    .end packed-switch
.end method
