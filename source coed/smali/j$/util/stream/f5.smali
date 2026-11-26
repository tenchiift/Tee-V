###### Class j$.util.stream.f5 (j$.util.stream.f5)
.class public abstract Lj$/util/stream/f5;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/j5;


# instance fields
.field public final a:Lj$/util/stream/m5;


# direct methods
.method public constructor <init>(Lj$/util/stream/m5;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/m5;

    iput-object p1, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    return-void
.end method


# virtual methods
.method public final synthetic accept(I)V
    .registers 2

    invoke-static {}, Lj$/util/stream/w3;->J()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final synthetic accept(J)V
    .registers 3

    invoke-static {}, Lj$/util/stream/w3;->K()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final bridge synthetic accept(Ljava/lang/Object;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->E(Lj$/util/stream/j5;Ljava/lang/Object;)V

    return-void
.end method

.method public final synthetic andThen(Ljava/util/function/Consumer;)Ljava/util/function/Consumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->c(Ljava/util/function/Consumer;Ljava/util/function/Consumer;)Lj$/util/concurrent/t;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic andThen(Ljava/util/function/DoubleConsumer;)Ljava/util/function/DoubleConsumer;
    .registers 2

    invoke-static {p0, p1}, Lj$/com/android/tools/r8/a;->d(Ljava/util/function/DoubleConsumer;Ljava/util/function/DoubleConsumer;)Lj$/util/function/b;

    move-result-object p1

    return-object p1
.end method

.method public c(J)V
    .registers 4

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/m5;->c(J)V

    return-void
.end method

.method public e()Z
    .registers 2

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->e()Z

    move-result v0

    return v0
.end method

.method public end()V
    .registers 2

    iget-object v0, p0, Lj$/util/stream/f5;->a:Lj$/util/stream/m5;

    invoke-interface {v0}, Lj$/util/stream/m5;->end()V

    return-void
.end method

.method public final synthetic n(Ljava/lang/Double;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->D(Lj$/util/stream/j5;Ljava/lang/Double;)V

    return-void
.end method
