###### Class j$.util.stream.t7 (j$.util.stream.t7)
.class public final Lj$/util/stream/t7;
.super Lj$/util/stream/u7;

# interfaces
.implements Lj$/util/Spliterator;


# direct methods
.method public constructor <init>(Lj$/util/Spliterator;JJ)V
    .registers 18

    invoke-interface {p1}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    move-wide/from16 v6, p4

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    const-wide/16 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    invoke-direct/range {v2 .. v11}, Lj$/util/stream/u7;-><init>(Lj$/util/Spliterator;JJJJ)V

    return-void
.end method


# virtual methods
.method public final a(Lj$/util/Spliterator;JJJJ)Lj$/util/Spliterator;
    .registers 20

    new-instance v0, Lj$/util/stream/t7;

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    invoke-direct/range {v0 .. v9}, Lj$/util/stream/u7;-><init>(Lj$/util/Spliterator;JJJJ)V

    return-object v0
.end method

.method public final forEachRemaining(Ljava/util/function/Consumer;)V
    .registers 9

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    iget-wide v2, p0, Lj$/util/stream/u7;->a:J

    cmp-long v4, v2, v0

    if-ltz v4, :cond_c

    goto :goto_5b

    :cond_c
    iget-wide v4, p0, Lj$/util/stream/u7;->d:J

    cmp-long v6, v4, v0

    if-ltz v6, :cond_13

    goto :goto_5b

    :cond_13
    cmp-long v0, v4, v2

    if-ltz v0, :cond_2e

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    invoke-interface {v0}, Lj$/util/Spliterator;->estimateSize()J

    move-result-wide v0

    add-long/2addr v0, v4

    iget-wide v4, p0, Lj$/util/stream/u7;->b:J

    cmp-long v6, v0, v4

    if-gtz v6, :cond_2e

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->forEachRemaining(Ljava/util/function/Consumer;)V

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    return-void

    :cond_2e
    :goto_2e
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    const-wide/16 v4, 0x1

    cmp-long v6, v2, v0

    if-lez v6, :cond_48

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    new-instance v1, Lj$/util/stream/c1;

    const/16 v6, 0x12

    invoke-direct {v1, v6}, Lj$/util/stream/c1;-><init>(I)V

    invoke-interface {v0, v1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_2e

    :cond_48
    :goto_48
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    iget-wide v2, p0, Lj$/util/stream/u7;->e:J

    cmp-long v6, v0, v2

    if-gez v6, :cond_5b

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v4

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_48

    :cond_5b
    :goto_5b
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

.method public final tryAdvance(Ljava/util/function/Consumer;)Z
    .registers 10

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v0, p0, Lj$/util/stream/u7;->e:J

    const/4 v2, 0x0

    iget-wide v3, p0, Lj$/util/stream/u7;->a:J

    cmp-long v5, v3, v0

    if-ltz v5, :cond_d

    return v2

    :cond_d
    :goto_d
    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    const-wide/16 v5, 0x1

    cmp-long v7, v3, v0

    if-lez v7, :cond_27

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    new-instance v1, Lj$/util/stream/c1;

    const/16 v7, 0x11

    invoke-direct {v1, v7}, Lj$/util/stream/c1;-><init>(I)V

    invoke-interface {v0, v1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    iget-wide v0, p0, Lj$/util/stream/u7;->d:J

    add-long/2addr v0, v5

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    goto :goto_d

    :cond_27
    iget-wide v3, p0, Lj$/util/stream/u7;->e:J

    cmp-long v7, v0, v3

    if-ltz v7, :cond_2e

    return v2

    :cond_2e
    add-long/2addr v0, v5

    iput-wide v0, p0, Lj$/util/stream/u7;->d:J

    iget-object v0, p0, Lj$/util/stream/u7;->c:Lj$/util/Spliterator;

    invoke-interface {v0, p1}, Lj$/util/Spliterator;->tryAdvance(Ljava/util/function/Consumer;)Z

    move-result p1

    return p1
.end method
