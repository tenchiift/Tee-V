###### Class k2.j (k2.j)
.class public final Lk2/j;
.super Ljava/lang/Object;

# interfaces
.implements Lt9/a;


# instance fields
.field public final a:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "TR;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lzc/m1;)V
    .registers 3

    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lk2/j;->a:Lv2/c;

    new-instance v0, Lk2/i;

    invoke-direct {v0, p0}, Lk2/i;-><init>(Lk2/j;)V

    invoke-virtual {p1, v0}, Lzc/p1;->w(Lpc/l;)Lzc/s0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 4

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0, p1, p2}, Lv2/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public final cancel(Z)Z
    .registers 3

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0, p1}, Lv2/a;->cancel(Z)Z

    move-result p1

    return p1
.end method

.method public final get()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TR;"
        }
    .end annotation

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0}, Lv2/a;->get()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Ljava/util/concurrent/TimeUnit;",
            ")TR;"
        }
    .end annotation

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0, p1, p2, p3}, Lv2/a;->get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final isCancelled()Z
    .registers 2

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    iget-object v0, v0, Lv2/a;->a:Ljava/lang/Object;

    instance-of v0, v0, Lv2/a$b;

    return v0
.end method

.method public final isDone()Z
    .registers 2

    iget-object v0, p0, Lk2/j;->a:Lv2/c;

    invoke-virtual {v0}, Lv2/a;->isDone()Z

    move-result v0

    return v0
.end method
