###### Class com.applovin.adview.a (com.applovin.adview.a)
.class public final synthetic Lcom/applovin/adview/a;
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

    iput p1, p0, Lcom/applovin/adview/a;->a:I

    iput-object p2, p0, Lcom/applovin/adview/a;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/adview/a;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 15

    iget v0, p0, Lcom/applovin/adview/a;->a:I

    iget-object v1, p0, Lcom/applovin/adview/a;->c:Ljava/lang/Object;

    iget-object v2, p0, Lcom/applovin/adview/a;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_130

    move-object v4, v2

    check-cast v4, Lvg/m0;

    move-object v6, v1

    check-cast v6, Ljava/util/ArrayList;

    :try_start_f
    invoke-virtual {v4}, Lvg/m0;->R()Ljava/util/ArrayList;

    move-result-object v0

    new-instance v7, Lkotlin/jvm/internal/y;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1c} :catch_3e

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v1, :cond_41

    :try_start_20
    new-instance v0, Lng/c;

    sget-object v1, Log/i;->p:Log/i;

    const-wide v8, 0x409c00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x40a200000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v1, v3, v5}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_41

    :catch_3e
    move-exception v0

    goto/16 :goto_cb

    :cond_41
    :goto_41
    move-object v5, v0

    check-cast v5, Ljava/util/List;

    iget-object v0, v4, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    const-wide v8, 0x40a800000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v8, 0x40ad00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Lcc/j;

    invoke-direct {v8, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x40b300000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v9, 0x40ba00000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v9, Lcc/j;

    invoke-direct {v9, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x40cb00000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v10, 0x40d100000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v10, Lcc/j;

    invoke-direct {v10, v1, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x40d300000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v11, 0x40d700000000L

    invoke-static {v11, v12, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    new-array v1, v1, [Lcc/j;

    const/4 v2, 0x0

    aput-object v8, v1, v2

    const/4 v2, 0x1

    aput-object v9, v1, v2

    const/4 v2, 0x2

    aput-object v10, v1, v2

    const/4 v2, 0x3

    aput-object v3, v1, v2

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v9

    new-instance v3, Lgh/b;

    const/4 v8, 0x1

    invoke-direct/range {v3 .. v8}, Lgh/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/io/Serializable;Ljava/lang/Object;I)V

    const/4 v12, 0x0

    const/16 v13, 0x1c

    const/4 v11, 0x0

    move-object v8, v0

    move-object v10, v3

    invoke-static/range {v8 .. v13}, Lvg/g0;->o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_ca} :catch_3e

    goto :goto_cf

    :goto_cb
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_cf
    return-void

    :pswitch_d0
    check-cast v2, Landroid/content/Context;

    check-cast v1, Lk2/m;

    invoke-static {v2}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object v0

    invoke-virtual {v0, v1}, Lk2/q;->a(Lk2/r;)V

    return-void

    :pswitch_dc
    check-cast v2, Le7/p;

    check-cast v1, Le7/q;

    iget-object v0, v2, Le7/p;->b:Lc5/n1$b;

    sget v2, Ld7/j0;->a:I

    iget-object v0, v0, Lc5/n1$b;->a:Lc5/n1;

    iput-object v1, v0, Lc5/n1;->J:Le7/q;

    iget-object v2, v0, Lc5/n1;->l:Ld5/a;

    invoke-virtual {v2, v1}, Ld5/a;->I(Le7/q;)V

    iget-object v0, v0, Lc5/n1;->g:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le7/j;

    invoke-interface {v2, v1}, Le7/j;->I(Le7/q;)V

    iget v3, v1, Le7/q;->a:I

    iget v4, v1, Le7/q;->b:I

    iget v5, v1, Le7/q;->c:I

    iget v6, v1, Le7/q;->d:F

    invoke-interface {v2, v3, v6, v4, v5}, Le7/j;->b(IFII)V

    goto :goto_f3

    :cond_10e
    return-void

    :pswitch_10f
    check-cast v2, Landroidx/activity/ComponentActivity;

    check-cast v1, Le/u;

    invoke-static {v2, v1}, Landroidx/activity/ComponentActivity;->access$addObserverForBackInvoker(Landroidx/activity/ComponentActivity;Le/u;)V

    return-void

    :pswitch_117
    check-cast v2, Lcom/applovin/mediation/adapters/AppLovinAdapterAdViewListener;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v2, v1}, Lcom/applovin/mediation/adapters/AppLovinAdapterAdViewListener;->a(Lcom/applovin/mediation/adapters/AppLovinAdapterAdViewListener;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    :pswitch_11f
    check-cast v2, Lcom/applovin/impl/adview/a;

    check-cast v1, Lcom/applovin/sdk/AppLovinAd;

    invoke-static {v2, v1}, Lcom/applovin/impl/adview/a;->o(Lcom/applovin/impl/adview/a;Lcom/applovin/sdk/AppLovinAd;)V

    return-void

    :pswitch_127
    check-cast v2, Lcom/applovin/adview/AppLovinFullscreenActivity;

    check-cast v1, Ljava/lang/Long;

    invoke-static {v2, v1}, Lcom/applovin/adview/AppLovinFullscreenActivity;->e(Lcom/applovin/adview/AppLovinFullscreenActivity;Ljava/lang/Long;)V

    return-void

    nop

    :pswitch_data_130
    .packed-switch 0x0
        :pswitch_127
        :pswitch_11f
        :pswitch_117
        :pswitch_10f
        :pswitch_dc
        :pswitch_d0
    .end packed-switch
.end method
