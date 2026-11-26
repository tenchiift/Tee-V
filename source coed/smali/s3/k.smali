###### Class s3.k (s3.k)
.class public final Ls3/k;
.super Ljava/lang/Object;


# static fields
.field public static volatile e:Ls3/d;


# instance fields
.field public final a:La4/a;

.field public final b:La4/a;

.field public final c:Lw3/d;

.field public final d:Lx3/j;


# direct methods
.method public constructor <init>(La4/a;La4/a;Lw3/d;Lx3/j;Lx3/l;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls3/k;->a:La4/a;

    iput-object p2, p0, Ls3/k;->b:La4/a;

    iput-object p3, p0, Ls3/k;->c:Lw3/d;

    iput-object p4, p0, Ls3/k;->d:Lx3/j;

    iget-object p1, p5, Lx3/l;->a:Ljava/util/concurrent/Executor;

    new-instance p2, Lqd/b;

    invoke-direct {p2, p5}, Lqd/b;-><init>(Lx3/l;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a()Ls3/k;
    .registers 2

    sget-object v0, Ls3/k;->e:Ls3/d;

    if-eqz v0, :cond_d

    iget-object v0, v0, Ls3/d;->e:Lbc/a;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ls3/k;

    return-object v0

    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Not initialized!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static b(Landroid/content/Context;)V
    .registers 3

    sget-object v0, Ls3/k;->e:Ls3/d;

    if-nez v0, :cond_22

    const-class v0, Ls3/k;

    monitor-enter v0

    :try_start_7
    sget-object v1, Ls3/k;->e:Ls3/d;

    if-nez v1, :cond_1e

    new-instance v1, Ls3/d$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p0, v1, Ls3/d$a;->a:Landroid/content/Context;

    invoke-virtual {v1}, Ls3/d$a;->a()Ls3/d;

    move-result-object p0

    sput-object p0, Ls3/k;->e:Ls3/d;

    goto :goto_1e

    :catchall_1c
    move-exception p0

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_7 .. :try_end_21} :catchall_1c

    throw p0

    :cond_22
    return-void
.end method
