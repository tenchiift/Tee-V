###### Class c4.e0 (c4.e0)
.class public abstract Lc4/e0;
.super Lc4/h0;


# instance fields
.field public final b:[Lc4/d0$a;

.field public c:[I

.field public d:[I

.field public e:Lc4/d0$a;

.field public f:I

.field public g:J


# direct methods
.method public varargs constructor <init>([Lc4/d0;)V
    .registers 5

    invoke-direct {p0}, Lc4/h0;-><init>()V

    array-length v0, p1

    new-array v0, v0, [Lc4/d0$a;

    iput-object v0, p0, Lc4/e0;->b:[Lc4/d0$a;

    const/4 v0, 0x0

    :goto_9
    array-length v1, p1

    if-ge v0, v1, :cond_19

    iget-object v1, p0, Lc4/e0;->b:[Lc4/d0$a;

    aget-object v2, p1, v0

    invoke-interface {v2}, Lc4/d0;->o()Lc4/d0$a;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_19
    return-void
.end method


# virtual methods
.method public final a(J)Z
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    move-object/from16 v1, p0

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    :goto_6
    iget-object v5, v1, Lc4/e0;->b:[Lc4/d0$a;

    array-length v6, v5

    if-ge v3, v6, :cond_17

    aget-object v5, v5, v3

    move-wide/from16 v6, p1

    invoke-interface {v5, v6, v7}, Lc4/d0$a;->j(J)Z

    move-result v5

    and-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_17
    if-nez v4, :cond_1a

    return v2

    :cond_1a
    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_1c
    array-length v6, v5

    if-ge v3, v6, :cond_29

    aget-object v6, v5, v3

    invoke-interface {v6}, Lc4/d0$a;->getTrackCount()I

    move-result v6

    add-int/2addr v4, v6

    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_29
    new-array v3, v4, [I

    new-array v4, v4, [I

    array-length v6, v5

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_32
    if-ge v9, v6, :cond_7f

    aget-object v11, v5, v9

    invoke-interface {v11}, Lc4/d0$a;->getTrackCount()I

    move-result v12

    const/4 v13, 0x0

    :goto_3b
    if-ge v13, v12, :cond_79

    invoke-interface {v11, v13}, Lc4/d0$a;->b(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v14

    :try_start_41
    invoke-virtual {v1, v14}, Lc4/e0;->r(Lcom/google/android/exoplayer/MediaFormat;)Z

    move-result v15
    :try_end_45
    .catch Lc4/x$b; {:try_start_41 .. :try_end_45} :catch_72

    if-eqz v15, :cond_6a

    aput v9, v3, v10

    aput v13, v4, v10

    add-int/lit8 v10, v10, 0x1

    const-wide/16 v15, -0x1

    cmp-long v17, v7, v15

    if-nez v17, :cond_54

    goto :goto_6a

    :cond_54
    move-object/from16 p1, v3

    iget-wide v2, v14, Lcom/google/android/exoplayer/MediaFormat;->e:J

    cmp-long v14, v2, v15

    if-nez v14, :cond_5e

    move-wide v7, v15

    goto :goto_6c

    :cond_5e
    const-wide/16 v14, -0x2

    cmp-long v16, v2, v14

    if-nez v16, :cond_65

    goto :goto_6c

    :cond_65
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    goto :goto_6c

    :cond_6a
    :goto_6a
    move-object/from16 p1, v3

    :goto_6c
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v3, p1

    const/4 v2, 0x0

    goto :goto_3b

    :catch_72
    move-exception v0

    new-instance v2, Lc4/h;

    invoke-direct {v2, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_79
    move-object/from16 p1, v3

    add-int/lit8 v9, v9, 0x1

    const/4 v2, 0x0

    goto :goto_32

    :cond_7f
    move-object/from16 p1, v3

    iput-wide v7, v1, Lc4/e0;->g:J

    move-object/from16 v2, p1

    invoke-static {v2, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, v1, Lc4/e0;->c:[I

    invoke-static {v4, v10}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v2

    iput-object v2, v1, Lc4/e0;->d:[I

    return v0
.end method

.method public final b(JJ)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    invoke-interface {v0, v1, p1, p2}, Lc4/d0$a;->q(IJ)Z

    move-result v7

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    invoke-interface {v0, v1}, Lc4/d0$a;->h(I)J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_1d

    invoke-virtual {p0, v0, v1}, Lc4/e0;->s(J)V

    move-wide v3, v0

    :goto_1a
    move-object v2, p0

    move-wide v5, p3

    goto :goto_1f

    :cond_1d
    move-wide v3, p1

    goto :goto_1a

    :goto_1f
    invoke-virtual/range {v2 .. v7}, Lc4/e0;->q(JJZ)V

    return-void
.end method

.method public c()J
    .registers 3

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    invoke-interface {v0}, Lc4/d0$a;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final d()J
    .registers 3

    iget-wide v0, p0, Lc4/e0;->g:J

    return-wide v0
.end method

.method public final e(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 4

    iget-object v0, p0, Lc4/e0;->c:[I

    aget v0, v0, p1

    iget-object v1, p0, Lc4/e0;->b:[Lc4/d0$a;

    aget-object v0, v1, v0

    iget-object v1, p0, Lc4/e0;->d:[I

    aget p1, v1, p1

    invoke-interface {v0, p1}, Lc4/d0$a;->b(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    return-object p1
.end method

.method public final g()I
    .registers 2

    iget-object v0, p0, Lc4/e0;->d:[I

    array-length v0, v0

    return v0
.end method

.method public final j()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    if-eqz v0, :cond_f

    :try_start_4
    invoke-interface {v0}, Lc4/d0$a;->a()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    new-instance v1, Lc4/h;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_f
    iget-object v0, p0, Lc4/e0;->b:[Lc4/d0$a;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_24

    aget-object v3, v0, v2

    :try_start_17
    invoke-interface {v3}, Lc4/d0$a;->a()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_1d

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :catch_1d
    move-exception v0

    new-instance v1, Lc4/h;

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :cond_24
    return-void
.end method

.method public k()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    invoke-interface {v0, v1}, Lc4/d0$a;->m(I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    return-void
.end method

.method public l(IJZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object p4, p0, Lc4/e0;->c:[I

    aget p4, p4, p1

    iget-object v0, p0, Lc4/e0;->b:[Lc4/d0$a;

    aget-object p4, v0, p4

    iput-object p4, p0, Lc4/e0;->e:Lc4/d0$a;

    iget-object v0, p0, Lc4/e0;->d:[I

    aget p1, v0, p1

    iput p1, p0, Lc4/e0;->f:I

    invoke-interface {p4, p1, p2, p3}, Lc4/d0$a;->n(IJ)V

    invoke-virtual {p0, p2, p3}, Lc4/e0;->s(J)V

    return-void
.end method

.method public final m()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/e0;->b:[Lc4/d0$a;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_e

    aget-object v3, v0, v2

    invoke-interface {v3}, Lc4/d0$a;->release()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    return-void
.end method

.method public final p(J)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    invoke-interface {v0, p1, p2}, Lc4/d0$a;->c(J)V

    iget-object p1, p0, Lc4/e0;->e:Lc4/d0$a;

    iget p2, p0, Lc4/e0;->f:I

    invoke-interface {p1, p2}, Lc4/d0$a;->h(I)J

    move-result-wide p1

    const-wide/high16 v0, -0x8000000000000000L

    cmp-long v2, p1, v0

    if-eqz v2, :cond_16

    invoke-virtual {p0, p1, p2}, Lc4/e0;->s(J)V

    :cond_16
    return-void
.end method

.method public abstract q(JJZ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation
.end method

.method public abstract r(Lcom/google/android/exoplayer/MediaFormat;)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/x$b;
        }
    .end annotation
.end method

.method public abstract s(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation
.end method
