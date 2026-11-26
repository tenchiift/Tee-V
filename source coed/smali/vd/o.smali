###### Class vd.o (vd.o)
.class public final Lvd/o;
.super Lvd/j0;


# instance fields
.field public a:Lvd/j0;


# direct methods
.method public constructor <init>(Lvd/j0;)V
    .registers 2

    invoke-direct {p0}, Lvd/j0;-><init>()V

    iput-object p1, p0, Lvd/o;->a:Lvd/j0;

    return-void
.end method


# virtual methods
.method public final awaitSignal(Ljava/util/concurrent/locks/Condition;)V
    .registers 3

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0, p1}, Lvd/j0;->awaitSignal(Ljava/util/concurrent/locks/Condition;)V

    return-void
.end method

.method public final cancel()V
    .registers 2

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->cancel()V

    return-void
.end method

.method public final clearDeadline()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->clearDeadline()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public final clearTimeout()Lvd/j0;
    .registers 2

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->clearTimeout()Lvd/j0;

    move-result-object v0

    return-object v0
.end method

.method public final deadlineNanoTime()J
    .registers 3

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->deadlineNanoTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public final deadlineNanoTime(J)Lvd/j0;
    .registers 4

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0, p1, p2}, Lvd/j0;->deadlineNanoTime(J)Lvd/j0;

    move-result-object p1

    return-object p1
.end method

.method public final hasDeadline()Z
    .registers 2

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->hasDeadline()Z

    move-result v0

    return v0
.end method

.method public final throwIfReached()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->throwIfReached()V

    return-void
.end method

.method public final timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;
    .registers 5

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0, p1, p2, p3}, Lvd/j0;->timeout(JLjava/util/concurrent/TimeUnit;)Lvd/j0;

    move-result-object p1

    return-object p1
.end method

.method public final timeoutNanos()J
    .registers 3

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0}, Lvd/j0;->timeoutNanos()J

    move-result-wide v0

    return-wide v0
.end method

.method public final waitUntilNotified(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Lvd/o;->a:Lvd/j0;

    invoke-virtual {v0, p1}, Lvd/j0;->waitUntilNotified(Ljava/lang/Object;)V

    return-void
.end method
