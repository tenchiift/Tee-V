###### Class j$.util.stream.d0 (j$.util.stream.d0)
.class public final synthetic Lj$/util/stream/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/stream/DoubleStream;


# instance fields
.field public final synthetic a:Lj$/util/stream/e0;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/e0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    return-void
.end method

.method public static synthetic f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Lj$/util/stream/c0;

    if-eqz v0, :cond_d

    check-cast p0, Lj$/util/stream/c0;

    iget-object p0, p0, Lj$/util/stream/c0;->a:Ljava/util/stream/DoubleStream;

    return-object p0

    :cond_d
    new-instance v0, Lj$/util/stream/d0;

    invoke-direct {v0, p0}, Lj$/util/stream/d0;-><init>(Lj$/util/stream/e0;)V

    return-object v0
.end method


# virtual methods
.method public final synthetic allMatch(Ljava/util/function/DoublePredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->t()Z

    move-result p1

    return p1
.end method

.method public final synthetic anyMatch(Ljava/util/function/DoublePredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->o()Z

    move-result p1

    return p1
.end method

.method public final synthetic average()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->average()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic boxed()Ljava/util/stream/Stream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->boxed()Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/Stream$Wrapper;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic close()V
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Ljava/lang/AutoCloseable;->close()V

    return-void
.end method

.method public final synthetic collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1, p2, p3}, Lj$/util/stream/e0;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjDoubleConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic count()J
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->count()J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic distinct()Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->distinct()Lj$/util/stream/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic dropWhile(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->c()Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    instance-of v1, p1, Lj$/util/stream/d0;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/stream/d0;

    iget-object p1, p1, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic filter(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->b()Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic findAny()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->findAny()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic findFirst()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->findFirst()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final flatMap(Ljava/util/function/DoubleFunction;)Ljava/util/stream/DoubleStream;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    new-instance v1, Lj$/util/q;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Lj$/util/q;-><init>(I)V

    iput-object p1, v1, Lj$/util/q;->b:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lj$/util/stream/e0;->d(Lj$/util/q;)Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic forEach(Ljava/util/function/DoubleConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/e0;->forEach(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic forEachOrdered(Ljava/util/function/DoubleConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/e0;->forEachOrdered(Ljava/util/function/DoubleConsumer;)V

    return-void
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic isParallel()Z
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->isParallel()Z

    move-result v0

    return v0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic iterator()Ljava/util/PrimitiveIterator$OfDouble;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->iterator()Lj$/util/i0;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    instance-of v1, v0, Lj$/util/g0;

    if-eqz v1, :cond_13

    check-cast v0, Lj$/util/g0;

    iget-object v0, v0, Lj$/util/g0;->a:Ljava/util/PrimitiveIterator$OfDouble;

    return-object v0

    :cond_13
    new-instance v1, Lj$/util/h0;

    invoke-direct {v1, v0}, Lj$/util/h0;-><init>(Lj$/util/i0;)V

    return-object v1
.end method

.method public final synthetic limit(J)Ljava/util/stream/DoubleStream;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/e0;->limit(J)Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic map(Ljava/util/function/DoubleUnaryOperator;)Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->e()Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToInt(Ljava/util/function/DoubleToIntFunction;)Ljava/util/stream/IntStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->z()Lj$/util/stream/IntStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/IntStream$Wrapper;->convert(Lj$/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToLong(Ljava/util/function/DoubleToLongFunction;)Ljava/util/stream/LongStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->u()Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToObj(Ljava/util/function/DoubleFunction;)Ljava/util/stream/Stream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/e0;->mapToObj(Ljava/util/function/DoubleFunction;)Lj$/util/stream/Stream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/Stream$Wrapper;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic max()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->max()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic min()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->min()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic noneMatch(Ljava/util/function/DoublePredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->B()Z

    move-result p1

    return p1
.end method

.method public final synthetic onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/g;->onClose(Ljava/lang/Runnable;)Lj$/util/stream/g;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic parallel()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->parallel()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic parallel()Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->parallel()Lj$/util/stream/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic peek(Ljava/util/function/DoubleConsumer;)Ljava/util/stream/DoubleStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/e0;->peek(Ljava/util/function/DoubleConsumer;)Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic reduce(DLjava/util/function/DoubleBinaryOperator;)D
    .registers 5

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1, p2, p3}, Lj$/util/stream/e0;->reduce(DLjava/util/function/DoubleBinaryOperator;)D

    move-result-wide p1

    return-wide p1
.end method

.method public final synthetic reduce(Ljava/util/function/DoubleBinaryOperator;)Ljava/util/OptionalDouble;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1}, Lj$/util/stream/e0;->reduce(Ljava/util/function/DoubleBinaryOperator;)Lj$/util/c0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sequential()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->sequential()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sequential()Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->sequential()Lj$/util/stream/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic skip(J)Ljava/util/stream/DoubleStream;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/e0;->skip(J)Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sorted()Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->sorted()Lj$/util/stream/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Ljava/util/Spliterator$OfDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->spliterator()Lj$/util/v0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/u0;->a(Lj$/util/v0;)Ljava/util/Spliterator$OfDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Ljava/util/Spliterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Spliterator$Wrapper;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sum()D
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->sum()D

    move-result-wide v0

    return-wide v0
.end method

.method public final summaryStatistics()Ljava/util/DoubleSummaryStatistics;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->summaryStatistics()Lj$/util/x;

    new-instance v0, Ljava/lang/Error;

    const-string v1, "Java 8+ API desugaring (library desugaring) cannot convert to java.util.DoubleSummaryStatistics"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final synthetic takeWhile(Ljava/util/function/DoublePredicate;)Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {p1}, Lj$/util/stream/e0;->a()Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic toArray()[D
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/e0;->toArray()[D

    move-result-object v0

    return-object v0
.end method

.method public final synthetic unordered()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/d0;->a:Lj$/util/stream/e0;

    invoke-interface {v0}, Lj$/util/stream/g;->unordered()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method
