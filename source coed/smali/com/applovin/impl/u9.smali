###### Class com.applovin.impl.u9 (com.applovin.impl.u9)
.class public final synthetic Lcom/applovin/impl/u9;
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

    iput p1, p0, Lcom/applovin/impl/u9;->a:I

    iput-object p2, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget v0, p0, Lcom/applovin/impl/u9;->a:I

    packed-switch v0, :pswitch_data_42

    iget-object v0, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/unity3d/services/ads/operation/show/ShowOperationState;

    iget-object v1, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/unity3d/services/ads/operation/show/ShowOperationState;->b(Lcom/unity3d/services/ads/operation/show/ShowOperationState;Ljava/lang/String;)V

    return-void

    :pswitch_11
    iget-object v0, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n2;

    iget-object v1, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/applovin/impl/v2;->J(Lcom/applovin/impl/n2;Ljava/lang/String;)V

    return-void

    :pswitch_1d
    iget-object v0, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/u4;

    iget-object v1, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/u4$b;

    invoke-static {v0, v1}, Lcom/applovin/impl/u4;->d(Lcom/applovin/impl/u4;Lcom/applovin/impl/u4$b;)V

    return-void

    :pswitch_29
    iget-object v0, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;

    iget-object v1, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/e3;

    invoke-static {v0, v1}, Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;->q(Lcom/applovin/impl/mediation/ads/MaxFullscreenAdImpl;Lcom/applovin/impl/e3;)V

    return-void

    :pswitch_35
    iget-object v0, p0, Lcom/applovin/impl/u9;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h6;

    iget-object v1, p0, Lcom/applovin/impl/u9;->c:Ljava/lang/Object;

    check-cast v1, Lcom/applovin/impl/mediation/MaxErrorImpl;

    invoke-static {v0, v1}, Lcom/applovin/impl/h6;->e(Lcom/applovin/impl/h6;Lcom/applovin/impl/mediation/MaxErrorImpl;)V

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_35
        :pswitch_29
        :pswitch_1d
        :pswitch_11
    .end packed-switch
.end method
