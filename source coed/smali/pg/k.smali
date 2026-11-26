###### Class pg.k (pg.k)
.class public final Lpg/k;
.super Le7/e;


# instance fields
.field public volatile h1:J

.field public i1:D

.field public j1:Z


# virtual methods
.method public final P(Lx5/e;Lcom/google/android/exoplayer2/Format;[Lcom/google/android/exoplayer2/Format;)Le7/e$a;
    .registers 7

    invoke-super {p0, p1, p2, p3}, Le7/e;->P(Lx5/e;Lcom/google/android/exoplayer2/Format;[Lcom/google/android/exoplayer2/Format;)Le7/e$a;

    move-result-object p2

    iget p3, p2, Le7/e$a;->b:I

    sget-object v0, Lkg/g3;->n0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_33

    const-string v0, "OMX.amlogic.avc.decoder.awesome"

    iget-object p1, p1, Lx5/e;->a:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_33

    iget p1, p2, Le7/e$a;->a:I

    const/16 v0, 0x441

    const/16 v1, 0x780

    if-lt p1, v1, :cond_23

    if-ge p3, v0, :cond_33

    :cond_23
    new-instance v2, Le7/e$a;

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p3, v0}, Ljava/lang/Math;->max(II)I

    move-result p3

    iget p2, p2, Le7/e$a;->c:I

    invoke-direct {v2, p1, p3, p2}, Le7/e$a;-><init>(III)V

    return-object v2

    :cond_33
    return-object p2
.end method

.method public final W(Lx5/c;IJJ)V
    .registers 15

    iget-boolean v0, p0, Lpg/k;->j1:Z

    if-eqz v0, :cond_9

    invoke-super/range {p0 .. p6}, Le7/e;->W(Lx5/c;IJJ)V

    move-object p1, p0

    return-void

    :cond_9
    move-wide v0, p5

    move-wide p4, p3

    move p3, p2

    move-object p2, p0

    iget-wide v2, p2, Lpg/k;->h1:J

    const-wide/16 v4, 0x0

    cmp-long p6, v2, v4

    if-lez p6, :cond_4f

    iget-wide v2, p2, Lpg/k;->h1:J

    sub-long v2, p4, v2

    cmp-long p6, v2, v4

    if-lez p6, :cond_4f

    const-wide/16 v4, 0x3e9

    cmp-long p6, v2, v4

    if-ltz p6, :cond_4f

    const-wide/32 v4, 0x186a0

    cmp-long p6, v2, v4

    if-gtz p6, :cond_4f

    const-wide v4, 0x412e848000000000L    # 1000000.0

    long-to-double v2, v2

    div-double/2addr v4, v2

    iget-wide v2, p2, Lpg/k;->i1:D

    const-wide/16 v6, 0x0

    cmpg-double p6, v2, v6

    if-nez p6, :cond_3a

    goto :goto_49

    :cond_3a
    const-wide v6, 0x3feb333333333333L    # 0.85

    mul-double v2, v2, v6

    const-wide v6, 0x3fc3333333333333L    # 0.15

    mul-double v4, v4, v6

    add-double/2addr v4, v2

    :goto_49
    iput-wide v4, p2, Lpg/k;->i1:D

    sget-object p6, Lpg/p;->a:Lcc/n;

    sput-wide v4, Lpg/p;->c:D

    :cond_4f
    iput-wide p4, p2, Lpg/k;->h1:J

    move p2, p3

    move-wide p3, p4

    move-wide p5, v0

    invoke-super/range {p0 .. p6}, Le7/e;->W(Lx5/c;IJJ)V

    return-void
.end method
