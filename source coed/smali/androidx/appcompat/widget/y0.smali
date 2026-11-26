###### Class androidx.appcompat.widget.y0 (androidx.appcompat.widget.y0)
.class public final synthetic Landroidx/appcompat/widget/y0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/appcompat/widget/y0;->a:I

    iput-object p1, p0, Landroidx/appcompat/widget/y0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Landroidx/appcompat/widget/y0;->a:I

    iget-object v1, p0, Landroidx/appcompat/widget/y0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_a2

    check-cast v1, Ljava/util/concurrent/ExecutorService;

    if-eqz v1, :cond_23

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    :try_start_e
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x2

    invoke-interface {v1, v2, v3, v0}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_1d

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_1d
    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_1f
    .catch Ljava/lang/InterruptedException; {:try_start_e .. :try_end_1f} :catch_20

    goto :goto_23

    :catch_20
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_23
    :goto_23
    const-wide/16 v0, 0x1f4

    :try_start_25
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_28} :catch_28

    :catch_28
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    new-instance v0, Ljava/lang/RuntimeException;

    const-wide v1, 0x126300000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_46
    check-cast v1, Ld5/a;

    iget-object v0, v1, Ld5/a;->e:Ld7/o;

    iget-object v1, v0, Ld7/o;->d:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_50
    :goto_50
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_71

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ld7/o$c;

    iget-object v5, v0, Ld7/o;->c:Ld7/o$b;

    iput-boolean v4, v3, Ld7/o$c;->d:Z

    iget-boolean v4, v3, Ld7/o$c;->c:Z

    if-eqz v4, :cond_50

    iget-object v4, v3, Ld7/o$c;->a:Ljava/lang/Object;

    iget-object v3, v3, Ld7/o$c;->b:Ld7/i$a;

    invoke-virtual {v3}, Ld7/i$a;->b()Ld7/i;

    move-result-object v3

    invoke-interface {v5, v4, v3}, Ld7/o$b;->a(Ljava/lang/Object;Ld7/i;)V

    goto :goto_50

    :cond_71
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->clear()V

    iput-boolean v4, v0, Ld7/o;->g:Z

    return-void

    :pswitch_77
    check-cast v1, Lcom/unity3d/services/ads/operation/load/LoadOperationState;

    invoke-static {v1}, Lcom/unity3d/services/ads/operation/load/LoadModuleDecoratorTimeout;->a(Lcom/unity3d/services/ads/operation/load/LoadOperationState;)V

    return-void

    :pswitch_7d
    check-cast v1, Lcom/applovin/impl/z1;

    invoke-static {v1}, Lcom/applovin/impl/z1;->C(Lcom/applovin/impl/z1;)V

    return-void

    :pswitch_83
    check-cast v1, Lcom/applovin/impl/u2;

    invoke-virtual {v1}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void

    :pswitch_89
    check-cast v1, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;

    invoke-static {v1}, Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;->t(Lcom/applovin/impl/sdk/nativeAd/AppLovinNativeAdImpl;)V

    return-void

    :pswitch_8f
    check-cast v1, Lcom/applovin/impl/c2;

    invoke-static {v1}, Lcom/applovin/impl/c2;->F(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_95
    check-cast v1, Lcom/applovin/impl/adview/a;

    invoke-static {v1}, Lcom/applovin/impl/adview/a;->k(Lcom/applovin/impl/adview/a;)V

    return-void

    :pswitch_9b
    check-cast v1, Landroidx/appcompat/widget/z0;

    invoke-virtual {v1}, Landroidx/appcompat/widget/z0;->a()V

    return-void

    nop

    :pswitch_data_a2
    .packed-switch 0x0
        :pswitch_9b
        :pswitch_95
        :pswitch_8f
        :pswitch_89
        :pswitch_83
        :pswitch_7d
        :pswitch_77
        :pswitch_46
    .end packed-switch
.end method
