###### Class j$.util.stream.u6 (j$.util.stream.u6)
.class public abstract Lj$/util/stream/u6;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/e1;


# instance fields
.field public a:I

.field public final b:I

.field public c:I

.field public final d:I

.field public e:Ljava/lang/Object;

.field public final synthetic f:Lj$/util/stream/v6;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Lj$/util/stream/w6;

    return-void
.end method

.method public constructor <init>(Lj$/util/stream/v6;IIII)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/u6;->f:Lj$/util/stream/v6;

    iput p2, p0, Lj$/util/stream/u6;->a:I

    iput p3, p0, Lj$/util/stream/u6;->b:I

    iput p4, p0, Lj$/util/stream/u6;->c:I

    iput p5, p0, Lj$/util/stream/u6;->d:I

    iget-object p3, p1, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    if-nez p3, :cond_14

    iget-object p1, p1, Lj$/util/stream/v6;->e:Ljava/lang/Object;

    goto :goto_16

    :cond_14
    aget-object p1, p3, p2

    :goto_16
    iput-object p1, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public abstract a(ILjava/lang/Object;Ljava/lang/Object;)V
.end method

.method public abstract b(Ljava/lang/Object;II)Lj$/util/e1;
.end method

.method public abstract c(IIII)Lj$/util/e1;
.end method

.method public final characteristics()I
    .registers 2

    const/16 v0, 0x4050

    return v0
.end method

.method public final estimateSize()J
    .registers 7

    iget v0, p0, Lj$/util/stream/u6;->a:I

    iget v1, p0, Lj$/util/stream/u6;->d:I

    iget v2, p0, Lj$/util/stream/u6;->b:I

    if-ne v0, v2, :cond_e

    int-to-long v0, v1

    iget v2, p0, Lj$/util/stream/u6;->c:I

    int-to-long v2, v2

    sub-long/2addr v0, v2

    return-wide v0

    :cond_e
    iget-object v3, p0, Lj$/util/stream/u6;->f:Lj$/util/stream/v6;

    iget-object v3, v3, Lj$/util/stream/c;->d:[J

    aget-wide v4, v3, v2

    int-to-long v1, v1

    add-long/2addr v4, v1

    aget-wide v0, v3, v0

    sub-long/2addr v4, v0

    iget v0, p0, Lj$/util/stream/u6;->c:I

    int-to-long v0, v0

    sub-long/2addr v4, v0

    return-wide v4
.end method

.method public final forEachRemaining(Ljava/lang/Object;)V
    .registers 9

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lj$/util/stream/u6;->a:I

    iget v1, p0, Lj$/util/stream/u6;->d:I

    iget v2, p0, Lj$/util/stream/u6;->b:I

    if-lt v0, v2, :cond_13

    if-ne v0, v2, :cond_12

    iget v3, p0, Lj$/util/stream/u6;->c:I

    if-ge v3, v1, :cond_12

    goto :goto_13

    :cond_12
    return-void

    :cond_13
    :goto_13
    iget v3, p0, Lj$/util/stream/u6;->c:I

    :goto_15
    iget-object v4, p0, Lj$/util/stream/u6;->f:Lj$/util/stream/v6;

    if-ge v0, v2, :cond_28

    iget-object v5, v4, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v6

    invoke-virtual {v4, v5, v3, v6, p1}, Lj$/util/stream/v6;->p(Ljava/lang/Object;IILjava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x0

    goto :goto_15

    :cond_28
    iget v0, p0, Lj$/util/stream/u6;->a:I

    if-ne v0, v2, :cond_2f

    iget-object v0, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    goto :goto_33

    :cond_2f
    iget-object v0, v4, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v0, v0, v2

    :goto_33
    invoke-virtual {v4, v0, v3, v1, p1}, Lj$/util/stream/v6;->p(Ljava/lang/Object;IILjava/lang/Object;)V

    iput v2, p0, Lj$/util/stream/u6;->a:I

    iput v1, p0, Lj$/util/stream/u6;->c:I

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/DoubleConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/IntConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic forEachRemaining(Ljava/util/function/LongConsumer;)V
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->forEachRemaining(Ljava/lang/Object;)V

    return-void
.end method

.method public final getComparator()Ljava/util/Comparator;
    .registers 2

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final synthetic getExactSizeIfKnown()J
    .registers 3

    invoke-static {p0}, Lj$/util/e;->d(Lj$/util/Spliterator;)J

    move-result-wide v0

    return-wide v0
.end method

.method public final synthetic hasCharacteristics(I)Z
    .registers 2

    invoke-static {p0, p1}, Lj$/util/e;->e(Lj$/util/Spliterator;I)Z

    move-result p1

    return p1
.end method

.method public final tryAdvance(Ljava/lang/Object;)Z
    .registers 7

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, Lj$/util/stream/u6;->a:I

    const/4 v1, 0x0

    iget v2, p0, Lj$/util/stream/u6;->b:I

    if-lt v0, v2, :cond_14

    if-ne v0, v2, :cond_13

    iget v0, p0, Lj$/util/stream/u6;->c:I

    iget v3, p0, Lj$/util/stream/u6;->d:I

    if-ge v0, v3, :cond_13

    goto :goto_14

    :cond_13
    return v1

    :cond_14
    :goto_14
    iget-object v0, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    iget v3, p0, Lj$/util/stream/u6;->c:I

    add-int/lit8 v4, v3, 0x1

    iput v4, p0, Lj$/util/stream/u6;->c:I

    invoke-virtual {p0, v3, v0, p1}, Lj$/util/stream/u6;->a(ILjava/lang/Object;Ljava/lang/Object;)V

    iget p1, p0, Lj$/util/stream/u6;->c:I

    iget-object v0, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    iget-object v3, p0, Lj$/util/stream/u6;->f:Lj$/util/stream/v6;

    invoke-virtual {v3, v0}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v0

    const/4 v4, 0x1

    if-ne p1, v0, :cond_3d

    iput v1, p0, Lj$/util/stream/u6;->c:I

    iget p1, p0, Lj$/util/stream/u6;->a:I

    add-int/2addr p1, v4

    iput p1, p0, Lj$/util/stream/u6;->a:I

    iget-object v0, v3, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    if-eqz v0, :cond_3d

    if-gt p1, v2, :cond_3d

    aget-object p1, v0, p1

    iput-object p1, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    :cond_3d
    return v4
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/DoubleConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/IntConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public bridge synthetic tryAdvance(Ljava/util/function/LongConsumer;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lj$/util/stream/u6;->tryAdvance(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final bridge synthetic trySplit()Lj$/util/Spliterator;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/u6;->trySplit()Lj$/util/e1;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/b1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/u6;->trySplit()Lj$/util/e1;

    move-result-object v0

    check-cast v0, Lj$/util/b1;

    return-object v0
.end method

.method public final trySplit()Lj$/util/e1;
    .registers 7

    iget v0, p0, Lj$/util/stream/u6;->a:I

    iget v1, p0, Lj$/util/stream/u6;->b:I

    if-ge v0, v1, :cond_24

    add-int/lit8 v2, v1, -0x1

    iget v3, p0, Lj$/util/stream/u6;->c:I

    iget-object v4, p0, Lj$/util/stream/u6;->f:Lj$/util/stream/v6;

    iget-object v5, v4, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Lj$/util/stream/v6;->q(Ljava/lang/Object;)I

    move-result v5

    invoke-virtual {p0, v0, v2, v3, v5}, Lj$/util/stream/u6;->c(IIII)Lj$/util/e1;

    move-result-object v0

    iput v1, p0, Lj$/util/stream/u6;->a:I

    const/4 v2, 0x0

    iput v2, p0, Lj$/util/stream/u6;->c:I

    iget-object v2, v4, Lj$/util/stream/v6;->f:[Ljava/lang/Object;

    aget-object v1, v2, v1

    iput-object v1, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    return-object v0

    :cond_24
    if-ne v0, v1, :cond_3c

    iget v0, p0, Lj$/util/stream/u6;->c:I

    iget v1, p0, Lj$/util/stream/u6;->d:I

    sub-int/2addr v1, v0

    div-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_30

    goto :goto_3c

    :cond_30
    iget-object v2, p0, Lj$/util/stream/u6;->e:Ljava/lang/Object;

    invoke-virtual {p0, v2, v0, v1}, Lj$/util/stream/u6;->b(Ljava/lang/Object;II)Lj$/util/e1;

    move-result-object v0

    iget v2, p0, Lj$/util/stream/u6;->c:I

    add-int/2addr v2, v1

    iput v2, p0, Lj$/util/stream/u6;->c:I

    return-object v0

    :cond_3c
    :goto_3c
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/v0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/u6;->trySplit()Lj$/util/e1;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/y0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/u6;->trySplit()Lj$/util/e1;

    move-result-object v0

    check-cast v0, Lj$/util/y0;

    return-object v0
.end method
