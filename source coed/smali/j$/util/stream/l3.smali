###### Class j$.util.stream.l3 (j$.util.stream.l3)
.class public Lj$/util/stream/l3;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/stream/f2;


# instance fields
.field public final a:[J

.field public b:I


# direct methods
.method public constructor <init>(J)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/32 v0, 0x7ffffff7

    cmp-long v2, p1, v0

    if-gez v2, :cond_13

    long-to-int p2, p1

    new-array p1, p2, [J

    iput-object p1, p0, Lj$/util/stream/l3;->a:[J

    const/4 p1, 0x0

    iput p1, p0, Lj$/util/stream/l3;->b:I

    return-void

    :cond_13
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Stream size exceeds max array size"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>([J)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/l3;->a:[J

    array-length p1, p1

    iput p1, p0, Lj$/util/stream/l3;->b:I

    return-void
.end method


# virtual methods
.method public final a(I)Lj$/util/stream/g2;
    .registers 2

    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1
.end method

.method public final bridge synthetic a(I)Lj$/util/stream/h2;
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/l3;->a(I)Lj$/util/stream/g2;

    const/4 p1, 0x0

    throw p1
.end method

.method public final b()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/l3;->a:[J

    array-length v1, v0

    iget v2, p0, Lj$/util/stream/l3;->b:I

    if-ne v1, v2, :cond_8

    return-object v0

    :cond_8
    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    return-object v0
.end method

.method public final count()J
    .registers 3

    iget v0, p0, Lj$/util/stream/l3;->b:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final f(ILjava/lang/Object;)V
    .registers 6

    check-cast p2, [J

    const/4 v0, 0x0

    iget v1, p0, Lj$/util/stream/l3;->b:I

    iget-object v2, p0, Lj$/util/stream/l3;->a:[J

    invoke-static {v2, v0, p2, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final synthetic forEach(Ljava/util/function/Consumer;)V
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->R(Lj$/util/stream/f2;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public final g(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Ljava/util/function/LongConsumer;

    const/4 v0, 0x0

    :goto_3
    iget v1, p0, Lj$/util/stream/l3;->b:I

    if-ge v0, v1, :cond_11

    iget-object v1, p0, Lj$/util/stream/l3;->a:[J

    aget-wide v2, v1, v0

    invoke-interface {p1, v2, v3}, Ljava/util/function/LongConsumer;->accept(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_11
    return-void
.end method

.method public final synthetic i(JJLjava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 6

    invoke-static {p0, p1, p2, p3, p4}, Lj$/util/stream/w3;->U(Lj$/util/stream/f2;JJ)Lj$/util/stream/f2;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic k([Ljava/lang/Object;I)V
    .registers 3

    check-cast p1, [Ljava/lang/Long;

    invoke-static {p0, p1, p2}, Lj$/util/stream/w3;->O(Lj$/util/stream/f2;[Ljava/lang/Long;I)V

    return-void
.end method

.method public final synthetic m(Ljava/util/function/IntFunction;)[Ljava/lang/Object;
    .registers 2

    invoke-static {p0, p1}, Lj$/util/stream/w3;->L(Lj$/util/stream/g2;Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final synthetic o()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final spliterator()Lj$/util/Spliterator;
    .registers 6

    iget v0, p0, Lj$/util/stream/l3;->b:I

    iget-object v1, p0, Lj$/util/stream/l3;->a:[J

    invoke-static {v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lj$/util/t1;->a(III)V

    new-instance v2, Lj$/util/s1;

    const/16 v4, 0x410

    invoke-direct {v2, v1, v3, v0, v4}, Lj$/util/s1;-><init>([JIII)V

    return-object v2
.end method

.method public final spliterator()Lj$/util/e1;
    .registers 6

    iget v0, p0, Lj$/util/stream/l3;->b:I

    iget-object v1, p0, Lj$/util/stream/l3;->a:[J

    invoke-static {v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [J

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v2, v3, v0}, Lj$/util/t1;->a(III)V

    new-instance v2, Lj$/util/s1;

    const/16 v4, 0x410

    invoke-direct {v2, v1, v3, v0, v4}, Lj$/util/s1;-><init>([JIII)V

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lj$/util/stream/l3;->a:[J

    array-length v1, v0

    iget v2, p0, Lj$/util/stream/l3;->b:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/util/Arrays;->toString([J)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    aput-object v0, v2, v1

    const-string v0, "LongArrayNode[%d][%s]"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
