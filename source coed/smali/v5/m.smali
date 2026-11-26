###### Class v5.m (v5.m)
.class public final Lv5/m;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Lv5/z;

.field public final b:Z

.field public final c:Z

.field public final d:Lv5/r;

.field public final e:Lv5/r;

.field public final f:Lv5/r;

.field public g:J

.field public final h:[Z

.field public i:Ljava/lang/String;

.field public j:Ll5/w;

.field public k:Lv5/m$a;

.field public l:Z

.field public m:J

.field public n:Z

.field public final o:Ld7/x;


# direct methods
.method public constructor <init>(Lv5/z;ZZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/m;->a:Lv5/z;

    iput-boolean p2, p0, Lv5/m;->b:Z

    iput-boolean p3, p0, Lv5/m;->c:Z

    const/4 p1, 0x3

    new-array p1, p1, [Z

    iput-object p1, p0, Lv5/m;->h:[Z

    new-instance p1, Lv5/r;

    const/4 p2, 0x7

    invoke-direct {p1, p2}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/m;->d:Lv5/r;

    new-instance p1, Lv5/r;

    const/16 p2, 0x8

    invoke-direct {p1, p2}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/m;->e:Lv5/r;

    new-instance p1, Lv5/r;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/m;->f:Lv5/r;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Lv5/m;->m:J

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/m;->o:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 20
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sampleReader"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    iget-boolean v4, v0, Lv5/m;->l:Z

    if-eqz v4, :cond_12

    iget-object v4, v0, Lv5/m;->k:Lv5/m$a;

    iget-boolean v4, v4, Lv5/m$a;->c:Z

    if-eqz v4, :cond_1c

    :cond_12
    iget-object v4, v0, Lv5/m;->d:Lv5/r;

    invoke-virtual {v4, v1, v2, v3}, Lv5/r;->a(I[BI)V

    iget-object v4, v0, Lv5/m;->e:Lv5/r;

    invoke-virtual {v4, v1, v2, v3}, Lv5/r;->a(I[BI)V

    :cond_1c
    iget-object v4, v0, Lv5/m;->f:Lv5/r;

    invoke-virtual {v4, v1, v2, v3}, Lv5/r;->a(I[BI)V

    iget-object v4, v0, Lv5/m;->k:Lv5/m$a;

    iget-object v5, v4, Lv5/m$a;->e:Landroid/util/SparseArray;

    iget-object v6, v4, Lv5/m$a;->f:Lb5/l;

    iget-boolean v7, v4, Lv5/m$a;->k:Z

    if-nez v7, :cond_2d

    goto/16 :goto_153

    :cond_2d
    sub-int/2addr v3, v1

    iget-object v7, v4, Lv5/m$a;->g:[B

    array-length v8, v7

    iget v9, v4, Lv5/m$a;->h:I

    add-int/2addr v9, v3

    const/4 v10, 0x2

    if-ge v8, v9, :cond_3f

    mul-int/lit8 v9, v9, 0x2

    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v7

    iput-object v7, v4, Lv5/m$a;->g:[B

    :cond_3f
    iget-object v7, v4, Lv5/m$a;->g:[B

    iget v8, v4, Lv5/m$a;->h:I

    invoke-static {v2, v1, v7, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v1, v4, Lv5/m$a;->h:I

    add-int/2addr v1, v3

    iput v1, v4, Lv5/m$a;->h:I

    iget-object v2, v4, Lv5/m$a;->g:[B

    iput-object v2, v6, Lb5/l;->b:[B

    const/4 v2, 0x0

    iput v2, v6, Lb5/l;->d:I

    iput v1, v6, Lb5/l;->c:I

    iput v2, v6, Lb5/l;->e:I

    invoke-virtual {v6}, Lb5/l;->a()V

    const/16 v1, 0x8

    invoke-virtual {v6, v1}, Lb5/l;->c(I)Z

    move-result v1

    if-nez v1, :cond_63

    goto/16 :goto_153

    :cond_63
    invoke-virtual {v6}, Lb5/l;->k()V

    invoke-virtual {v6, v10}, Lb5/l;->f(I)I

    move-result v1

    const/4 v3, 0x5

    invoke-virtual {v6, v3}, Lb5/l;->l(I)V

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v7

    if-nez v7, :cond_76

    goto/16 :goto_153

    :cond_76
    invoke-virtual {v6}, Lb5/l;->g()I

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v7

    if-nez v7, :cond_81

    goto/16 :goto_153

    :cond_81
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v7

    iget-boolean v8, v4, Lv5/m$a;->c:Z

    const/4 v9, 0x1

    if-nez v8, :cond_93

    iput-boolean v2, v4, Lv5/m$a;->k:Z

    iget-object v1, v4, Lv5/m$a;->n:Lv5/m$a$a;

    iput v7, v1, Lv5/m$a$a;->e:I

    iput-boolean v9, v1, Lv5/m$a$a;->b:Z

    return-void

    :cond_93
    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v8

    if-nez v8, :cond_9b

    goto/16 :goto_153

    :cond_9b
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v11

    if-gez v11, :cond_a8

    iput-boolean v2, v4, Lv5/m$a;->k:Z

    return-void

    :cond_a8
    invoke-virtual {v5, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ld7/t$a;

    iget-object v11, v4, Lv5/m$a;->d:Landroid/util/SparseArray;

    iget v12, v5, Ld7/t$a;->a:I

    iget-boolean v5, v5, Ld7/t$a;->b:Z

    invoke-virtual {v11, v12}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ld7/t$b;

    iget-boolean v12, v11, Ld7/t$b;->h:Z

    iget v13, v11, Ld7/t$b;->l:I

    iget v14, v11, Ld7/t$b;->j:I

    if-eqz v12, :cond_cd

    invoke-virtual {v6, v10}, Lb5/l;->c(I)Z

    move-result v12

    if-nez v12, :cond_ca

    goto/16 :goto_153

    :cond_ca
    invoke-virtual {v6, v10}, Lb5/l;->l(I)V

    :cond_cd
    invoke-virtual {v6, v14}, Lb5/l;->c(I)Z

    move-result v10

    if-nez v10, :cond_d5

    goto/16 :goto_153

    :cond_d5
    invoke-virtual {v6, v14}, Lb5/l;->f(I)I

    move-result v10

    iget-boolean v12, v11, Ld7/t$b;->i:Z

    if-nez v12, :cond_fc

    invoke-virtual {v6, v9}, Lb5/l;->c(I)Z

    move-result v12

    if-nez v12, :cond_e5

    goto/16 :goto_153

    :cond_e5
    invoke-virtual {v6}, Lb5/l;->e()Z

    move-result v12

    if-eqz v12, :cond_f9

    invoke-virtual {v6, v9}, Lb5/l;->c(I)Z

    move-result v14

    if-nez v14, :cond_f3

    goto/16 :goto_153

    :cond_f3
    invoke-virtual {v6}, Lb5/l;->e()Z

    move-result v14

    const/4 v15, 0x1

    goto :goto_fe

    :cond_f9
    :goto_f9
    const/4 v14, 0x0

    const/4 v15, 0x0

    goto :goto_fe

    :cond_fc
    const/4 v12, 0x0

    goto :goto_f9

    :goto_fe
    iget v2, v4, Lv5/m$a;->i:I

    if-ne v2, v3, :cond_104

    const/4 v2, 0x1

    goto :goto_105

    :cond_104
    const/4 v2, 0x0

    :goto_105
    if-eqz v2, :cond_113

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v3

    if-nez v3, :cond_10e

    goto :goto_153

    :cond_10e
    invoke-virtual {v6}, Lb5/l;->g()I

    move-result v3

    goto :goto_114

    :cond_113
    const/4 v3, 0x0

    :goto_114
    iget v9, v11, Ld7/t$b;->k:I

    if-nez v9, :cond_137

    invoke-virtual {v6, v13}, Lb5/l;->c(I)Z

    move-result v9

    if-nez v9, :cond_11f

    goto :goto_153

    :cond_11f
    invoke-virtual {v6, v13}, Lb5/l;->f(I)I

    move-result v9

    if-eqz v5, :cond_135

    if-nez v12, :cond_135

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v5

    if-nez v5, :cond_12e

    goto :goto_153

    :cond_12e
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v5

    :goto_132
    const/4 v6, 0x0

    :goto_133
    const/4 v13, 0x0

    goto :goto_165

    :cond_135
    const/4 v5, 0x0

    goto :goto_132

    :cond_137
    const/4 v13, 0x1

    if-ne v9, v13, :cond_161

    iget-boolean v9, v11, Ld7/t$b;->m:Z

    if-nez v9, :cond_161

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v9

    if-nez v9, :cond_145

    goto :goto_153

    :cond_145
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v9

    if-eqz v5, :cond_15d

    if-nez v12, :cond_15d

    invoke-virtual {v6}, Lb5/l;->d()Z

    move-result v5

    if-nez v5, :cond_154

    :goto_153
    return-void

    :cond_154
    invoke-virtual {v6}, Lb5/l;->h()I

    move-result v5

    move v6, v5

    move v13, v9

    const/4 v5, 0x0

    :goto_15b
    const/4 v9, 0x0

    goto :goto_165

    :cond_15d
    move v13, v9

    const/4 v5, 0x0

    const/4 v6, 0x0

    goto :goto_15b

    :cond_161
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    goto :goto_133

    :goto_165
    iget-object v0, v4, Lv5/m$a;->n:Lv5/m$a$a;

    iput-object v11, v0, Lv5/m$a$a;->c:Ld7/t$b;

    iput v1, v0, Lv5/m$a$a;->d:I

    iput v7, v0, Lv5/m$a$a;->e:I

    iput v10, v0, Lv5/m$a$a;->f:I

    iput v8, v0, Lv5/m$a$a;->g:I

    iput-boolean v12, v0, Lv5/m$a$a;->h:Z

    iput-boolean v15, v0, Lv5/m$a$a;->i:Z

    iput-boolean v14, v0, Lv5/m$a$a;->j:Z

    iput-boolean v2, v0, Lv5/m$a$a;->k:Z

    iput v3, v0, Lv5/m$a$a;->l:I

    iput v9, v0, Lv5/m$a$a;->m:I

    iput v5, v0, Lv5/m$a$a;->n:I

    iput v13, v0, Lv5/m$a$a;->o:I

    iput v6, v0, Lv5/m$a$a;->p:I

    const/4 v13, 0x1

    iput-boolean v13, v0, Lv5/m$a$a;->a:Z

    iput-boolean v13, v0, Lv5/m$a$a;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, v4, Lv5/m$a;->k:Z

    return-void
.end method

.method public final b()V
    .registers 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lv5/m;->g:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/m;->n:Z

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v1, p0, Lv5/m;->m:J

    iget-object v1, p0, Lv5/m;->h:[Z

    invoke-static {v1}, Ld7/t;->a([Z)V

    iget-object v1, p0, Lv5/m;->d:Lv5/r;

    invoke-virtual {v1}, Lv5/r;->c()V

    iget-object v1, p0, Lv5/m;->e:Lv5/r;

    invoke-virtual {v1}, Lv5/r;->c()V

    iget-object v1, p0, Lv5/m;->f:Lv5/r;

    invoke-virtual {v1}, Lv5/r;->c()V

    iget-object v1, p0, Lv5/m;->k:Lv5/m$a;

    if-eqz v1, :cond_30

    iput-boolean v0, v1, Lv5/m$a;->k:Z

    iput-boolean v0, v1, Lv5/m$a;->o:Z

    iget-object v1, v1, Lv5/m$a;->n:Lv5/m$a$a;

    iput-boolean v0, v1, Lv5/m$a$a;->b:Z

    iput-boolean v0, v1, Lv5/m$a$a;->a:Z

    :cond_30
    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/m;->j:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    sget v2, Ld7/j0;->a:I

    iget v2, v1, Ld7/x;->b:I

    iget v3, v1, Ld7/x;->c:I

    iget-object v4, v1, Ld7/x;->a:[B

    iget-wide v5, v0, Lv5/m;->g:J

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lv5/m;->g:J

    iget-object v5, v0, Lv5/m;->j:Ll5/w;

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    invoke-interface {v5, v6, v1}, Ll5/w;->a(ILd7/x;)V

    :goto_24
    iget-object v1, v0, Lv5/m;->h:[Z

    invoke-static {v4, v2, v3, v1}, Ld7/t;->b([BII[Z)I

    move-result v1

    if-ne v1, v3, :cond_30

    invoke-virtual {v0, v2, v4, v3}, Lv5/m;->a(I[BI)V

    return-void

    :cond_30
    add-int/lit8 v5, v1, 0x3

    aget-byte v6, v4, v5

    and-int/lit8 v6, v6, 0x1f

    sub-int v7, v1, v2

    if-lez v7, :cond_3d

    invoke-virtual {v0, v2, v4, v1}, Lv5/m;->a(I[BI)V

    :cond_3d
    sub-int v1, v3, v1

    iget-wide v8, v0, Lv5/m;->g:J

    int-to-long v10, v1

    sub-long/2addr v8, v10

    if-gez v7, :cond_47

    neg-int v7, v7

    goto :goto_48

    :cond_47
    const/4 v7, 0x0

    :goto_48
    iget-wide v10, v0, Lv5/m;->m:J

    iget-boolean v12, v0, Lv5/m;->l:Z

    iget-object v13, v0, Lv5/m;->d:Lv5/r;

    iget-object v14, v0, Lv5/m;->e:Lv5/r;

    if-eqz v12, :cond_65

    iget-object v12, v0, Lv5/m;->k:Lv5/m$a;

    iget-boolean v12, v12, Lv5/m$a;->c:Z

    if-eqz v12, :cond_59

    goto :goto_65

    :cond_59
    move/from16 v16, v1

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    move-wide/from16 v20, v8

    goto/16 :goto_167

    :cond_65
    :goto_65
    invoke-virtual {v13, v7}, Lv5/r;->b(I)Z

    invoke-virtual {v14, v7}, Lv5/r;->b(I)Z

    iget-boolean v12, v0, Lv5/m;->l:Z

    if-nez v12, :cond_112

    iget-boolean v12, v13, Lv5/r;->c:Z

    if-eqz v12, :cond_59

    iget-boolean v12, v14, Lv5/r;->c:Z

    if-eqz v12, :cond_59

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v13, Lv5/r;->d:[B

    iget v15, v13, Lv5/r;->e:I

    invoke-static {v2, v15}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v14, Lv5/r;->d:[B

    iget v15, v14, Lv5/r;->e:I

    invoke-static {v2, v15}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, v13, Lv5/r;->d:[B

    iget v15, v13, Lv5/r;->e:I

    move/from16 v16, v1

    const/4 v1, 0x3

    invoke-static {v1, v2, v15}, Ld7/t;->c(I[BI)Ld7/t$b;

    move-result-object v2

    iget-object v15, v14, Lv5/r;->d:[B

    move/from16 v17, v3

    iget v3, v14, Lv5/r;->e:I

    move-object/from16 v18, v4

    new-instance v4, Lb5/l;

    invoke-direct {v4, v15, v1, v3}, Lb5/l;-><init>([BII)V

    const/16 v1, 0x8

    invoke-virtual {v4, v1}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v1

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v3

    invoke-virtual {v4}, Lb5/l;->k()V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v4

    new-instance v15, Ld7/t$a;

    invoke-direct {v15, v1, v3, v4}, Ld7/t$a;-><init>(IIZ)V

    iget v3, v2, Ld7/t$b;->a:I

    iget v4, v2, Ld7/t$b;->b:I

    move/from16 v19, v5

    iget v5, v2, Ld7/t$b;->c:I

    invoke-static {v3, v4, v5}, Ld7/c;->a(III)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lv5/m;->j:Ll5/w;

    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    move-wide/from16 v20, v8

    iget-object v8, v0, Lv5/m;->i:Ljava/lang/String;

    iput-object v8, v5, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v8, "video/avc"

    iput-object v8, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v3, v5, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget v3, v2, Ld7/t$b;->e:I

    iput v3, v5, Lcom/google/android/exoplayer2/Format$b;->p:I

    iget v3, v2, Ld7/t$b;->f:I

    iput v3, v5, Lcom/google/android/exoplayer2/Format$b;->q:I

    iget v3, v2, Ld7/t$b;->g:F

    iput v3, v5, Lcom/google/android/exoplayer2/Format$b;->t:F

    iput-object v12, v5, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v4, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    const/4 v3, 0x1

    iput-boolean v3, v0, Lv5/m;->l:Z

    iget-object v3, v0, Lv5/m;->k:Lv5/m$a;

    iget-object v3, v3, Lv5/m$a;->d:Landroid/util/SparseArray;

    iget v4, v2, Ld7/t$b;->d:I

    invoke-virtual {v3, v4, v2}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    iget-object v2, v0, Lv5/m;->k:Lv5/m$a;

    iget-object v2, v2, Lv5/m$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, v15}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v13}, Lv5/r;->c()V

    invoke-virtual {v14}, Lv5/r;->c()V

    goto :goto_167

    :cond_112
    move/from16 v16, v1

    move/from16 v17, v3

    move-object/from16 v18, v4

    move/from16 v19, v5

    move-wide/from16 v20, v8

    iget-boolean v1, v13, Lv5/r;->c:Z

    if-eqz v1, :cond_136

    iget-object v1, v13, Lv5/r;->d:[B

    iget v2, v13, Lv5/r;->e:I

    const/4 v3, 0x3

    invoke-static {v3, v1, v2}, Ld7/t;->c(I[BI)Ld7/t$b;

    move-result-object v1

    iget-object v2, v0, Lv5/m;->k:Lv5/m$a;

    iget-object v2, v2, Lv5/m$a;->d:Landroid/util/SparseArray;

    iget v3, v1, Ld7/t$b;->d:I

    invoke-virtual {v2, v3, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v13}, Lv5/r;->c()V

    goto :goto_167

    :cond_136
    iget-boolean v1, v14, Lv5/r;->c:Z

    if-eqz v1, :cond_167

    iget-object v1, v14, Lv5/r;->d:[B

    iget v2, v14, Lv5/r;->e:I

    new-instance v3, Lb5/l;

    const/4 v4, 0x3

    invoke-direct {v3, v1, v4, v2}, Lb5/l;-><init>([BII)V

    const/16 v1, 0x8

    invoke-virtual {v3, v1}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v1

    invoke-virtual {v3}, Lb5/l;->g()I

    move-result v2

    invoke-virtual {v3}, Lb5/l;->k()V

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v3

    new-instance v4, Ld7/t$a;

    invoke-direct {v4, v1, v2, v3}, Ld7/t$a;-><init>(IIZ)V

    iget-object v2, v0, Lv5/m;->k:Lv5/m$a;

    iget-object v2, v2, Lv5/m$a;->e:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, v4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    invoke-virtual {v14}, Lv5/r;->c()V

    :cond_167
    :goto_167
    iget-object v1, v0, Lv5/m;->f:Lv5/r;

    invoke-virtual {v1, v7}, Lv5/r;->b(I)Z

    move-result v2

    if-eqz v2, :cond_189

    iget-object v2, v1, Lv5/r;->d:[B

    iget v3, v1, Lv5/r;->e:I

    invoke-static {v3, v2}, Ld7/t;->d(I[B)I

    move-result v2

    iget-object v3, v1, Lv5/r;->d:[B

    iget-object v4, v0, Lv5/m;->o:Ld7/x;

    invoke-virtual {v4, v2, v3}, Ld7/x;->y(I[B)V

    const/4 v2, 0x4

    invoke-virtual {v4, v2}, Ld7/x;->A(I)V

    iget-object v2, v0, Lv5/m;->a:Lv5/z;

    iget-object v2, v2, Lv5/z;->b:[Ll5/w;

    invoke-static {v10, v11, v4, v2}, Ll5/b;->a(JLd7/x;[Ll5/w;)V

    :cond_189
    iget-object v2, v0, Lv5/m;->k:Lv5/m$a;

    iget-boolean v3, v0, Lv5/m;->l:Z

    iget-boolean v4, v0, Lv5/m;->n:Z

    iget v5, v2, Lv5/m$a;->i:I

    const/16 v7, 0x9

    if-eq v5, v7, :cond_20f

    iget-boolean v5, v2, Lv5/m$a;->c:Z

    if-eqz v5, :cond_24b

    iget-object v5, v2, Lv5/m$a;->n:Lv5/m$a$a;

    iget-object v7, v2, Lv5/m$a;->m:Lv5/m$a$a;

    iget-boolean v8, v5, Lv5/m$a$a;->a:Z

    if-nez v8, :cond_1a3

    goto/16 :goto_24b

    :cond_1a3
    iget-boolean v8, v7, Lv5/m$a$a;->a:Z

    if-nez v8, :cond_1a8

    goto :goto_20f

    :cond_1a8
    iget-object v8, v5, Lv5/m$a$a;->c:Ld7/t$b;

    invoke-static {v8}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v9, v7, Lv5/m$a$a;->c:Ld7/t$b;

    invoke-static {v9}, Ld7/a;->e(Ljava/lang/Object;)V

    iget v9, v9, Ld7/t$b;->k:I

    iget v10, v5, Lv5/m$a$a;->f:I

    iget v11, v7, Lv5/m$a$a;->f:I

    if-ne v10, v11, :cond_20f

    iget v10, v5, Lv5/m$a$a;->g:I

    iget v11, v7, Lv5/m$a$a;->g:I

    if-ne v10, v11, :cond_20f

    iget-boolean v10, v5, Lv5/m$a$a;->h:Z

    iget-boolean v11, v7, Lv5/m$a$a;->h:Z

    if-ne v10, v11, :cond_20f

    iget-boolean v10, v5, Lv5/m$a$a;->i:Z

    if-eqz v10, :cond_1d4

    iget-boolean v10, v7, Lv5/m$a$a;->i:Z

    if-eqz v10, :cond_1d4

    iget-boolean v10, v5, Lv5/m$a$a;->j:Z

    iget-boolean v11, v7, Lv5/m$a$a;->j:Z

    if-ne v10, v11, :cond_20f

    :cond_1d4
    iget v10, v5, Lv5/m$a$a;->d:I

    iget v11, v7, Lv5/m$a$a;->d:I

    if-eq v10, v11, :cond_1de

    if-eqz v10, :cond_20f

    if-eqz v11, :cond_20f

    :cond_1de
    iget v8, v8, Ld7/t$b;->k:I

    if-nez v8, :cond_1f0

    if-nez v9, :cond_1f0

    iget v10, v5, Lv5/m$a$a;->m:I

    iget v11, v7, Lv5/m$a$a;->m:I

    if-ne v10, v11, :cond_20f

    iget v10, v5, Lv5/m$a$a;->n:I

    iget v11, v7, Lv5/m$a$a;->n:I

    if-ne v10, v11, :cond_20f

    :cond_1f0
    const/4 v10, 0x1

    if-ne v8, v10, :cond_201

    if-ne v9, v10, :cond_201

    iget v8, v5, Lv5/m$a$a;->o:I

    iget v9, v7, Lv5/m$a$a;->o:I

    if-ne v8, v9, :cond_20f

    iget v8, v5, Lv5/m$a$a;->p:I

    iget v9, v7, Lv5/m$a$a;->p:I

    if-ne v8, v9, :cond_20f

    :cond_201
    iget-boolean v8, v5, Lv5/m$a$a;->k:Z

    iget-boolean v9, v7, Lv5/m$a$a;->k:Z

    if-ne v8, v9, :cond_20f

    if-eqz v8, :cond_24b

    iget v5, v5, Lv5/m$a$a;->l:I

    iget v7, v7, Lv5/m$a$a;->l:I

    if-eq v5, v7, :cond_24b

    :cond_20f
    :goto_20f
    if-eqz v3, :cond_23d

    iget-boolean v3, v2, Lv5/m$a;->o:Z

    if-eqz v3, :cond_23d

    iget-wide v7, v2, Lv5/m$a;->j:J

    sub-long v9, v20, v7

    long-to-int v3, v9

    add-int v27, v16, v3

    iget-wide v9, v2, Lv5/m$a;->q:J

    const-wide v11, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v3, v9, v11

    if-nez v3, :cond_228

    goto :goto_23d

    :cond_228
    iget-boolean v3, v2, Lv5/m$a;->r:Z

    iget-wide v11, v2, Lv5/m$a;->p:J

    sub-long/2addr v7, v11

    long-to-int v5, v7

    iget-object v7, v2, Lv5/m$a;->a:Ll5/w;

    const/16 v28, 0x0

    move/from16 v25, v3

    move/from16 v26, v5

    move-object/from16 v22, v7

    move-wide/from16 v23, v9

    invoke-interface/range {v22 .. v28}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_23d
    :goto_23d
    iget-wide v7, v2, Lv5/m$a;->j:J

    iput-wide v7, v2, Lv5/m$a;->p:J

    iget-wide v7, v2, Lv5/m$a;->l:J

    iput-wide v7, v2, Lv5/m$a;->q:J

    const/4 v3, 0x0

    iput-boolean v3, v2, Lv5/m$a;->r:Z

    const/4 v3, 0x1

    iput-boolean v3, v2, Lv5/m$a;->o:Z

    :cond_24b
    :goto_24b
    iget-boolean v3, v2, Lv5/m$a;->b:Z

    const/4 v5, 0x2

    if-eqz v3, :cond_261

    iget-object v3, v2, Lv5/m$a;->n:Lv5/m$a$a;

    iget-boolean v4, v3, Lv5/m$a$a;->b:Z

    if-eqz v4, :cond_25f

    iget v3, v3, Lv5/m$a$a;->e:I

    const/4 v4, 0x7

    if-eq v3, v4, :cond_25d

    if-ne v3, v5, :cond_25f

    :cond_25d
    const/4 v3, 0x1

    goto :goto_260

    :cond_25f
    const/4 v3, 0x0

    :goto_260
    move v4, v3

    :cond_261
    iget-boolean v3, v2, Lv5/m$a;->r:Z

    iget v7, v2, Lv5/m$a;->i:I

    const/4 v8, 0x5

    if-eq v7, v8, :cond_270

    if-eqz v4, :cond_26e

    const/4 v10, 0x1

    if-ne v7, v10, :cond_26e

    goto :goto_270

    :cond_26e
    const/4 v4, 0x0

    goto :goto_271

    :cond_270
    :goto_270
    const/4 v4, 0x1

    :goto_271
    or-int/2addr v3, v4

    iput-boolean v3, v2, Lv5/m$a;->r:Z

    if-eqz v3, :cond_279

    const/4 v3, 0x0

    iput-boolean v3, v0, Lv5/m;->n:Z

    :cond_279
    iget-wide v2, v0, Lv5/m;->m:J

    iget-boolean v4, v0, Lv5/m;->l:Z

    if-eqz v4, :cond_285

    iget-object v4, v0, Lv5/m;->k:Lv5/m$a;

    iget-boolean v4, v4, Lv5/m$a;->c:Z

    if-eqz v4, :cond_28b

    :cond_285
    invoke-virtual {v13, v6}, Lv5/r;->d(I)V

    invoke-virtual {v14, v6}, Lv5/r;->d(I)V

    :cond_28b
    invoke-virtual {v1, v6}, Lv5/r;->d(I)V

    iget-object v1, v0, Lv5/m;->k:Lv5/m$a;

    iput v6, v1, Lv5/m$a;->i:I

    iput-wide v2, v1, Lv5/m$a;->l:J

    move-wide/from16 v2, v20

    iput-wide v2, v1, Lv5/m$a;->j:J

    iget-boolean v2, v1, Lv5/m$a;->b:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_29f

    if-eq v6, v3, :cond_2a9

    :cond_29f
    iget-boolean v2, v1, Lv5/m$a;->c:Z

    if-eqz v2, :cond_2bb

    if-eq v6, v8, :cond_2a9

    if-eq v6, v3, :cond_2a9

    if-ne v6, v5, :cond_2bb

    :cond_2a9
    iget-object v2, v1, Lv5/m$a;->m:Lv5/m$a$a;

    iget-object v3, v1, Lv5/m$a;->n:Lv5/m$a$a;

    iput-object v3, v1, Lv5/m$a;->m:Lv5/m$a$a;

    iput-object v2, v1, Lv5/m$a;->n:Lv5/m$a$a;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lv5/m$a$a;->b:Z

    iput-boolean v3, v2, Lv5/m$a$a;->a:Z

    iput v3, v1, Lv5/m$a;->h:I

    const/4 v3, 0x1

    iput-boolean v3, v1, Lv5/m$a;->k:Z

    :cond_2bb
    move/from16 v3, v17

    move-object/from16 v4, v18

    move/from16 v2, v19

    goto/16 :goto_24
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 7

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/m;->i:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lv5/m;->j:Ll5/w;

    new-instance v1, Lv5/m$a;

    iget-boolean v2, p0, Lv5/m;->b:Z

    iget-boolean v3, p0, Lv5/m;->c:Z

    invoke-direct {v1, v0, v2, v3}, Lv5/m$a;-><init>(Ll5/w;ZZ)V

    iput-object v1, p0, Lv5/m;->k:Lv5/m$a;

    iget-object v0, p0, Lv5/m;->a:Lv5/z;

    invoke-virtual {v0, p1, p2}, Lv5/z;->a(Ll5/j;Lv5/d0$c;)V

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 7

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, p2, v0

    if-eqz v2, :cond_b

    iput-wide p2, p0, Lv5/m;->m:J

    :cond_b
    iget-boolean p2, p0, Lv5/m;->n:Z

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    or-int/2addr p1, p2

    iput-boolean p1, p0, Lv5/m;->n:Z

    return-void
.end method

###### Class v5.m.a (v5.m$a)
.class public final Lv5/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lv5/m$a$a;
    }
.end annotation


# instance fields
.field public final a:Ll5/w;

.field public final b:Z

.field public final c:Z

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ld7/t$b;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ld7/t$a;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lb5/l;

.field public g:[B

.field public h:I

.field public i:I

.field public j:J

.field public k:Z

.field public l:J

.field public m:Lv5/m$a$a;

.field public n:Lv5/m$a$a;

.field public o:Z

.field public p:J

.field public q:J

.field public r:Z


# direct methods
.method public constructor <init>(Ll5/w;ZZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/m$a;->a:Ll5/w;

    iput-boolean p2, p0, Lv5/m$a;->b:Z

    iput-boolean p3, p0, Lv5/m$a;->c:Z

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lv5/m$a;->d:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lv5/m$a;->e:Landroid/util/SparseArray;

    new-instance p1, Lv5/m$a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/m$a;->m:Lv5/m$a$a;

    new-instance p1, Lv5/m$a$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/m$a;->n:Lv5/m$a$a;

    const/16 p1, 0x80

    new-array p1, p1, [B

    iput-object p1, p0, Lv5/m$a;->g:[B

    new-instance p2, Lb5/l;

    const/4 p3, 0x0

    invoke-direct {p2, p1, p3, p3}, Lb5/l;-><init>([BII)V

    iput-object p2, p0, Lv5/m$a;->f:Lb5/l;

    iput-boolean p3, p0, Lv5/m$a;->k:Z

    iput-boolean p3, p0, Lv5/m$a;->o:Z

    iget-object p1, p0, Lv5/m$a;->n:Lv5/m$a$a;

    iput-boolean p3, p1, Lv5/m$a$a;->b:Z

    iput-boolean p3, p1, Lv5/m$a$a;->a:Z

    return-void
.end method

###### Class v5.m.a.C0377a (v5.m$a$a)
.class public final Lv5/m$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Z

.field public c:Ld7/t$b;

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
