###### Class com.applovin.impl.t9 (com.applovin.impl.t9)
.class public final synthetic Lcom/applovin/impl/t9;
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

    iput p4, p0, Lcom/applovin/impl/t9;->a:I

    iput-object p1, p0, Lcom/applovin/impl/t9;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/t9;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/t9;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/applovin/impl/t9;->a:I

    packed-switch v0, :pswitch_data_26

    iget-object v0, p0, Lcom/applovin/impl/t9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/ads/operation/show/ShowOperationState;

    iget-object v1, p0, Lcom/applovin/impl/t9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/unity3d/ads/UnityAds$UnityAdsShowError;

    iget-object v2, p0, Lcom/applovin/impl/t9;->d:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lcom/unity3d/services/ads/operation/show/ShowModuleDecoratorTimeout;->a(Lcom/unity3d/services/ads/operation/show/ShowOperationState;Lcom/unity3d/ads/UnityAds$UnityAdsShowError;Ljava/lang/String;)V

    return-void

    :pswitch_15
    iget-object v0, p0, Lcom/applovin/impl/t9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    iget-object v1, p0, Lcom/applovin/impl/t9;->c:Ljava/lang/Object;

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/applovin/impl/t9;->d:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-static {v0, v1, v2}, Lcom/applovin/impl/h4;->a(Lcom/applovin/impl/h4;Landroid/view/View;Ljava/util/List;)V

    return-void

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_15
    .end packed-switch
.end method
