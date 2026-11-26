###### Class com.unity3d.services.core.configuration.a (com.unity3d.services.core.configuration.a)
.class public final synthetic Lcom/unity3d/services/core/configuration/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/unity3d/services/core/configuration/a;->a:I

    iput-object p1, p0, Lcom/unity3d/services/core/configuration/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    iget v0, p0, Lcom/unity3d/services/core/configuration/a;->a:I

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    iget-object v3, p0, Lcom/unity3d/services/core/configuration/a;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_140

    check-cast v3, Lcc/j;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v4, 0x735700000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x735f00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_26
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_66

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->q()Lah/m1;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v4, 0x735200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v3, Lcc/j;->a:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    if-eqz v4, :cond_4d

    goto :goto_4e

    :cond_4d
    move-object v0, v1

    :goto_4e
    check-cast v0, Ljava/lang/Integer;

    iput-object v0, p2, Lah/m1;->q:Ljava/lang/Integer;

    sget-object p2, Lcc/r;->a:Lcc/r;

    sget-object p2, Lah/e2;->a:Lah/e2;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lah/e2;->i:Lah/v1;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object p2, p2, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {p2}, Lah/v1$a;->a()V

    goto :goto_26

    :cond_66
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_69
    check-cast v3, Lpc/a;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v4, 0x729c00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x72a400000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_85
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_9d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    invoke-static {v4, v1, v0, v2, v2}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    goto :goto_85

    :cond_9d
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_bb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x0

    invoke-static {v0, v1, p2, v4, v2}, Lah/i0;->w(Lah/i0;Lng/c;Lng/e;ZI)V

    goto :goto_a3

    :cond_bb
    if-eqz v3, :cond_c0

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_c0
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_c3
    check-cast v3, Lnh/l;

    iget-object v0, v3, Lnh/l;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v1

    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v3

    cmp-long v5, v1, v3

    if-lez v5, :cond_f0

    invoke-virtual {p2}, Lng/h;->v()J

    move-result-wide v1

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v5, v1, v3

    if-gez v5, :cond_f0

    sget-object v1, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v1, p1, Lng/e;->f:Lng/c;

    invoke-static {v0, p1, p2, v1}, Lvh/h0;->g(Landroid/app/Activity;Lng/e;Lng/h;Lng/c;)V

    goto :goto_f8

    :cond_f0
    new-instance p1, Lsh/r;

    invoke-direct {p1, p2, v0}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {p1}, Lsh/r;->a()V

    :goto_f8
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_fb
    move-object v0, v3

    check-cast v0, Landroid/app/Activity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/c;

    const-wide v3, 0x671000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x671300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p2, :cond_119

    iget-object v1, p2, Lng/c;->c:Ljava/lang/String;

    goto :goto_11f

    :cond_119
    iget-object p2, p1, Lng/e;->f:Lng/c;

    if-eqz p2, :cond_11f

    iget-object v1, p2, Lng/c;->c:Ljava/lang/String;

    :cond_11f
    :goto_11f
    iget-object p2, p1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v4, v1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/16 v11, 0x3e0

    const/4 v1, 0x0

    const/4 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v11}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_135
    check-cast v3, Lcom/unity3d/ads/core/domain/HttpClientProvider;

    check-cast p1, Lzc/c0;

    check-cast p2, Lgc/d;

    invoke-static {v3, p1, p2}, Lcom/unity3d/services/core/configuration/InitializeThread$InitializeStateConfig;->a(Lcom/unity3d/ads/core/domain/HttpClientProvider;Lzc/c0;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :pswitch_data_140
    .packed-switch 0x0
        :pswitch_135
        :pswitch_fb
        :pswitch_c3
        :pswitch_69
    .end packed-switch
.end method
