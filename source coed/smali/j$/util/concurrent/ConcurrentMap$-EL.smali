###### Class j$.util.concurrent.ConcurrentMap$EL (j$.util.concurrent.ConcurrentMap$-EL)
.class public final synthetic Lj$/util/concurrent/ConcurrentMap$-EL;
.super Ljava/lang/Object;


# direct methods
.method public static replaceAll(Ljava/util/concurrent/ConcurrentMap;Ljava/util/function/BiFunction;)V
    .registers 5

    instance-of v0, p0, Lj$/util/concurrent/u;

    if-eqz v0, :cond_a

    check-cast p0, Lj$/util/concurrent/u;

    invoke-interface {p0, p1}, Lj$/util/Map;->replaceAll(Ljava/util/function/BiFunction;)V

    return-void

    :cond_a
    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lj$/util/concurrent/t;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p0, p1}, Lj$/util/concurrent/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    if-eqz v0, :cond_1b

    check-cast p0, Lj$/util/concurrent/u;

    invoke-interface {p0, v1}, Lj$/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    return-void

    :cond_1b
    invoke-static {p0, v1}, Lj$/com/android/tools/r8/a;->i(Ljava/util/concurrent/ConcurrentMap;Ljava/util/function/BiConsumer;)V

    return-void
.end method
