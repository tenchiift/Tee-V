###### Class j$.util.stream.c4 (j$.util.stream.c4)
.class public final Lj$/util/stream/c4;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/r4;
.implements Lj$/util/stream/j5;


# instance fields
.field public a:Z

.field public b:D

.field public final synthetic c:Ljava/util/function/DoubleBinaryOperator;


# direct methods
.method public constructor <init>(Ljava/util/function/DoubleBinaryOperator;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/c4;->c:Ljava/util/function/DoubleBinaryOperator;

    return-void
.end method


# virtual methods
.method public final accept(D)V
    .registers 6

    iget-boolean v0, p0, Lj$/util/stream/c4;->a:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj$/util/stream/c4;->a:Z

    iput-wide p1, p0, Lj$/util/stream/c4;->b:D

    return-void

    :cond_a
    iget-object v0, p0, Lj$/util/stream/c4;->c:Ljava/util/function/DoubleBinaryOperator;

    iget-wide v1, p0, Lj$/util/stream/c4;->b:D

    invoke-interface {v0, v1, v2, p1, p2}, Ljava/util/function/DoubleBinaryOperator;->applyAsDouble(DD)D

    move-result-wide p1

    iput-wide p1, p0, Lj$/util/stream/c4;->b:D

    return-void
.end method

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

.method public final c(J)V
    .registers 3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lj$/util/stream/c4;->a:Z

    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lj$/util/stream/c4;->b:D

    return-void
.end method

.method public final synthetic e()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final synthetic end()V
    .registers 1

    return-void
.end method

.method public final get()Ljava/lang/Object;
    .registers 4

    iget-boolean v0, p0, Lj$/util/stream/c4;->a:Z

    if-eqz v0, :cond_7

    sget-object v0, Lj$/util/c0;->c:Lj$/util/c0;

    return-object v0

    :cond_7
    iget-wide v0, p0, Lj$/util/stream/c4;->b:D

    new-instance v2, Lj$/util/c0;

    invoke-direct {v2, v0, v1}, Lj$/util/c0;-><init>(D)V

    return-object v2
.end method

.method public final j(Lj$/util/stream/r4;)V
    .registers 4

    check-cast p1, Lj$/util/stream/c4;

    iget-boolean v0, p1, Lj$/util/stream/c4;->a:Z

    if-nez v0, :cond_b

    iget-wide v0, p1, Lj$/util/stream/c4;->b:D

    invoke-virtual {p0, v0, v1}, Lj$/util/stream/c4;->accept(D)V

    :cond_b
    return-void
.end method

.method public final synthetic n(Ljava/lang/Double;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->D(Lj$/util/stream/j5;Ljava/lang/Double;)V

    return-void
.end method
