###### Class v5.w (v5.w)
.class public final Lv5/w;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:Ld7/g0;

.field public final b:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lv5/w$a;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ld7/x;

.field public final d:Lv5/v;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:J

.field public i:Lv5/u;

.field public j:Ll5/j;

.field public k:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    new-instance v0, Ld7/g0;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ld7/g0;-><init>(J)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lv5/w;->a:Ld7/g0;

    new-instance v0, Ld7/x;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Ld7/x;-><init>(I)V

    iput-object v0, p0, Lv5/w;->c:Ld7/x;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lv5/w;->b:Landroid/util/SparseArray;

    new-instance v0, Lv5/v;

    invoke-direct {v0}, Lv5/v;-><init>()V

    iput-object v0, p0, Lv5/w;->d:Lv5/v;

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 11

    iget-object p1, p0, Lv5/w;->a:Ld7/g0;

    invoke-virtual {p1}, Ld7/g0;->d()J

    move-result-wide v0

    const/4 p2, 0x1

    const/4 v2, 0x0

    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v5, v0, v3

    if-nez v5, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    if-nez v0, :cond_2b

    invoke-virtual {p1}, Ld7/g0;->c()J

    move-result-wide v0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_29

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_29

    cmp-long v3, v0, p3

    if-eqz v3, :cond_29

    goto :goto_2a

    :cond_29
    const/4 p2, 0x0

    :goto_2a
    move v0, p2

    :cond_2b
    if-eqz v0, :cond_30

    invoke-virtual {p1, p3, p4}, Ld7/g0;->e(J)V

    :cond_30
    iget-object p1, p0, Lv5/w;->i:Lv5/u;

    if-eqz p1, :cond_37

    invoke-virtual {p1, p3, p4}, Ll5/a;->c(J)V

    :cond_37
    const/4 p1, 0x0

    :goto_38
    iget-object p2, p0, Lv5/w;->b:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_50

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv5/w$a;

    iput-boolean v2, p2, Lv5/w$a;->f:Z

    iget-object p2, p2, Lv5/w$a;->a:Lv5/j;

    invoke-interface {p2}, Lv5/j;->b()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_38

    :cond_50
    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lv5/w;->j:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0xe

    new-array v1, v0, [B

    check-cast p1, Ll5/e;

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0, v2}, Ll5/e;->b([BIIZ)Z

    aget-byte v0, v1, v2

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    const/4 v3, 0x1

    aget-byte v4, v1, v3

    and-int/lit16 v4, v4, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int/2addr v0, v4

    const/4 v4, 0x2

    aget-byte v5, v1, v4

    and-int/lit16 v5, v5, 0xff

    const/16 v6, 0x8

    shl-int/2addr v5, v6

    or-int/2addr v0, v5

    const/4 v5, 0x3

    aget-byte v7, v1, v5

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v0, v7

    const/16 v7, 0x1ba

    if-eq v7, v0, :cond_2c

    goto :goto_73

    :cond_2c
    const/4 v0, 0x4

    aget-byte v7, v1, v0

    and-int/lit16 v7, v7, 0xc4

    const/16 v8, 0x44

    if-eq v7, v8, :cond_36

    goto :goto_73

    :cond_36
    const/4 v7, 0x6

    aget-byte v7, v1, v7

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_3d

    goto :goto_73

    :cond_3d
    aget-byte v7, v1, v6

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_43

    goto :goto_73

    :cond_43
    const/16 v0, 0x9

    aget-byte v0, v1, v0

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_4b

    goto :goto_73

    :cond_4b
    const/16 v0, 0xc

    aget-byte v0, v1, v0

    and-int/2addr v0, v5

    if-eq v0, v5, :cond_53

    goto :goto_73

    :cond_53
    const/16 v0, 0xd

    aget-byte v0, v1, v0

    and-int/lit8 v0, v0, 0x7

    invoke-virtual {p1, v0, v2}, Ll5/e;->o(IZ)Z

    invoke-virtual {p1, v1, v2, v5, v2}, Ll5/e;->b([BIIZ)Z

    aget-byte p1, v1, v2

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x10

    aget-byte v0, v1, v3

    and-int/lit16 v0, v0, 0xff

    shl-int/2addr v0, v6

    or-int/2addr p1, v0

    aget-byte v0, v1, v4

    and-int/lit16 v0, v0, 0xff

    or-int/2addr p1, v0

    if-ne v3, p1, :cond_73

    return v3

    :cond_73
    :goto_73
    return v2
.end method

.method public final i(Ll5/i;Ll5/t;)I
    .registers 30
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lv5/w;->j:Ll5/j;

    invoke-static {v3}, Ld7/a;->e(Ljava/lang/Object;)V

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v13

    const/4 v5, 0x3

    const/16 v8, 0x1ba

    iget-object v9, v0, Lv5/w;->d:Lv5/v;

    const/4 v12, 0x0

    const-wide/16 v18, -0x1

    cmp-long v20, v13, v18

    if-eqz v20, :cond_119

    iget-boolean v15, v9, Lv5/v;->c:Z

    if-nez v15, :cond_119

    iget-object v13, v9, Lv5/v;->a:Ld7/g0;

    iget-object v14, v9, Lv5/v;->b:Ld7/x;

    iget-boolean v15, v9, Lv5/v;->e:Z

    const-wide/16 v16, 0x0

    const-wide/16 v3, 0x4e20

    if-nez v15, :cond_7d

    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v4, v3

    const/4 v15, 0x4

    const/16 v23, 0x1

    int-to-long v10, v4

    sub-long/2addr v6, v10

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v10

    cmp-long v3, v10, v6

    if-eqz v3, :cond_49

    iput-wide v6, v2, Ll5/t;->a:J

    return v23

    :cond_49
    invoke-virtual {v14, v4}, Ld7/x;->x(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    iget-object v2, v14, Ld7/x;->a:[B

    invoke-interface {v1, v12, v2, v4}, Ll5/i;->f(I[BI)V

    iget v1, v14, Ld7/x;->b:I

    iget v2, v14, Ld7/x;->c:I

    sub-int/2addr v2, v15

    :goto_59
    if-lt v2, v1, :cond_75

    iget-object v3, v14, Ld7/x;->a:[B

    invoke-static {v2, v3}, Lv5/v;->b(I[B)I

    move-result v3

    if-ne v3, v8, :cond_72

    add-int/lit8 v3, v2, 0x4

    invoke-virtual {v14, v3}, Ld7/x;->A(I)V

    invoke-static {v14}, Lv5/v;->c(Ld7/x;)J

    move-result-wide v3

    cmp-long v5, v3, v21

    if-eqz v5, :cond_72

    move-wide v6, v3

    goto :goto_77

    :cond_72
    add-int/lit8 v2, v2, -0x1

    goto :goto_59

    :cond_75
    move-wide/from16 v6, v21

    :goto_77
    iput-wide v6, v9, Lv5/v;->g:J

    const/4 v1, 0x1

    iput-boolean v1, v9, Lv5/v;->e:Z

    return v12

    :cond_7d
    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v6, v9, Lv5/v;->g:J

    cmp-long v10, v6, v21

    if-nez v10, :cond_8c

    invoke-virtual {v9, v1}, Lv5/v;->a(Ll5/i;)V

    return v12

    :cond_8c
    iget-boolean v6, v9, Lv5/v;->d:Z

    if-nez v6, :cond_dc

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v6

    invoke-static {v3, v4, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v4, v3

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v6

    int-to-long v10, v12

    cmp-long v3, v6, v10

    if-eqz v3, :cond_a7

    iput-wide v10, v2, Ll5/t;->a:J

    const/16 v23, 0x1

    return v23

    :cond_a7
    invoke-virtual {v14, v4}, Ld7/x;->x(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    iget-object v2, v14, Ld7/x;->a:[B

    invoke-interface {v1, v12, v2, v4}, Ll5/i;->f(I[BI)V

    iget v1, v14, Ld7/x;->b:I

    iget v2, v14, Ld7/x;->c:I

    :goto_b6
    add-int/lit8 v3, v2, -0x3

    if-ge v1, v3, :cond_d4

    iget-object v3, v14, Ld7/x;->a:[B

    invoke-static {v1, v3}, Lv5/v;->b(I[B)I

    move-result v3

    if-ne v3, v8, :cond_d1

    add-int/lit8 v3, v1, 0x4

    invoke-virtual {v14, v3}, Ld7/x;->A(I)V

    invoke-static {v14}, Lv5/v;->c(Ld7/x;)J

    move-result-wide v3

    cmp-long v6, v3, v21

    if-eqz v6, :cond_d1

    move-wide v6, v3

    goto :goto_d6

    :cond_d1
    add-int/lit8 v1, v1, 0x1

    goto :goto_b6

    :cond_d4
    move-wide/from16 v6, v21

    :goto_d6
    iput-wide v6, v9, Lv5/v;->f:J

    const/4 v1, 0x1

    iput-boolean v1, v9, Lv5/v;->d:Z

    return v12

    :cond_dc
    iget-wide v2, v9, Lv5/v;->f:J

    cmp-long v4, v2, v21

    if-nez v4, :cond_e6

    invoke-virtual {v9, v1}, Lv5/v;->a(Ll5/i;)V

    return v12

    :cond_e6
    invoke-virtual {v13, v2, v3}, Ld7/g0;->b(J)J

    move-result-wide v2

    iget-wide v4, v9, Lv5/v;->g:J

    invoke-virtual {v13, v4, v5}, Ld7/g0;->b(J)J

    move-result-wide v4

    sub-long/2addr v4, v2

    iput-wide v4, v9, Lv5/v;->h:J

    cmp-long v2, v4, v16

    if-gez v2, :cond_115

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid duration: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, v9, Lv5/v;->h:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ". Using TIME_UNSET instead."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PsDurationReader"

    invoke-static {v3, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v3, v21

    iput-wide v3, v9, Lv5/v;->h:J

    :cond_115
    invoke-virtual {v9, v1}, Lv5/v;->a(Ll5/i;)V

    return v12

    :cond_119
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    const/4 v15, 0x4

    const-wide/16 v16, 0x0

    iget-boolean v6, v0, Lv5/w;->k:Z

    if-nez v6, :cond_16b

    const/4 v6, 0x1

    iput-boolean v6, v0, Lv5/w;->k:Z

    const/16 v10, 0x1ba

    iget-wide v7, v9, Lv5/v;->h:J

    cmp-long v11, v7, v3

    if-eqz v11, :cond_15f

    new-instance v4, Lv5/u;

    iget-object v3, v9, Lv5/v;->a:Ld7/g0;

    const/4 v9, 0x3

    new-instance v5, Ll5/a$b;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    const/16 v23, 0x1

    new-instance v6, Lv5/u$a;

    invoke-direct {v6, v3}, Lv5/u$a;-><init>(Ld7/g0;)V

    const-wide/16 v21, 0x1

    add-long v21, v7, v21

    move-wide/from16 v24, v16

    const/4 v3, 0x4

    const-wide/16 v15, 0xbc

    const/16 v17, 0x3e8

    const/16 v26, 0x0

    const-wide/16 v11, 0x0

    move-wide/from16 v9, v21

    invoke-direct/range {v4 .. v17}, Ll5/a;-><init>(Ll5/a$d;Ll5/a$f;JJJJJI)V

    iput-object v4, v0, Lv5/w;->i:Lv5/u;

    iget-object v5, v0, Lv5/w;->j:Ll5/j;

    iget-object v4, v4, Ll5/a;->a:Ll5/a$a;

    invoke-interface {v5, v4}, Ll5/j;->a(Ll5/u;)V

    goto :goto_16c

    :cond_15f
    const/4 v3, 0x4

    iget-object v4, v0, Lv5/w;->j:Ll5/j;

    new-instance v5, Ll5/u$b;

    invoke-direct {v5, v7, v8}, Ll5/u$b;-><init>(J)V

    invoke-interface {v4, v5}, Ll5/j;->a(Ll5/u;)V

    goto :goto_16c

    :cond_16b
    const/4 v3, 0x4

    :goto_16c
    iget-object v4, v0, Lv5/w;->i:Lv5/u;

    if-eqz v4, :cond_179

    iget-object v5, v4, Ll5/a;->c:Ll5/a$c;

    if-eqz v5, :cond_179

    invoke-virtual {v4, v1, v2}, Ll5/a;->a(Ll5/i;Ll5/t;)I

    move-result v1

    return v1

    :cond_179
    invoke-interface {v1}, Ll5/i;->d()V

    if-eqz v20, :cond_184

    invoke-interface {v1}, Ll5/i;->i()J

    move-result-wide v4

    sub-long/2addr v13, v4

    goto :goto_186

    :cond_184
    move-wide/from16 v13, v18

    :goto_186
    cmp-long v2, v13, v18

    if-eqz v2, :cond_191

    const-wide/16 v4, 0x4

    cmp-long v2, v13, v4

    if-gez v2, :cond_191

    goto :goto_1a9

    :cond_191
    iget-object v2, v0, Lv5/w;->c:Ld7/x;

    iget-object v4, v2, Ld7/x;->a:[B

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-interface {v1, v4, v5, v3, v6}, Ll5/i;->b([BIIZ)Z

    move-result v4

    if-nez v4, :cond_19e

    goto :goto_1a9

    :cond_19e
    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v4

    const/16 v7, 0x1b9

    if-ne v4, v7, :cond_1ab

    :goto_1a9
    const/4 v1, -0x1

    return v1

    :cond_1ab
    const/16 v10, 0x1ba

    if-ne v4, v10, :cond_1c7

    iget-object v3, v2, Ld7/x;->a:[B

    const/16 v4, 0xa

    invoke-interface {v1, v5, v3, v4}, Ll5/i;->f(I[BI)V

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v2

    and-int/lit8 v2, v2, 0x7

    add-int/lit8 v2, v2, 0xe

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    return v5

    :cond_1c7
    const/16 v7, 0x1bb

    const/4 v8, 0x2

    const/4 v9, 0x6

    if-ne v4, v7, :cond_1de

    iget-object v3, v2, Ld7/x;->a:[B

    invoke-interface {v1, v5, v3, v8}, Ll5/i;->f(I[BI)V

    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->v()I

    move-result v2

    add-int/2addr v2, v9

    invoke-interface {v1, v2}, Ll5/i;->n(I)V

    return v5

    :cond_1de
    and-int/lit16 v7, v4, -0x100

    const/16 v10, 0x8

    shr-int/2addr v7, v10

    if-eq v7, v6, :cond_1e9

    invoke-interface {v1, v6}, Ll5/i;->n(I)V

    return v5

    :cond_1e9
    and-int/lit16 v7, v4, 0xff

    iget-object v11, v0, Lv5/w;->b:Landroid/util/SparseArray;

    invoke-virtual {v11, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lv5/w$a;

    iget-boolean v13, v0, Lv5/w;->e:Z

    if-nez v13, :cond_26d

    if-nez v12, :cond_24d

    const/16 v13, 0xbd

    const/4 v14, 0x0

    if-ne v7, v13, :cond_20d

    new-instance v4, Lv5/b;

    invoke-direct {v4, v14}, Lv5/b;-><init>(Ljava/lang/String;)V

    iput-boolean v6, v0, Lv5/w;->f:Z

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v13

    iput-wide v13, v0, Lv5/w;->h:J

    :goto_20b
    move-object v14, v4

    goto :goto_235

    :cond_20d
    and-int/lit16 v13, v4, 0xe0

    const/16 v15, 0xc0

    if-ne v13, v15, :cond_221

    new-instance v4, Lv5/q;

    invoke-direct {v4, v14}, Lv5/q;-><init>(Ljava/lang/String;)V

    iput-boolean v6, v0, Lv5/w;->f:Z

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v13

    iput-wide v13, v0, Lv5/w;->h:J

    goto :goto_20b

    :cond_221
    and-int/lit16 v4, v4, 0xf0

    const/16 v13, 0xe0

    if-ne v4, v13, :cond_235

    new-instance v4, Lv5/k;

    invoke-direct {v4, v14}, Lv5/k;-><init>(Lv5/e0;)V

    iput-boolean v6, v0, Lv5/w;->g:Z

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v13

    iput-wide v13, v0, Lv5/w;->h:J

    goto :goto_20b

    :cond_235
    :goto_235
    if-eqz v14, :cond_24d

    new-instance v4, Lv5/d0$c;

    const/16 v12, 0x100

    invoke-direct {v4, v7, v12}, Lv5/d0$c;-><init>(II)V

    iget-object v12, v0, Lv5/w;->j:Ll5/j;

    invoke-interface {v14, v12, v4}, Lv5/j;->d(Ll5/j;Lv5/d0$c;)V

    new-instance v12, Lv5/w$a;

    iget-object v4, v0, Lv5/w;->a:Ld7/g0;

    invoke-direct {v12, v14, v4}, Lv5/w$a;-><init>(Lv5/j;Ld7/g0;)V

    invoke-virtual {v11, v7, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_24d
    iget-boolean v4, v0, Lv5/w;->f:Z

    if-eqz v4, :cond_25b

    iget-boolean v4, v0, Lv5/w;->g:Z

    if-eqz v4, :cond_25b

    iget-wide v13, v0, Lv5/w;->h:J

    const-wide/16 v15, 0x2000

    add-long/2addr v13, v15

    goto :goto_25e

    :cond_25b
    const-wide/32 v13, 0x100000

    :goto_25e
    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v15

    cmp-long v4, v15, v13

    if-lez v4, :cond_26d

    iput-boolean v6, v0, Lv5/w;->e:Z

    iget-object v4, v0, Lv5/w;->j:Ll5/j;

    invoke-interface {v4}, Ll5/j;->e()V

    :cond_26d
    iget-object v4, v2, Ld7/x;->a:[B

    invoke-interface {v1, v5, v4, v8}, Ll5/i;->f(I[BI)V

    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    invoke-virtual {v2}, Ld7/x;->v()I

    move-result v4

    add-int/2addr v4, v9

    if-nez v12, :cond_280

    invoke-interface {v1, v4}, Ll5/i;->n(I)V

    return v5

    :cond_280
    invoke-virtual {v2, v4}, Ld7/x;->x(I)V

    iget-object v7, v2, Ld7/x;->a:[B

    invoke-interface {v1, v7, v5, v4}, Ll5/i;->readFully([BII)V

    invoke-virtual {v2, v9}, Ld7/x;->A(I)V

    iget-object v1, v12, Lv5/w$a;->a:Lv5/j;

    iget-object v4, v12, Lv5/w$a;->c:Ld7/w;

    iget-object v7, v4, Ld7/w;->a:[B

    const/4 v8, 0x3

    invoke-virtual {v2, v5, v7, v8}, Ld7/x;->c(I[BI)V

    invoke-virtual {v4, v5}, Ld7/w;->j(I)V

    invoke-virtual {v4, v10}, Ld7/w;->l(I)V

    invoke-virtual {v4}, Ld7/w;->e()Z

    move-result v7

    iput-boolean v7, v12, Lv5/w$a;->d:Z

    invoke-virtual {v4}, Ld7/w;->e()Z

    move-result v7

    iput-boolean v7, v12, Lv5/w$a;->e:Z

    invoke-virtual {v4, v9}, Ld7/w;->l(I)V

    invoke-virtual {v4, v10}, Ld7/w;->f(I)I

    move-result v7

    iget-object v8, v4, Ld7/w;->a:[B

    invoke-virtual {v2, v5, v8, v7}, Ld7/x;->c(I[BI)V

    invoke-virtual {v4, v5}, Ld7/w;->j(I)V

    iget-object v7, v12, Lv5/w$a;->b:Ld7/g0;

    const-wide/16 v8, 0x0

    iput-wide v8, v12, Lv5/w$a;->g:J

    iget-boolean v8, v12, Lv5/w$a;->d:Z

    if-eqz v8, :cond_31d

    invoke-virtual {v4, v3}, Ld7/w;->l(I)V

    const/4 v8, 0x3

    invoke-virtual {v4, v8}, Ld7/w;->f(I)I

    move-result v9

    int-to-long v8, v9

    const/16 v10, 0x1e

    shl-long/2addr v8, v10

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    const/16 v11, 0xf

    invoke-virtual {v4, v11}, Ld7/w;->f(I)I

    move-result v13

    shl-int/2addr v13, v11

    int-to-long v13, v13

    or-long/2addr v8, v13

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    invoke-virtual {v4, v11}, Ld7/w;->f(I)I

    move-result v13

    int-to-long v13, v13

    or-long/2addr v8, v13

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    iget-boolean v13, v12, Lv5/w$a;->f:Z

    if-nez v13, :cond_317

    iget-boolean v13, v12, Lv5/w$a;->e:Z

    if-eqz v13, :cond_317

    invoke-virtual {v4, v3}, Ld7/w;->l(I)V

    const/4 v13, 0x3

    invoke-virtual {v4, v13}, Ld7/w;->f(I)I

    move-result v13

    int-to-long v13, v13

    shl-long/2addr v13, v10

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    invoke-virtual {v4, v11}, Ld7/w;->f(I)I

    move-result v10

    shl-int/2addr v10, v11

    move-object/from16 p2, v12

    int-to-long v11, v10

    or-long/2addr v11, v13

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    const/16 v10, 0xf

    invoke-virtual {v4, v10}, Ld7/w;->f(I)I

    move-result v10

    int-to-long v13, v10

    or-long/2addr v11, v13

    invoke-virtual {v4, v6}, Ld7/w;->l(I)V

    invoke-virtual {v7, v11, v12}, Ld7/g0;->b(J)J

    move-object/from16 v12, p2

    iput-boolean v6, v12, Lv5/w$a;->f:Z

    :cond_317
    invoke-virtual {v7, v8, v9}, Ld7/g0;->b(J)J

    move-result-wide v6

    iput-wide v6, v12, Lv5/w$a;->g:J

    :cond_31d
    iget-wide v6, v12, Lv5/w$a;->g:J

    invoke-interface {v1, v3, v6, v7}, Lv5/j;->f(IJ)V

    invoke-interface {v1, v2}, Lv5/j;->c(Ld7/x;)V

    invoke-interface {v1}, Lv5/j;->e()V

    iget-object v1, v2, Ld7/x;->a:[B

    array-length v1, v1

    invoke-virtual {v2, v1}, Ld7/x;->z(I)V

    return v5
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class v5.w.a (v5.w$a)
.class public final Lv5/w$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lv5/j;

.field public final b:Ld7/g0;

.field public final c:Ld7/w;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:J


# direct methods
.method public constructor <init>(Lv5/j;Ld7/g0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/w$a;->a:Lv5/j;

    iput-object p2, p0, Lv5/w$a;->b:Ld7/g0;

    new-instance p1, Ld7/w;

    const/16 p2, 0x40

    new-array v0, p2, [B

    invoke-direct {p1, v0, p2}, Ld7/w;-><init>([BI)V

    iput-object p1, p0, Lv5/w$a;->c:Ld7/w;

    return-void
.end method
