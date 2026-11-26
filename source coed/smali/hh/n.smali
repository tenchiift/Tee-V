###### Class hh.n (hh.n)
.class public final Lhh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lhh/m$a;


# instance fields
.field public final a:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "Lfh/j;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lag/x;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/x<",
            "Lhh/y;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lng/e;

.field public final d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lfg/c;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic e:Lhh/o;

.field public final synthetic f:Lhh/z;


# direct methods
.method public constructor <init>(Lhh/o;Lhh/z;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhh/n;->e:Lhh/o;

    iput-object p2, p0, Lhh/n;->f:Lhh/z;

    new-instance p1, Lag/x;

    new-instance p2, Lah/q0;

    const/4 v0, 0x4

    invoke-direct {p2, v0}, Lah/q0;-><init>(I)V

    invoke-direct {p1, p2}, Lag/x;-><init>(Lpc/a;)V

    iput-object p1, p0, Lhh/n;->a:Lag/x;

    new-instance p1, Lag/x;

    new-instance p2, Lah/a3;

    const/4 v0, 0x3

    invoke-direct {p2, v0}, Lah/a3;-><init>(I)V

    invoke-direct {p1, p2}, Lag/x;-><init>(Lpc/a;)V

    iput-object p1, p0, Lhh/n;->b:Lag/x;

    new-instance p1, Ljava/util/ArrayList;

    const/16 p2, 0x64

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p1, p0, Lhh/n;->d:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;Lng/e;)V
    .registers 11

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lhh/n;->e:Lhh/o;

    iget-object v1, v0, Lhh/o;->d:Ljava/lang/Long;

    if-nez v1, :cond_12

    invoke-virtual {p2}, Lng/e;->p()J

    move-result-wide v1

    goto :goto_28

    :cond_12
    invoke-virtual {p2}, Lng/e;->p()J

    move-result-wide v2

    sget-object v4, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lag/g0;->a:J

    add-long/2addr v4, v6

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v1

    :goto_28
    invoke-static {p1, p2, v1, v2}, Lhh/f0;->b(Ljava/util/List;Lng/e;J)Lwc/f;

    move-result-object p1

    new-instance v1, Lag/f;

    const/4 v2, 0x1

    invoke-direct {v1, v2, p0, p2}, Lag/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v3, Ljg/w;

    const/4 v4, 0x6

    invoke-direct {v3, v1, v4}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lwc/t;

    invoke-direct {v1, p1, v3}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    invoke-static {v1}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object p1

    iget-object v0, v0, Lhh/o;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->addAndGet(I)I

    sget-object v0, Lah/s0;->a:Lfg/b;

    if-eqz v0, :cond_4f

    goto :goto_50

    :cond_4f
    const/4 v0, 0x0

    :goto_50
    iget-object p2, p2, Lng/e;->a:Ljava/lang/String;

    iget-object v1, p0, Lhh/n;->f:Lhh/z;

    iget-boolean v3, v1, Lhh/z;->d:Z

    if-nez v3, :cond_5e

    iget-object v1, v1, Lhh/z;->c:Ljava/util/List;

    if-eqz v1, :cond_5d

    goto :goto_5e

    :cond_5d
    const/4 v2, 0x0

    :cond_5e
    :goto_5e
    const/16 v1, 0x8

    invoke-static {v0, p2, p1, v2, v1}, Lfg/b;->d(Lfg/b;Ljava/lang/String;Ljava/util/List;ZI)V

    return-void
.end method

.method public final declared-synchronized b()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lhh/n;->c:Lng/e;

    if-eqz v0, :cond_15

    iget-object v1, p0, Lhh/n;->d:Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    iget-object v1, p0, Lhh/n;->d:Ljava/util/ArrayList;

    invoke-virtual {p0, v1, v0}, Lhh/n;->a(Ljava/util/List;Lng/e;)V
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_13

    goto :goto_15

    :catchall_13
    move-exception v0

    goto :goto_17

    :cond_15
    :goto_15
    monitor-exit p0

    return-void

    :goto_17
    :try_start_17
    monitor-exit p0
    :try_end_18
    .catchall {:try_start_17 .. :try_end_18} :catchall_13

    throw v0
.end method
