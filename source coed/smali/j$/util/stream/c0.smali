###### Class j$.util.stream.c0 (j$.util.stream.c0)
.class public final synthetic Lj$/util/stream/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/e0;


# instance fields
.field public final synthetic a:Ljava/util/stream/DoubleStream;


# direct methods
.method public synthetic constructor <init>(Ljava/util/stream/DoubleStream;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    return-void
.end method

.method public static synthetic f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Lj$/util/stream/d0;

    if-eqz v0, :cond_d

    check-cast p0, Lj$/util/stream/d0;

    iget-object p0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    return-object p0

    :cond_d
    new-instance v0, Lj$/util/stream/c0;

    invoke-direct {v0, p0}, Lj$/util/stream/c0;-><init>(Ljava/util/stream/DoubleStream;)V

    return-object v0
.end method


# virtual methods
.method public final synthetic B()Z
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->noneMatch(Ljava/util/function/DoublePredicate;)Z

    move-result v0

    return v0
.end method

.method public final synthetic a()Lj$/util/stream/e0;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->takeWhile(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic average()Lj$/util/c0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->average()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic b()Lj$/util/stream/e0;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->filter(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic boxed()Lj$/util/stream/Stream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->boxed()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/x6;->f(Ljava/util/stream/Stream;)Lj$/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic c()Lj$/util/stream/e0;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->dropWhile(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic close()V
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->close()V

    return-void
.end method

.method public final synthetic collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/stream/DoubleStream;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic count()J
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->count()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d(Lj$/util/q;)Lj$/util/stream/e0;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    new-instance v1, Lj$/util/q;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lj$/util/q;-><init>(I)V

    iput-object p1, v1, Lj$/util/q;->b:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljava/util/stream/DoubleStream;->flatMap(Ljava/util/function/DoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic distinct()Lj$/util/stream/e0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->distinct()Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic e()Lj$/util/stream/e0;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->map(Ljava/util/function/DoubleUnaryOperator;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    instance-of v1, p1, Lj$/util/stream/c0;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/stream/c0;

    iget-object p1, p1, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic findAny()Lj$/util/c0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->findAny()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic findFirst()Lj$/util/c0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->findFirst()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic forEach(Ljava/util/function/DoubleConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/DoubleStream;->forEach(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic forEachOrdered(Ljava/util/function/DoubleConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/DoubleStream;->forEachOrdered(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic isParallel()Z
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->isParallel()Z

    move-result v0

    return v0
.end method

.method public final synthetic iterator()Lj$/util/i0;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->iterator()Ljava/util/PrimitiveIterator$OfDouble;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    instance-of v1, v0, Lj$/util/h0;

    if-eqz v1, :cond_13

    check-cast v0, Lj$/util/h0;

    iget-object v0, v0, Lj$/util/h0;->a:Lj$/util/i0;

    return-object v0

    :cond_13
    new-instance v1, Lj$/util/g0;

    invoke-direct {v1, v0}, Lj$/util/g0;-><init>(Ljava/util/PrimitiveIterator$OfDouble;)V

    return-object v1
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic limit(J)Lj$/util/stream/e0;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1, p2}, Ljava/util/stream/DoubleStream;->limit(J)Ljava/util/stream/DoubleStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToObj(Ljava/util/function/DoubleFunction;)Lj$/util/stream/Stream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/DoubleStream;->mapToObj(Ljava/util/function/DoubleFunction;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/x6;->f(Ljava/util/stream/Stream;)Lj$/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic max()Lj$/util/c0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->max()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic min()Lj$/util/c0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->min()Ljava/util/OptionalDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic o()Z
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->anyMatch(Ljava/util/function/DoublePredicate;)Z

    move-result v0

    return v0
.end method

.method public final synthetic onClose(Ljava/lang/Runnable;)Lj$/util/stream/g;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/BaseStream;->onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/e;->f(Ljava/util/stream/BaseStream;)Lj$/util/stream/g;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic parallel()Lj$/util/stream/e0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->parallel()Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic parallel()Lj$/util/stream/g;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->parallel()Ljava/util/stream/BaseStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/e;->f(Ljava/util/stream/BaseStream;)Lj$/util/stream/g;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic peek(Ljava/util/function/DoubleConsumer;)Lj$/util/stream/e0;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/DoubleStream;->peek(Ljava/util/function/DoubleConsumer;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic reduce(DLjava/util/function/DoubleBinaryOperator;)D
    .registers 5

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1, p2, p3}, Ljava/util/stream/DoubleStream;->reduce(DLjava/util/function/DoubleBinaryOperator;)D

    move-result-wide p1

    return-wide p1
.end method

.method public final synthetic reduce(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/c0;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1}, Ljava/util/stream/DoubleStream;->reduce(Ljava/util/function/DoubleBinaryOperator;)Ljava/util/OptionalDouble;

    move-result-object p1

    invoke-static {p1}, Lj$/util/e;->j(Ljava/util/OptionalDouble;)Lj$/util/c0;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sequential()Lj$/util/stream/e0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sequential()Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sequential()Lj$/util/stream/g;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sequential()Ljava/util/stream/BaseStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/e;->f(Ljava/util/stream/BaseStream;)Lj$/util/stream/g;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic skip(J)Lj$/util/stream/e0;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0, p1, p2}, Ljava/util/stream/DoubleStream;->skip(J)Ljava/util/stream/DoubleStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sorted()Lj$/util/stream/e0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sorted()Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/c0;->f(Ljava/util/stream/DoubleStream;)Lj$/util/stream/e0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Lj$/util/Spliterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->spliterator()Ljava/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/f1;->a(Ljava/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Lj$/util/v0;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->spliterator()Ljava/util/Spliterator$OfDouble;

    move-result-object v0

    invoke-static {v0}, Lj$/util/t0;->a(Ljava/util/Spliterator$OfDouble;)Lj$/util/v0;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sum()D
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sum()D

    move-result-wide v0

    return-wide v0
.end method

.method public final summaryStatistics()Lj$/util/x;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->summaryStatistics()Ljava/util/DoubleSummaryStatistics;

    new-instance v0, Ljava/lang/Error;

    const-string v1, "Java 8+ API desugaring (library desugaring) cannot convert from java.util.DoubleSummaryStatistics"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final synthetic t()Z
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->allMatch(Ljava/util/function/DoublePredicate;)Z

    move-result v0

    return v0
.end method

.method public final synthetic toArray()[D
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->toArray()[D

    move-result-object v0

    return-object v0
.end method

.method public final synthetic u()Lj$/util/stream/n1;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->mapToLong(Ljava/util/function/DoubleToLongFunction;)Ljava/util/stream/LongStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/l1;->f(Ljava/util/stream/LongStream;)Lj$/util/stream/n1;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic unordered()Lj$/util/stream/g;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v0}, Ljava/util/stream/BaseStream;->unordered()Ljava/util/stream/BaseStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/e;->f(Ljava/util/stream/BaseStream;)Lj$/util/stream/g;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic z()Lj$/util/stream/IntStream;
    .registers 3

    const/4 v0, 0x0

    iget-object v1, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    invoke-interface {v1, v0}, Ljava/util/stream/DoubleStream;->mapToInt(Ljava/util/function/DoubleToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/IntStream$VivifiedWrapper;->convert(Ljava/util/stream/IntStream;)Lj$/util/stream/IntStream;

    move-result-object v0

    return-object v0
.end method
