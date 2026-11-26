###### Class t4.b (t4.b)
.class public final Lt4/b;
.super Ljava/lang/Object;

# interfaces
.implements Le4/l;


# instance fields
.field public final a:Lt4/a;

.field public final b:La5/l;

.field public final c:Le4/p$b;

.field public final d:J

.field public final e:[Ll4/h;

.field public final f:Lb5/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lb5/h<",
            "Lt4/c;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lh4/a$a;

.field public final h:Le4/p;

.field public final i:Z

.field public final j:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lt4/b$a;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Le4/d;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/google/android/exoplayer/MediaFormat;",
            ">;"
        }
    .end annotation
.end field

.field public m:Z

.field public n:Lt4/c;

.field public o:I

.field public p:Z

.field public q:Lt4/b$a;

.field public r:Ljava/io/IOException;


# direct methods
.method public constructor <init>(Lb5/h;Lt4/a;La5/l;Le4/p$a;)V
    .registers 10

    iget-object v0, p1, Lb5/h;->l:Ljava/lang/Object;

    check-cast v0, Lt4/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/b;->f:Lb5/h;

    iput-object v0, p0, Lt4/b;->n:Lt4/c;

    iput-object p2, p0, Lt4/b;->a:Lt4/a;

    iput-object p3, p0, Lt4/b;->b:La5/l;

    iput-object p4, p0, Lt4/b;->h:Le4/p;

    const-wide/32 p1, 0x1c9c380

    iput-wide p1, p0, Lt4/b;->d:J

    new-instance p1, Le4/p$b;

    invoke-direct {p1}, Le4/p$b;-><init>()V

    iput-object p1, p0, Lt4/b;->c:Le4/p$b;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lt4/b;->j:Ljava/util/ArrayList;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt4/b;->k:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt4/b;->l:Landroid/util/SparseArray;

    iget-boolean p1, v0, Lt4/c;->a:Z

    iput-boolean p1, p0, Lt4/b;->i:Z

    iget-object p1, v0, Lt4/c;->b:Lt4/c$a;

    if-eqz p1, :cond_b2

    iget-object p2, p1, Lt4/c$a;->b:[B

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 p4, 0x0

    const/4 v0, 0x0

    :goto_43
    array-length v1, p2

    if-ge v0, v1, :cond_4f

    aget-byte v1, p2, v0

    int-to-char v1, v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v0, v0, 0x2

    goto :goto_43

    :cond_4f
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "<KID>"

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x5

    add-int/2addr v0, v1

    const-string v2, "</KID>"

    invoke-virtual {p3, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p3, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    invoke-static {p3, p4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p3

    aget-byte v0, p3, p4

    const/4 v2, 0x3

    aget-byte v3, p3, v2

    aput-byte v3, p3, p4

    aput-byte v0, p3, v2

    const/4 v0, 0x1

    aget-byte v2, p3, v0

    const/4 v3, 0x2

    aget-byte v4, p3, v3

    aput-byte v4, p3, v0

    aput-byte v2, p3, v3

    const/4 v2, 0x4

    aget-byte v3, p3, v2

    aget-byte v4, p3, v1

    aput-byte v4, p3, v2

    aput-byte v3, p3, v1

    const/4 v1, 0x6

    aget-byte v2, p3, v1

    const/4 v3, 0x7

    aget-byte v4, p3, v3

    aput-byte v4, p3, v1

    aput-byte v2, p3, v3

    new-array v0, v0, [Ll4/h;

    iput-object v0, p0, Lt4/b;->e:[Ll4/h;

    new-instance v1, Ll4/h;

    const/16 v2, 0x8

    invoke-direct {v1, v2, p3}, Ll4/h;-><init>(I[B)V

    aput-object v1, v0, p4

    new-instance p3, Lh4/a$a;

    invoke-direct {p3}, Lh4/a$a;-><init>()V

    iput-object p3, p0, Lt4/b;->g:Lh4/a$a;

    iget-object p1, p1, Lt4/c$a;->a:Ljava/util/UUID;

    new-instance p4, Lh4/a$b;

    const-string v0, "video/mp4"

    invoke-direct {p4, v0, p2}, Lh4/a$b;-><init>(Ljava/lang/String;[B)V

    iget-object p2, p3, Lh4/a$a;->a:Ljava/util/HashMap;

    invoke-virtual {p2, p1, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_b2
    const/4 p1, 0x0

    iput-object p1, p0, Lt4/b;->e:[Ll4/h;

    iput-object p1, p0, Lt4/b;->g:Lh4/a$a;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lt4/b;->r:Ljava/io/IOException;

    if-nez v0, :cond_13

    iget-object v0, p0, Lt4/b;->f:Lb5/h;

    iget-object v1, v0, Lb5/h;->k:Lb5/h$b;

    if-eqz v1, :cond_12

    iget v2, v0, Lb5/h;->i:I

    iget v0, v0, Lb5/h;->c:I

    if-gt v2, v0, :cond_11

    goto :goto_12

    :cond_11
    throw v1

    :cond_12
    :goto_12
    return-void

    :cond_13
    throw v0
.end method

.method public final b(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 3

    iget-object v0, p0, Lt4/b;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt4/b$a;

    iget-object p1, p1, Lt4/b$a;->a:Lcom/google/android/exoplayer/MediaFormat;

    return-object p1
.end method

.method public final c(Le4/c;)V
    .registers 2

    return-void
.end method

.method public final d(Ljava/util/List;JLe4/e;)V
    .registers 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Le4/s;",
            ">;J",
            "Le4/e;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    iget-object v2, v0, Lt4/b;->r:Ljava/io/IOException;

    const/4 v3, 0x0

    if-eqz v2, :cond_c

    iput-object v3, v1, Le4/e;->b:Le4/c;

    return-void

    :cond_c
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v2

    iget-object v4, v0, Lt4/b;->c:Le4/p$b;

    iput v2, v4, Le4/p$b;->a:I

    iget-object v2, v0, Lt4/b;->q:Lt4/b$a;

    iget-object v9, v2, Lt4/b$a;->d:[Le4/o;

    if-eqz v9, :cond_26

    iget-object v5, v0, Lt4/b;->h:Le4/p;

    iget-object v10, v0, Lt4/b;->c:Le4/p$b;

    move-object/from16 v6, p1

    move-wide/from16 v7, p2

    invoke-interface/range {v5 .. v10}, Le4/p;->a(Ljava/util/List;J[Le4/o;Le4/p$b;)V

    goto :goto_2d

    :cond_26
    iget-object v2, v2, Lt4/b$a;->c:Le4/o;

    iput-object v2, v4, Le4/p$b;->c:Le4/o;

    const/4 v2, 0x2

    iput v2, v4, Le4/p$b;->b:I

    :goto_2d
    iget-object v9, v4, Le4/p$b;->c:Le4/o;

    iget v2, v4, Le4/p$b;->a:I

    iput v2, v1, Le4/e;->a:I

    if-nez v9, :cond_38

    iput-object v3, v1, Le4/e;->b:Le4/c;

    return-void

    :cond_38
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v5

    if-ne v2, v5, :cond_4b

    iget-object v2, v1, Le4/e;->b:Le4/c;

    if-eqz v2, :cond_4b

    iget-object v2, v2, Le4/c;->c:Le4/o;

    invoke-virtual {v2, v9}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4b

    return-void

    :cond_4b
    iput-object v3, v1, Le4/e;->b:Le4/c;

    iget-object v2, v0, Lt4/b;->n:Lt4/c;

    iget-object v3, v2, Lt4/c;->c:[Lt4/c$b;

    iget-object v5, v0, Lt4/b;->q:Lt4/b$a;

    iget v5, v5, Lt4/b$a;->b:I

    aget-object v3, v3, v5

    iget v5, v3, Lt4/c$b;->d:I

    iget-object v6, v3, Lt4/c$b;->h:[J

    iget-object v7, v3, Lt4/c$b;->c:[Lt4/c$c;

    const/4 v8, 0x1

    if-nez v5, :cond_6a

    iget-boolean v2, v2, Lt4/c;->a:Z

    if-eqz v2, :cond_67

    iput-boolean v8, v0, Lt4/b;->p:Z

    return-void

    :cond_67
    iput-boolean v8, v1, Le4/e;->c:Z

    return-void

    :cond_6a
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    iget-boolean v10, v0, Lt4/b;->i:Z

    if-eqz v2, :cond_ad

    if-eqz v10, :cond_a4

    iget-object v2, v0, Lt4/b;->n:Lt4/c;

    const-wide/high16 v12, -0x8000000000000000L

    const/4 v14, 0x0

    :goto_79
    iget-object v15, v2, Lt4/c;->c:[Lt4/c$b;

    array-length v11, v15

    if-ge v14, v11, :cond_9d

    aget-object v11, v15, v14

    iget v15, v11, Lt4/c$b;->d:I

    if-lez v15, :cond_97

    add-int/lit8 v15, v15, -0x1

    iget-object v8, v11, Lt4/c$b;->h:[J

    aget-wide v18, v8, v15

    invoke-virtual {v11, v15}, Lt4/c$b;->a(I)J

    move-result-wide v20

    move v8, v10

    add-long v10, v20, v18

    invoke-static {v12, v13, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    move-wide v12, v10

    goto :goto_98

    :cond_97
    move v8, v10

    :goto_98
    add-int/lit8 v14, v14, 0x1

    move v10, v8

    const/4 v8, 0x1

    goto :goto_79

    :cond_9d
    move v8, v10

    iget-wide v10, v0, Lt4/b;->d:J

    sub-long v10, v12, v10

    :goto_a2
    const/4 v2, 0x1

    goto :goto_a8

    :cond_a4
    move v8, v10

    move-wide/from16 v10, p2

    goto :goto_a2

    :goto_a8
    invoke-static {v6, v10, v11, v2}, Lb5/r;->c([JJZ)I

    move-result v10

    goto :goto_c0

    :cond_ad
    move v8, v10

    const/4 v2, 0x1

    iget v10, v1, Le4/e;->a:I

    sub-int/2addr v10, v2

    move-object/from16 v11, p1

    invoke-interface {v11, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le4/s;

    iget v10, v10, Le4/s;->i:I

    add-int/2addr v10, v2

    iget v2, v0, Lt4/b;->o:I

    sub-int/2addr v10, v2

    :goto_c0
    if-eqz v8, :cond_cc

    if-gez v10, :cond_cc

    new-instance v1, Lc4/a;

    invoke-direct {v1}, Ljava/io/IOException;-><init>()V

    iput-object v1, v0, Lt4/b;->r:Ljava/io/IOException;

    return-void

    :cond_cc
    iget-object v2, v0, Lt4/b;->n:Lt4/c;

    iget-boolean v2, v2, Lt4/c;->a:Z

    if-eqz v2, :cond_e0

    if-lt v10, v5, :cond_d8

    const/4 v8, 0x1

    iput-boolean v8, v0, Lt4/b;->p:Z

    return-void

    :cond_d8
    const/4 v8, 0x1

    add-int/lit8 v11, v5, -0x1

    if-ne v10, v11, :cond_e6

    iput-boolean v8, v0, Lt4/b;->p:Z

    goto :goto_e6

    :cond_e0
    const/4 v8, 0x1

    if-lt v10, v5, :cond_e6

    iput-boolean v8, v1, Le4/e;->c:Z

    return-void

    :cond_e6
    :goto_e6
    if-nez v2, :cond_ed

    sub-int/2addr v5, v8

    if-ne v10, v5, :cond_ed

    const/4 v2, 0x1

    goto :goto_ee

    :cond_ed
    const/4 v2, 0x0

    :goto_ee
    aget-wide v5, v6, v10

    if-eqz v2, :cond_f6

    const-wide/16 v11, -0x1

    :goto_f4
    move-wide v12, v11

    goto :goto_fc

    :cond_f6
    invoke-virtual {v3, v10}, Lt4/c$b;->a(I)J

    move-result-wide v11

    add-long/2addr v11, v5

    goto :goto_f4

    :goto_fc
    iget v2, v0, Lt4/b;->o:I

    add-int v14, v10, v2

    const/4 v2, 0x0

    :goto_101
    array-length v11, v7

    if-ge v2, v11, :cond_1b6

    aget-object v11, v7, v2

    iget-object v11, v11, Lt4/c$c;->a:Le4/o;

    invoke-virtual {v11, v9}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1b1

    iget-object v11, v0, Lt4/b;->q:Lt4/b$a;

    iget v11, v11, Lt4/b$a;->b:I

    const/high16 v15, 0x10000

    if-gt v11, v15, :cond_11a

    if-gt v2, v15, :cond_11a

    const/4 v15, 0x1

    goto :goto_11b

    :cond_11a
    const/4 v15, 0x0

    :goto_11b
    invoke-static {v15}, La1/h;->f(Z)V

    shl-int/lit8 v11, v11, 0x10

    or-int/2addr v11, v2

    iget-object v15, v3, Lt4/c$b;->g:Ljava/util/List;

    if-eqz v15, :cond_128

    const/16 v17, 0x1

    goto :goto_12a

    :cond_128
    const/16 v17, 0x0

    :goto_12a
    invoke-static/range {v17 .. v17}, La1/h;->f(Z)V

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v8

    if-ge v10, v8, :cond_135

    const/4 v8, 0x1

    goto :goto_136

    :cond_135
    const/4 v8, 0x0

    :goto_136
    invoke-static {v8}, La1/h;->f(Z)V

    aget-object v2, v7, v2

    iget-object v2, v2, Lt4/c$c;->a:Le4/o;

    iget v2, v2, Le4/o;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v15, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->toString()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v3, Lt4/c$b;->f:Ljava/lang/String;

    const-string v10, "{bitrate}"

    invoke-virtual {v8, v10, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "{Bitrate}"

    invoke-virtual {v8, v10, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "{start time}"

    invoke-virtual {v2, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    const-string v8, "{start_time}"

    invoke-virtual {v2, v8, v7}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v3, Lt4/c$b;->e:Ljava/lang/String;

    invoke-static {v3, v2}, La4/c;->o(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v16

    iget-object v2, v0, Lt4/b;->k:Landroid/util/SparseArray;

    invoke-virtual {v2, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le4/d;

    iget v8, v4, Le4/p$b;->b:I

    iget-object v3, v0, Lt4/b;->l:Landroid/util/SparseArray;

    invoke-virtual {v3, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/exoplayer/MediaFormat;

    iget-object v4, v0, Lt4/b;->q:Lt4/b$a;

    iget v7, v4, Lt4/b$a;->e:I

    iget v4, v4, Lt4/b$a;->f:I

    new-instance v15, La5/g;

    const-wide/16 v21, -0x1

    const/16 v24, 0x0

    const-wide/16 v17, 0x0

    const/16 v23, 0x0

    move-wide/from16 v19, v17

    invoke-direct/range {v15 .. v24}, La5/g;-><init>(Landroid/net/Uri;JJJLjava/lang/String;I)V

    move-wide v10, v5

    new-instance v5, Le4/m;

    const/16 v22, 0x1

    const/16 v23, -0x1

    iget-object v6, v0, Lt4/b;->b:La5/l;

    move-object/from16 v17, v2

    iget-object v2, v0, Lt4/b;->g:Lh4/a$a;

    move/from16 v19, v7

    move-object v7, v15

    move-wide v15, v10

    move-object/from16 v21, v2

    move-object/from16 v18, v3

    move/from16 v20, v4

    invoke-direct/range {v5 .. v23}, Le4/m;-><init>(La5/l;La5/g;ILe4/o;JJIJLe4/d;Lcom/google/android/exoplayer/MediaFormat;IILh4/a;ZI)V

    iput-object v5, v1, Le4/e;->b:Le4/c;

    return-void

    :cond_1b1
    add-int/lit8 v2, v2, 0x1

    const/4 v8, 0x1

    goto/16 :goto_101

    :cond_1b6
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid format: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final disable()V
    .registers 4

    iget-object v0, p0, Lt4/b;->q:Lt4/b$a;

    iget-object v0, v0, Lt4/b$a;->d:[Le4/o;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lt4/b;->h:Le4/p;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_b
    const/4 v0, 0x0

    iget-object v1, p0, Lt4/b;->f:Lb5/h;

    if-eqz v1, :cond_21

    iget v2, v1, Lb5/h;->e:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lb5/h;->e:I

    if-nez v2, :cond_21

    iget-object v2, v1, Lb5/h;->f:La5/p;

    if-eqz v2, :cond_21

    invoke-virtual {v2, v0}, La5/p;->b(Li4/g$a;)V

    iput-object v0, v1, Lb5/h;->f:La5/p;

    :cond_21
    iget-object v1, p0, Lt4/b;->c:Le4/p$b;

    iput-object v0, v1, Le4/p$b;->c:Le4/o;

    iput-object v0, p0, Lt4/b;->r:Ljava/io/IOException;

    return-void
.end method

.method public final e()V
    .registers 10

    iget-object v0, p0, Lt4/b;->f:Lb5/h;

    if-eqz v0, :cond_76

    iget-object v1, p0, Lt4/b;->n:Lt4/c;

    iget-boolean v1, v1, Lt4/c;->a:Z

    if-eqz v1, :cond_76

    iget-object v1, p0, Lt4/b;->r:Ljava/io/IOException;

    if-eqz v1, :cond_f

    goto :goto_76

    :cond_f
    iget-object v0, v0, Lb5/h;->l:Ljava/lang/Object;

    check-cast v0, Lt4/c;

    iget-object v1, p0, Lt4/b;->n:Lt4/c;

    if-eq v1, v0, :cond_5e

    if-eqz v0, :cond_5e

    iget-object v1, v1, Lt4/c;->c:[Lt4/c$b;

    iget-object v2, p0, Lt4/b;->q:Lt4/b$a;

    iget v2, v2, Lt4/b$a;->b:I

    aget-object v1, v1, v2

    iget v3, v1, Lt4/c$b;->d:I

    iget-object v4, v0, Lt4/c;->c:[Lt4/c$b;

    aget-object v2, v4, v2

    const/4 v4, 0x0

    if-eqz v3, :cond_55

    iget v5, v2, Lt4/c$b;->d:I

    if-nez v5, :cond_2f

    goto :goto_55

    :cond_2f
    add-int/lit8 v5, v3, -0x1

    iget-object v6, v1, Lt4/c$b;->h:[J

    aget-wide v7, v6, v5

    invoke-virtual {v1, v5}, Lt4/c$b;->a(I)J

    move-result-wide v5

    add-long/2addr v5, v7

    iget-object v2, v2, Lt4/c$b;->h:[J

    aget-wide v7, v2, v4

    cmp-long v2, v5, v7

    if-gtz v2, :cond_48

    iget v1, p0, Lt4/b;->o:I

    add-int/2addr v1, v3

    iput v1, p0, Lt4/b;->o:I

    goto :goto_5a

    :cond_48
    iget v2, p0, Lt4/b;->o:I

    iget-object v1, v1, Lt4/c$b;->h:[J

    const/4 v3, 0x1

    invoke-static {v1, v7, v8, v3}, Lb5/r;->c([JJZ)I

    move-result v1

    add-int/2addr v1, v2

    iput v1, p0, Lt4/b;->o:I

    goto :goto_5a

    :cond_55
    :goto_55
    iget v1, p0, Lt4/b;->o:I

    add-int/2addr v1, v3

    iput v1, p0, Lt4/b;->o:I

    :goto_5a
    iput-object v0, p0, Lt4/b;->n:Lt4/c;

    iput-boolean v4, p0, Lt4/b;->p:Z

    :cond_5e
    iget-boolean v0, p0, Lt4/b;->p:Z

    if-eqz v0, :cond_76

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-object v2, p0, Lt4/b;->f:Lb5/h;

    iget-wide v2, v2, Lb5/h;->m:J

    const-wide/16 v4, 0x1388

    add-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_76

    iget-object v0, p0, Lt4/b;->f:Lb5/h;

    invoke-virtual {v0}, Lb5/h;->a()V

    :cond_76
    :goto_76
    return-void
.end method

.method public final f(I)V
    .registers 4

    iget-object v0, p0, Lt4/b;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lt4/b$a;

    iput-object p1, p0, Lt4/b;->q:Lt4/b$a;

    iget-object p1, p1, Lt4/b$a;->d:[Le4/o;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lt4/b;->h:Le4/p;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_13
    iget-object p1, p0, Lt4/b;->f:Lb5/h;

    if-eqz p1, :cond_25

    iget v0, p1, Lb5/h;->e:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p1, Lb5/h;->e:I

    if-nez v0, :cond_25

    const/4 v0, 0x0

    iput v0, p1, Lb5/h;->i:I

    const/4 v0, 0x0

    iput-object v0, p1, Lb5/h;->k:Lb5/h$b;

    :cond_25
    return-void
.end method

.method public final g(Lt4/c;II)Lcom/google/android/exoplayer/MediaFormat;
    .registers 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v6, 0x10000

    if-gt v2, v6, :cond_12

    if-gt v3, v6, :cond_12

    const/4 v6, 0x1

    goto :goto_13

    :cond_12
    const/4 v6, 0x0

    :goto_13
    invoke-static {v6}, La1/h;->f(Z)V

    shl-int/lit8 v6, v2, 0x10

    or-int v13, v6, v3

    iget-object v14, v0, Lt4/b;->l:Landroid/util/SparseArray;

    invoke-virtual {v14, v13}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/exoplayer/MediaFormat;

    if-eqz v6, :cond_25

    return-object v6

    :cond_25
    iget-boolean v6, v0, Lt4/b;->i:Z

    if-eqz v6, :cond_2e

    const-wide/16 v6, -0x1

    :goto_2b
    move-wide/from16 v19, v6

    goto :goto_31

    :cond_2e
    iget-wide v6, v1, Lt4/c;->d:J

    goto :goto_2b

    :goto_31
    iget-object v1, v1, Lt4/c;->c:[Lt4/c$b;

    aget-object v1, v1, v2

    iget-object v2, v1, Lt4/c$b;->c:[Lt4/c$c;

    iget v6, v1, Lt4/c$b;->a:I

    aget-object v2, v2, v3

    iget-object v7, v2, Lt4/c$c;->a:Le4/o;

    iget-object v2, v2, Lt4/c$c;->b:[[B

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, -0x1

    if-eqz v6, :cond_9d

    if-eq v6, v5, :cond_72

    if-ne v6, v8, :cond_66

    iget-object v2, v7, Le4/o;->a:Ljava/lang/String;

    iget-object v4, v7, Le4/o;->b:Ljava/lang/String;

    iget v15, v7, Le4/o;->c:I

    iget-object v5, v7, Le4/o;->j:Ljava/lang/String;

    move-wide/from16 v16, v19

    const-wide v18, 0x7fffffffffffffffL

    move-object/from16 v20, v2

    move-object/from16 v21, v4

    move-object/from16 v22, v5

    invoke-static/range {v15 .. v22}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    sget v4, Ll4/g;->l:I

    :goto_63
    move-object v8, v2

    goto/16 :goto_106

    :cond_66
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Invalid type: "

    invoke-static {v6, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_72
    move-wide/from16 v16, v19

    iget-object v15, v7, Le4/o;->a:Ljava/lang/String;

    iget-object v4, v7, Le4/o;->b:Ljava/lang/String;

    iget v5, v7, Le4/o;->c:I

    iget v6, v7, Le4/o;->d:I

    iget v7, v7, Le4/o;->e:I

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    const/16 v27, -0x1

    const/16 v28, 0x0

    const/16 v18, -0x1

    const/16 v24, -0x1

    const/high16 v25, -0x40800000    # -1.0f

    const/16 v26, 0x0

    move/from16 v21, v6

    move/from16 v22, v7

    move-object/from16 v16, v4

    move/from16 v17, v5

    invoke-static/range {v15 .. v28}, Lcom/google/android/exoplayer/MediaFormat;->i(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF[BILcom/google/android/exoplayer/ColorInfo;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    sget v4, Ll4/g;->j:I

    goto :goto_63

    :cond_9d
    move-wide/from16 v16, v19

    if-eqz v2, :cond_a8

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    :goto_a5
    move-object/from16 v23, v2

    goto :goto_e2

    :cond_a8
    iget v2, v7, Le4/o;->h:I

    iget v6, v7, Le4/o;->g:I

    const/4 v11, 0x0

    const/4 v12, -0x1

    :goto_ae
    const/16 v15, 0xd

    if-ge v11, v15, :cond_bc

    sget-object v15, Lb5/b;->b:[I

    aget v15, v15, v11

    if-ne v2, v15, :cond_b9

    move v12, v11

    :cond_b9
    add-int/lit8 v11, v11, 0x1

    goto :goto_ae

    :cond_bc
    const/4 v2, 0x0

    const/4 v11, -0x1

    :goto_be
    const/16 v15, 0x10

    if-ge v2, v15, :cond_cc

    sget-object v15, Lb5/b;->c:[I

    aget v15, v15, v2

    if-ne v6, v15, :cond_c9

    move v11, v2

    :cond_c9
    add-int/lit8 v2, v2, 0x1

    goto :goto_be

    :cond_cc
    shr-int/lit8 v2, v12, 0x1

    or-int/2addr v2, v15

    int-to-byte v2, v2

    and-int/lit8 v6, v12, 0x1

    shl-int/lit8 v6, v6, 0x7

    shl-int/2addr v11, v9

    or-int/2addr v6, v11

    int-to-byte v6, v6

    new-array v8, v8, [B

    aput-byte v2, v8, v4

    aput-byte v6, v8, v5

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_a5

    :goto_e2
    iget-object v15, v7, Le4/o;->a:Ljava/lang/String;

    iget-object v2, v7, Le4/o;->b:Ljava/lang/String;

    iget v4, v7, Le4/o;->c:I

    iget v5, v7, Le4/o;->g:I

    iget v6, v7, Le4/o;->h:I

    iget-object v7, v7, Le4/o;->j:Ljava/lang/String;

    const/16 v25, -0x1

    const/16 v18, -0x1

    move/from16 v21, v5

    move/from16 v22, v6

    move-object/from16 v24, v7

    move-wide/from16 v19, v16

    move-object/from16 v16, v2

    move/from16 v17, v4

    invoke-static/range {v15 .. v25}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    sget v4, Ll4/g;->k:I

    goto/16 :goto_63

    :goto_106
    new-instance v2, Ll4/g;

    iget-wide v5, v1, Lt4/c$b;->b:J

    sget v1, Ll4/g;->j:I

    if-ne v4, v1, :cond_10f

    const/4 v10, 0x4

    :cond_10f
    const/4 v11, 0x0

    const/4 v12, 0x0

    move v3, v4

    move-wide v4, v5

    const-wide/16 v6, -0x1

    const/4 v1, 0x3

    iget-object v9, v0, Lt4/b;->e:[Ll4/h;

    move-object v1, v2

    const/4 v15, 0x3

    move/from16 v2, p3

    invoke-direct/range {v1 .. v12}, Ll4/g;-><init>(IIJJLcom/google/android/exoplayer/MediaFormat;[Ll4/h;I[J[J)V

    new-instance v2, Ll4/d;

    invoke-direct {v2, v15, v1}, Ll4/d;-><init>(ILl4/g;)V

    invoke-virtual {v14, v13, v8}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    new-instance v1, Le4/d;

    invoke-direct {v1, v2}, Le4/d;-><init>(Li4/e;)V

    iget-object v2, v0, Lt4/b;->k:Landroid/util/SparseArray;

    invoke-virtual {v2, v13, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-object v8
.end method

.method public final getTrackCount()I
    .registers 2

    iget-object v0, p0, Lt4/b;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final j()Z
    .registers 4

    iget-boolean v0, p0, Lt4/b;->m:Z

    const/4 v1, 0x1

    if-nez v0, :cond_12

    iput-boolean v1, p0, Lt4/b;->m:Z

    :try_start_7
    iget-object v0, p0, Lt4/b;->a:Lt4/a;

    iget-object v2, p0, Lt4/b;->n:Lt4/c;

    invoke-virtual {v0, v2, p0}, Lt4/a;->a(Lt4/c;Lt4/b;)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_e} :catch_f

    goto :goto_12

    :catch_f
    move-exception v0

    iput-object v0, p0, Lt4/b;->r:Ljava/io/IOException;

    :cond_12
    :goto_12
    iget-object v0, p0, Lt4/b;->r:Ljava/io/IOException;

    if-nez v0, :cond_17

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    return v1
.end method

###### Class t4.b.a (t4.b$a)
.class public final Lt4/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer/MediaFormat;

.field public final b:I

.field public final c:Le4/o;

.field public final d:[Le4/o;

.field public final e:I

.field public final f:I


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;ILe4/o;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/b$a;->a:Lcom/google/android/exoplayer/MediaFormat;

    iput p2, p0, Lt4/b$a;->b:I

    iput-object p3, p0, Lt4/b$a;->c:Le4/o;

    const/4 p1, 0x0

    iput-object p1, p0, Lt4/b$a;->d:[Le4/o;

    const/4 p1, -0x1

    iput p1, p0, Lt4/b$a;->e:I

    iput p1, p0, Lt4/b$a;->f:I

    return-void
.end method

.method public constructor <init>(Lcom/google/android/exoplayer/MediaFormat;I[Le4/o;II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt4/b$a;->a:Lcom/google/android/exoplayer/MediaFormat;

    iput p2, p0, Lt4/b$a;->b:I

    iput-object p3, p0, Lt4/b$a;->d:[Le4/o;

    iput p4, p0, Lt4/b$a;->e:I

    iput p5, p0, Lt4/b$a;->f:I

    const/4 p1, 0x0

    iput-object p1, p0, Lt4/b$a;->c:Le4/o;

    return-void
.end method
