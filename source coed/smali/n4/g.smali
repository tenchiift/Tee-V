###### Class n4.g (n4.g)
.class public final Ln4/g;
.super Ln4/e;


# instance fields
.field public b:Z

.field public final c:Lcom/google/android/gms/common/api/internal/z;

.field public final d:[Z

.field public final e:Ln4/g$a;

.field public final f:Ln4/k;

.field public final g:Ln4/k;

.field public final h:Ln4/k;

.field public i:J

.field public j:J

.field public final k:Lb5/m;


# direct methods
.method public constructor <init>(Li4/m;Lcom/google/android/gms/common/api/internal/z;ZZ)V
    .registers 5

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    iput-object p2, p0, Ln4/g;->c:Lcom/google/android/gms/common/api/internal/z;

    const/4 p2, 0x3

    new-array p2, p2, [Z

    iput-object p2, p0, Ln4/g;->d:[Z

    new-instance p2, Ln4/g$a;

    invoke-direct {p2, p1, p3, p4}, Ln4/g$a;-><init>(Li4/m;ZZ)V

    iput-object p2, p0, Ln4/g;->e:Ln4/g$a;

    new-instance p1, Ln4/k;

    const/4 p2, 0x7

    invoke-direct {p1, p2}, Ln4/k;-><init>(I)V

    iput-object p1, p0, Ln4/g;->f:Ln4/k;

    new-instance p1, Ln4/k;

    const/16 p2, 0x8

    invoke-direct {p1, p2}, Ln4/k;-><init>(I)V

    iput-object p1, p0, Ln4/g;->g:Ln4/k;

    new-instance p1, Ln4/k;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Ln4/k;-><init>(I)V

    iput-object p1, p0, Ln4/g;->h:Ln4/k;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/g;->k:Lb5/m;

    return-void
.end method

.method public static f(Ln4/k;)Lb5/l;
    .registers 3

    iget-object v0, p0, Ln4/k;->d:[B

    iget v1, p0, Ln4/k;->e:I

    invoke-static {v1, v0}, Lb5/k;->e(I[B)I

    move-result v0

    new-instance v1, Lb5/l;

    iget-object p0, p0, Ln4/k;->d:[B

    invoke-direct {v1, p0, v0}, Lb5/l;-><init>([BI)V

    const/16 p0, 0x20

    invoke-virtual {v1, p0}, Lb5/l;->l(I)V

    return-object v1
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_25b

    iget v2, v1, Lb5/m;->b:I

    iget v3, v1, Lb5/m;->c:I

    iget-object v4, v1, Lb5/m;->a:[B

    iget-wide v5, v0, Ln4/g;->i:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Ln4/g;->i:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v5

    iget-object v6, v0, Ln4/e;->a:Li4/m;

    invoke-interface {v6, v5, v1}, Li4/m;->i(ILb5/m;)V

    :goto_23
    iget-object v1, v0, Ln4/g;->d:[Z

    invoke-static {v4, v2, v3, v1}, Lb5/k;->b([BII[Z)I

    move-result v1

    if-ne v1, v3, :cond_2f

    invoke-virtual {v0, v2, v4, v3}, Ln4/g;->e(I[BI)V

    return-void

    :cond_2f
    add-int/lit8 v5, v1, 0x3

    aget-byte v7, v4, v5

    and-int/lit8 v7, v7, 0x1f

    sub-int v8, v1, v2

    if-lez v8, :cond_3c

    invoke-virtual {v0, v2, v4, v1}, Ln4/g;->e(I[BI)V

    :cond_3c
    sub-int v1, v3, v1

    iget-wide v9, v0, Ln4/g;->i:J

    int-to-long v11, v1

    sub-long/2addr v9, v11

    if-gez v8, :cond_46

    neg-int v8, v8

    goto :goto_47

    :cond_46
    const/4 v8, 0x0

    :goto_47
    iget-wide v11, v0, Ln4/g;->j:J

    iget-boolean v13, v0, Ln4/g;->b:Z

    iget-object v14, v0, Ln4/g;->f:Ln4/k;

    iget-object v15, v0, Ln4/g;->g:Ln4/k;

    iget-object v2, v0, Ln4/g;->e:Ln4/g$a;

    move/from16 v16, v1

    if-eqz v13, :cond_62

    iget-boolean v13, v2, Ln4/g$a;->c:Z

    if-eqz v13, :cond_5a

    goto :goto_62

    :cond_5a
    move/from16 v24, v3

    move-object/from16 v25, v4

    move/from16 v26, v5

    goto/16 :goto_127

    :cond_62
    :goto_62
    invoke-virtual {v14, v8}, Ln4/k;->b(I)Z

    invoke-virtual {v15, v8}, Ln4/k;->b(I)Z

    iget-boolean v13, v0, Ln4/g;->b:Z

    if-nez v13, :cond_e5

    iget-boolean v13, v14, Ln4/k;->c:Z

    if-eqz v13, :cond_5a

    iget-boolean v13, v15, Ln4/k;->c:Z

    if-eqz v13, :cond_5a

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v14, Ln4/k;->d:[B

    move/from16 v24, v3

    iget v3, v14, Ln4/k;->e:I

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v15, Ln4/k;->d:[B

    iget v3, v15, Ln4/k;->e:I

    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v14}, Ln4/g;->f(Ln4/k;)Lb5/l;

    move-result-object v1

    invoke-static {v1}, Lb5/k;->d(Lb5/l;)Lb5/k$b;

    move-result-object v1

    invoke-static {v15}, Ln4/g;->f(Ln4/k;)Lb5/l;

    move-result-object v3

    move-object/from16 v25, v4

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v4

    move/from16 v26, v5

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v5

    move-object/from16 v22, v13

    const/4 v13, 0x1

    invoke-virtual {v3, v13}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v3

    new-instance v13, Lb5/k$a;

    invoke-direct {v13, v4, v5, v3}, Lb5/k$a;-><init>(IIZ)V

    iget v3, v1, Lb5/k$b;->b:I

    iget v5, v1, Lb5/k$b;->c:I

    move/from16 v20, v3

    iget v3, v1, Lb5/k$b;->d:F

    const-string v17, "video/avc"

    const-wide/16 v18, -0x1

    move/from16 v23, v3

    move/from16 v21, v5

    invoke-static/range {v17 .. v23}, Lcom/google/android/exoplayer/MediaFormat;->h(Ljava/lang/String;JIILjava/util/List;F)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v3

    invoke-interface {v6, v3}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    const/4 v3, 0x1

    iput-boolean v3, v0, Ln4/g;->b:Z

    iget-object v3, v2, Ln4/g$a;->e:Landroid/util/SparseArray;

    iget v5, v1, Lb5/k$b;->a:I

    invoke-virtual {v3, v5, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    iget-object v1, v2, Ln4/g$a;->f:Landroid/util/SparseArray;

    invoke-virtual {v1, v4, v13}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v14}, Ln4/k;->c()V

    invoke-virtual {v15}, Ln4/k;->c()V

    goto :goto_127

    :cond_e5
    move/from16 v24, v3

    move-object/from16 v25, v4

    move/from16 v26, v5

    iget-boolean v1, v14, Ln4/k;->c:Z

    if-eqz v1, :cond_102

    invoke-static {v14}, Ln4/g;->f(Ln4/k;)Lb5/l;

    move-result-object v1

    invoke-static {v1}, Lb5/k;->d(Lb5/l;)Lb5/k$b;

    move-result-object v1

    iget-object v3, v2, Ln4/g$a;->e:Landroid/util/SparseArray;

    iget v4, v1, Lb5/k$b;->a:I

    invoke-virtual {v3, v4, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v14}, Ln4/k;->c()V

    goto :goto_127

    :cond_102
    iget-boolean v1, v15, Ln4/k;->c:Z

    if-eqz v1, :cond_127

    invoke-static {v15}, Ln4/g;->f(Ln4/k;)Lb5/l;

    move-result-object v1

    invoke-virtual {v1}, Lb5/l;->g()I

    move-result v3

    invoke-virtual {v1}, Lb5/l;->g()I

    move-result v4

    const/4 v13, 0x1

    invoke-virtual {v1, v13}, Lb5/l;->l(I)V

    invoke-virtual {v1}, Lb5/l;->e()Z

    move-result v1

    new-instance v5, Lb5/k$a;

    invoke-direct {v5, v3, v4, v1}, Lb5/k$a;-><init>(IIZ)V

    iget-object v1, v2, Ln4/g$a;->f:Landroid/util/SparseArray;

    invoke-virtual {v1, v3, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v15}, Ln4/k;->c()V

    :cond_127
    :goto_127
    iget-object v1, v0, Ln4/g;->h:Ln4/k;

    invoke-virtual {v1, v8}, Ln4/k;->b(I)Z

    move-result v3

    if-eqz v3, :cond_147

    iget-object v3, v1, Ln4/k;->d:[B

    iget v4, v1, Ln4/k;->e:I

    invoke-static {v4, v3}, Lb5/k;->e(I[B)I

    move-result v3

    iget-object v4, v1, Ln4/k;->d:[B

    iget-object v5, v0, Ln4/g;->k:Lb5/m;

    invoke-virtual {v5, v3, v4}, Lb5/m;->u(I[B)V

    const/4 v3, 0x4

    invoke-virtual {v5, v3}, Lb5/m;->w(I)V

    iget-object v3, v0, Ln4/g;->c:Lcom/google/android/gms/common/api/internal/z;

    invoke-virtual {v3, v11, v12, v5}, Lcom/google/android/gms/common/api/internal/z;->b(JLb5/m;)V

    :cond_147
    iget v3, v2, Ln4/g$a;->i:I

    iget-boolean v4, v2, Ln4/g$a;->b:Z

    iget-boolean v5, v2, Ln4/g$a;->c:Z

    const/16 v8, 0x9

    if-eq v3, v8, :cond_1ca

    if-eqz v5, :cond_1c7

    iget-object v3, v2, Ln4/g$a;->n:Ln4/g$a$a;

    iget-object v8, v2, Ln4/g$a;->m:Ln4/g$a$a;

    iget-boolean v11, v3, Ln4/g$a$a;->a:Z

    if-eqz v11, :cond_1c7

    iget-boolean v11, v8, Ln4/g$a$a;->a:Z

    if-eqz v11, :cond_1ca

    iget v11, v3, Ln4/g$a$a;->f:I

    iget v12, v8, Ln4/g$a$a;->f:I

    if-ne v11, v12, :cond_1ca

    iget v11, v3, Ln4/g$a$a;->g:I

    iget v12, v8, Ln4/g$a$a;->g:I

    if-ne v11, v12, :cond_1ca

    iget-boolean v11, v3, Ln4/g$a$a;->h:Z

    iget-boolean v12, v8, Ln4/g$a$a;->h:Z

    if-ne v11, v12, :cond_1ca

    iget-boolean v11, v3, Ln4/g$a$a;->i:Z

    if-eqz v11, :cond_17f

    iget-boolean v11, v8, Ln4/g$a$a;->i:Z

    if-eqz v11, :cond_17f

    iget-boolean v11, v3, Ln4/g$a$a;->j:Z

    iget-boolean v12, v8, Ln4/g$a$a;->j:Z

    if-ne v11, v12, :cond_1ca

    :cond_17f
    iget v11, v3, Ln4/g$a$a;->d:I

    iget v12, v8, Ln4/g$a$a;->d:I

    if-eq v11, v12, :cond_189

    if-eqz v11, :cond_1ca

    if-eqz v12, :cond_1ca

    :cond_189
    iget-object v11, v3, Ln4/g$a$a;->c:Lb5/k$b;

    iget v11, v11, Lb5/k$b;->h:I

    if-nez v11, :cond_1a1

    iget-object v12, v8, Ln4/g$a$a;->c:Lb5/k$b;

    iget v12, v12, Lb5/k$b;->h:I

    if-nez v12, :cond_1a1

    iget v12, v3, Ln4/g$a$a;->m:I

    iget v13, v8, Ln4/g$a$a;->m:I

    if-ne v12, v13, :cond_1ca

    iget v12, v3, Ln4/g$a$a;->n:I

    iget v13, v8, Ln4/g$a$a;->n:I

    if-ne v12, v13, :cond_1ca

    :cond_1a1
    const/4 v13, 0x1

    if-ne v11, v13, :cond_1b6

    iget-object v11, v8, Ln4/g$a$a;->c:Lb5/k$b;

    iget v11, v11, Lb5/k$b;->h:I

    if-ne v11, v13, :cond_1b6

    iget v11, v3, Ln4/g$a$a;->o:I

    iget v12, v8, Ln4/g$a$a;->o:I

    if-ne v11, v12, :cond_1ca

    iget v11, v3, Ln4/g$a$a;->p:I

    iget v12, v8, Ln4/g$a$a;->p:I

    if-ne v11, v12, :cond_1ca

    :cond_1b6
    iget-boolean v11, v3, Ln4/g$a$a;->k:Z

    iget-boolean v12, v8, Ln4/g$a$a;->k:Z

    if-ne v11, v12, :cond_1ca

    if-eqz v11, :cond_1c7

    if-eqz v12, :cond_1c7

    iget v3, v3, Ln4/g$a$a;->l:I

    iget v8, v8, Ln4/g$a$a;->l:I

    if-eq v3, v8, :cond_1c7

    goto :goto_1ca

    :cond_1c7
    move v8, v4

    const/4 v13, 0x1

    goto :goto_1fd

    :cond_1ca
    :goto_1ca
    iget-boolean v3, v2, Ln4/g$a;->o:Z

    if-eqz v3, :cond_1ee

    iget-wide v11, v2, Ln4/g$a;->j:J

    move v8, v4

    sub-long v3, v9, v11

    long-to-int v4, v3

    add-int v22, v16, v4

    iget-boolean v3, v2, Ln4/g$a;->r:Z

    move/from16 v20, v3

    iget-wide v3, v2, Ln4/g$a;->p:J

    sub-long/2addr v11, v3

    long-to-int v3, v11

    iget-object v4, v2, Ln4/g$a;->a:Li4/m;

    iget-wide v11, v2, Ln4/g$a;->q:J

    const/16 v23, 0x0

    move/from16 v21, v3

    move-object/from16 v17, v4

    move-wide/from16 v18, v11

    invoke-interface/range {v17 .. v23}, Li4/m;->g(JIII[B)V

    goto :goto_1ef

    :cond_1ee
    move v8, v4

    :goto_1ef
    iget-wide v3, v2, Ln4/g$a;->j:J

    iput-wide v3, v2, Ln4/g$a;->p:J

    iget-wide v3, v2, Ln4/g$a;->l:J

    iput-wide v3, v2, Ln4/g$a;->q:J

    const/4 v3, 0x0

    iput-boolean v3, v2, Ln4/g$a;->r:Z

    const/4 v13, 0x1

    iput-boolean v13, v2, Ln4/g$a;->o:Z

    :goto_1fd
    iget-boolean v3, v2, Ln4/g$a;->r:Z

    iget v4, v2, Ln4/g$a;->i:I

    const/4 v11, 0x2

    const/4 v12, 0x5

    if-eq v4, v12, :cond_219

    if-eqz v8, :cond_217

    if-ne v4, v13, :cond_217

    iget-object v4, v2, Ln4/g$a;->n:Ln4/g$a$a;

    iget-boolean v13, v4, Ln4/g$a$a;->b:Z

    if-eqz v13, :cond_217

    iget v4, v4, Ln4/g$a$a;->e:I

    const/4 v13, 0x7

    if-eq v4, v13, :cond_219

    if-ne v4, v11, :cond_217

    goto :goto_219

    :cond_217
    const/4 v4, 0x0

    goto :goto_21a

    :cond_219
    :goto_219
    const/4 v4, 0x1

    :goto_21a
    or-int/2addr v3, v4

    iput-boolean v3, v2, Ln4/g$a;->r:Z

    iget-wide v3, v0, Ln4/g;->j:J

    iget-boolean v13, v0, Ln4/g;->b:Z

    if-eqz v13, :cond_225

    if-eqz v5, :cond_22b

    :cond_225
    invoke-virtual {v14, v7}, Ln4/k;->d(I)V

    invoke-virtual {v15, v7}, Ln4/k;->d(I)V

    :cond_22b
    invoke-virtual {v1, v7}, Ln4/k;->d(I)V

    iput v7, v2, Ln4/g$a;->i:I

    iput-wide v3, v2, Ln4/g$a;->l:J

    iput-wide v9, v2, Ln4/g$a;->j:J

    const/4 v13, 0x1

    if-eqz v8, :cond_239

    if-eq v7, v13, :cond_241

    :cond_239
    if-eqz v5, :cond_253

    if-eq v7, v12, :cond_241

    if-eq v7, v13, :cond_241

    if-ne v7, v11, :cond_253

    :cond_241
    iget-object v1, v2, Ln4/g$a;->m:Ln4/g$a$a;

    iget-object v3, v2, Ln4/g$a;->n:Ln4/g$a$a;

    iput-object v3, v2, Ln4/g$a;->m:Ln4/g$a$a;

    iput-object v1, v2, Ln4/g$a;->n:Ln4/g$a$a;

    const/4 v3, 0x0

    iput-boolean v3, v1, Ln4/g$a$a;->b:Z

    iput-boolean v3, v1, Ln4/g$a$a;->a:Z

    iput v3, v2, Ln4/g$a;->h:I

    const/4 v13, 0x1

    iput-boolean v13, v2, Ln4/g$a;->k:Z

    :cond_253
    move/from16 v3, v24

    move-object/from16 v4, v25

    move/from16 v2, v26

    goto/16 :goto_23

    :cond_25b
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/g;->j:J

    return-void
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Ln4/g;->d:[Z

    invoke-static {v0}, Lb5/k;->a([Z)V

    iget-object v0, p0, Ln4/g;->f:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/g;->g:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/g;->h:Ln4/k;

    invoke-virtual {v0}, Ln4/k;->c()V

    iget-object v0, p0, Ln4/g;->e:Ln4/g$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ln4/g$a;->k:Z

    iput-boolean v1, v0, Ln4/g$a;->o:Z

    iget-object v0, v0, Ln4/g$a;->n:Ln4/g$a$a;

    iput-boolean v1, v0, Ln4/g$a$a;->b:Z

    iput-boolean v1, v0, Ln4/g$a$a;->a:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ln4/g;->i:J

    return-void
.end method

.method public final e(I[BI)V
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    iget-boolean v4, v0, Ln4/g;->b:Z

    iget-object v5, v0, Ln4/g;->e:Ln4/g$a;

    if-eqz v4, :cond_12

    iget-boolean v4, v5, Ln4/g$a;->c:Z

    if-eqz v4, :cond_1c

    :cond_12
    iget-object v4, v0, Ln4/g;->f:Ln4/k;

    invoke-virtual {v4, v1, v2, v3}, Ln4/k;->a(I[BI)V

    iget-object v4, v0, Ln4/g;->g:Ln4/k;

    invoke-virtual {v4, v1, v2, v3}, Ln4/k;->a(I[BI)V

    :cond_1c
    iget-object v4, v0, Ln4/g;->h:Ln4/k;

    invoke-virtual {v4, v1, v2, v3}, Ln4/k;->a(I[BI)V

    iget-object v4, v5, Ln4/g$a;->f:Landroid/util/SparseArray;

    iget-object v6, v5, Ln4/g$a;->d:Lb5/l;

    iget-boolean v7, v5, Ln4/g$a;->k:Z

    if-nez v7, :cond_2b

    goto/16 :goto_14f

    :cond_2b
    sub-int/2addr v3, v1

    iget-object v7, v5, Ln4/g$a;->g:[B

    array-length v8, v7

    iget v9, v5, Ln4/g$a;->h:I

    add-int/2addr v9, v3

    const/4 v10, 0x2

    if-ge v8, v9, :cond_3d

    mul-int/lit8 v9, v9, 0x2

    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    iput-object v7, v5, Ln4/g$a;->g:[B

    :cond_3d
    iget-object v7, v5, Ln4/g$a;->g:[B

    iget v8, v5, Ln4/g$a;->h:I

    invoke-static {v2, v1, v7, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, v5, Ln4/g$a;->h:I

    add-int/2addr v1, v3

    iput v1, v5, Ln4/g$a;->h:I

    iget-object v2, v5, Ln4/g$a;->g:[B

    iput-object v2, v6, Lb5/l;->b:[B

    const/4 v2, 0x0

    iput v2, v6, Lb5/l;->c:I

    iput v2, v6, Lb5/l;->d:I

    iput v1, v6, Lb5/l;->e:I

    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v1

    const/16 v3, 0x8

    if-ge v1, v3, :cond_5e

    goto/16 :goto_14f

    :cond_5e
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Lb5/l;->l(I)V

    invoke-virtual {v6, v10}, Lb5/l;->f(I)I

    move-result v3

    const/4 v7, 0x5

    invoke-virtual {v6, v7}, Lb5/l;->l(I)V

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v8

    if-nez v8, :cond_72

    goto/16 :goto_14f

    :cond_72
    invoke-virtual {v6}, Lb5/l;->g()I

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v8

    if-nez v8, :cond_7d

    goto/16 :goto_14f

    :cond_7d
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v8

    iget-boolean v9, v5, Ln4/g$a;->c:Z

    if-nez v9, :cond_8e

    iput-boolean v2, v5, Ln4/g$a;->k:Z

    iget-object v2, v5, Ln4/g$a;->n:Ln4/g$a$a;

    iput v8, v2, Ln4/g$a$a;->e:I

    iput-boolean v1, v2, Ln4/g$a$a;->b:Z

    return-void

    :cond_8e
    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v9

    if-nez v9, :cond_96

    goto/16 :goto_14f

    :cond_96
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v9

    invoke-virtual {v4, v9}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v11

    if-gez v11, :cond_a3

    iput-boolean v2, v5, Ln4/g$a;->k:Z

    return-void

    :cond_a3
    invoke-virtual {v4, v9}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lb5/k$a;

    iget-object v11, v5, Ln4/g$a;->e:Landroid/util/SparseArray;

    iget v12, v4, Lb5/k$a;->a:I

    iget-boolean v4, v4, Lb5/k$a;->b:Z

    invoke-virtual {v11, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lb5/k$b;

    iget-boolean v12, v11, Lb5/k$b;->e:Z

    if-eqz v12, :cond_c4

    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v12

    if-ge v12, v10, :cond_c1

    goto/16 :goto_14f

    :cond_c1
    invoke-virtual {v6, v10}, Lb5/l;->l(I)V

    :cond_c4
    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v10

    iget v12, v11, Lb5/k$b;->g:I

    if-ge v10, v12, :cond_ce

    goto/16 :goto_14f

    :cond_ce
    invoke-virtual {v6, v12}, Lb5/l;->f(I)I

    move-result v10

    iget-boolean v12, v11, Lb5/k$b;->f:Z

    if-nez v12, :cond_f5

    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v12

    if-ge v12, v1, :cond_de

    goto/16 :goto_14f

    :cond_de
    invoke-virtual {v6}, Lb5/l;->e()Z

    move-result v12

    if-eqz v12, :cond_f2

    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v13

    if-ge v13, v1, :cond_ec

    goto/16 :goto_14f

    :cond_ec
    invoke-virtual {v6}, Lb5/l;->e()Z

    move-result v13

    const/4 v14, 0x1

    goto :goto_f7

    :cond_f2
    :goto_f2
    const/4 v13, 0x0

    const/4 v14, 0x0

    goto :goto_f7

    :cond_f5
    const/4 v12, 0x0

    goto :goto_f2

    :goto_f7
    iget v15, v5, Ln4/g$a;->i:I

    if-ne v15, v7, :cond_fd

    const/4 v7, 0x1

    goto :goto_fe

    :cond_fd
    const/4 v7, 0x0

    :goto_fe
    if-eqz v7, :cond_10c

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v15

    if-nez v15, :cond_107

    goto :goto_14f

    :cond_107
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v15

    goto :goto_10d

    :cond_10c
    const/4 v15, 0x0

    :goto_10d
    iget v2, v11, Lb5/k$b;->h:I

    if-nez v2, :cond_134

    invoke-virtual {v6}, Lb5/l;->b()I

    move-result v2

    iget v1, v11, Lb5/k$b;->i:I

    if-ge v2, v1, :cond_11a

    goto :goto_14f

    :cond_11a
    invoke-virtual {v6, v1}, Lb5/l;->f(I)I

    move-result v1

    if-eqz v4, :cond_131

    if-nez v12, :cond_131

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v2

    if-nez v2, :cond_129

    goto :goto_14f

    :cond_129
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v2

    move v4, v2

    const/4 v2, 0x0

    :goto_12f
    const/4 v6, 0x0

    goto :goto_15e

    :cond_131
    :goto_131
    const/4 v2, 0x0

    :goto_132
    const/4 v4, 0x0

    goto :goto_12f

    :cond_134
    if-ne v2, v1, :cond_15c

    iget-boolean v1, v11, Lb5/k$b;->j:Z

    if-nez v1, :cond_15c

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v1

    if-nez v1, :cond_141

    goto :goto_14f

    :cond_141
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v1

    if-eqz v4, :cond_159

    if-nez v12, :cond_159

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v2

    if-nez v2, :cond_150

    :goto_14f
    return-void

    :cond_150
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v2

    move v6, v2

    const/4 v4, 0x0

    move v2, v1

    const/4 v1, 0x0

    goto :goto_15e

    :cond_159
    move v2, v1

    const/4 v1, 0x0

    goto :goto_132

    :cond_15c
    const/4 v1, 0x0

    goto :goto_131

    :goto_15e
    iget-object v0, v5, Ln4/g$a;->n:Ln4/g$a$a;

    iput-object v11, v0, Ln4/g$a$a;->c:Lb5/k$b;

    iput v3, v0, Ln4/g$a$a;->d:I

    iput v8, v0, Ln4/g$a$a;->e:I

    iput v10, v0, Ln4/g$a$a;->f:I

    iput v9, v0, Ln4/g$a$a;->g:I

    iput-boolean v12, v0, Ln4/g$a$a;->h:Z

    iput-boolean v14, v0, Ln4/g$a$a;->i:Z

    iput-boolean v13, v0, Ln4/g$a$a;->j:Z

    iput-boolean v7, v0, Ln4/g$a$a;->k:Z

    iput v15, v0, Ln4/g$a$a;->l:I

    iput v1, v0, Ln4/g$a$a;->m:I

    iput v4, v0, Ln4/g$a$a;->n:I

    iput v2, v0, Ln4/g$a$a;->o:I

    iput v6, v0, Ln4/g$a$a;->p:I

    const/4 v1, 0x1

    iput-boolean v1, v0, Ln4/g$a$a;->a:Z

    iput-boolean v1, v0, Ln4/g$a$a;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, v5, Ln4/g$a;->k:Z

    return-void
.end method

###### Class n4.g.a (n4.g$a)
.class public final Ln4/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ln4/g$a$a;
    }
.end annotation


# instance fields
.field public final a:Li4/m;

.field public final b:Z

.field public final c:Z

.field public final d:Lb5/l;

.field public final e:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lb5/k$b;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lb5/k$a;",
            ">;"
        }
    .end annotation
.end field

.field public g:[B

.field public h:I

.field public i:I

.field public j:J

.field public k:Z

.field public l:J

.field public m:Ln4/g$a$a;

.field public n:Ln4/g$a$a;

.field public o:Z

.field public p:J

.field public q:J

.field public r:Z


# direct methods
.method public constructor <init>(Li4/m;ZZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/g$a;->a:Li4/m;

    iput-boolean p2, p0, Ln4/g$a;->b:Z

    iput-boolean p3, p0, Ln4/g$a;->c:Z

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ln4/g$a;->e:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Ln4/g$a;->f:Landroid/util/SparseArray;

    new-instance p1, Ln4/g$a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/g$a;->m:Ln4/g$a$a;

    new-instance p1, Ln4/g$a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/g$a;->n:Ln4/g$a$a;

    new-instance p2, Lb5/l;

    invoke-direct {p2}, Lb5/l;-><init>()V

    iput-object p2, p0, Ln4/g$a;->d:Lb5/l;

    const/16 p2, 0x80

    new-array p2, p2, [B

    iput-object p2, p0, Ln4/g$a;->g:[B

    const/4 p2, 0x0

    iput-boolean p2, p0, Ln4/g$a;->k:Z

    iput-boolean p2, p0, Ln4/g$a;->o:Z

    iput-boolean p2, p1, Ln4/g$a$a;->b:Z

    iput-boolean p2, p1, Ln4/g$a$a;->a:Z

    return-void
.end method

###### Class n4.g.a.C0284a (n4.g$a$a)
.class public final Ln4/g$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:Lb5/k$b;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:Z

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I
