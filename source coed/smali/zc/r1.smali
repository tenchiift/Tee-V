###### Class zc.r1 (zc.r1)
.class public final Lzc/r1;
.super Lzc/z1;


# instance fields
.field public final d:Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lgc/f;Lpc/p;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f;",
            "Lpc/p<",
            "-",
            "Lzc/c0;",
            "-",
            "Lgc/d<",
            "-",
            "Lcc/r;",
            ">;+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lzc/a;-><init>(Lgc/f;Z)V

    invoke-static {p0, p0, p2}, Landroidx/appcompat/widget/i;->i(Lgc/d;Lgc/d;Lpc/p;)Lgc/d;

    move-result-object p1

    iput-object p1, p0, Lzc/r1;->d:Lgc/d;

    return-void
.end method


# virtual methods
.method public final e0()V
    .registers 3

    iget-object v0, p0, Lzc/r1;->d:Lgc/d;

    :try_start_2
    invoke-static {v0}, Landroidx/appcompat/widget/i;->n(Lgc/d;)Lgc/d;

    move-result-object v0

    sget-object v1, Lcc/r;->a:Lcc/r;

    invoke-static {v0, v1}, Led/i;->a(Lgc/d;Ljava/lang/Object;)V
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception v0

    new-instance v1, Lcc/k$a;

    invoke-direct {v1, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Lzc/a;->resumeWith(Ljava/lang/Object;)V

    throw v0
.end method
