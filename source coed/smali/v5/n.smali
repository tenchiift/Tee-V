###### Class v5.n (v5.n)
.class public final Lv5/n;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Lv5/z;

.field public b:Ljava/lang/String;

.field public c:Ll5/w;

.field public d:Lv5/n$a;

.field public e:Z

.field public final f:[Z

.field public final g:Lv5/r;

.field public final h:Lv5/r;

.field public final i:Lv5/r;

.field public final j:Lv5/r;

.field public final k:Lv5/r;

.field public l:J

.field public m:J

.field public final n:Ld7/x;


# direct methods
.method public constructor <init>(Lv5/z;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/n;->a:Lv5/z;

    const/4 p1, 0x3

    new-array p1, p1, [Z

    iput-object p1, p0, Lv5/n;->f:[Z

    new-instance p1, Lv5/r;

    const/16 v0, 0x20

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/n;->g:Lv5/r;

    new-instance p1, Lv5/r;

    const/16 v0, 0x21

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/n;->h:Lv5/r;

    new-instance p1, Lv5/r;

    const/16 v0, 0x22

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/n;->i:Lv5/r;

    new-instance p1, Lv5/r;

    const/16 v0, 0x27

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/n;->j:Lv5/r;

    new-instance p1, Lv5/r;

    const/16 v0, 0x28

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/n;->k:Lv5/r;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/n;->m:J

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/n;->n:Ld7/x;

    return-void
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 7
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sampleReader"
        }
    .end annotation

    iget-object v0, p0, Lv5/n;->d:Lv5/n$a;

    iget-boolean v1, v0, Lv5/n$a;->f:Z

    if-eqz v1, :cond_21

    add-int/lit8 v1, p1, 0x2

    iget v2, v0, Lv5/n$a;->d:I

    sub-int/2addr v1, v2

    if-ge v1, p3, :cond_1c

    aget-byte v1, p2, v1

    and-int/lit16 v1, v1, 0x80

    const/4 v2, 0x0

    if-eqz v1, :cond_16

    const/4 v1, 0x1

    goto :goto_17

    :cond_16
    const/4 v1, 0x0

    :goto_17
    iput-boolean v1, v0, Lv5/n$a;->g:Z

    iput-boolean v2, v0, Lv5/n$a;->f:Z

    goto :goto_21

    :cond_1c
    sub-int v1, p3, p1

    add-int/2addr v1, v2

    iput v1, v0, Lv5/n$a;->d:I

    :cond_21
    :goto_21
    iget-boolean v0, p0, Lv5/n;->e:Z

    if-nez v0, :cond_34

    iget-object v0, p0, Lv5/n;->g:Lv5/r;

    invoke-virtual {v0, p1, p2, p3}, Lv5/r;->a(I[BI)V

    iget-object v0, p0, Lv5/n;->h:Lv5/r;

    invoke-virtual {v0, p1, p2, p3}, Lv5/r;->a(I[BI)V

    iget-object v0, p0, Lv5/n;->i:Lv5/r;

    invoke-virtual {v0, p1, p2, p3}, Lv5/r;->a(I[BI)V

    :cond_34
    iget-object v0, p0, Lv5/n;->j:Lv5/r;

    invoke-virtual {v0, p1, p2, p3}, Lv5/r;->a(I[BI)V

    iget-object v0, p0, Lv5/n;->k:Lv5/r;

    invoke-virtual {v0, p1, p2, p3}, Lv5/r;->a(I[BI)V

    return-void
.end method

.method public final b()V
    .registers 3

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lv5/n;->l:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/n;->m:J

    iget-object v0, p0, Lv5/n;->f:[Z

    invoke-static {v0}, Ld7/t;->a([Z)V

    iget-object v0, p0, Lv5/n;->g:Lv5/r;

    invoke-virtual {v0}, Lv5/r;->c()V

    iget-object v0, p0, Lv5/n;->h:Lv5/r;

    invoke-virtual {v0}, Lv5/r;->c()V

    iget-object v0, p0, Lv5/n;->i:Lv5/r;

    invoke-virtual {v0}, Lv5/r;->c()V

    iget-object v0, p0, Lv5/n;->j:Lv5/r;

    invoke-virtual {v0}, Lv5/r;->c()V

    iget-object v0, p0, Lv5/n;->k:Lv5/r;

    invoke-virtual {v0}, Lv5/r;->c()V

    iget-object v0, p0, Lv5/n;->d:Lv5/n$a;

    if-eqz v0, :cond_38

    const/4 v1, 0x0

    iput-boolean v1, v0, Lv5/n$a;->f:Z

    iput-boolean v1, v0, Lv5/n$a;->g:Z

    iput-boolean v1, v0, Lv5/n$a;->h:Z

    iput-boolean v1, v0, Lv5/n$a;->i:Z

    iput-boolean v1, v0, Lv5/n$a;->j:Z

    :cond_38
    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 39

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/n;->c:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    sget v2, Ld7/j0;->a:I

    :goto_b
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    if-lez v2, :cond_45b

    iget v2, v1, Ld7/x;->b:I

    iget v3, v1, Ld7/x;->c:I

    iget-object v4, v1, Ld7/x;->a:[B

    iget-wide v5, v0, Lv5/n;->l:J

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lv5/n;->l:J

    iget-object v5, v0, Lv5/n;->c:Ll5/w;

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    invoke-interface {v5, v6, v1}, Ll5/w;->a(ILd7/x;)V

    :goto_2a
    if-ge v2, v3, :cond_457

    iget-object v5, v0, Lv5/n;->f:[Z

    invoke-static {v4, v2, v3, v5}, Ld7/t;->b([BII[Z)I

    move-result v5

    if-ne v5, v3, :cond_38

    invoke-virtual {v0, v2, v4, v3}, Lv5/n;->a(I[BI)V

    return-void

    :cond_38
    add-int/lit8 v6, v5, 0x3

    aget-byte v7, v4, v6

    and-int/lit8 v7, v7, 0x7e

    const/4 v8, 0x1

    shr-int/2addr v7, v8

    sub-int v9, v5, v2

    if-lez v9, :cond_47

    invoke-virtual {v0, v2, v4, v5}, Lv5/n;->a(I[BI)V

    :cond_47
    sub-int v15, v3, v5

    iget-wide v10, v0, Lv5/n;->l:J

    int-to-long v12, v15

    sub-long/2addr v10, v12

    if-gez v9, :cond_51

    neg-int v5, v9

    goto :goto_52

    :cond_51
    const/4 v5, 0x0

    :goto_52
    iget-wide v12, v0, Lv5/n;->m:J

    iget-object v9, v0, Lv5/n;->a:Lv5/z;

    iget-object v9, v9, Lv5/z;->b:[Ll5/w;

    iget-object v14, v0, Lv5/n;->d:Lv5/n$a;

    iget-boolean v8, v0, Lv5/n;->e:Z

    iget-boolean v2, v14, Lv5/n$a;->j:Z

    const-wide v18, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_71

    iget-boolean v2, v14, Lv5/n$a;->g:Z

    if-eqz v2, :cond_71

    iget-boolean v2, v14, Lv5/n$a;->c:Z

    iput-boolean v2, v14, Lv5/n$a;->m:Z

    const/4 v2, 0x0

    iput-boolean v2, v14, Lv5/n$a;->j:Z

    goto :goto_b4

    :cond_71
    iget-boolean v2, v14, Lv5/n$a;->h:Z

    if-nez v2, :cond_79

    iget-boolean v2, v14, Lv5/n$a;->g:Z

    if-eqz v2, :cond_b4

    :cond_79
    if-eqz v8, :cond_a5

    iget-boolean v2, v14, Lv5/n$a;->i:Z

    if-eqz v2, :cond_a5

    iget-wide v1, v14, Lv5/n$a;->b:J

    move-wide/from16 v20, v1

    sub-long v1, v10, v20

    long-to-int v2, v1

    add-int v27, v15, v2

    iget-wide v1, v14, Lv5/n$a;->l:J

    cmp-long v8, v1, v18

    if-nez v8, :cond_8f

    goto :goto_a5

    :cond_8f
    iget-boolean v8, v14, Lv5/n$a;->m:Z

    move-wide/from16 v23, v1

    iget-wide v1, v14, Lv5/n$a;->k:J

    sub-long v1, v20, v1

    long-to-int v2, v1

    iget-object v1, v14, Lv5/n$a;->a:Ll5/w;

    const/16 v28, 0x0

    move-object/from16 v22, v1

    move/from16 v26, v2

    move/from16 v25, v8

    invoke-interface/range {v22 .. v28}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_a5
    :goto_a5
    iget-wide v1, v14, Lv5/n$a;->b:J

    iput-wide v1, v14, Lv5/n$a;->k:J

    iget-wide v1, v14, Lv5/n$a;->e:J

    iput-wide v1, v14, Lv5/n$a;->l:J

    iget-boolean v1, v14, Lv5/n$a;->c:Z

    iput-boolean v1, v14, Lv5/n$a;->m:Z

    const/4 v1, 0x1

    iput-boolean v1, v14, Lv5/n$a;->i:Z

    :cond_b4
    :goto_b4
    iget-boolean v1, v0, Lv5/n;->e:Z

    iget-object v8, v0, Lv5/n;->g:Lv5/r;

    iget-object v14, v0, Lv5/n;->h:Lv5/r;

    iget-object v2, v0, Lv5/n;->i:Lv5/r;

    move/from16 v16, v1

    if-nez v16, :cond_377

    invoke-virtual {v8, v5}, Lv5/r;->b(I)Z

    invoke-virtual {v14, v5}, Lv5/r;->b(I)Z

    invoke-virtual {v2, v5}, Lv5/r;->b(I)Z

    const/16 v16, 0x5

    iget-boolean v1, v8, Lv5/r;->c:Z

    if-eqz v1, :cond_36a

    iget-boolean v1, v14, Lv5/r;->c:Z

    if-eqz v1, :cond_36a

    iget-boolean v1, v2, Lv5/r;->c:Z

    if-eqz v1, :cond_36a

    iget-object v1, v0, Lv5/n;->c:Ll5/w;

    move/from16 v21, v3

    iget-object v3, v0, Lv5/n;->b:Ljava/lang/String;

    move-object/from16 v22, v4

    iget v4, v8, Lv5/r;->e:I

    move/from16 v23, v6

    iget v6, v14, Lv5/r;->e:I

    add-int/2addr v6, v4

    move/from16 v24, v6

    iget v6, v2, Lv5/r;->e:I

    add-int v6, v24, v6

    new-array v6, v6, [B

    move/from16 v24, v15

    iget-object v15, v8, Lv5/r;->d:[B

    move/from16 v25, v7

    const/4 v7, 0x0

    invoke-static {v15, v7, v6, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, v14, Lv5/r;->d:[B

    iget v15, v8, Lv5/r;->e:I

    move-wide/from16 v26, v10

    iget v10, v14, Lv5/r;->e:I

    invoke-static {v4, v7, v6, v15, v10}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, v2, Lv5/r;->d:[B

    iget v10, v8, Lv5/r;->e:I

    iget v11, v14, Lv5/r;->e:I

    add-int/2addr v10, v11

    iget v11, v2, Lv5/r;->e:I

    invoke-static {v4, v7, v6, v10, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v4, Lb5/l;

    iget-object v10, v14, Lv5/r;->d:[B

    iget v11, v14, Lv5/r;->e:I

    invoke-direct {v4, v10, v7, v11}, Lb5/l;-><init>([BII)V

    const/16 v7, 0x2c

    invoke-virtual {v4, v7}, Lb5/l;->l(I)V

    const/4 v7, 0x3

    invoke-virtual {v4, v7}, Lb5/l;->f(I)I

    move-result v10

    invoke-virtual {v4}, Lb5/l;->k()V

    const/16 v11, 0x58

    invoke-virtual {v4, v11}, Lb5/l;->l(I)V

    const/16 v11, 0x8

    invoke-virtual {v4, v11}, Lb5/l;->l(I)V

    const/4 v11, 0x0

    const/4 v15, 0x0

    :goto_131
    if-ge v15, v10, :cond_146

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v29

    if-eqz v29, :cond_13b

    add-int/lit8 v11, v11, 0x59

    :cond_13b
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v29

    if-eqz v29, :cond_143

    add-int/lit8 v11, v11, 0x8

    :cond_143
    add-int/lit8 v15, v15, 0x1

    goto :goto_131

    :cond_146
    invoke-virtual {v4, v11}, Lb5/l;->l(I)V

    const/4 v11, 0x2

    if-lez v10, :cond_153

    rsub-int/lit8 v15, v10, 0x8

    mul-int/lit8 v15, v15, 0x2

    invoke-virtual {v4, v15}, Lb5/l;->l(I)V

    :cond_153
    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v15

    if-ne v15, v7, :cond_15f

    invoke-virtual {v4}, Lb5/l;->k()V

    :cond_15f
    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v29

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v30

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v31

    if-eqz v31, :cond_199

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v31

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v32

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v33

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v34

    const/4 v7, 0x1

    if-eq v15, v7, :cond_186

    if-ne v15, v11, :cond_183

    goto :goto_186

    :cond_183
    const/16 v36, 0x1

    goto :goto_188

    :cond_186
    :goto_186
    const/16 v36, 0x2

    :goto_188
    if-ne v15, v7, :cond_18c

    const/4 v7, 0x2

    goto :goto_18d

    :cond_18c
    const/4 v7, 0x1

    :goto_18d
    add-int v31, v31, v32

    mul-int v31, v31, v36

    sub-int v29, v29, v31

    add-int v33, v33, v34

    mul-int v33, v33, v7

    sub-int v30, v30, v33

    :cond_199
    move/from16 v7, v29

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v15

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v29

    if-eqz v29, :cond_1ae

    const/16 v29, 0x0

    goto :goto_1b0

    :cond_1ae
    move/from16 v29, v10

    :goto_1b0
    move/from16 v11, v29

    :goto_1b2
    if-gt v11, v10, :cond_1c0

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    add-int/lit8 v11, v11, 0x1

    goto :goto_1b2

    :cond_1c0
    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v10

    const/4 v11, 0x4

    if-eqz v10, :cond_227

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v10

    if-eqz v10, :cond_227

    const/4 v10, 0x0

    :goto_1e0
    if-ge v10, v11, :cond_227

    move-object/from16 v32, v6

    const/4 v11, 0x0

    const/16 v29, 0x4

    :goto_1e7
    const/4 v6, 0x6

    if-ge v11, v6, :cond_220

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-nez v6, :cond_1f7

    invoke-virtual {v4}, Lb5/l;->g()I

    move/from16 v33, v11

    :cond_1f5
    const/4 v6, 0x3

    goto :goto_218

    :cond_1f7
    shl-int/lit8 v6, v10, 0x1

    add-int/lit8 v6, v6, 0x4

    move/from16 v33, v6

    const/16 v17, 0x1

    shl-int v6, v17, v33

    move/from16 v33, v11

    const/16 v11, 0x40

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v11, 0x1

    if-le v10, v11, :cond_20f

    invoke-virtual {v4}, Lb5/l;->h()I

    :cond_20f
    const/4 v11, 0x0

    :goto_210
    if-ge v11, v6, :cond_1f5

    invoke-virtual {v4}, Lb5/l;->h()I

    add-int/lit8 v11, v11, 0x1

    goto :goto_210

    :goto_218
    if-ne v10, v6, :cond_21c

    const/4 v11, 0x3

    goto :goto_21d

    :cond_21c
    const/4 v11, 0x1

    :goto_21d
    add-int v11, v33, v11

    goto :goto_1e7

    :cond_220
    const/4 v6, 0x3

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, v32

    const/4 v11, 0x4

    goto :goto_1e0

    :cond_227
    move-object/from16 v32, v6

    const/16 v29, 0x4

    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_243

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->k()V

    :cond_243
    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v6

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v33, 0x0

    :goto_24b
    if-ge v10, v6, :cond_29c

    if-eqz v10, :cond_253

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v33

    :cond_253
    if-eqz v33, :cond_26f

    invoke-virtual {v4}, Lb5/l;->k()V

    invoke-virtual {v4}, Lb5/l;->g()I

    move/from16 v34, v6

    const/4 v6, 0x0

    :goto_25e
    if-gt v6, v11, :cond_26c

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v35

    if-eqz v35, :cond_269

    invoke-virtual {v4}, Lb5/l;->k()V

    :cond_269
    add-int/lit8 v6, v6, 0x1

    goto :goto_25e

    :cond_26c
    move/from16 v36, v10

    goto :goto_297

    :cond_26f
    move/from16 v34, v6

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v6

    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v11

    add-int v35, v6, v11

    move/from16 v36, v10

    const/4 v10, 0x0

    :goto_27e
    if-ge v10, v6, :cond_289

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->k()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_27e

    :cond_289
    const/4 v6, 0x0

    :goto_28a
    if-ge v6, v11, :cond_295

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->k()V

    add-int/lit8 v6, v6, 0x1

    goto :goto_28a

    :cond_295
    move/from16 v11, v35

    :goto_297
    add-int/lit8 v10, v36, 0x1

    move/from16 v6, v34

    goto :goto_24b

    :cond_29c
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_2b1

    const/4 v6, 0x0

    :goto_2a3
    invoke-virtual {v4}, Lb5/l;->g()I

    move-result v10

    if-ge v6, v10, :cond_2b1

    add-int/lit8 v10, v15, 0x5

    invoke-virtual {v4, v10}, Lb5/l;->l(I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2a3

    :cond_2b1
    const/4 v6, 0x2

    invoke-virtual {v4, v6}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    const/16 v10, 0x18

    if-eqz v6, :cond_328

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_2f0

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Lb5/l;->f(I)I

    move-result v6

    const/16 v15, 0xff

    if-ne v6, v15, :cond_2e0

    const/16 v15, 0x10

    invoke-virtual {v4, v15}, Lb5/l;->f(I)I

    move-result v6

    invoke-virtual {v4, v15}, Lb5/l;->f(I)I

    move-result v11

    if-eqz v6, :cond_2f0

    if-eqz v11, :cond_2f0

    int-to-float v6, v6

    int-to-float v11, v11

    div-float v11, v6, v11

    goto :goto_2f2

    :cond_2e0
    const/16 v11, 0x11

    if-ge v6, v11, :cond_2e9

    sget-object v11, Ld7/t;->b:[F

    aget v11, v11, v6

    goto :goto_2f2

    :cond_2e9
    const-string v11, "H265Reader"

    const-string v15, "Unexpected aspect_ratio_idc value: "

    invoke-static {v6, v15, v11}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2f0
    const/high16 v11, 0x3f800000    # 1.0f

    :goto_2f2
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_2fb

    invoke-virtual {v4}, Lb5/l;->k()V

    :cond_2fb
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_30e

    const/4 v6, 0x4

    invoke-virtual {v4, v6}, Lb5/l;->l(I)V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_30e

    invoke-virtual {v4, v10}, Lb5/l;->l(I)V

    :cond_30e
    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_31a

    invoke-virtual {v4}, Lb5/l;->g()I

    invoke-virtual {v4}, Lb5/l;->g()I

    :cond_31a
    invoke-virtual {v4}, Lb5/l;->k()V

    invoke-virtual {v4}, Lb5/l;->e()Z

    move-result v6

    if-eqz v6, :cond_325

    mul-int/lit8 v30, v30, 0x2

    :cond_325
    move/from16 v6, v30

    goto :goto_32c

    :cond_328
    move/from16 v6, v30

    const/high16 v11, 0x3f800000    # 1.0f

    :goto_32c
    iget-object v15, v14, Lv5/r;->d:[B

    iget v10, v14, Lv5/r;->e:I

    iput-object v15, v4, Lb5/l;->b:[B

    const/4 v15, 0x0

    iput v15, v4, Lb5/l;->d:I

    iput v10, v4, Lb5/l;->c:I

    iput v15, v4, Lb5/l;->e:I

    invoke-virtual {v4}, Lb5/l;->a()V

    const/16 v10, 0x18

    invoke-virtual {v4, v10}, Lb5/l;->l(I)V

    invoke-static {v4}, Ld7/c;->b(Lb5/l;)Ljava/lang/String;

    move-result-object v4

    new-instance v10, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v10}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v3, v10, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v3, "video/hevc"

    iput-object v3, v10, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v4, v10, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iput v7, v10, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v6, v10, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v11, v10, Lcom/google/android/exoplayer2/Format$b;->t:F

    invoke-static/range {v32 .. v32}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v10, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v10}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v1, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lv5/n;->e:Z

    goto :goto_385

    :cond_36a
    move/from16 v21, v3

    move-object/from16 v22, v4

    move/from16 v23, v6

    move/from16 v25, v7

    move-wide/from16 v26, v10

    move/from16 v24, v15

    goto :goto_385

    :cond_377
    move/from16 v21, v3

    move-object/from16 v22, v4

    move/from16 v23, v6

    move/from16 v25, v7

    move-wide/from16 v26, v10

    move/from16 v24, v15

    const/16 v16, 0x5

    :goto_385
    iget-object v1, v0, Lv5/n;->j:Lv5/r;

    invoke-virtual {v1, v5}, Lv5/r;->b(I)Z

    move-result v3

    iget-object v4, v0, Lv5/n;->n:Ld7/x;

    if-eqz v3, :cond_3a3

    iget-object v3, v1, Lv5/r;->d:[B

    iget v6, v1, Lv5/r;->e:I

    invoke-static {v6, v3}, Ld7/t;->d(I[B)I

    move-result v3

    iget-object v6, v1, Lv5/r;->d:[B

    invoke-virtual {v4, v3, v6}, Ld7/x;->y(I[B)V

    const/4 v3, 0x5

    invoke-virtual {v4, v3}, Ld7/x;->B(I)V

    invoke-static {v12, v13, v4, v9}, Ll5/b;->a(JLd7/x;[Ll5/w;)V

    :cond_3a3
    iget-object v3, v0, Lv5/n;->k:Lv5/r;

    invoke-virtual {v3, v5}, Lv5/r;->b(I)Z

    move-result v5

    if-eqz v5, :cond_3bf

    iget-object v5, v3, Lv5/r;->d:[B

    iget v6, v3, Lv5/r;->e:I

    invoke-static {v6, v5}, Ld7/t;->d(I[B)I

    move-result v5

    iget-object v6, v3, Lv5/r;->d:[B

    invoke-virtual {v4, v5, v6}, Ld7/x;->y(I[B)V

    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Ld7/x;->B(I)V

    invoke-static {v12, v13, v4, v9}, Ll5/b;->a(JLd7/x;[Ll5/w;)V

    :cond_3bf
    iget-wide v4, v0, Lv5/n;->m:J

    iget-object v6, v0, Lv5/n;->d:Lv5/n$a;

    iget-boolean v7, v0, Lv5/n;->e:Z

    const/4 v15, 0x0

    iput-boolean v15, v6, Lv5/n$a;->g:Z

    iput-boolean v15, v6, Lv5/n$a;->h:Z

    iput-wide v4, v6, Lv5/n$a;->e:J

    iput v15, v6, Lv5/n$a;->d:I

    move-wide/from16 v10, v26

    iput-wide v10, v6, Lv5/n$a;->b:J

    const/16 v4, 0x20

    move/from16 v5, v25

    if-lt v5, v4, :cond_3dc

    const/16 v9, 0x28

    if-ne v5, v9, :cond_3e0

    :cond_3dc
    move-object v7, v14

    const/4 v11, 0x1

    const/4 v15, 0x0

    goto :goto_421

    :cond_3e0
    iget-boolean v9, v6, Lv5/n$a;->i:Z

    if-eqz v9, :cond_40d

    iget-boolean v9, v6, Lv5/n$a;->j:Z

    if-nez v9, :cond_40d

    if-eqz v7, :cond_408

    move-wide/from16 v26, v10

    iget-wide v11, v6, Lv5/n$a;->l:J

    cmp-long v7, v11, v18

    if-nez v7, :cond_3f3

    goto :goto_408

    :cond_3f3
    iget-boolean v13, v6, Lv5/n$a;->m:Z

    iget-wide v9, v6, Lv5/n$a;->k:J

    sub-long v9, v26, v9

    long-to-int v7, v9

    iget-object v10, v6, Lv5/n$a;->a:Ll5/w;

    const/16 v16, 0x0

    move-object v15, v14

    move v14, v7

    move-object v7, v15

    move/from16 v15, v24

    invoke-interface/range {v10 .. v16}, Ll5/w;->d(JIIILl5/w$a;)V

    :goto_406
    const/4 v15, 0x0

    goto :goto_40a

    :cond_408
    :goto_408
    move-object v7, v14

    goto :goto_406

    :goto_40a
    iput-boolean v15, v6, Lv5/n$a;->i:Z

    goto :goto_40f

    :cond_40d
    move-object v7, v14

    const/4 v15, 0x0

    :goto_40f
    if-gt v4, v5, :cond_415

    const/16 v4, 0x23

    if-le v5, v4, :cond_419

    :cond_415
    const/16 v4, 0x27

    if-ne v5, v4, :cond_424

    :cond_419
    iget-boolean v4, v6, Lv5/n$a;->j:Z

    const/4 v11, 0x1

    xor-int/2addr v4, v11

    iput-boolean v4, v6, Lv5/n$a;->h:Z

    iput-boolean v11, v6, Lv5/n$a;->j:Z

    :goto_421
    const/16 v4, 0x10

    goto :goto_426

    :cond_424
    const/4 v11, 0x1

    goto :goto_421

    :goto_426
    if-lt v5, v4, :cond_42e

    const/16 v4, 0x15

    if-gt v5, v4, :cond_42e

    const/4 v4, 0x1

    goto :goto_42f

    :cond_42e
    const/4 v4, 0x0

    :goto_42f
    iput-boolean v4, v6, Lv5/n$a;->c:Z

    if-nez v4, :cond_437

    const/16 v4, 0x9

    if-gt v5, v4, :cond_438

    :cond_437
    const/4 v15, 0x1

    :cond_438
    iput-boolean v15, v6, Lv5/n$a;->f:Z

    iget-boolean v4, v0, Lv5/n;->e:Z

    if-nez v4, :cond_447

    invoke-virtual {v8, v5}, Lv5/r;->d(I)V

    invoke-virtual {v7, v5}, Lv5/r;->d(I)V

    invoke-virtual {v2, v5}, Lv5/r;->d(I)V

    :cond_447
    invoke-virtual {v1, v5}, Lv5/r;->d(I)V

    invoke-virtual {v3, v5}, Lv5/r;->d(I)V

    move-object/from16 v1, p1

    move/from16 v3, v21

    move-object/from16 v4, v22

    move/from16 v2, v23

    goto/16 :goto_2a

    :cond_457
    move-object/from16 v1, p1

    goto/16 :goto_b

    :cond_45b
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/n;->b:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lv5/n;->c:Ll5/w;

    new-instance v1, Lv5/n$a;

    invoke-direct {v1, v0}, Lv5/n$a;-><init>(Ll5/w;)V

    iput-object v1, p0, Lv5/n;->d:Lv5/n$a;

    iget-object v0, p0, Lv5/n;->a:Lv5/z;

    invoke-virtual {v0, p1, p2}, Lv5/z;->a(Ll5/j;Lv5/d0$c;)V

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 6

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_b

    iput-wide p2, p0, Lv5/n;->m:J

    :cond_b
    return-void
.end method

###### Class v5.n.a (v5.n$a)
.class public final Lv5/n$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll5/w;

.field public b:J

.field public c:Z

.field public d:I

.field public e:J

.field public f:Z

.field public g:Z

.field public h:Z

.field public i:Z

.field public j:Z

.field public k:J

.field public l:J

.field public m:Z


# direct methods
.method public constructor <init>(Ll5/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/n$a;->a:Ll5/w;

    return-void
.end method
