###### Class t5.b (t5.b)
.class public final Lt5/b;
.super Lt5/h;


# instance fields
.field public n:Ll5/p;

.field public o:Lt5/b$a;


# virtual methods
.method public final b(Ld7/x;)J
    .registers 6

    iget-object v0, p1, Ld7/x;->a:[B

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    const/4 v3, -0x1

    if-ne v2, v3, :cond_24

    const/4 v2, 0x2

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x4

    shr-int/2addr v0, v2

    const/4 v3, 0x6

    if-eq v0, v3, :cond_15

    const/4 v3, 0x7

    if-ne v0, v3, :cond_1b

    :cond_15
    invoke-virtual {p1, v2}, Ld7/x;->B(I)V

    invoke-virtual {p1}, Ld7/x;->w()J

    :cond_1b
    invoke-static {v0, p1}, Ll5/m;->b(ILd7/x;)I

    move-result v0

    invoke-virtual {p1, v1}, Ld7/x;->A(I)V

    int-to-long v0, v0

    return-wide v0

    :cond_24
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public final c(Ld7/x;JLt5/h$a;)Z
    .registers 26
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "#3.format"
        }
        result = false
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    iget-object v3, v1, Ld7/x;->a:[B

    iget-object v4, v0, Lt5/b;->n:Ll5/p;

    const/4 v5, 0x1

    if-nez v4, :cond_26

    new-instance v4, Ll5/p;

    const/16 v6, 0x11

    invoke-direct {v4, v3, v6}, Ll5/p;-><init>([BI)V

    iput-object v4, v0, Lt5/b;->n:Ll5/p;

    const/16 v6, 0x9

    iget v1, v1, Ld7/x;->c:I

    invoke-static {v3, v6, v1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v4, v1, v3}, Ll5/p;->d([BLcom/google/android/exoplayer2/metadata/Metadata;)Lcom/google/android/exoplayer2/Format;

    move-result-object v1

    iput-object v1, v2, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    return v5

    :cond_26
    const/4 v6, 0x0

    aget-byte v3, v3, v6

    and-int/lit8 v7, v3, 0x7f

    const/4 v8, 0x3

    if-ne v7, v8, :cond_65

    invoke-static {v1}, Ll5/n;->b(Ld7/x;)Ll5/p$a;

    move-result-object v19

    new-instance v9, Ll5/p;

    iget v10, v4, Ll5/p;->a:I

    iget v11, v4, Ll5/p;->b:I

    iget v12, v4, Ll5/p;->c:I

    iget v13, v4, Ll5/p;->d:I

    iget v14, v4, Ll5/p;->e:I

    iget v15, v4, Ll5/p;->g:I

    iget v1, v4, Ll5/p;->h:I

    iget-wide v2, v4, Ll5/p;->j:J

    iget-object v4, v4, Ll5/p;->l:Lcom/google/android/exoplayer2/metadata/Metadata;

    move/from16 v16, v1

    move-wide/from16 v17, v2

    move-object/from16 v20, v4

    invoke-direct/range {v9 .. v20}, Ll5/p;-><init>(IIIIIIIJLl5/p$a;Lcom/google/android/exoplayer2/metadata/Metadata;)V

    move-object/from16 v1, v19

    iput-object v9, v0, Lt5/b;->n:Ll5/p;

    new-instance v2, Lt5/b$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v9, v2, Lt5/b$a;->a:Ll5/p;

    iput-object v1, v2, Lt5/b$a;->b:Ll5/p$a;

    const-wide/16 v3, -0x1

    iput-wide v3, v2, Lt5/b$a;->c:J

    iput-wide v3, v2, Lt5/b$a;->d:J

    iput-object v2, v0, Lt5/b;->o:Lt5/b$a;

    return v5

    :cond_65
    const/4 v1, -0x1

    if-ne v3, v1, :cond_78

    iget-object v1, v0, Lt5/b;->o:Lt5/b$a;

    if-eqz v1, :cond_72

    move-wide/from16 v3, p2

    iput-wide v3, v1, Lt5/b$a;->c:J

    iput-object v1, v2, Lt5/h$a;->b:Lt5/b$a;

    :cond_72
    iget-object v1, v2, Lt5/h$a;->a:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return v6

    :cond_78
    return v5
.end method

.method public final d(Z)V
    .registers 2

    invoke-super {p0, p1}, Lt5/h;->d(Z)V

    if-eqz p1, :cond_a

    const/4 p1, 0x0

    iput-object p1, p0, Lt5/b;->n:Ll5/p;

    iput-object p1, p0, Lt5/b;->o:Lt5/b$a;

    :cond_a
    return-void
.end method

###### Class t5.b.a (t5.b$a)
.class public final Lt5/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lt5/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ll5/p;

.field public b:Ll5/p$a;

.field public c:J

.field public d:J


# virtual methods
.method public final a(Ll5/i;)J
    .registers 8

    iget-wide v0, p0, Lt5/b$a;->d:J

    const-wide/16 v2, 0x0

    const-wide/16 v4, -0x1

    cmp-long p1, v0, v2

    if-ltz p1, :cond_11

    const-wide/16 v2, 0x2

    add-long/2addr v0, v2

    neg-long v0, v0

    iput-wide v4, p0, Lt5/b$a;->d:J

    return-wide v0

    :cond_11
    return-wide v4
.end method

.method public final b()Ll5/u;
    .registers 6

    iget-wide v0, p0, Lt5/b$a;->c:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-static {v0}, Ld7/a;->d(Z)V

    new-instance v0, Ll5/o;

    iget-object v1, p0, Lt5/b$a;->a:Ll5/p;

    iget-wide v2, p0, Lt5/b$a;->c:J

    invoke-direct {v0, v1, v2, v3}, Ll5/o;-><init>(Ll5/p;J)V

    return-object v0
.end method

.method public final c(J)V
    .registers 5

    iget-object v0, p0, Lt5/b$a;->b:Ll5/p$a;

    iget-object v0, v0, Ll5/p$a;->a:[J

    const/4 v1, 0x1

    invoke-static {v0, p1, p2, v1}, Ld7/j0;->f([JJZ)I

    move-result p1

    aget-wide p1, v0, p1

    iput-wide p1, p0, Lt5/b$a;->d:J

    return-void
.end method
