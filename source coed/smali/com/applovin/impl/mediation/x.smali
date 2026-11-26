###### Class com.applovin.impl.mediation.x (com.applovin.impl.mediation.x)
.class public final synthetic Lcom/applovin/impl/mediation/x;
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

    iput p4, p0, Lcom/applovin/impl/mediation/x;->a:I

    iput-object p1, p0, Lcom/applovin/impl/mediation/x;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcom/applovin/impl/mediation/x;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcom/applovin/impl/mediation/x;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 12

    iget v0, p0, Lcom/applovin/impl/mediation/x;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lcom/applovin/impl/mediation/x;->d:Ljava/lang/Object;

    iget-object v3, p0, Lcom/applovin/impl/mediation/x;->c:Ljava/lang/Object;

    iget-object v4, p0, Lcom/applovin/impl/mediation/x;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_c0

    check-cast v4, Lvg/m0;

    check-cast v3, Ljava/util/List;

    check-cast v2, Ljava/util/ArrayList;

    iget-object v0, v4, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lvg/g0;

    new-instance v0, Lvg/h0;

    const/4 v6, 0x0

    invoke-direct {v0, v4, v3, v2, v6}, Lvg/h0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/ArrayList;I)V

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x387000000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x387300000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v7, 0x387800000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lcc/j;

    invoke-direct {v7, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v2, 0x387c00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v8, 0x388300000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    new-array v2, v2, [Lcc/j;

    aput-object v7, v2, v6

    aput-object v4, v2, v1

    invoke-static {v2}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v6

    new-instance v10, Lah/c0;

    const/16 v1, 0x8

    invoke-direct {v10, v0, v1}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v7, 0x1

    invoke-virtual/range {v5 .. v10}, Lvg/g0;->d(Ljava/util/LinkedHashMap;ZZZLpc/l;)V

    return-void

    :pswitch_75
    check-cast v4, Lcom/google/android/exoplayer2/source/rtsp/b;

    check-cast v3, Ljava/lang/String;

    check-cast v2, Lcom/google/android/exoplayer2/source/rtsp/a;

    iget-object v0, v4, Lcom/google/android/exoplayer2/source/rtsp/b;->c:Lc5/p;

    iget-object v0, v0, Lc5/p;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;

    iget-object v4, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->d:Lcom/google/android/exoplayer2/source/rtsp/f;

    iput-object v3, v0, Lcom/google/android/exoplayer2/source/rtsp/f$b;->c:Ljava/lang/String;

    invoke-interface {v2}, Lcom/google/android/exoplayer2/source/rtsp/a;->j()Lcom/google/android/exoplayer2/source/rtsp/g$a;

    move-result-object v0

    if-eqz v0, :cond_9e

    iget-object v3, v4, Lcom/google/android/exoplayer2/source/rtsp/f;->d:Lcom/google/android/exoplayer2/source/rtsp/d;

    invoke-interface {v2}, Lcom/google/android/exoplayer2/source/rtsp/a;->getLocalPort()I

    move-result v2

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/d;->i:Lcom/google/android/exoplayer2/source/rtsp/g;

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/rtsp/g;->c:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-boolean v1, v4, Lcom/google/android/exoplayer2/source/rtsp/f;->t:Z

    :cond_9e
    invoke-virtual {v4}, Lcom/google/android/exoplayer2/source/rtsp/f;->d()V

    return-void

    :pswitch_a2
    check-cast v4, Lmf/e;

    check-cast v3, Lmf/c;

    check-cast v2, Ljava/util/concurrent/CountDownLatch;

    iget-object v0, v4, Lmf/e;->f:Landroidx/lifecycle/s;

    invoke-static {v3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Landroidx/lifecycle/s;->v(Ljava/util/List;)V

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void

    :pswitch_b5
    check-cast v4, Lcom/applovin/impl/mediation/h;

    check-cast v3, Lcom/applovin/mediation/adapter/parameters/MaxAdapterResponseParameters;

    check-cast v2, Landroid/app/Activity;

    invoke-static {v4, v3, v2}, Lcom/applovin/impl/mediation/h;->b(Lcom/applovin/impl/mediation/h;Lcom/applovin/mediation/adapter/parameters/MaxAdapterResponseParameters;Landroid/app/Activity;)V

    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_b5
        :pswitch_a2
        :pswitch_75
    .end packed-switch
.end method
