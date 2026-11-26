###### Class j$.util.stream.k3 (j$.util.stream.k3)
.class public abstract Lj$/util/stream/k3;
.super Ljava/lang/Object;

# interfaces
.implements Lj$/util/Spliterator;


# instance fields
.field public a:Lj$/util/stream/h2;

.field public b:I

.field public c:Lj$/util/Spliterator;

.field public d:Lj$/util/Spliterator;

.field public e:Ljava/util/Deque;


# direct methods
.method public constructor <init>(Lj$/util/stream/h2;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    return-void
.end method

.method public static a(Ljava/util/Deque;)Lj$/util/stream/h2;
    .registers 7

    :cond_0
    move-object v0, p0

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj$/util/stream/h2;

    if-eqz v1, :cond_2e

    invoke-interface {v1}, Lj$/util/stream/h2;->o()I

    move-result v2

    if-nez v2, :cond_1c

    invoke-interface {v1}, Lj$/util/stream/h2;->count()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_0

    return-object v1

    :cond_1c
    invoke-interface {v1}, Lj$/util/stream/h2;->o()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_22
    if-ltz v2, :cond_0

    invoke-interface {v1, v2}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Deque;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_22

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public final b()Ljava/util/Deque;
    .registers 4

    new-instance v0, Ljava/util/ArrayDeque;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayDeque;-><init>(I)V

    iget-object v1, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v1}, Lj$/util/stream/h2;->o()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_f
    iget v2, p0, Lj$/util/stream/k3;->b:I

    if-lt v1, v2, :cond_1f

    iget-object v2, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v2, v1}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->addFirst(Ljava/lang/Object;)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_f

    :cond_1f
    return-object v0
.end method

.method public final c()Z
    .registers 3

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    iget-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    if-nez v0, :cond_27

    iget-object v0, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-nez v0, :cond_25

    invoke-virtual {p0}, Lj$/util/stream/k3;->b()Ljava/util/Deque;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->e:Ljava/util/Deque;

    invoke-static {v0}, Lj$/util/stream/k3;->a(Ljava/util/Deque;)Lj$/util/stream/h2;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-interface {v0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    goto :goto_27

    :cond_21
    const/4 v0, 0x0

    iput-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    return v1

    :cond_25
    iput-object v0, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    :cond_27
    :goto_27
    const/4 v0, 0x1

    return v0
.end method

.method public final characteristics()I
    .registers 2

    const/16 v0, 0x40

    return v0
.end method

.method public final estimateSize()J
    .registers 6

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    const-wide/16 v1, 0x0

    if-nez v0, :cond_7

    return-wide v1

    :cond_7
    iget-object v0, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-eqz v0, :cond_10

    invoke-interface {v0}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    return-wide v0

    :cond_10
    iget v0, p0, Lj$/util/stream/k3;->b:I

    :goto_12
    iget-object v3, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v3}, Lj$/util/stream/h2;->o()I

    move-result v3

    if-ge v0, v3, :cond_28

    iget-object v3, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v3, v0}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v3

    invoke-interface {v3}, Lj$/util/stream/h2;->count()J

    move-result-wide v3

    add-long/2addr v1, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_28
    return-wide v1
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

.method public final trySplit()Lj$/util/Spliterator;
    .registers 4

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    if-eqz v0, :cond_58

    iget-object v1, p0, Lj$/util/stream/k3;->d:Lj$/util/Spliterator;

    if-eqz v1, :cond_9

    goto :goto_58

    :cond_9
    iget-object v1, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    if-eqz v1, :cond_12

    invoke-interface {v1}, Lj$/util/Spliterator;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :cond_12
    iget v1, p0, Lj$/util/stream/k3;->b:I

    invoke-interface {v0}, Lj$/util/stream/h2;->o()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    if-ge v1, v0, :cond_2d

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    iget v1, p0, Lj$/util/stream/k3;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lj$/util/stream/k3;->b:I

    invoke-interface {v0, v1}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :cond_2d
    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    iget v1, p0, Lj$/util/stream/k3;->b:I

    invoke-interface {v0, v1}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v0}, Lj$/util/stream/h2;->o()I

    move-result v0

    if-nez v0, :cond_4a

    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    invoke-interface {v0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    iput-object v0, p0, Lj$/util/stream/k3;->c:Lj$/util/Spliterator;

    invoke-interface {v0}, Lj$/util/Spliterator;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :cond_4a
    iget-object v0, p0, Lj$/util/stream/k3;->a:Lj$/util/stream/h2;

    iput v2, p0, Lj$/util/stream/k3;->b:I

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lj$/util/stream/h2;->a(I)Lj$/util/stream/h2;

    move-result-object v0

    invoke-interface {v0}, Lj$/util/stream/h2;->spliterator()Lj$/util/Spliterator;

    move-result-object v0

    return-object v0

    :cond_58
    :goto_58
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/b1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/k3;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/b1;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/e1;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/k3;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/e1;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/v0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/k3;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/v0;

    return-object v0
.end method

.method public bridge synthetic trySplit()Lj$/util/y0;
    .registers 2

    invoke-virtual {p0}, Lj$/util/stream/k3;->trySplit()Lj$/util/Spliterator;

    move-result-object v0

    check-cast v0, Lj$/util/y0;

    return-object v0
.end method
