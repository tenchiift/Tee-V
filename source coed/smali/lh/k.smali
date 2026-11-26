###### Class lh.k (lh.k)
.class public final synthetic Llh/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Llh/k;->a:I

    iput-object p1, p0, Llh/k;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Llh/k;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Llh/k;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_ca

    check-cast v2, Landroid/app/Activity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v0

    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v3

    cmp-long v5, v0, v3

    if-lez v5, :cond_34

    invoke-virtual {p2}, Lng/h;->v()J

    move-result-wide v0

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    cmp-long v5, v0, v3

    if-gez v5, :cond_34

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    iget-object v0, p1, Lng/e;->f:Lng/c;

    invoke-static {v2, p1, p2, v0}, Lvh/h0;->g(Landroid/app/Activity;Lng/e;Lng/h;Lng/c;)V

    goto :goto_3c

    :cond_34
    new-instance p1, Lsh/r;

    invoke-direct {p1, p2, v2}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {p1}, Lsh/r;->a()V

    :goto_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3f
    check-cast v2, Lpc/a;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v3, 0x727700000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x727f00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lah/v1;->i(Lng/e;Z)V

    goto :goto_5b

    :cond_76
    check-cast p2, Ljava/lang/Iterable;

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_97

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Lah/v1;->i(Lng/e;Z)V

    goto :goto_7c

    :cond_97
    if-eqz v2, :cond_9c

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_9c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_9f
    check-cast v2, Lcg/z;

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v3, 0x66e900000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x66ed00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->a(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;Ljava/lang/String;)Lng/c;

    move-result-object p2

    if-eqz p2, :cond_c7

    const/4 v0, 0x0

    const/16 v1, 0xc

    invoke-static {p2, p1, v0, v1}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    :cond_c7
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_9f
        :pswitch_3f
    .end packed-switch
.end method
