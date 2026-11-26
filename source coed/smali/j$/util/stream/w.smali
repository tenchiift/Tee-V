###### Class j$.util.stream.w (j$.util.stream.w)
.class public final Lj$/util/stream/w;
.super Lj$/util/stream/f5;


# instance fields
.field public b:Z

.field public final c:Lj$/util/f0;

.field public final synthetic d:Lj$/util/stream/x;


# direct methods
.method public constructor <init>(Lj$/util/stream/x;Lj$/util/stream/m5;)V
    .registers 4

    iput-object p1, p0, Lj$/util/stream/w;->d:Lj$/util/stream/x;

    invoke-direct {p0, p2}, Lj$/util/stream/f5;-><init>(Lj$/util/stream/m5;)V

    iget-object p1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p2, Lj$/util/f0;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lj$/util/f0;-><init>(Ljava/util/function/Consumer;I)V

    iput-object p2, p0, Lj$/util/stream/w;->c:Lj$/util/f0;

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 5

    iget-object v0, p0, Lj$/util/stream/w;->d:Lj$/util/stream/x;

    iget-object v0, v0, Lj$/util/stream/x;->t:Ljava/lang/Object;

    check-cast v0, Lj$/util/q;

    invoke-interface {v0, p1, p2}, Ljava/util/function/DoubleFunction;->apply(D)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/e0;

    if-eqz p1, :cond_3e

    :try_start_e
    iget-boolean p2, p0, Lj$/util/stream/w;->b:Z
    :try_end_10
    .catchall {:try_start_e .. :try_end_10} :catchall_1c

    iget-object v0, p0, Lj$/util/stream/w;->c:Lj$/util/f0;

    if-nez p2, :cond_1e

    :try_start_14
    invoke-interface {p1}, Lj$/util/stream/e0;->sequential()Lj$/util/stream/e0;

    move-result-object p2

    invoke-interface {p2, v0}, Lj$/util/stream/e0;->forEach(Ljava/util/function/DoubleConsumer;)V

    goto :goto_3e

    :catchall_1c
    move-exception p2

    goto :goto_35

    :cond_1e
    invoke-interface {p1}, Lj$/util/stream/e0;->sequential()Lj$/util/stream/e0;

    move-result-object p2

    invoke-interface {p2}, Lj$/util/stream/e0;->spliterator()Lj$/util/v0;

    move-result-object p2

    :cond_26
    iget-object v1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v1}, Lj$/util/stream/m5;->e()Z

    move-result v1

    if-nez v1, :cond_3e

    invoke-interface {p2, v0}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v1
    :try_end_32
    .catchall {:try_start_14 .. :try_end_32} :catchall_1c

    if-nez v1, :cond_26

    goto :goto_3e

    :goto_35
    :try_start_35
    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_39

    goto :goto_3d

    :catchall_39
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3d
    throw p2

    :cond_3e
    :goto_3e
    if-eqz p1, :cond_43

    invoke-interface {p1}, Ljava/lang/AutoCloseable;->close()V

    :cond_43
    return-void
.end method

.method public final c(J)V
    .registers 5

    iget-object p1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    const-wide/16 v0, -0x1

    invoke-interface {p1, v0, v1}, Lj$/util/stream/m5;->c(J)V

    return-void
.end method

.method public final e()Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/w;->b:Z

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    return v0
.end method
