###### Class com.applovin.impl.j9 (com.applovin.impl.j9)
.class public final synthetic Lcom/applovin/impl/j9;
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

    iput p4, p0, Lcom/applovin/impl/j9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/j9;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/j9;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/j9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/j9;->a:I

    packed-switch v0, :pswitch_data_36

    iget-object v0, p0, Lcom/applovin/impl/j9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/ads/operation/show/ShowOperationState;

    iget-object v1, p0, Lcom/applovin/impl/j9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/unity3d/ads/UnityAds$UnityAdsShowError;

    iget-object v2, p0, Lcom/applovin/impl/j9;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/unity3d/services/ads/operation/show/ShowOperationState;->c(Lcom/unity3d/services/ads/operation/show/ShowOperationState;Lcom/unity3d/ads/UnityAds$UnityAdsShowError;Ljava/lang/String;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/j9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/sdk/d;

    iget-object v1, p0, Lcom/applovin/impl/j9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/sdk/ad/b;

    iget-object v2, p0, Lcom/applovin/impl/j9;->d:Ljava/lang/Object;

    check-cast v2, Lcom/applovin/impl/sdk/d$b;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/sdk/d;->a(Lcom/applovin/impl/sdk/d;Lcom/applovin/impl/sdk/ad/b;Lcom/applovin/impl/sdk/d$b;)V

    return-void

    :pswitch_25
    iget-object v0, p0, Lcom/applovin/impl/j9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/g1;

    iget-object v1, p0, Lcom/applovin/impl/j9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/h1;

    iget-object v2, p0, Lcom/applovin/impl/j9;->d:Ljava/lang/Object;

    check-cast v2, Ls/i;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/g1;->b(Lcom/applovin/impl/g1;Lcom/applovin/impl/h1;Ls/i;)V

    return-void

    nop

    :pswitch_data_36
    .packed-switch 0x0
        :pswitch_25
        :pswitch_15
    .end packed-switch
.end method
