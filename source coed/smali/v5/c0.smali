###### Class v5.c0 (v5.c0)
.class public final Lv5/c0;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/h;


# instance fields
.field public final a:I

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ld7/g0;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ld7/x;

.field public final d:Landroid/util/SparseIntArray;

.field public final e:Lv5/g;

.field public final f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lv5/d0;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Landroid/util/SparseBooleanArray;

.field public final h:Landroid/util/SparseBooleanArray;

.field public final i:Lv5/b0;

.field public j:Lv5/a0;

.field public k:Ll5/j;

.field public l:I

.field public m:Z

.field public n:Z

.field public o:Z

.field public p:Lv5/d0;

.field public q:I

.field public r:I


# direct methods
.method public constructor <init>(ILd7/g0;Lv5/g;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lv5/c0;->e:Lv5/g;

    iput p1, p0, Lv5/c0;->a:I

    const/4 p3, 0x1

    if-eq p1, p3, :cond_19

    const/4 p3, 0x2

    if-ne p1, p3, :cond_e

    goto :goto_19

    :cond_e
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lv5/c0;->b:Ljava/util/List;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_19
    :goto_19
    invoke-static {p2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lv5/c0;->b:Ljava/util/List;

    :goto_1f
    new-instance p1, Ld7/x;

    const/16 p2, 0x24b8

    new-array p2, p2, [B

    const/4 p3, 0x0

    invoke-direct {p1, p2, p3}, Ld7/x;-><init>([BI)V

    iput-object p1, p0, Lv5/c0;->c:Ld7/x;

    new-instance p1, Landroid/util/SparseBooleanArray;

    invoke-direct {p1}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p1, p0, Lv5/c0;->g:Landroid/util/SparseBooleanArray;

    new-instance p2, Landroid/util/SparseBooleanArray;

    invoke-direct {p2}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object p2, p0, Lv5/c0;->h:Landroid/util/SparseBooleanArray;

    new-instance p2, Landroid/util/SparseArray;

    invoke-direct {p2}, Landroid/util/SparseArray;-><init>()V

    iput-object p2, p0, Lv5/c0;->f:Landroid/util/SparseArray;

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lv5/c0;->d:Landroid/util/SparseIntArray;

    new-instance v0, Lv5/b0;

    invoke-direct {v0}, Lv5/b0;-><init>()V

    iput-object v0, p0, Lv5/c0;->i:Lv5/b0;

    const/4 v0, -0x1

    iput v0, p0, Lv5/c0;->r:I

    invoke-virtual {p1}, Landroid/util/SparseBooleanArray;->clear()V

    invoke-virtual {p2}, Landroid/util/SparseArray;->clear()V

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_61
    if-ge v1, v0, :cond_73

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lv5/d0;

    invoke-virtual {p2, v2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_61

    :cond_73
    new-instance p1, Lv5/y;

    new-instance v0, Lv5/c0$a;

    invoke-direct {v0, p0}, Lv5/c0$a;-><init>(Lv5/c0;)V

    invoke-direct {p1, v0}, Lv5/y;-><init>(Lv5/x;)V

    invoke-virtual {p2, p3, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lv5/c0;->p:Lv5/d0;

    return-void
.end method


# virtual methods
.method public final b(JJ)V
    .registers 16

    iget p1, p0, Lv5/c0;->a:I

    const/4 p2, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, p2, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    invoke-static {p1}, Ld7/a;->d(Z)V

    iget-object p1, p0, Lv5/c0;->b:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v2, 0x0

    :goto_14
    const-wide/16 v3, 0x0

    if-ge v2, p2, :cond_4b

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ld7/g0;

    invoke-virtual {v5}, Ld7/g0;->d()J

    move-result-wide v6

    const-wide v8, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v10, v6, v8

    if-nez v10, :cond_2d

    const/4 v6, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v6, 0x0

    :goto_2e
    if-nez v6, :cond_43

    invoke-virtual {v5}, Ld7/g0;->c()J

    move-result-wide v6

    cmp-long v10, v6, v8

    if-eqz v10, :cond_42

    cmp-long v8, v6, v3

    if-eqz v8, :cond_42

    cmp-long v3, v6, p3

    if-eqz v3, :cond_42

    const/4 v6, 0x1

    goto :goto_43

    :cond_42
    const/4 v6, 0x0

    :cond_43
    :goto_43
    if-eqz v6, :cond_48

    invoke-virtual {v5, p3, p4}, Ld7/g0;->e(J)V

    :cond_48
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_4b
    cmp-long p1, p3, v3

    if-eqz p1, :cond_56

    iget-object p1, p0, Lv5/c0;->j:Lv5/a0;

    if-eqz p1, :cond_56

    invoke-virtual {p1, p3, p4}, Ll5/a;->c(J)V

    :cond_56
    iget-object p1, p0, Lv5/c0;->c:Ld7/x;

    invoke-virtual {p1, v1}, Ld7/x;->x(I)V

    iget-object p1, p0, Lv5/c0;->d:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    const/4 p1, 0x0

    :goto_61
    iget-object p2, p0, Lv5/c0;->f:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroid/util/SparseArray;->size()I

    move-result p3

    if-ge p1, p3, :cond_75

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lv5/d0;

    invoke-interface {p2}, Lv5/d0;->b()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_61

    :cond_75
    iput v1, p0, Lv5/c0;->q:I

    return-void
.end method

.method public final e(Ll5/j;)V
    .registers 2

    iput-object p1, p0, Lv5/c0;->k:Ll5/j;

    return-void
.end method

.method public final f(Ll5/i;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lv5/c0;->c:Ld7/x;

    iget-object v0, v0, Ld7/x;->a:[B

    check-cast p1, Ll5/e;

    const/4 v1, 0x0

    const/16 v2, 0x3ac

    invoke-virtual {p1, v0, v1, v2, v1}, Ll5/e;->b([BIIZ)Z

    const/4 v2, 0x0

    :goto_d
    const/16 v3, 0xbc

    if-ge v2, v3, :cond_29

    const/4 v3, 0x0

    :goto_12
    const/4 v4, 0x5

    if-ge v3, v4, :cond_24

    mul-int/lit16 v4, v3, 0xbc

    add-int/2addr v4, v2

    aget-byte v4, v0, v4

    const/16 v5, 0x47

    if-eq v4, v5, :cond_21

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_21
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_24
    invoke-virtual {p1, v2}, Ll5/e;->n(I)V

    const/4 p1, 0x1

    return p1

    :cond_29
    return v1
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

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v12

    iget-boolean v3, v0, Lv5/c0;->m:Z

    const/16 v4, 0x47

    const-wide/16 v17, -0x1

    iget v5, v0, Lv5/c0;->a:I

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v3, :cond_1a8

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v3, v0, Lv5/c0;->i:Lv5/b0;

    cmp-long v11, v12, v17

    if-eqz v11, :cond_11d

    if-eq v5, v6, :cond_11d

    iget-boolean v11, v3, Lv5/b0;->c:Z

    if-nez v11, :cond_11d

    iget v5, v0, Lv5/c0;->r:I

    iget-object v6, v3, Lv5/b0;->a:Ld7/g0;

    iget-object v11, v3, Lv5/b0;->b:Ld7/x;

    if-gtz v5, :cond_34

    invoke-virtual {v3, v1}, Lv5/b0;->a(Ll5/i;)V

    return v8

    :cond_34
    iget-boolean v12, v3, Lv5/b0;->e:Z

    const v13, 0x1b8a0

    if-nez v12, :cond_92

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v14

    int-to-long v12, v13

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v6, v12

    int-to-long v12, v6

    sub-long/2addr v14, v12

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v12

    cmp-long v16, v12, v14

    if-eqz v16, :cond_52

    iput-wide v14, v2, Ll5/t;->a:J

    return v7

    :cond_52
    invoke-virtual {v11, v6}, Ld7/x;->x(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    iget-object v2, v11, Ld7/x;->a:[B

    invoke-interface {v1, v8, v2, v6}, Ll5/i;->f(I[BI)V

    iget v1, v11, Ld7/x;->b:I

    iget v2, v11, Ld7/x;->c:I

    add-int/lit16 v6, v2, -0xbc

    :goto_63
    if-lt v6, v1, :cond_8d

    iget-object v12, v11, Ld7/x;->a:[B

    const/4 v13, -0x4

    const/4 v14, 0x0

    :goto_69
    const/4 v15, 0x4

    if-gt v13, v15, :cond_8a

    mul-int/lit16 v15, v13, 0xbc

    add-int/2addr v15, v6

    if-lt v15, v1, :cond_86

    if-ge v15, v2, :cond_86

    aget-byte v15, v12, v15

    if-eq v15, v4, :cond_78

    goto :goto_86

    :cond_78
    add-int/2addr v14, v7

    const/4 v15, 0x5

    if-ne v14, v15, :cond_87

    invoke-static {v11, v6, v5}, Lnc/f;->b(Ld7/x;II)J

    move-result-wide v12

    cmp-long v14, v12, v9

    if-eqz v14, :cond_8a

    move-wide v9, v12

    goto :goto_8d

    :cond_86
    :goto_86
    const/4 v14, 0x0

    :cond_87
    add-int/lit8 v13, v13, 0x1

    goto :goto_69

    :cond_8a
    add-int/lit8 v6, v6, -0x1

    goto :goto_63

    :cond_8d
    :goto_8d
    iput-wide v9, v3, Lv5/b0;->g:J

    iput-boolean v7, v3, Lv5/b0;->e:Z

    return v8

    :cond_92
    const-wide/16 v19, 0x0

    iget-wide v14, v3, Lv5/b0;->g:J

    cmp-long v12, v14, v9

    if-nez v12, :cond_9e

    invoke-virtual {v3, v1}, Lv5/b0;->a(Ll5/i;)V

    return v8

    :cond_9e
    iget-boolean v12, v3, Lv5/b0;->d:Z

    if-nez v12, :cond_e2

    int-to-long v12, v13

    invoke-interface {v1}, Ll5/i;->getLength()J

    move-result-wide v14

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    long-to-int v6, v12

    invoke-interface {v1}, Ll5/i;->getPosition()J

    move-result-wide v12

    int-to-long v14, v8

    cmp-long v16, v12, v14

    if-eqz v16, :cond_b8

    iput-wide v14, v2, Ll5/t;->a:J

    return v7

    :cond_b8
    invoke-virtual {v11, v6}, Ld7/x;->x(I)V

    invoke-interface {v1}, Ll5/i;->d()V

    iget-object v2, v11, Ld7/x;->a:[B

    invoke-interface {v1, v8, v2, v6}, Ll5/i;->f(I[BI)V

    iget v1, v11, Ld7/x;->b:I

    iget v2, v11, Ld7/x;->c:I

    :goto_c7
    if-ge v1, v2, :cond_dd

    iget-object v6, v11, Ld7/x;->a:[B

    aget-byte v6, v6, v1

    if-eq v6, v4, :cond_d0

    goto :goto_da

    :cond_d0
    invoke-static {v11, v1, v5}, Lnc/f;->b(Ld7/x;II)J

    move-result-wide v12

    cmp-long v6, v12, v9

    if-eqz v6, :cond_da

    move-wide v9, v12

    goto :goto_dd

    :cond_da
    :goto_da
    add-int/lit8 v1, v1, 0x1

    goto :goto_c7

    :cond_dd
    :goto_dd
    iput-wide v9, v3, Lv5/b0;->f:J

    iput-boolean v7, v3, Lv5/b0;->d:Z

    return v8

    :cond_e2
    iget-wide v4, v3, Lv5/b0;->f:J

    cmp-long v2, v4, v9

    if-nez v2, :cond_ec

    invoke-virtual {v3, v1}, Lv5/b0;->a(Ll5/i;)V

    return v8

    :cond_ec
    invoke-virtual {v6, v4, v5}, Ld7/g0;->b(J)J

    move-result-wide v4

    iget-wide v11, v3, Lv5/b0;->g:J

    invoke-virtual {v6, v11, v12}, Ld7/g0;->b(J)J

    move-result-wide v6

    sub-long/2addr v6, v4

    iput-wide v6, v3, Lv5/b0;->h:J

    cmp-long v2, v6, v19

    if-gez v2, :cond_119

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "Invalid duration: "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v4, v3, Lv5/b0;->h:J

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, ". Using TIME_UNSET instead."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "TsDurationReader"

    invoke-static {v4, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-wide v9, v3, Lv5/b0;->h:J

    :cond_119
    invoke-virtual {v3, v1}, Lv5/b0;->a(Ll5/i;)V

    return v8

    :cond_11d
    const-wide/16 v19, 0x0

    iget-boolean v11, v0, Lv5/c0;->n:Z

    if-nez v11, :cond_177

    iput-boolean v7, v0, Lv5/c0;->n:Z

    const/4 v11, 0x2

    const/4 v14, 0x1

    iget-wide v6, v3, Lv5/b0;->h:J

    cmp-long v15, v6, v9

    if-eqz v15, :cond_167

    new-instance v9, Lv5/a0;

    iget-object v3, v3, Lv5/b0;->a:Ld7/g0;

    iget v10, v0, Lv5/c0;->r:I

    const/16 v15, 0x47

    new-instance v4, Ll5/a$b;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move/from16 v16, v5

    new-instance v5, Lv5/a0$a;

    invoke-direct {v5, v10, v3}, Lv5/a0$a;-><init>(ILd7/g0;)V

    const-wide/16 v21, 0x1

    add-long v21, v6, v21

    const/16 v3, 0x47

    const/4 v10, 0x1

    const-wide/16 v14, 0xbc

    move/from16 v23, v16

    const/16 v16, 0x3ac

    const/16 v24, 0x2

    const/16 v25, 0x1

    const-wide/16 v10, 0x0

    move-object v3, v9

    move-wide/from16 v8, v21

    move/from16 v26, v23

    const/4 v1, 0x0

    invoke-direct/range {v3 .. v16}, Ll5/a;-><init>(Ll5/a$d;Ll5/a$f;JJJJJI)V

    iput-object v3, v0, Lv5/c0;->j:Lv5/a0;

    iget-object v2, v0, Lv5/c0;->k:Ll5/j;

    iget-object v3, v3, Ll5/a;->a:Ll5/a$a;

    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    goto :goto_17c

    :cond_167
    move/from16 v26, v5

    const/4 v1, 0x0

    const/16 v25, 0x1

    iget-object v2, v0, Lv5/c0;->k:Ll5/j;

    new-instance v3, Ll5/u$b;

    invoke-direct {v3, v6, v7}, Ll5/u$b;-><init>(J)V

    invoke-interface {v2, v3}, Ll5/j;->a(Ll5/u;)V

    goto :goto_17c

    :cond_177
    move/from16 v26, v5

    const/4 v1, 0x0

    const/16 v25, 0x1

    :goto_17c
    iget-boolean v2, v0, Lv5/c0;->o:Z

    if-eqz v2, :cond_194

    iput-boolean v1, v0, Lv5/c0;->o:Z

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v2, v3, v2, v3}, Lv5/c0;->b(JJ)V

    invoke-interface/range {p1 .. p1}, Ll5/i;->getPosition()J

    move-result-wide v4

    cmp-long v6, v4, v2

    if-eqz v6, :cond_194

    move-object/from16 v4, p2

    iput-wide v2, v4, Ll5/t;->a:J

    return v25

    :cond_194
    move-object/from16 v4, p2

    iget-object v2, v0, Lv5/c0;->j:Lv5/a0;

    if-eqz v2, :cond_1a5

    iget-object v3, v2, Ll5/a;->c:Ll5/a$c;

    if-eqz v3, :cond_1a5

    move-object/from16 v3, p1

    invoke-virtual {v2, v3, v4}, Ll5/a;->a(Ll5/i;Ll5/t;)I

    move-result v1

    return v1

    :cond_1a5
    move-object/from16 v3, p1

    goto :goto_1ae

    :cond_1a8
    move-object v3, v1

    move/from16 v26, v5

    const/4 v1, 0x0

    const/16 v25, 0x1

    :goto_1ae
    iget-object v2, v0, Lv5/c0;->c:Ld7/x;

    iget-object v4, v2, Ld7/x;->a:[B

    iget v5, v2, Ld7/x;->b:I

    rsub-int v5, v5, 0x24b8

    const/16 v6, 0xbc

    if-ge v5, v6, :cond_1c8

    invoke-virtual {v2}, Ld7/x;->a()I

    move-result v5

    if-lez v5, :cond_1c5

    iget v7, v2, Ld7/x;->b:I

    invoke-static {v4, v7, v4, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1c5
    invoke-virtual {v2, v5, v4}, Ld7/x;->y(I[B)V

    :cond_1c8
    :goto_1c8
    invoke-virtual {v2}, Ld7/x;->a()I

    move-result v5

    if-ge v5, v6, :cond_1df

    iget v5, v2, Ld7/x;->c:I

    rsub-int v7, v5, 0x24b8

    invoke-interface {v3, v4, v5, v7}, Lc7/g;->read([BII)I

    move-result v7

    const/4 v8, -0x1

    if-ne v7, v8, :cond_1da

    return v8

    :cond_1da
    add-int/2addr v5, v7

    invoke-virtual {v2, v5}, Ld7/x;->z(I)V

    goto :goto_1c8

    :cond_1df
    iget v3, v2, Ld7/x;->b:I

    iget v4, v2, Ld7/x;->c:I

    iget-object v5, v2, Ld7/x;->a:[B

    move v6, v3

    :goto_1e6
    if-ge v6, v4, :cond_1f1

    aget-byte v7, v5, v6

    const/16 v15, 0x47

    if-eq v7, v15, :cond_1f1

    add-int/lit8 v6, v6, 0x1

    goto :goto_1e6

    :cond_1f1
    invoke-virtual {v2, v6}, Ld7/x;->A(I)V

    add-int/lit16 v5, v6, 0xbc

    const/4 v7, 0x0

    if-le v5, v4, :cond_210

    iget v4, v0, Lv5/c0;->q:I

    sub-int/2addr v6, v3

    add-int/2addr v6, v4

    iput v6, v0, Lv5/c0;->q:I

    move/from16 v3, v26

    const/4 v11, 0x2

    if-ne v3, v11, :cond_215

    const/16 v4, 0x178

    if-gt v6, v4, :cond_209

    goto :goto_215

    :cond_209
    const-string v1, "Cannot find sync byte. Most likely not a Transport Stream."

    invoke-static {v7, v1}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v1

    throw v1

    :cond_210
    move/from16 v3, v26

    const/4 v11, 0x2

    iput v1, v0, Lv5/c0;->q:I

    :cond_215
    :goto_215
    iget v4, v2, Ld7/x;->c:I

    if-le v5, v4, :cond_21a

    return v1

    :cond_21a
    invoke-virtual {v2}, Ld7/x;->d()I

    move-result v6

    const/high16 v8, 0x800000

    and-int/2addr v8, v6

    if-eqz v8, :cond_227

    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    return v1

    :cond_227
    const/high16 v8, 0x400000

    and-int/2addr v8, v6

    if-eqz v8, :cond_22e

    const/4 v8, 0x1

    goto :goto_22f

    :cond_22e
    const/4 v8, 0x0

    :goto_22f
    const v9, 0x1fff00

    and-int/2addr v9, v6

    shr-int/lit8 v9, v9, 0x8

    and-int/lit8 v10, v6, 0x20

    if-eqz v10, :cond_23b

    const/4 v10, 0x1

    goto :goto_23c

    :cond_23b
    const/4 v10, 0x0

    :goto_23c
    and-int/lit8 v14, v6, 0x10

    if-eqz v14, :cond_248

    iget-object v7, v0, Lv5/c0;->f:Landroid/util/SparseArray;

    invoke-virtual {v7, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lv5/d0;

    :cond_248
    if-nez v7, :cond_24e

    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    return v1

    :cond_24e
    if-eq v3, v11, :cond_26c

    and-int/lit8 v6, v6, 0xf

    add-int/lit8 v14, v6, -0x1

    iget-object v15, v0, Lv5/c0;->d:Landroid/util/SparseIntArray;

    invoke-virtual {v15, v9, v14}, Landroid/util/SparseIntArray;->get(II)I

    move-result v14

    invoke-virtual {v15, v9, v6}, Landroid/util/SparseIntArray;->put(II)V

    if-ne v14, v6, :cond_263

    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    return v1

    :cond_263
    add-int/lit8 v14, v14, 0x1

    and-int/lit8 v14, v14, 0xf

    if-eq v6, v14, :cond_26c

    invoke-interface {v7}, Lv5/d0;->b()V

    :cond_26c
    if-eqz v10, :cond_283

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v6

    invoke-virtual {v2}, Ld7/x;->q()I

    move-result v10

    and-int/lit8 v10, v10, 0x40

    if-eqz v10, :cond_27c

    const/4 v10, 0x2

    goto :goto_27d

    :cond_27c
    const/4 v10, 0x0

    :goto_27d
    or-int/2addr v8, v10

    add-int/lit8 v6, v6, -0x1

    invoke-virtual {v2, v6}, Ld7/x;->B(I)V

    :cond_283
    iget-boolean v6, v0, Lv5/c0;->m:Z

    if-eq v3, v11, :cond_291

    if-nez v6, :cond_291

    iget-object v10, v0, Lv5/c0;->h:Landroid/util/SparseBooleanArray;

    invoke-virtual {v10, v9, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v9

    if-nez v9, :cond_29a

    :cond_291
    invoke-virtual {v2, v5}, Ld7/x;->z(I)V

    invoke-interface {v7, v8, v2}, Lv5/d0;->c(ILd7/x;)V

    invoke-virtual {v2, v4}, Ld7/x;->z(I)V

    :cond_29a
    if-eq v3, v11, :cond_2a9

    if-nez v6, :cond_2a9

    iget-boolean v3, v0, Lv5/c0;->m:Z

    if-eqz v3, :cond_2a9

    cmp-long v3, v12, v17

    if-eqz v3, :cond_2a9

    const/4 v14, 0x1

    iput-boolean v14, v0, Lv5/c0;->o:Z

    :cond_2a9
    invoke-virtual {v2, v5}, Ld7/x;->A(I)V

    return v1
.end method

.method public final release()V
    .registers 1

    return-void
.end method

###### Class v5.c0.a (v5.c0$a)
.class public final Lv5/c0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/x;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final a:Ld7/w;

.field public final synthetic b:Lv5/c0;


# direct methods
.method public constructor <init>(Lv5/c0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/c0$a;->b:Lv5/c0;

    new-instance p1, Ld7/w;

    const/4 v0, 0x4

    new-array v1, v0, [B

    invoke-direct {p1, v1, v0}, Ld7/w;-><init>([BI)V

    iput-object p1, p0, Lv5/c0$a;->a:Ld7/w;

    return-void
.end method


# virtual methods
.method public final a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
    .registers 4

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 11

    iget-object v0, p0, Lv5/c0$a;->b:Lv5/c0;

    iget-object v1, v0, Lv5/c0;->f:Landroid/util/SparseArray;

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_66

    :cond_b
    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v2

    and-int/lit16 v2, v2, 0x80

    if-nez v2, :cond_14

    goto :goto_66

    :cond_14
    const/4 v2, 0x6

    invoke-virtual {p1, v2}, Ld7/x;->B(I)V

    invoke-virtual {p1}, Ld7/x;->a()I

    move-result v2

    const/4 v3, 0x4

    div-int/2addr v2, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_20
    if-ge v5, v2, :cond_5e

    iget-object v6, p0, Lv5/c0$a;->a:Ld7/w;

    iget-object v7, v6, Ld7/w;->a:[B

    invoke-virtual {p1, v4, v7, v3}, Ld7/x;->c(I[BI)V

    invoke-virtual {v6, v4}, Ld7/w;->j(I)V

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Ld7/w;->f(I)I

    move-result v7

    const/4 v8, 0x3

    invoke-virtual {v6, v8}, Ld7/w;->l(I)V

    const/16 v8, 0xd

    if-nez v7, :cond_3e

    invoke-virtual {v6, v8}, Ld7/w;->l(I)V

    goto :goto_5b

    :cond_3e
    invoke-virtual {v6, v8}, Ld7/w;->f(I)I

    move-result v6

    invoke-virtual {v1, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_5b

    new-instance v7, Lv5/y;

    new-instance v8, Lv5/c0$b;

    invoke-direct {v8, v0, v6}, Lv5/c0$b;-><init>(Lv5/c0;I)V

    invoke-direct {v7, v8}, Lv5/y;-><init>(Lv5/x;)V

    invoke-virtual {v1, v6, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    iget v6, v0, Lv5/c0;->l:I

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, Lv5/c0;->l:I

    :cond_5b
    :goto_5b
    add-int/lit8 v5, v5, 0x1

    goto :goto_20

    :cond_5e
    iget p1, v0, Lv5/c0;->a:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_66

    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->remove(I)V

    :cond_66
    :goto_66
    return-void
.end method

###### Class v5.c0.b (v5.c0$b)
.class public final Lv5/c0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/x;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final a:Ld7/w;

.field public final b:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lv5/d0;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Landroid/util/SparseIntArray;

.field public final d:I

.field public final synthetic e:Lv5/c0;


# direct methods
.method public constructor <init>(Lv5/c0;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/c0$b;->e:Lv5/c0;

    new-instance p1, Ld7/w;

    const/4 v0, 0x5

    new-array v1, v0, [B

    invoke-direct {p1, v1, v0}, Ld7/w;-><init>([BI)V

    iput-object p1, p0, Lv5/c0$b;->a:Ld7/w;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lv5/c0$b;->b:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lv5/c0$b;->c:Landroid/util/SparseIntArray;

    iput p2, p0, Lv5/c0$b;->d:I

    return-void
.end method


# virtual methods
.method public final a(Ld7/g0;Ll5/j;Lv5/d0$c;)V
    .registers 4

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/c0$b;->e:Lv5/c0;

    iget-object v3, v2, Lv5/c0;->f:Landroid/util/SparseArray;

    iget-object v4, v2, Lv5/c0;->g:Landroid/util/SparseBooleanArray;

    iget-object v5, v2, Lv5/c0;->e:Lv5/g;

    iget-object v6, v2, Lv5/c0;->b:Ljava/util/List;

    iget v7, v2, Lv5/c0;->a:I

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v8

    const/4 v9, 0x2

    if-eq v8, v9, :cond_19

    goto/16 :goto_2b4

    :cond_19
    const/4 v8, 0x0

    const/4 v10, 0x1

    if-eq v7, v10, :cond_37

    if-eq v7, v9, :cond_37

    iget v11, v2, Lv5/c0;->l:I

    if-ne v11, v10, :cond_24

    goto :goto_37

    :cond_24
    new-instance v11, Ld7/g0;

    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ld7/g0;

    invoke-virtual {v12}, Ld7/g0;->c()J

    move-result-wide v12

    invoke-direct {v11, v12, v13}, Ld7/g0;-><init>(J)V

    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_37
    :goto_37
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    move-object v11, v6

    check-cast v11, Ld7/g0;

    :goto_3e
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v6

    and-int/lit16 v6, v6, 0x80

    if-nez v6, :cond_48

    goto/16 :goto_2b4

    :cond_48
    invoke-virtual {v1, v10}, Ld7/x;->B(I)V

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v6

    const/4 v12, 0x3

    invoke-virtual {v1, v12}, Ld7/x;->B(I)V

    iget-object v13, v0, Lv5/c0$b;->a:Ld7/w;

    iget-object v14, v13, Ld7/w;->a:[B

    invoke-virtual {v1, v8, v14, v9}, Ld7/x;->c(I[BI)V

    invoke-virtual {v13, v8}, Ld7/w;->j(I)V

    invoke-virtual {v13, v12}, Ld7/w;->l(I)V

    const/16 v14, 0xd

    invoke-virtual {v13, v14}, Ld7/w;->f(I)I

    move-result v15

    iput v15, v2, Lv5/c0;->r:I

    iget-object v15, v13, Ld7/w;->a:[B

    invoke-virtual {v1, v8, v15, v9}, Ld7/x;->c(I[BI)V

    invoke-virtual {v13, v8}, Ld7/w;->j(I)V

    const/4 v15, 0x4

    invoke-virtual {v13, v15}, Ld7/w;->l(I)V

    const/16 v10, 0xc

    invoke-virtual {v13, v10}, Ld7/w;->f(I)I

    move-result v15

    invoke-virtual {v1, v15}, Ld7/x;->B(I)V

    const/16 v15, 0x2000

    const/4 v10, 0x0

    const/16 v14, 0x15

    if-ne v7, v9, :cond_9f

    iget-object v9, v2, Lv5/c0;->p:Lv5/d0;

    if-nez v9, :cond_9f

    new-instance v9, Lv5/d0$b;

    sget-object v12, Ld7/j0;->f:[B

    invoke-direct {v9, v14, v10, v10, v12}, Lv5/d0$b;-><init>(ILjava/lang/String;Ljava/util/ArrayList;[B)V

    invoke-virtual {v5, v14, v9}, Lv5/g;->a(ILv5/d0$b;)Lv5/d0;

    move-result-object v9

    iput-object v9, v2, Lv5/c0;->p:Lv5/d0;

    iget-object v12, v2, Lv5/c0;->k:Ll5/j;

    new-instance v10, Lv5/d0$c;

    invoke-direct {v10, v6, v14, v15}, Lv5/d0$c;-><init>(III)V

    invoke-interface {v9, v11, v12, v10}, Lv5/d0;->a(Ld7/g0;Ll5/j;Lv5/d0$c;)V

    :cond_9f
    iget-object v9, v0, Lv5/c0$b;->b:Landroid/util/SparseArray;

    invoke-virtual {v9}, Landroid/util/SparseArray;->clear()V

    iget-object v10, v0, Lv5/c0$b;->c:Landroid/util/SparseIntArray;

    invoke-virtual {v10}, Landroid/util/SparseIntArray;->clear()V

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v12

    :goto_ad
    if-lez v12, :cond_227

    iget-object v15, v13, Ld7/w;->a:[B

    const/4 v14, 0x5

    invoke-virtual {v1, v8, v15, v14}, Ld7/x;->c(I[BI)V

    invoke-virtual {v13, v8}, Ld7/w;->j(I)V

    const/16 v15, 0x8

    invoke-virtual {v13, v15}, Ld7/w;->f(I)I

    move-result v15

    const/4 v8, 0x3

    invoke-virtual {v13, v8}, Ld7/w;->l(I)V

    const/16 v8, 0xd

    invoke-virtual {v13, v8}, Ld7/w;->f(I)I

    move-result v14

    const/4 v8, 0x4

    invoke-virtual {v13, v8}, Ld7/w;->l(I)V

    const/16 v8, 0xc

    invoke-virtual {v13, v8}, Ld7/w;->f(I)I

    move-result v16

    iget v8, v1, Ld7/x;->b:I

    move/from16 v18, v12

    add-int v12, v8, v16

    const/16 v19, -0x1

    move-object/from16 v19, v3

    move-object/from16 v21, v11

    move-object/from16 v20, v13

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v13, -0x1

    :goto_e3
    iget v11, v1, Ld7/x;->b:I

    if-ge v11, v12, :cond_1c9

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v11

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v22

    move/from16 v23, v6

    iget v6, v1, Ld7/x;->b:I

    add-int v6, v6, v22

    if-le v6, v12, :cond_fe

    :goto_f7
    move-object/from16 v26, v9

    const/4 v9, 0x4

    const/16 v17, 0x3

    goto/16 :goto_1cd

    :cond_fe
    const/16 v22, 0xac

    const/16 v24, 0x87

    const/16 v25, 0x81

    move-object/from16 v26, v9

    const/4 v9, 0x5

    if-ne v11, v9, :cond_13b

    invoke-virtual {v1}, Ld7/x;->r()J

    move-result-wide v27

    const-wide/32 v29, 0x41432d33

    cmp-long v9, v27, v29

    if-nez v9, :cond_117

    const/16 v13, 0x81

    goto :goto_134

    :cond_117
    const-wide/32 v29, 0x45414333

    cmp-long v9, v27, v29

    if-nez v9, :cond_121

    const/16 v13, 0x87

    goto :goto_134

    :cond_121
    const-wide/32 v24, 0x41432d34

    cmp-long v9, v27, v24

    if-nez v9, :cond_12b

    :goto_128
    const/16 v13, 0xac

    goto :goto_134

    :cond_12b
    const-wide/32 v24, 0x48455643

    cmp-long v9, v27, v24

    if-nez v9, :cond_134

    const/16 v13, 0x24

    :cond_134
    :goto_134
    move/from16 v22, v6

    const/4 v9, 0x4

    :goto_137
    const/16 v17, 0x3

    goto/16 :goto_1bc

    :cond_13b
    const/16 v9, 0x6a

    if-ne v11, v9, :cond_145

    move/from16 v22, v6

    const/4 v9, 0x4

    const/16 v13, 0x81

    goto :goto_137

    :cond_145
    const/16 v9, 0x7a

    if-ne v11, v9, :cond_14f

    move/from16 v22, v6

    const/4 v9, 0x4

    const/16 v13, 0x87

    goto :goto_137

    :cond_14f
    const/16 v9, 0x7f

    if-ne v11, v9, :cond_15c

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v9

    const/16 v11, 0x15

    if-ne v9, v11, :cond_134

    goto :goto_128

    :cond_15c
    const/16 v9, 0x7b

    if-ne v11, v9, :cond_168

    const/16 v9, 0x8a

    move/from16 v22, v6

    const/4 v9, 0x4

    const/16 v13, 0x8a

    goto :goto_137

    :cond_168
    const/16 v9, 0xa

    if-ne v11, v9, :cond_178

    sget-object v0, Lp9/c;->c:Ljava/nio/charset/Charset;

    const/4 v9, 0x3

    invoke-virtual {v1, v9, v0}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_134

    :cond_178
    const/16 v9, 0x59

    if-ne v11, v9, :cond_1af

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_181
    iget v11, v1, Ld7/x;->b:I

    if-ge v11, v6, :cond_1a9

    sget-object v11, Lp9/c;->c:Ljava/nio/charset/Charset;

    const/4 v13, 0x3

    invoke-virtual {v1, v13, v11}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1}, Ld7/x;->q()I

    const/4 v9, 0x4

    new-array v13, v9, [B

    move/from16 v22, v6

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v13, v9}, Ld7/x;->c(I[BI)V

    new-instance v6, Lv5/d0$a;

    invoke-direct {v6, v11, v13}, Lv5/d0$a;-><init>(Ljava/lang/String;[B)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v6, v22

    const/16 v9, 0x59

    goto :goto_181

    :cond_1a9
    move/from16 v22, v6

    const/4 v9, 0x4

    const/16 v13, 0x59

    goto :goto_137

    :cond_1af
    move/from16 v22, v6

    const/4 v9, 0x4

    const/16 v17, 0x3

    const/16 v6, 0x6f

    if-ne v11, v6, :cond_1bc

    const/16 v6, 0x101

    const/16 v13, 0x101

    :cond_1bc
    :goto_1bc
    iget v6, v1, Ld7/x;->b:I

    sub-int v6, v22, v6

    invoke-virtual {v1, v6}, Ld7/x;->B(I)V

    move/from16 v6, v23

    move-object/from16 v9, v26

    goto/16 :goto_e3

    :cond_1c9
    move/from16 v23, v6

    goto/16 :goto_f7

    :goto_1cd
    invoke-virtual {v1, v12}, Ld7/x;->A(I)V

    new-instance v6, Lv5/d0$b;

    iget-object v11, v1, Ld7/x;->a:[B

    invoke-static {v11, v8, v12}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v8

    invoke-direct {v6, v13, v0, v3, v8}, Lv5/d0$b;-><init>(ILjava/lang/String;Ljava/util/ArrayList;[B)V

    const/4 v0, 0x6

    if-eq v15, v0, :cond_1e1

    const/4 v0, 0x5

    if-ne v15, v0, :cond_1e2

    :cond_1e1
    move v15, v13

    :cond_1e2
    add-int/lit8 v16, v16, 0x5

    sub-int v12, v18, v16

    invoke-virtual {v4, v14}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    if-eqz v0, :cond_1f1

    move-object/from16 v0, v26

    const/16 v11, 0x15

    goto :goto_215

    :cond_1f1
    const/4 v0, 0x2

    const/16 v11, 0x15

    if-ne v7, v0, :cond_1fb

    if-ne v15, v11, :cond_1fb

    iget-object v3, v2, Lv5/c0;->p:Lv5/d0;

    goto :goto_1ff

    :cond_1fb
    invoke-virtual {v5, v15, v6}, Lv5/g;->a(ILv5/d0$b;)Lv5/d0;

    move-result-object v3

    :goto_1ff
    if-ne v7, v0, :cond_20d

    const/16 v0, 0x2000

    invoke-virtual {v10, v14, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v6

    if-ge v14, v6, :cond_20a

    goto :goto_20d

    :cond_20a
    move-object/from16 v0, v26

    goto :goto_215

    :cond_20d
    :goto_20d
    invoke-virtual {v10, v14, v14}, Landroid/util/SparseIntArray;->put(II)V

    move-object/from16 v0, v26

    invoke-virtual {v0, v14, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :goto_215
    move-object v9, v0

    move-object/from16 v3, v19

    move-object/from16 v13, v20

    move-object/from16 v11, v21

    move/from16 v6, v23

    const/4 v8, 0x0

    const/16 v14, 0x15

    const/16 v15, 0x2000

    move-object/from16 v0, p0

    goto/16 :goto_ad

    :cond_227
    move-object/from16 v19, v3

    move/from16 v23, v6

    move-object v0, v9

    move-object/from16 v21, v11

    invoke-virtual {v10}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const/4 v6, 0x0

    :goto_233
    if-ge v6, v1, :cond_281

    invoke-virtual {v10, v6}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    invoke-virtual {v10, v6}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    const/4 v8, 0x1

    invoke-virtual {v4, v3, v8}, Landroid/util/SparseBooleanArray;->put(IZ)V

    iget-object v9, v2, Lv5/c0;->h:Landroid/util/SparseBooleanArray;

    invoke-virtual {v9, v5, v8}, Landroid/util/SparseBooleanArray;->put(IZ)V

    invoke-virtual {v0, v6}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lv5/d0;

    if-eqz v8, :cond_270

    iget-object v9, v2, Lv5/c0;->p:Lv5/d0;

    if-eq v8, v9, :cond_265

    iget-object v9, v2, Lv5/c0;->k:Ll5/j;

    new-instance v11, Lv5/d0$c;

    move/from16 v12, v23

    const/16 v13, 0x2000

    invoke-direct {v11, v12, v3, v13}, Lv5/d0$c;-><init>(III)V

    move-object/from16 v3, v21

    invoke-interface {v8, v3, v9, v11}, Lv5/d0;->a(Ld7/g0;Ll5/j;Lv5/d0$c;)V

    :goto_262
    move-object/from16 v9, v19

    goto :goto_26c

    :cond_265
    move-object/from16 v3, v21

    move/from16 v12, v23

    const/16 v13, 0x2000

    goto :goto_262

    :goto_26c
    invoke-virtual {v9, v5, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_278

    :cond_270
    move-object/from16 v9, v19

    move-object/from16 v3, v21

    move/from16 v12, v23

    const/16 v13, 0x2000

    :goto_278
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v21, v3

    move-object/from16 v19, v9

    move/from16 v23, v12

    goto :goto_233

    :cond_281
    move-object/from16 v9, v19

    const/4 v5, 0x2

    if-ne v7, v5, :cond_299

    iget-boolean v0, v2, Lv5/c0;->m:Z

    if-nez v0, :cond_296

    iget-object v0, v2, Lv5/c0;->k:Ll5/j;

    invoke-interface {v0}, Ll5/j;->e()V

    const/4 v6, 0x0

    iput v6, v2, Lv5/c0;->l:I

    const/4 v8, 0x1

    iput-boolean v8, v2, Lv5/c0;->m:Z

    return-void

    :cond_296
    move-object/from16 v0, p0

    goto :goto_2b4

    :cond_299
    move-object/from16 v0, p0

    const/4 v6, 0x0

    const/4 v8, 0x1

    iget v1, v0, Lv5/c0$b;->d:I

    invoke-virtual {v9, v1}, Landroid/util/SparseArray;->remove(I)V

    if-ne v7, v8, :cond_2a6

    const/4 v1, 0x0

    goto :goto_2a9

    :cond_2a6
    iget v1, v2, Lv5/c0;->l:I

    sub-int/2addr v1, v8

    :goto_2a9
    iput v1, v2, Lv5/c0;->l:I

    if-nez v1, :cond_2b4

    iget-object v1, v2, Lv5/c0;->k:Ll5/j;

    invoke-interface {v1}, Ll5/j;->e()V

    iput-boolean v8, v2, Lv5/c0;->m:Z

    :cond_2b4
    :goto_2b4
    return-void
.end method
