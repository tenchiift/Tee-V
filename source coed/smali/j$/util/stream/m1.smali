###### Class j$.util.stream.m1 (j$.util.stream.m1)
.class public final synthetic Lj$/util/stream/m1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/stream/LongStream;


# instance fields
.field public final synthetic a:Lj$/util/stream/n1;


# direct methods
.method public synthetic constructor <init>(Lj$/util/stream/n1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    return-void
.end method

.method public static synthetic f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Lj$/util/stream/l1;

    if-eqz v0, :cond_d

    check-cast p0, Lj$/util/stream/l1;

    iget-object p0, p0, Lj$/util/stream/l1;->a:Ljava/util/stream/LongStream;

    return-object p0

    :cond_d
    new-instance v0, Lj$/util/stream/m1;

    invoke-direct {v0, p0}, Lj$/util/stream/m1;-><init>(Lj$/util/stream/n1;)V

    return-object v0
.end method


# virtual methods
.method public final synthetic allMatch(Ljava/util/function/LongPredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->w()Z

    move-result p1

    return p1
.end method

.method public final synthetic anyMatch(Ljava/util/function/LongPredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->q()Z

    move-result p1

    return p1
.end method

.method public final synthetic asDoubleStream()Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->asDoubleStream()Lj$/util/stream/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic average()Ljava/util/OptionalDouble;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->average()Lj$/util/c0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->n(Lj$/util/c0;)Ljava/util/OptionalDouble;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic boxed()Ljava/util/stream/Stream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->boxed()Lj$/util/stream/Stream;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/Stream$Wrapper;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic close()V
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Ljava/lang/AutoCloseable;->close()V

    return-void
.end method

.method public final synthetic collect(Ljava/util/function/Supplier;Ljava/util/function/ObjLongConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1, p2, p3}, Lj$/util/stream/n1;->collect(Ljava/util/function/Supplier;Ljava/util/function/ObjLongConsumer;Ljava/util/function/BiConsumer;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic count()J
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->count()J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic distinct()Ljava/util/stream/LongStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->distinct()Lj$/util/stream/n1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic dropWhile(Ljava/util/function/LongPredicate;)Ljava/util/stream/LongStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->c()Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic equals(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    instance-of v1, p1, Lj$/util/stream/m1;

    if-eqz v1, :cond_a

    check-cast p1, Lj$/util/stream/m1;

    iget-object p1, p1, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    :cond_a
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final synthetic filter(Ljava/util/function/LongPredicate;)Ljava/util/stream/LongStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->b()Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic findAny()Ljava/util/OptionalLong;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->findAny()Lj$/util/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->p(Lj$/util/e0;)Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic findFirst()Ljava/util/OptionalLong;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->findFirst()Lj$/util/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->p(Lj$/util/e0;)Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method public final flatMap(Ljava/util/function/LongFunction;)Ljava/util/stream/LongStream;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    new-instance v1, Lj$/util/q;

    const/4 v2, 0x7

    invoke-direct {v1, v2}, Lj$/util/q;-><init>(I)V

    iput-object p1, v1, Lj$/util/q;->b:Ljava/lang/Object;

    invoke-interface {v0, v1}, Lj$/util/stream/n1;->d(Lj$/util/q;)Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic forEach(Ljava/util/function/LongConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/n1;->forEach(Ljava/util/function/LongConsumer;)V

    return-void
.end method

.method public final synthetic forEachOrdered(Ljava/util/function/LongConsumer;)V
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/n1;->forEachOrdered(Ljava/util/function/LongConsumer;)V

    return-void
.end method

.method public final synthetic hashCode()I
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

.method public final synthetic isParallel()Z
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->isParallel()Z

    move-result v0

    return v0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->iterator()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic iterator()Ljava/util/PrimitiveIterator$OfLong;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->iterator()Lj$/util/q0;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    instance-of v1, v0, Lj$/util/o0;

    if-eqz v1, :cond_13

    check-cast v0, Lj$/util/o0;

    iget-object v0, v0, Lj$/util/o0;->a:Ljava/util/PrimitiveIterator$OfLong;

    return-object v0

    :cond_13
    new-instance v1, Lj$/util/p0;

    invoke-direct {v1, v0}, Lj$/util/p0;-><init>(Lj$/util/q0;)V

    return-object v1
.end method

.method public final synthetic limit(J)Ljava/util/stream/LongStream;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/n1;->limit(J)Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic map(Ljava/util/function/LongUnaryOperator;)Ljava/util/stream/LongStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->e()Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToDouble(Ljava/util/function/LongToDoubleFunction;)Ljava/util/stream/DoubleStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->j()Lj$/util/stream/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/d0;->f(Lj$/util/stream/e0;)Ljava/util/stream/DoubleStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToInt(Ljava/util/function/LongToIntFunction;)Ljava/util/stream/IntStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->A()Lj$/util/stream/IntStream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/IntStream$Wrapper;->convert(Lj$/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic mapToObj(Ljava/util/function/LongFunction;)Ljava/util/stream/Stream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/n1;->mapToObj(Ljava/util/function/LongFunction;)Lj$/util/stream/Stream;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/Stream$Wrapper;->convert(Lj$/util/stream/Stream;)Ljava/util/stream/Stream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic max()Ljava/util/OptionalLong;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->max()Lj$/util/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->p(Lj$/util/e0;)Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic min()Ljava/util/OptionalLong;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->min()Lj$/util/e0;

    move-result-object v0

    invoke-static {v0}, Lj$/util/e;->p(Lj$/util/e0;)Ljava/util/OptionalLong;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic noneMatch(Ljava/util/function/LongPredicate;)Z
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->m()Z

    move-result p1

    return p1
.end method

.method public final synthetic onClose(Ljava/lang/Runnable;)Ljava/util/stream/BaseStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/g;->onClose(Ljava/lang/Runnable;)Lj$/util/stream/g;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic parallel()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->parallel()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic parallel()Ljava/util/stream/LongStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->parallel()Lj$/util/stream/n1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic peek(Ljava/util/function/LongConsumer;)Ljava/util/stream/LongStream;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/n1;->peek(Ljava/util/function/LongConsumer;)Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic reduce(JLjava/util/function/LongBinaryOperator;)J
    .registers 5

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1, p2, p3}, Lj$/util/stream/n1;->reduce(JLjava/util/function/LongBinaryOperator;)J

    move-result-wide p1

    return-wide p1
.end method

.method public final synthetic reduce(Ljava/util/function/LongBinaryOperator;)Ljava/util/OptionalLong;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1}, Lj$/util/stream/n1;->reduce(Ljava/util/function/LongBinaryOperator;)Lj$/util/e0;

    move-result-object p1

    invoke-static {p1}, Lj$/util/e;->p(Lj$/util/e0;)Ljava/util/OptionalLong;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sequential()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->sequential()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sequential()Ljava/util/stream/LongStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->sequential()Lj$/util/stream/n1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic skip(J)Ljava/util/stream/LongStream;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0, p1, p2}, Lj$/util/stream/n1;->skip(J)Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic sorted()Ljava/util/stream/LongStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->sorted()Lj$/util/stream/n1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Ljava/util/Spliterator$OfLong;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->spliterator()Lj$/util/b1;

    move-result-object v0

    invoke-static {v0}, Lj$/util/a1;->a(Lj$/util/b1;)Ljava/util/Spliterator$OfLong;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic spliterator()Ljava/util/Spliterator;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    invoke-static {v0}, Lj$/util/Spliterator$Wrapper;->convert(Lj$/util/Spliterator;)Ljava/util/Spliterator;

    move-result-object v0

    return-object v0
.end method

.method public final synthetic sum()J
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->sum()J

    move-result-wide v0

    return-wide v0
.end method

.method public final summaryStatistics()Ljava/util/LongSummaryStatistics;
    .registers 3

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->summaryStatistics()Lj$/util/a0;

    new-instance v0, Ljava/lang/Error;

    const-string v1, "Java 8+ API desugaring (library desugaring) cannot convert to java.util.LongSummaryStatistics"

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final synthetic takeWhile(Ljava/util/function/LongPredicate;)Ljava/util/stream/LongStream;
    .registers 2

    iget-object p1, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {p1}, Lj$/util/stream/n1;->a()Lj$/util/stream/n1;

    move-result-object p1

    invoke-static {p1}, Lj$/util/stream/m1;->f(Lj$/util/stream/n1;)Ljava/util/stream/LongStream;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic toArray()[J
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/n1;->toArray()[J

    move-result-object v0

    return-object v0
.end method

.method public final synthetic unordered()Ljava/util/stream/BaseStream;
    .registers 2

    iget-object v0, p0, Lj$/util/stream/m1;->a:Lj$/util/stream/n1;

    invoke-interface {v0}, Lj$/util/stream/g;->unordered()Lj$/util/stream/g;

    move-result-object v0

    invoke-static {v0}, Lj$/util/stream/f;->f(Lj$/util/stream/g;)Ljava/util/stream/BaseStream;

    move-result-object v0

    return-object v0
.end method
