###### Class j$.util.stream.w3 (j$.util.stream.w3)
.class public abstract Lj$/util/stream/w3;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/g8;


# static fields
.field public static final a:Lj$/util/stream/z2;

.field public static final b:Lj$/util/stream/x2;

.field public static final c:Lj$/util/stream/y2;

.field public static final d:Lj$/util/stream/w2;

.field public static final e:[I

.field public static final f:[J

.field public static final g:[D


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lj$/util/stream/z2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj$/util/stream/w3;->a:Lj$/util/stream/z2;

    new-instance v0, Lj$/util/stream/x2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj$/util/stream/w3;->b:Lj$/util/stream/x2;

    new-instance v0, Lj$/util/stream/y2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj$/util/stream/w3;->c:Lj$/util/stream/y2;

    new-instance v0, Lj$/util/stream/w2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lj$/util/stream/w3;->d:Lj$/util/stream/w2;

    const/4 v0, 0x0

    new-array v1, v0, [I

    sput-object v1, Lj$/util/stream/w3;->e:[I

    new-array v1, v0, [J

    sput-object v1, Lj$/util/stream/w3;->f:[J

    new-array v0, v0, [D

    sput-object v0, Lj$/util/stream/w3;->g:[D

    return-void
.end method

.method public static A0(Lj$/util/stream/k1;JJ)Lj$/util/stream/s5;
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_13

    new-instance v3, Lj$/util/stream/s5;

    invoke-static {p3, p4}, Lj$/util/stream/w3;->l0(J)I

    move-result v5

    move-object v4, p0

    move-wide v6, p1

    move-wide v8, p3

    invoke-direct/range {v3 .. v9}, Lj$/util/stream/s5;-><init>(Lj$/util/stream/k1;IJJ)V

    return-object v3

    :cond_13
    move-wide v6, p1

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Skip must be non-negative: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static C()V
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "called wrong accept method"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static C0(Lj$/util/stream/u1;Ljava/util/function/Predicate;)Lj$/util/concurrent/t;
    .registers 6

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/concurrent/t;

    sget-object v1, Lj$/util/stream/a7;->REFERENCE:Lj$/util/stream/a7;

    new-instance v2, Lj$/util/concurrent/t;

    const/4 v3, 0x5

    invoke-direct {v2, v3, p0, p1}, Lj$/util/concurrent/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v0, v1, p0, v2}, Lj$/util/concurrent/t;-><init>(Lj$/util/stream/a7;Lj$/util/stream/u1;Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method public static D(Lj$/util/stream/j5;Ljava/lang/Double;)V
    .registers 4

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lj$/util/stream/j5;->accept(D)V

    return-void

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfDouble.accept(Double)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static D0(Lj$/util/stream/e5;JJ)Lj$/util/stream/o5;
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_13

    new-instance v3, Lj$/util/stream/o5;

    invoke-static {p3, p4}, Lj$/util/stream/w3;->l0(J)I

    move-result v5

    move-object v4, p0

    move-wide v6, p1

    move-wide v8, p3

    invoke-direct/range {v3 .. v9}, Lj$/util/stream/o5;-><init>(Lj$/util/stream/e5;IJJ)V

    return-object v3

    :cond_13
    move-wide v6, p1

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Skip must be non-negative: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static bridge synthetic E(Lj$/util/stream/j5;Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Double;

    invoke-interface {p0, p1}, Lj$/util/stream/j5;->n(Ljava/lang/Double;)V

    return-void
.end method

.method public static F(Lj$/util/stream/k5;Ljava/lang/Integer;)V
    .registers 3

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-interface {p0, p1}, Lj$/util/stream/k5;->accept(I)V

    return-void

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfInt.accept(Integer)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static bridge synthetic G(Lj$/util/stream/k5;Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Integer;

    invoke-interface {p0, p1}, Lj$/util/stream/k5;->d(Ljava/lang/Integer;)V

    return-void
.end method

.method public static H(Lj$/util/stream/l5;Ljava/lang/Long;)V
    .registers 4

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_c

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    invoke-interface {p0, v0, v1}, Lj$/util/stream/l5;->accept(J)V

    return-void

    :cond_c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Sink.OfLong.accept(Long)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static bridge synthetic I(Lj$/util/stream/l5;Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/lang/Long;

    invoke-interface {p0, p1}, Lj$/util/stream/l5;->l(Ljava/lang/Long;)V

    return-void
.end method

.method public static J()V
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "called wrong accept method"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static K()V
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "called wrong accept method"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static L(Lj$/util/stream/g2;Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 7

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_27

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_1f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-interface {p0, p1, v0}, Lj$/util/stream/h2;->k([Ljava/lang/Object;I)V

    return-object p1

    :cond_1f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfPrimitive.asArray"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static M(Lj$/util/stream/b2;[Ljava/lang/Double;I)V
    .registers 7

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_1c

    invoke-interface {p0}, Lj$/util/stream/g2;->b()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [D

    const/4 v0, 0x0

    :goto_b
    array-length v1, p0

    if-ge v0, v1, :cond_1b

    add-int v1, p2, v0

    aget-wide v2, p0, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    aput-object v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfDouble.copyInto(Double[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static N(Lj$/util/stream/d2;[Ljava/lang/Integer;I)V
    .registers 6

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_1c

    invoke-interface {p0}, Lj$/util/stream/g2;->b()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    const/4 v0, 0x0

    :goto_b
    array-length v1, p0

    if-ge v0, v1, :cond_1b

    add-int v1, p2, v0

    aget v2, p0, v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.copyInto(Integer[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static O(Lj$/util/stream/f2;[Ljava/lang/Long;I)V
    .registers 7

    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_1c

    invoke-interface {p0}, Lj$/util/stream/g2;->b()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [J

    const/4 v0, 0x0

    :goto_b
    array-length v1, p0

    if-ge v0, v1, :cond_1b

    add-int v1, p2, v0

    aget-wide v2, p0, v0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_1b
    return-void

    :cond_1c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.copyInto(Long[], int)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static P(Lj$/util/stream/b2;Ljava/util/function/Consumer;)V
    .registers 3

    instance-of v0, p1, Ljava/util/function/DoubleConsumer;

    if-eqz v0, :cond_a

    check-cast p1, Ljava/util/function/DoubleConsumer;

    invoke-interface {p0, p1}, Lj$/util/stream/g2;->g(Ljava/lang/Object;)V

    return-void

    :cond_a
    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_18

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object p0

    check-cast p0, Lj$/util/v0;

    invoke-interface {p0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfLong.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static Q(Lj$/util/stream/d2;Ljava/util/function/Consumer;)V
    .registers 3

    instance-of v0, p1, Ljava/util/function/IntConsumer;

    if-eqz v0, :cond_a

    check-cast p1, Ljava/util/function/IntConsumer;

    invoke-interface {p0, p1}, Lj$/util/stream/g2;->g(Ljava/lang/Object;)V

    return-void

    :cond_a
    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_18

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object p0

    check-cast p0, Lj$/util/y0;

    invoke-interface {p0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfInt.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static R(Lj$/util/stream/f2;Ljava/util/function/Consumer;)V
    .registers 3

    instance-of v0, p1, Ljava/util/function/LongConsumer;

    if-eqz v0, :cond_a

    check-cast p1, Ljava/util/function/LongConsumer;

    invoke-interface {p0, p1}, Lj$/util/stream/g2;->g(Ljava/lang/Object;)V

    return-void

    :cond_a
    sget-boolean v0, Lj$/util/stream/i8;->a:Z

    if-nez v0, :cond_18

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object p0

    check-cast p0, Lj$/util/b1;

    invoke-interface {p0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-string p1, "{0} calling Node.OfLong.forEachRemaining(Consumer)"

    invoke-static {p0, p1}, Lj$/util/stream/i8;->a(Ljava/lang/Class;Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static S(Lj$/util/stream/b2;JJ)Lj$/util/stream/b2;
    .registers 14

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    cmp-long v2, p3, v0

    if-nez v2, :cond_f

    return-object p0

    :cond_f
    sub-long v0, p3, p1

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object v2

    check-cast v2, Lj$/util/v0;

    invoke-static {v0, v1}, Lj$/util/stream/w3;->h0(J)Lj$/util/stream/w1;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Lj$/util/stream/m5;->c(J)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_20
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_34

    new-instance v6, Lj$/util/stream/a2;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lj$/util/stream/a2;-><init>(I)V

    invoke-interface {v2, v6}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result v6

    if-eqz v6, :cond_34

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_34
    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide p0

    cmp-long p2, p3, p0

    if-nez p2, :cond_40

    invoke-interface {v2, v3}, Lj$/util/v0;->forEachRemaining(Ljava/util/function/DoubleConsumer;)V

    goto :goto_4e

    :cond_40
    :goto_40
    int-to-long p0, v4

    cmp-long p2, p0, v0

    if-gez p2, :cond_4e

    invoke-interface {v2, v3}, Lj$/util/v0;->tryAdvance(Ljava/util/function/DoubleConsumer;)Z

    move-result p0

    if-eqz p0, :cond_4e

    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_4e
    :goto_4e
    invoke-interface {v3}, Lj$/util/stream/m5;->end()V

    invoke-interface {v3}, Lj$/util/stream/w1;->build()Lj$/util/stream/b2;

    move-result-object p0

    return-object p0
.end method

.method public static T(Lj$/util/stream/d2;JJ)Lj$/util/stream/d2;
    .registers 14

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    cmp-long v2, p3, v0

    if-nez v2, :cond_f

    return-object p0

    :cond_f
    sub-long v0, p3, p1

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object v2

    check-cast v2, Lj$/util/y0;

    invoke-static {v0, v1}, Lj$/util/stream/w3;->s0(J)Lj$/util/stream/x1;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Lj$/util/stream/m5;->c(J)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_20
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_34

    new-instance v6, Lj$/util/stream/c2;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lj$/util/stream/c2;-><init>(I)V

    invoke-interface {v2, v6}, Lj$/util/y0;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result v6

    if-eqz v6, :cond_34

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_34
    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide p0

    cmp-long p2, p3, p0

    if-nez p2, :cond_40

    invoke-interface {v2, v3}, Lj$/util/y0;->forEachRemaining(Ljava/util/function/IntConsumer;)V

    goto :goto_4e

    :cond_40
    :goto_40
    int-to-long p0, v4

    cmp-long p2, p0, v0

    if-gez p2, :cond_4e

    invoke-interface {v2, v3}, Lj$/util/y0;->tryAdvance(Ljava/util/function/IntConsumer;)Z

    move-result p0

    if-eqz p0, :cond_4e

    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_4e
    :goto_4e
    invoke-interface {v3}, Lj$/util/stream/m5;->end()V

    invoke-interface {v3}, Lj$/util/stream/x1;->build()Lj$/util/stream/d2;

    move-result-object p0

    return-object p0
.end method

.method public static U(Lj$/util/stream/f2;JJ)Lj$/util/stream/f2;
    .registers 14

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    cmp-long v2, p3, v0

    if-nez v2, :cond_f

    return-object p0

    :cond_f
    sub-long v0, p3, p1

    invoke-interface {p0}, Lj$/util/stream/g2;->spliterator()Lj$/util/e1;

    move-result-object v2

    check-cast v2, Lj$/util/b1;

    invoke-static {v0, v1}, Lj$/util/stream/w3;->u0(J)Lj$/util/stream/y1;

    move-result-object v3

    invoke-interface {v3, v0, v1}, Lj$/util/stream/m5;->c(J)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_20
    int-to-long v6, v5

    cmp-long v8, v6, p1

    if-gez v8, :cond_34

    new-instance v6, Lj$/util/stream/e2;

    const/4 v7, 0x0

    invoke-direct {v6, v7}, Lj$/util/stream/e2;-><init>(I)V

    invoke-interface {v2, v6}, Lj$/util/b1;->tryAdvance(Ljava/util/function/LongConsumer;)Z

    move-result v6

    if-eqz v6, :cond_34

    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_34
    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide p0

    cmp-long p2, p3, p0

    if-nez p2, :cond_40

    invoke-interface {v2, v3}, Lj$/util/b1;->forEachRemaining(Ljava/util/function/LongConsumer;)V

    goto :goto_4e

    :cond_40
    :goto_40
    int-to-long p0, v4

    cmp-long p2, p0, v0

    if-gez p2, :cond_4e

    invoke-interface {v2, v3}, Lj$/util/b1;->tryAdvance(Ljava/util/function/LongConsumer;)Z

    move-result p0

    if-eqz p0, :cond_4e

    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_4e
    :goto_4e
    invoke-interface {v3}, Lj$/util/stream/m5;->end()V

    invoke-interface {v3}, Lj$/util/stream/y1;->build()Lj$/util/stream/f2;

    move-result-object p0

    return-object p0
.end method

.method public static V(Lj$/util/stream/h2;JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 14

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-nez v2, :cond_f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    cmp-long v2, p3, v0

    if-nez v2, :cond_f

    return-object p0

    :cond_f
    invoke-interface {p0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    sub-long v1, p3, p1

    invoke-static {v1, v2, p5}, Lj$/util/stream/w3;->Y(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;

    move-result-object p5

    invoke-interface {p5, v1, v2}, Lj$/util/stream/m5;->c(J)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1e
    int-to-long v5, v4

    cmp-long v7, v5, p1

    if-gez v7, :cond_32

    new-instance v5, Lj$/util/stream/c1;

    const/4 v6, 0x4

    invoke-direct {v5, v6}, Lj$/util/stream/c1;-><init>(I)V

    invoke-interface {v0, v5}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result v5

    if-eqz v5, :cond_32

    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    :cond_32
    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide p0

    cmp-long p2, p3, p0

    if-nez p2, :cond_3e

    invoke-interface {v0, p5}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    goto :goto_4c

    :cond_3e
    :goto_3e
    int-to-long p0, v3

    cmp-long p2, p0, v1

    if-gez p2, :cond_4c

    invoke-interface {v0, p5}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result p0

    if-eqz p0, :cond_4c

    add-int/lit8 v3, v3, 0x1

    goto :goto_3e

    :cond_4c
    :goto_4c
    invoke-interface {p5}, Lj$/util/stream/m5;->end()V

    invoke-interface {p5}, Lj$/util/stream/z1;->build()Lj$/util/stream/h2;

    move-result-object p0

    return-object p0
.end method

.method public static W(JJJ)J
    .registers 11

    const-wide/16 v0, 0x0

    const-wide/16 v2, -0x1

    cmp-long v4, p0, v0

    if-ltz v4, :cond_12

    sub-long/2addr p0, p2

    invoke-static {p0, p1, p4, p5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    invoke-static {v2, v3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0

    :cond_12
    return-wide v2
.end method

.method public static X(Lj$/util/stream/a7;Lj$/util/Spliterator;JJ)Lj$/util/Spliterator;
    .registers 8

    invoke-static {p2, p3, p4, p5}, Lj$/util/stream/w3;->Z(JJ)J

    move-result-wide p4

    sget-object v0, Lj$/util/stream/v5;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_44

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_34

    const/4 v1, 0x4

    if-ne v0, v1, :cond_20

    new-instance p0, Lj$/util/stream/p7;

    check-cast p1, Lj$/util/v0;

    invoke-direct/range {p0 .. p5}, Lj$/util/stream/s7;-><init>(Lj$/util/e1;JJ)V

    return-object p0

    :cond_20
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Unknown shape "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_34
    new-instance p0, Lj$/util/stream/r7;

    check-cast p1, Lj$/util/b1;

    invoke-direct/range {p0 .. p5}, Lj$/util/stream/s7;-><init>(Lj$/util/e1;JJ)V

    return-object p0

    :cond_3c
    new-instance p0, Lj$/util/stream/q7;

    check-cast p1, Lj$/util/y0;

    invoke-direct/range {p0 .. p5}, Lj$/util/stream/s7;-><init>(Lj$/util/e1;JJ)V

    return-object p0

    :cond_44
    new-instance p0, Lj$/util/stream/t7;

    invoke-direct/range {p0 .. p5}, Lj$/util/stream/t7;-><init>(Lj$/util/Spliterator;JJ)V

    return-object p0
.end method

.method public static Y(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_13

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p0, v0

    if-gez v2, :cond_13

    new-instance v0, Lj$/util/stream/b3;

    invoke-direct {v0, p0, p1, p2}, Lj$/util/stream/k2;-><init>(JLjava/util/function/IntFunction;)V

    return-object v0

    :cond_13
    new-instance p0, Lj$/util/stream/t3;

    invoke-direct {p0}, Lj$/util/stream/w6;-><init>()V

    return-object p0
.end method

.method public static Z(JJ)J
    .registers 9

    const-wide v0, 0x7fffffffffffffffL

    const-wide/16 v2, 0x0

    cmp-long v4, p2, v2

    if-ltz v4, :cond_d

    add-long/2addr p0, p2

    goto :goto_e

    :cond_d
    move-wide p0, v0

    :goto_e
    cmp-long p2, p0, v2

    if-ltz p2, :cond_13

    return-wide p0

    :cond_13
    return-wide v0
.end method

.method public static a0(Lj$/util/stream/w3;Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 10

    invoke-virtual {p0, p1}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_36

    const/16 v2, 0x4000

    invoke-interface {p1, v2}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v2

    if-eqz v2, :cond_36

    const-wide/32 v2, 0x7ffffff7

    cmp-long p2, v0, v2

    if-gez p2, :cond_2e

    long-to-int p2, v0

    invoke-interface {p3, p2}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/lang/Object;

    new-instance p3, Lj$/util/stream/r3;

    invoke-direct {p3, p1, p0, p2}, Lj$/util/stream/r3;-><init>(Lj$/util/Spliterator;Lj$/util/stream/w3;[Ljava/lang/Object;)V

    invoke-virtual {p3}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/k2;

    invoke-direct {p0, p2}, Lj$/util/stream/k2;-><init>([Ljava/lang/Object;)V

    return-object p0

    :cond_2e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_36
    new-instance v0, Lj$/util/stream/m2;

    new-instance v3, Lj$/util/stream/m0;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object p3, v3, Lj$/util/stream/m0;->a:Ljava/util/function/IntFunction;

    new-instance v4, Lj$/util/stream/c1;

    const/16 v1, 0xc

    invoke-direct {v4, v1}, Lj$/util/stream/c1;-><init>(I)V

    const/4 v5, 0x3

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/m2;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj$/util/stream/h2;

    if-eqz p2, :cond_58

    invoke-static {p0, p3}, Lj$/util/stream/w3;->m0(Lj$/util/stream/h2;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p0

    :cond_58
    return-object p0
.end method

.method public static b0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/b2;
    .registers 9

    invoke-virtual {p0, p1}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_32

    const/16 v2, 0x4000

    invoke-interface {p1, v2}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v2

    if-eqz v2, :cond_32

    const-wide/32 v2, 0x7ffffff7

    cmp-long p2, v0, v2

    if-gez p2, :cond_2a

    long-to-int p2, v0

    new-array p2, p2, [D

    new-instance v0, Lj$/util/stream/o3;

    invoke-direct {v0, p1, p0, p2}, Lj$/util/stream/o3;-><init>(Lj$/util/Spliterator;Lj$/util/stream/w3;[D)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/t2;

    invoke-direct {p0, p2}, Lj$/util/stream/t2;-><init>([D)V

    return-object p0

    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    new-instance v0, Lj$/util/stream/m2;

    new-instance v3, Lj$/util/stream/c1;

    const/4 v1, 0x6

    invoke-direct {v3, v1}, Lj$/util/stream/c1;-><init>(I)V

    new-instance v4, Lj$/util/stream/c1;

    const/4 v1, 0x7

    invoke-direct {v4, v1}, Lj$/util/stream/c1;-><init>(I)V

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/m2;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj$/util/stream/b2;

    if-eqz p2, :cond_52

    invoke-static {p0}, Lj$/util/stream/w3;->n0(Lj$/util/stream/b2;)Lj$/util/stream/b2;

    move-result-object p0

    :cond_52
    return-object p0
.end method

.method public static c0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/d2;
    .registers 9

    invoke-virtual {p0, p1}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_32

    const/16 v2, 0x4000

    invoke-interface {p1, v2}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v2

    if-eqz v2, :cond_32

    const-wide/32 v2, 0x7ffffff7

    cmp-long p2, v0, v2

    if-gez p2, :cond_2a

    long-to-int p2, v0

    new-array p2, p2, [I

    new-instance v0, Lj$/util/stream/p3;

    invoke-direct {v0, p1, p0, p2}, Lj$/util/stream/p3;-><init>(Lj$/util/Spliterator;Lj$/util/stream/w3;[I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/c3;

    invoke-direct {p0, p2}, Lj$/util/stream/c3;-><init>([I)V

    return-object p0

    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    new-instance v0, Lj$/util/stream/m2;

    new-instance v3, Lj$/util/stream/c1;

    const/16 v1, 0x8

    invoke-direct {v3, v1}, Lj$/util/stream/c1;-><init>(I)V

    new-instance v4, Lj$/util/stream/c1;

    const/16 v1, 0x9

    invoke-direct {v4, v1}, Lj$/util/stream/c1;-><init>(I)V

    const/4 v5, 0x1

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/m2;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj$/util/stream/d2;

    if-eqz p2, :cond_54

    invoke-static {p0}, Lj$/util/stream/w3;->o0(Lj$/util/stream/d2;)Lj$/util/stream/d2;

    move-result-object p0

    :cond_54
    return-object p0
.end method

.method public static d0(Lj$/util/stream/w3;Lj$/util/Spliterator;Z)Lj$/util/stream/f2;
    .registers 9

    invoke-virtual {p0, p1}, Lj$/util/stream/w3;->k0(Lj$/util/Spliterator;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_32

    const/16 v2, 0x4000

    invoke-interface {p1, v2}, Lj$/util/Spliterator;->hasCharacteristics(I)Z

    move-result v2

    if-eqz v2, :cond_32

    const-wide/32 v2, 0x7ffffff7

    cmp-long p2, v0, v2

    if-gez p2, :cond_2a

    long-to-int p2, v0

    new-array p2, p2, [J

    new-instance v0, Lj$/util/stream/q3;

    invoke-direct {v0, p1, p0, p2}, Lj$/util/stream/q3;-><init>(Lj$/util/Spliterator;Lj$/util/stream/w3;[J)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/l3;

    invoke-direct {p0, p2}, Lj$/util/stream/l3;-><init>([J)V

    return-object p0

    :cond_2a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    new-instance v0, Lj$/util/stream/m2;

    new-instance v3, Lj$/util/stream/c1;

    const/16 v1, 0xa

    invoke-direct {v3, v1}, Lj$/util/stream/c1;-><init>(I)V

    new-instance v4, Lj$/util/stream/c1;

    const/16 v1, 0xb

    invoke-direct {v4, v1}, Lj$/util/stream/c1;-><init>(I)V

    const/4 v5, 0x2

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/m2;-><init>(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/LongFunction;Ljava/util/function/BinaryOperator;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lj$/util/stream/f2;

    if-eqz p2, :cond_54

    invoke-static {p0}, Lj$/util/stream/w3;->p0(Lj$/util/stream/f2;)Lj$/util/stream/f2;

    move-result-object p0

    :cond_54
    return-object p0
.end method

.method public static e0(Lj$/util/stream/a7;Lj$/util/stream/h2;Lj$/util/stream/h2;)Lj$/util/stream/j2;
    .registers 5

    sget-object v0, Lj$/util/stream/i2;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_46

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3c

    const/4 v1, 0x3

    if-eq v0, v1, :cond_32

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1e

    new-instance p0, Lj$/util/stream/o2;

    check-cast p1, Lj$/util/stream/b2;

    check-cast p2, Lj$/util/stream/b2;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object p0

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Unknown shape "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_32
    new-instance p0, Lj$/util/stream/q2;

    check-cast p1, Lj$/util/stream/f2;

    check-cast p2, Lj$/util/stream/f2;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object p0

    :cond_3c
    new-instance p0, Lj$/util/stream/p2;

    check-cast p1, Lj$/util/stream/d2;

    check-cast p2, Lj$/util/stream/d2;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object p0

    :cond_46
    new-instance p0, Lj$/util/stream/s2;

    invoke-direct {p0, p1, p2}, Lj$/util/stream/j2;-><init>(Lj$/util/stream/h2;Lj$/util/stream/h2;)V

    return-object p0
.end method

.method public static h0(J)Lj$/util/stream/w1;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_13

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p0, v0

    if-gez v2, :cond_13

    new-instance v0, Lj$/util/stream/u2;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/t2;-><init>(J)V

    return-object v0

    :cond_13
    new-instance p0, Lj$/util/stream/v2;

    invoke-direct {p0}, Lj$/util/stream/v6;-><init>()V

    return-object p0
.end method

.method public static i0(Lj$/util/stream/a7;)Lj$/util/stream/a3;
    .registers 4

    sget-object v0, Lj$/util/stream/i2;->a:[I

    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_31

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2e

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2b

    const/4 v1, 0x4

    if-ne v0, v1, :cond_17

    sget-object p0, Lj$/util/stream/w3;->d:Lj$/util/stream/w2;

    return-object p0

    :cond_17
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown shape "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2b
    sget-object p0, Lj$/util/stream/w3;->c:Lj$/util/stream/y2;

    return-object p0

    :cond_2e
    sget-object p0, Lj$/util/stream/w3;->b:Lj$/util/stream/x2;

    return-object p0

    :cond_31
    sget-object p0, Lj$/util/stream/w3;->a:Lj$/util/stream/z2;

    return-object p0
.end method

.method public static l0(J)I
    .registers 6

    sget v0, Lj$/util/stream/z6;->t:I

    const-wide/16 v1, -0x1

    cmp-long v3, p0, v1

    if-eqz v3, :cond_b

    sget p0, Lj$/util/stream/z6;->u:I

    goto :goto_c

    :cond_b
    const/4 p0, 0x0

    :goto_c
    or-int/2addr p0, v0

    return p0
.end method

.method public static m0(Lj$/util/stream/h2;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 7

    invoke-interface {p0}, Lj$/util/stream/h2;->o()I

    move-result v0

    if-lez v0, :cond_2f

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_27

    long-to-int v1, v0

    invoke-interface {p1, v1}, Ljava/util/function/IntFunction;->apply(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/v3;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lj$/util/stream/v3;-><init>(Lj$/util/stream/h2;Ljava/lang/Object;I)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/k2;

    invoke-direct {p0, p1}, Lj$/util/stream/k2;-><init>([Ljava/lang/Object;)V

    return-object p0

    :cond_27
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Stream size exceeds max array size"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2f
    return-object p0
.end method

.method public static n0(Lj$/util/stream/b2;)Lj$/util/stream/b2;
    .registers 6

    invoke-interface {p0}, Lj$/util/stream/h2;->o()I

    move-result v0

    if-lez v0, :cond_2b

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    long-to-int v1, v0

    new-array v0, v1, [D

    new-instance v1, Lj$/util/stream/u3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lj$/util/stream/v3;-><init>(Lj$/util/stream/h2;Ljava/lang/Object;I)V

    invoke-virtual {v1}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/t2;

    invoke-direct {p0, v0}, Lj$/util/stream/t2;-><init>([D)V

    return-object p0

    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream size exceeds max array size"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2b
    return-object p0
.end method

.method public static o0(Lj$/util/stream/d2;)Lj$/util/stream/d2;
    .registers 6

    invoke-interface {p0}, Lj$/util/stream/h2;->o()I

    move-result v0

    if-lez v0, :cond_2b

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    long-to-int v1, v0

    new-array v0, v1, [I

    new-instance v1, Lj$/util/stream/u3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lj$/util/stream/v3;-><init>(Lj$/util/stream/h2;Ljava/lang/Object;I)V

    invoke-virtual {v1}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/c3;

    invoke-direct {p0, v0}, Lj$/util/stream/c3;-><init>([I)V

    return-object p0

    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream size exceeds max array size"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2b
    return-object p0
.end method

.method public static p0(Lj$/util/stream/f2;)Lj$/util/stream/f2;
    .registers 6

    invoke-interface {p0}, Lj$/util/stream/h2;->o()I

    move-result v0

    if-lez v0, :cond_2b

    invoke-interface {p0}, Lj$/util/stream/h2;->count()J

    move-result-wide v0

    const-wide/32 v2, 0x7ffffff7

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    long-to-int v1, v0

    new-array v0, v1, [J

    new-instance v1, Lj$/util/stream/u3;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v0, v2}, Lj$/util/stream/v3;-><init>(Lj$/util/stream/h2;Ljava/lang/Object;I)V

    invoke-virtual {v1}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    new-instance p0, Lj$/util/stream/l3;

    invoke-direct {p0, v0}, Lj$/util/stream/l3;-><init>([J)V

    return-object p0

    :cond_23
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Stream size exceeds max array size"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2b
    return-object p0
.end method

.method public static q0(Ljava/util/Set;)Ljava/util/Set;
    .registers 6

    if-eqz p0, :cond_85

    invoke-interface {p0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_85

    :cond_a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lj$/util/stream/h;

    const-string v3, "java.util.stream.Collector.Characteristics"

    const/4 v4, 0x0

    if-eqz v2, :cond_4b

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_22
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    :try_start_2c
    check-cast v1, Lj$/util/stream/h;
    :try_end_2e
    .catch Ljava/lang/ClassCastException; {:try_start_2c .. :try_end_2e} :catch_46

    if-nez v1, :cond_32

    move-object v1, v4

    goto :goto_42

    :cond_32
    sget-object v2, Lj$/util/stream/h;->CONCURRENT:Lj$/util/stream/h;

    if-ne v1, v2, :cond_39

    sget-object v1, Ljava/util/stream/Collector$Characteristics;->CONCURRENT:Ljava/util/stream/Collector$Characteristics;

    goto :goto_42

    :cond_39
    sget-object v2, Lj$/util/stream/h;->UNORDERED:Lj$/util/stream/h;

    if-ne v1, v2, :cond_40

    sget-object v1, Ljava/util/stream/Collector$Characteristics;->UNORDERED:Ljava/util/stream/Collector$Characteristics;

    goto :goto_42

    :cond_40
    sget-object v1, Ljava/util/stream/Collector$Characteristics;->IDENTITY_FINISH:Ljava/util/stream/Collector$Characteristics;

    :goto_42
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_22

    :catch_46
    move-exception p0

    invoke-static {p0, v3}, Lj$/util/g;->a(Ljava/lang/Object;Ljava/lang/String;)V

    throw v4

    :cond_4b
    instance-of v2, v1, Ljava/util/stream/Collector$Characteristics;

    if-eqz v2, :cond_7d

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_53
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    :try_start_5d
    check-cast v1, Ljava/util/stream/Collector$Characteristics;
    :try_end_5f
    .catch Ljava/lang/ClassCastException; {:try_start_5d .. :try_end_5f} :catch_77

    if-nez v1, :cond_63

    move-object v1, v4

    goto :goto_73

    :cond_63
    sget-object v2, Ljava/util/stream/Collector$Characteristics;->CONCURRENT:Ljava/util/stream/Collector$Characteristics;

    if-ne v1, v2, :cond_6a

    sget-object v1, Lj$/util/stream/h;->CONCURRENT:Lj$/util/stream/h;

    goto :goto_73

    :cond_6a
    sget-object v2, Ljava/util/stream/Collector$Characteristics;->UNORDERED:Ljava/util/stream/Collector$Characteristics;

    if-ne v1, v2, :cond_71

    sget-object v1, Lj$/util/stream/h;->UNORDERED:Lj$/util/stream/h;

    goto :goto_73

    :cond_71
    sget-object v1, Lj$/util/stream/h;->IDENTITY_FINISH:Lj$/util/stream/h;

    :goto_73
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_53

    :catch_77
    move-exception p0

    invoke-static {p0, v3}, Lj$/util/g;->a(Ljava/lang/Object;Ljava/lang/String;)V

    throw v4

    :cond_7c
    return-object v0

    :cond_7d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-static {p0, v3}, Lj$/util/g;->a(Ljava/lang/Object;Ljava/lang/String;)V

    throw v4

    :cond_85
    :goto_85
    return-object p0
.end method

.method public static r0(Ljava/util/function/Function;)Lj$/util/q;
    .registers 3

    new-instance v0, Lj$/util/q;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Lj$/util/q;-><init>(I)V

    iput-object p0, v0, Lj$/util/q;->b:Ljava/lang/Object;

    return-object v0
.end method

.method public static s0(J)Lj$/util/stream/x1;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_13

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p0, v0

    if-gez v2, :cond_13

    new-instance v0, Lj$/util/stream/d3;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/c3;-><init>(J)V

    return-object v0

    :cond_13
    new-instance p0, Lj$/util/stream/e3;

    invoke-direct {p0}, Lj$/util/stream/v6;-><init>()V

    return-object p0
.end method

.method public static t0(Lj$/util/y0;)Lj$/util/stream/y0;
    .registers 4

    new-instance v0, Lj$/util/stream/y0;

    invoke-static {p0}, Lj$/util/stream/z6;->k(Lj$/util/Spliterator;)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Lj$/util/stream/a;-><init>(Lj$/util/Spliterator;IZ)V

    return-object v0
.end method

.method public static u0(J)Lj$/util/stream/y1;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_13

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p0, v0

    if-gez v2, :cond_13

    new-instance v0, Lj$/util/stream/m3;

    invoke-direct {v0, p0, p1}, Lj$/util/stream/l3;-><init>(J)V

    return-object v0

    :cond_13
    new-instance p0, Lj$/util/stream/n3;

    invoke-direct {p0}, Lj$/util/stream/v6;-><init>()V

    return-object p0
.end method

.method public static v0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/concurrent/t;

    sget-object v1, Lj$/util/stream/a7;->DOUBLE_VALUE:Lj$/util/stream/a7;

    new-instance v2, Lj$/util/stream/o1;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lj$/util/stream/o1;-><init>(Lj$/util/stream/u1;I)V

    invoke-direct {v0, v1, p0, v2}, Lj$/util/concurrent/t;-><init>(Lj$/util/stream/a7;Lj$/util/stream/u1;Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method public static w0(Lj$/util/stream/b0;JJ)Lj$/util/stream/u5;
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_13

    new-instance v3, Lj$/util/stream/u5;

    invoke-static {p3, p4}, Lj$/util/stream/w3;->l0(J)I

    move-result v5

    move-object v4, p0

    move-wide v6, p1

    move-wide v8, p3

    invoke-direct/range {v3 .. v9}, Lj$/util/stream/u5;-><init>(Lj$/util/stream/b0;IJJ)V

    return-object v3

    :cond_13
    move-wide v6, p1

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Skip must be non-negative: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static x0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/concurrent/t;

    sget-object v1, Lj$/util/stream/a7;->INT_VALUE:Lj$/util/stream/a7;

    new-instance v2, Lj$/util/stream/o1;

    const/4 v3, 0x1

    invoke-direct {v2, p0, v3}, Lj$/util/stream/o1;-><init>(Lj$/util/stream/u1;I)V

    invoke-direct {v0, v1, p0, v2}, Lj$/util/concurrent/t;-><init>(Lj$/util/stream/a7;Lj$/util/stream/u1;Ljava/util/function/Supplier;)V

    return-object v0
.end method

.method public static y0(Lj$/util/stream/b1;JJ)Lj$/util/stream/q5;
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_13

    new-instance v3, Lj$/util/stream/q5;

    invoke-static {p3, p4}, Lj$/util/stream/w3;->l0(J)I

    move-result v5

    move-object v4, p0

    move-wide v6, p1

    move-wide v8, p3

    invoke-direct/range {v3 .. v9}, Lj$/util/stream/q5;-><init>(Lj$/util/stream/b1;IJJ)V

    return-object v3

    :cond_13
    move-wide v6, p1

    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Skip must be non-negative: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static z0(Lj$/util/stream/u1;)Lj$/util/concurrent/t;
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {p0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/concurrent/t;

    sget-object v1, Lj$/util/stream/a7;->LONG_VALUE:Lj$/util/stream/a7;

    new-instance v2, Lj$/util/stream/o1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lj$/util/stream/o1;-><init>(Lj$/util/stream/u1;I)V

    invoke-direct {v0, v1, p0, v2}, Lj$/util/concurrent/t;-><init>(Lj$/util/stream/a7;Lj$/util/stream/u1;Ljava/util/function/Supplier;)V

    return-object v0
.end method


# virtual methods
.method public abstract B0(JLjava/util/function/IntFunction;)Lj$/util/stream/z1;
.end method

.method public abstract E0()Lj$/util/stream/r4;
.end method

.method public abstract F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;
.end method

.method public abstract G0(Lj$/util/stream/m5;)Lj$/util/stream/m5;
.end method

.method public abstract H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;
.end method

.method public f(Lj$/util/stream/a;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lj$/util/stream/w3;->E0()Lj$/util/stream/r4;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lj$/util/stream/a;->F0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Lj$/util/stream/m5;

    check-cast v0, Lj$/util/stream/r4;

    invoke-interface {v0}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract f0(Lj$/util/Spliterator;Lj$/util/stream/m5;)V
.end method

.method public abstract g0(Lj$/util/Spliterator;Lj$/util/stream/m5;)Z
.end method

.method public i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Lj$/util/stream/y4;

    invoke-direct {v0, p0, p1, p2}, Lj$/util/stream/y4;-><init>(Lj$/util/stream/w3;Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    invoke-virtual {v0}, Ljava/util/concurrent/CountedCompleter;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lj$/util/stream/r4;

    invoke-interface {p1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public abstract j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;
.end method

.method public abstract k0(Lj$/util/Spliterator;)J
.end method

.method public synthetic v()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
