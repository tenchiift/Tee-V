###### Class wh.a (wh.a)
.class public final Lwh/a;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Lwh/t0;

.field public static final b:Ljava/util/concurrent/Semaphore;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/util/concurrent/Semaphore;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/Semaphore;-><init>(I)V

    sput-object v0, Lwh/a;->b:Ljava/util/concurrent/Semaphore;

    return-void
.end method

.method public static a(Lpc/l;Lzf/a;)V
    .registers 6

    const-wide v0, 0x18700000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x18f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lwh/a;->b:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->acquire()V

    :try_start_17
    sget-object v1, Lzf/h;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lzf/h$a;

    new-instance v2, Lah/j1;

    invoke-direct {v2, p0, p1}, Lah/j1;-><init>(Lpc/l;Lzf/a;)V

    new-instance v3, Lvh/k1;

    invoke-direct {v3, p0, p1}, Lvh/k1;-><init>(Lpc/l;Lzf/a;)V

    invoke-virtual {v1, p1, v2, v3}, Lzf/h$a;->a(Lzf/a;Lpc/p;Lpc/l;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_2c} :catch_2d

    return-void

    :catch_2d
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    throw p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V
    .registers 6

    const-wide v0, 0x1a400000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x1aa00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x1b300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lkg/s0;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, p2, v1}, Lkg/s0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static c(Lpc/a;)V
    .registers 5

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    const-wide v1, 0x1f100000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    if-nez v1, :cond_f

    return-void

    :cond_f
    new-instance v1, Lig/b;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lig/b;-><init>(Lpc/a;I)V

    const-wide v2, 0x1f400000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p0, Lsh/e2;

    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lsh/e2;-><init>(Lpc/a;I)V

    invoke-static {p0}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static d(Lwh/t0;)V
    .registers 5

    sput-object p0, Lwh/a;->a:Lwh/t0;

    sget-object v0, Lvh/g;->a:Ljava/lang/Object;

    if-eqz p0, :cond_32

    iget-object p0, p0, Lwh/t0;->g:Ljava/util/List;

    if-eqz p0, :cond_32

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_19
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lwh/t0$b;

    new-instance v2, Lvh/g$a;

    iget-object v3, v1, Lwh/t0$b;->a:Ljava/lang/String;

    iget-object v1, v1, Lwh/t0$b;->b:Ljava/lang/String;

    invoke-direct {v2, v3, v1}, Lvh/g$a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_32
    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_34
    sput-object v0, Lvh/g;->a:Ljava/lang/Object;

    return-void
.end method
