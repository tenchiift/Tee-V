###### Class j$.util.stream.k0 (j$.util.stream.k0)
.class public abstract Lj$/util/stream/k0;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/h8;


# instance fields
.field public a:Z

.field public b:Ljava/lang/Object;


# virtual methods
.method public synthetic accept(D)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->C()V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(I)V
    .registers 2

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1
.end method

.method public synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final accept(Ljava/lang/Object;)V
    .registers 3

    iget-boolean v0, p0, Lj$/util/stream/k0;->a:Z

    if-nez v0, :cond_9

    const/4 v0, 0x1

    iput-boolean v0, p0, Lj$/util/stream/k0;->a:Z

    iput-object p1, p0, Lj$/util/stream/k0;->b:Ljava/lang/Object;

    :cond_9
    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic c(J)V
    .registers 3

    return-void
.end method

.method public bridge synthetic d(Ljava/lang/Integer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/k0;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public final e()Z
    .registers 2

    iget-boolean v0, p0, Lj$/util/stream/k0;->a:Z

    return v0
.end method

.method public final synthetic end()V
    .registers 1

    return-void
.end method

.method public bridge synthetic l(Ljava/lang/Long;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/k0;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic n(Ljava/lang/Double;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/k0;->accept(Ljava/lang/Object;)V

    return-void
.end method
