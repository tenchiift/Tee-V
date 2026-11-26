###### Class zc.t1 (zc.t1)
.class public final Lzc/t1;
.super Lgc/a;

# interfaces
.implements Lzc/j1;


# static fields
.field public static final a:Lzc/t1;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lzc/t1;

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-direct {v0, v1}, Lgc/a;-><init>(Lgc/f$c;)V

    sput-object v0, Lzc/t1;->a:Lzc/t1;

    return-void
.end method


# virtual methods
.method public final K(ZZLzc/n1;)Lzc/s0;
    .registers 4

    sget-object p1, Lzc/u1;->a:Lzc/u1;

    return-object p1
.end method

.method public final a(Ljava/util/concurrent/CancellationException;)V
    .registers 2

    return-void
.end method

.method public final getParent()Lzc/j1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final isActive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final isCancelled()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final q()Ljava/util/concurrent/CancellationException;
    .registers 3

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This job is always active"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final s(Lzc/p1;)Lzc/m;
    .registers 2

    sget-object p1, Lzc/u1;->a:Lzc/u1;

    return-object p1
.end method

.method public final start()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "NonCancellable"

    return-object v0
.end method

.method public final w(Lpc/l;)Lzc/s0;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Ljava/lang/Throwable;",
            "Lcc/r;",
            ">;)",
            "Lzc/s0;"
        }
    .end annotation

    sget-object p1, Lzc/u1;->a:Lzc/u1;

    return-object p1
.end method
