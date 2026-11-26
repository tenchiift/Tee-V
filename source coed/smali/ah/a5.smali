###### Class ah.a5 (ah.a5)
.class public final synthetic Lah/a5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/a5;->a:I

    iput-object p1, p0, Lah/a5;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget v0, p0, Lah/a5;->a:I

    iget-object v1, p0, Lah/a5;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_6a

    check-cast v1, Le/k;

    invoke-static {v1}, Le/k;->a(Le/k;)V

    return-void

    :pswitch_d
    check-cast v1, Lcom/unity3d/services/ads/operation/show/ShowOperationState;

    invoke-static {v1}, Lcom/unity3d/services/ads/operation/show/ShowOperationState;->a(Lcom/unity3d/services/ads/operation/show/ShowOperationState;)V

    return-void

    :pswitch_13
    check-cast v1, Lcom/applovin/impl/sdk/l;

    invoke-static {v1}, Lcom/applovin/impl/o8;->e(Lcom/applovin/impl/sdk/l;)V

    return-void

    :pswitch_19
    check-cast v1, Lcom/applovin/impl/n4;

    invoke-static {v1}, Lcom/applovin/impl/n4;->u(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_1f
    check-cast v1, Lcom/applovin/impl/l4;

    invoke-static {v1}, Lcom/applovin/impl/l4;->b(Lcom/applovin/impl/l4;)V

    return-void

    :pswitch_25
    check-cast v1, Lcom/applovin/impl/h6;

    invoke-static {v1}, Lcom/applovin/impl/h6;->g(Lcom/applovin/impl/h6;)V

    return-void

    :pswitch_2b
    check-cast v1, Lcom/applovin/impl/c2;

    invoke-static {v1}, Lcom/applovin/impl/c2;->D(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_31
    check-cast v1, Lah/d5;

    sget-object v0, Lkg/g3;->H1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_69

    :cond_3d
    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-wide v3, v1, Lah/d5;->d:J

    sget-object v0, Lkg/g3;->v4:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v0, v5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v2, v7

    cmp-long v0, v5, v2

    if-gez v0, :cond_69

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-wide v4, Lag/g0;->a:J

    add-long/2addr v2, v4

    iput-wide v2, v1, Lah/d5;->d:J

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lah/d5;->f(Z)Lah/d5$a;

    :cond_69
    :goto_69
    return-void

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_31
        :pswitch_2b
        :pswitch_25
        :pswitch_1f
        :pswitch_19
        :pswitch_13
        :pswitch_d
    .end packed-switch
.end method
