###### Class v5.l (v5.l)
.class public final Lv5/l;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# static fields
.field public static final l:[F


# instance fields
.field public final a:Lv5/e0;

.field public final b:Ld7/x;

.field public final c:[Z

.field public final d:Lv5/l$a;

.field public final e:Lv5/r;

.field public f:Lv5/l$b;

.field public g:J

.field public h:Ljava/lang/String;

.field public i:Ll5/w;

.field public j:Z

.field public k:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_a

    sput-object v0, Lv5/l;->l:[F

    return-void

    nop

    :array_a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f8ba2e9
        0x3f68ba2f
        0x3fba2e8c
        0x3f9b26ca
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Lv5/e0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/l;->a:Lv5/e0;

    const/4 p1, 0x4

    new-array p1, p1, [Z

    iput-object p1, p0, Lv5/l;->c:[Z

    new-instance p1, Lv5/l$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v0, v0, [B

    iput-object v0, p1, Lv5/l$a;->e:[B

    iput-object p1, p0, Lv5/l;->d:Lv5/l$a;

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/l;->k:J

    new-instance p1, Lv5/r;

    const/16 v0, 0xb2

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/l;->e:Lv5/r;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/l;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    iget-object v0, p0, Lv5/l;->c:[Z

    invoke-static {v0}, Ld7/t;->a([Z)V

    iget-object v0, p0, Lv5/l;->d:Lv5/l$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lv5/l$a;->a:Z

    iput v1, v0, Lv5/l$a;->c:I

    iput v1, v0, Lv5/l$a;->b:I

    iget-object v0, p0, Lv5/l;->f:Lv5/l$b;

    if-eqz v0, :cond_1b

    iput-boolean v1, v0, Lv5/l$b;->b:Z

    iput-boolean v1, v0, Lv5/l$b;->c:Z

    iput-boolean v1, v0, Lv5/l$b;->d:Z

    const/4 v1, -0x1

    iput v1, v0, Lv5/l$b;->e:I

    :cond_1b
    iget-object v0, p0, Lv5/l;->e:Lv5/r;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lv5/r;->c()V

    :cond_22
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lv5/l;->g:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/l;->k:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/l;->f:Lv5/l$b;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget-object v2, v0, Lv5/l;->i:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget v2, v1, Ld7/x;->b:I

    iget v3, v1, Ld7/x;->c:I

    iget-object v4, v1, Ld7/x;->a:[B

    iget-wide v5, v0, Lv5/l;->g:J

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lv5/l;->g:J

    iget-object v5, v0, Lv5/l;->i:Ll5/w;

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    invoke-interface {v5, v6, v1}, Ll5/w;->a(ILd7/x;)V

    :goto_27
    iget-object v5, v0, Lv5/l;->c:[Z

    invoke-static {v4, v2, v3, v5}, Ld7/t;->b([BII[Z)I

    move-result v5

    iget-object v6, v0, Lv5/l;->d:Lv5/l$a;

    iget-object v7, v0, Lv5/l;->e:Lv5/r;

    if-ne v5, v3, :cond_45

    iget-boolean v1, v0, Lv5/l;->j:Z

    if-nez v1, :cond_3a

    invoke-virtual {v6, v2, v4, v3}, Lv5/l$a;->a(I[BI)V

    :cond_3a
    iget-object v1, v0, Lv5/l;->f:Lv5/l$b;

    invoke-virtual {v1, v2, v4, v3}, Lv5/l$b;->a(I[BI)V

    if-eqz v7, :cond_44

    invoke-virtual {v7, v2, v4, v3}, Lv5/r;->a(I[BI)V

    :cond_44
    return-void

    :cond_45
    iget-object v8, v1, Ld7/x;->a:[B

    add-int/lit8 v9, v5, 0x3

    aget-byte v8, v8, v9

    and-int/lit16 v10, v8, 0xff

    sub-int v11, v5, v2

    iget-boolean v12, v0, Lv5/l;->j:Z

    if-nez v12, :cond_1e9

    if-lez v11, :cond_58

    invoke-virtual {v6, v2, v4, v5}, Lv5/l$a;->a(I[BI)V

    :cond_58
    if-gez v11, :cond_5c

    neg-int v12, v11

    goto :goto_5d

    :cond_5c
    const/4 v12, 0x0

    :goto_5d
    iget v15, v6, Lv5/l$a;->b:I

    if-eqz v15, :cond_1d4

    const-string v13, "H263Reader"

    const-string v14, "Unexpected start code value"

    move/from16 v16, v3

    const/4 v3, 0x1

    if-eq v15, v3, :cond_1bf

    const/4 v3, 0x2

    if-eq v15, v3, :cond_1aa

    const/4 v3, 0x4

    move/from16 v17, v9

    const/4 v9, 0x3

    if-eq v15, v9, :cond_191

    if-ne v15, v3, :cond_18b

    const/16 v8, 0xb3

    if-eq v10, v8, :cond_81

    const/16 v8, 0xb5

    if-ne v10, v8, :cond_7e

    goto :goto_81

    :cond_7e
    const/4 v8, 0x0

    goto/16 :goto_1e2

    :cond_81
    :goto_81
    iget v8, v6, Lv5/l$a;->c:I

    sub-int/2addr v8, v12

    iput v8, v6, Lv5/l$a;->c:I

    const/4 v8, 0x0

    iput-boolean v8, v6, Lv5/l$a;->a:Z

    iget-object v8, v0, Lv5/l;->i:Ll5/w;

    iget v9, v6, Lv5/l$a;->d:I

    iget-object v12, v0, Lv5/l;->h:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v14, v6, Lv5/l$a;->e:[B

    iget v6, v6, Lv5/l$a;->c:I

    invoke-static {v14, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v6

    new-instance v14, Ld7/w;

    array-length v15, v6

    invoke-direct {v14, v6, v15}, Ld7/w;-><init>([BI)V

    invoke-virtual {v14, v9}, Ld7/w;->m(I)V

    invoke-virtual {v14, v3}, Ld7/w;->m(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    const/16 v9, 0x8

    invoke-virtual {v14, v9}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->e()Z

    move-result v15

    if-eqz v15, :cond_bb

    invoke-virtual {v14, v3}, Ld7/w;->l(I)V

    const/4 v15, 0x3

    invoke-virtual {v14, v15}, Ld7/w;->l(I)V

    :cond_bb
    invoke-virtual {v14, v3}, Ld7/w;->f(I)I

    move-result v3

    const-string v15, "Invalid aspect ratio"

    move-object/from16 v18, v6

    const/16 v6, 0xf

    if-ne v3, v6, :cond_da

    invoke-virtual {v14, v9}, Ld7/w;->f(I)I

    move-result v3

    invoke-virtual {v14, v9}, Ld7/w;->f(I)I

    move-result v9

    if-nez v9, :cond_d5

    invoke-static {v13, v15}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_e5

    :cond_d5
    int-to-float v3, v3

    int-to-float v9, v9

    div-float v15, v3, v9

    goto :goto_e7

    :cond_da
    const/4 v9, 0x7

    if-ge v3, v9, :cond_e2

    sget-object v9, Lv5/l;->l:[F

    aget v15, v9, v3

    goto :goto_e7

    :cond_e2
    invoke-static {v13, v15}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :goto_e5
    const/high16 v15, 0x3f800000    # 1.0f

    :goto_e7
    invoke-virtual {v14}, Ld7/w;->e()Z

    move-result v3

    if-eqz v3, :cond_11f

    const/4 v3, 0x2

    invoke-virtual {v14, v3}, Ld7/w;->l(I)V

    const/4 v3, 0x1

    invoke-virtual {v14, v3}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->e()Z

    move-result v3

    if-eqz v3, :cond_11f

    invoke-virtual {v14, v6}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14, v6}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14, v6}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    const/4 v9, 0x3

    invoke-virtual {v14, v9}, Ld7/w;->l(I)V

    const/16 v3, 0xb

    invoke-virtual {v14, v3}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14, v6}, Ld7/w;->l(I)V

    invoke-virtual {v14}, Ld7/w;->k()V

    :cond_11f
    const/4 v3, 0x2

    invoke-virtual {v14, v3}, Ld7/w;->f(I)I

    move-result v3

    if-eqz v3, :cond_12b

    const-string v3, "Unhandled video object layer shape"

    invoke-static {v13, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_12b
    invoke-virtual {v14}, Ld7/w;->k()V

    const/16 v3, 0x10

    invoke-virtual {v14, v3}, Ld7/w;->f(I)I

    move-result v3

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14}, Ld7/w;->e()Z

    move-result v6

    if-eqz v6, :cond_152

    if-nez v3, :cond_145

    const-string v3, "Invalid vop_increment_time_resolution"

    invoke-static {v13, v3}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_152

    :cond_145
    add-int/lit8 v3, v3, -0x1

    const/4 v6, 0x0

    :goto_148
    if-lez v3, :cond_14f

    add-int/lit8 v6, v6, 0x1

    shr-int/lit8 v3, v3, 0x1

    goto :goto_148

    :cond_14f
    invoke-virtual {v14, v6}, Ld7/w;->l(I)V

    :cond_152
    :goto_152
    invoke-virtual {v14}, Ld7/w;->k()V

    const/16 v3, 0xd

    invoke-virtual {v14, v3}, Ld7/w;->f(I)I

    move-result v6

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14, v3}, Ld7/w;->f(I)I

    move-result v3

    invoke-virtual {v14}, Ld7/w;->k()V

    invoke-virtual {v14}, Ld7/w;->k()V

    new-instance v9, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v9}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v12, v9, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v12, "video/mp4v-es"

    iput-object v12, v9, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v6, v9, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v3, v9, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v15, v9, Lcom/google/android/exoplayer2/Format$b;->t:F

    invoke-static/range {v18 .. v18}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v9, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v9}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {v8, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    const/4 v3, 0x1

    iput-boolean v3, v0, Lv5/l;->j:Z

    goto :goto_1ed

    :cond_18b
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_191
    and-int/lit16 v8, v8, 0xf0

    const/16 v9, 0x20

    if-eq v8, v9, :cond_1a2

    invoke-static {v13, v14}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x0

    iput-boolean v8, v6, Lv5/l$a;->a:Z

    iput v8, v6, Lv5/l$a;->c:I

    iput v8, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1a2
    const/4 v8, 0x0

    iget v9, v6, Lv5/l$a;->c:I

    iput v9, v6, Lv5/l$a;->d:I

    iput v3, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1aa
    move/from16 v17, v9

    const/4 v8, 0x0

    const/16 v3, 0x1f

    if-le v10, v3, :cond_1bb

    invoke-static {v13, v14}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v8, v6, Lv5/l$a;->a:Z

    iput v8, v6, Lv5/l$a;->c:I

    iput v8, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1bb
    const/4 v9, 0x3

    iput v9, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1bf
    move/from16 v17, v9

    const/16 v3, 0xb5

    const/4 v8, 0x0

    if-eq v10, v3, :cond_1d0

    invoke-static {v13, v14}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    iput-boolean v8, v6, Lv5/l$a;->a:Z

    iput v8, v6, Lv5/l$a;->c:I

    iput v8, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1d0
    const/4 v3, 0x2

    iput v3, v6, Lv5/l$a;->b:I

    goto :goto_1e2

    :cond_1d4
    move/from16 v16, v3

    move/from16 v17, v9

    const/4 v8, 0x0

    const/16 v3, 0xb0

    if-ne v10, v3, :cond_1e2

    const/4 v3, 0x1

    iput v3, v6, Lv5/l$a;->b:I

    iput-boolean v3, v6, Lv5/l$a;->a:Z

    :cond_1e2
    :goto_1e2
    sget-object v3, Lv5/l$a;->f:[B

    const/4 v9, 0x3

    invoke-virtual {v6, v8, v3, v9}, Lv5/l$a;->a(I[BI)V

    goto :goto_1ed

    :cond_1e9
    move/from16 v16, v3

    move/from16 v17, v9

    :goto_1ed
    iget-object v3, v0, Lv5/l;->f:Lv5/l$b;

    invoke-virtual {v3, v2, v4, v5}, Lv5/l$b;->a(I[BI)V

    if-eqz v7, :cond_22b

    if-lez v11, :cond_1fb

    invoke-virtual {v7, v2, v4, v5}, Lv5/r;->a(I[BI)V

    const/4 v2, 0x0

    goto :goto_1fc

    :cond_1fb
    neg-int v2, v11

    :goto_1fc
    invoke-virtual {v7, v2}, Lv5/r;->b(I)Z

    move-result v2

    if-eqz v2, :cond_21a

    iget-object v2, v7, Lv5/r;->d:[B

    iget v3, v7, Lv5/r;->e:I

    invoke-static {v3, v2}, Ld7/t;->d(I[B)I

    move-result v2

    sget v3, Ld7/j0;->a:I

    iget-object v3, v7, Lv5/r;->d:[B

    iget-object v6, v0, Lv5/l;->b:Ld7/x;

    invoke-virtual {v6, v2, v3}, Ld7/x;->y(I[B)V

    iget-object v2, v0, Lv5/l;->a:Lv5/e0;

    iget-wide v8, v0, Lv5/l;->k:J

    invoke-virtual {v2, v8, v9, v6}, Lv5/e0;->a(JLd7/x;)V

    :cond_21a
    const/16 v2, 0xb2

    if-ne v10, v2, :cond_22b

    iget-object v2, v1, Ld7/x;->a:[B

    add-int/lit8 v3, v5, 0x2

    aget-byte v2, v2, v3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_22c

    invoke-virtual {v7, v10}, Lv5/r;->d(I)V

    goto :goto_22c

    :cond_22b
    const/4 v3, 0x1

    :cond_22c
    :goto_22c
    sub-int v2, v16, v5

    iget-wide v5, v0, Lv5/l;->g:J

    int-to-long v7, v2

    sub-long/2addr v5, v7

    iget-object v7, v0, Lv5/l;->f:Lv5/l$b;

    iget-boolean v8, v0, Lv5/l;->j:Z

    iget v9, v7, Lv5/l$b;->e:I

    const/16 v11, 0xb6

    if-ne v9, v11, :cond_265

    if-eqz v8, :cond_265

    iget-boolean v8, v7, Lv5/l$b;->b:Z

    if-eqz v8, :cond_265

    iget-wide v8, v7, Lv5/l$b;->h:J

    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v14, v8, v12

    if-eqz v14, :cond_265

    iget-wide v12, v7, Lv5/l$b;->g:J

    sub-long v12, v5, v12

    long-to-int v13, v12

    iget-boolean v12, v7, Lv5/l$b;->d:Z

    iget-object v14, v7, Lv5/l$b;->a:Ll5/w;

    const/16 v24, 0x0

    move/from16 v23, v2

    move-wide/from16 v19, v8

    move/from16 v21, v12

    move/from16 v22, v13

    move-object/from16 v18, v14

    invoke-interface/range {v18 .. v24}, Ll5/w;->d(JIIILl5/w$a;)V

    :cond_265
    iget v2, v7, Lv5/l$b;->e:I

    const/16 v8, 0xb3

    if-eq v2, v8, :cond_26d

    iput-wide v5, v7, Lv5/l$b;->g:J

    :cond_26d
    iget-object v2, v0, Lv5/l;->f:Lv5/l$b;

    iget-wide v5, v0, Lv5/l;->k:J

    iput v10, v2, Lv5/l$b;->e:I

    const/4 v7, 0x0

    iput-boolean v7, v2, Lv5/l$b;->d:Z

    if-eq v10, v11, :cond_27d

    if-ne v10, v8, :cond_27b

    goto :goto_27d

    :cond_27b
    const/4 v7, 0x0

    goto :goto_27e

    :cond_27d
    :goto_27d
    const/4 v7, 0x1

    :goto_27e
    iput-boolean v7, v2, Lv5/l$b;->b:Z

    if-ne v10, v11, :cond_284

    const/4 v14, 0x1

    goto :goto_285

    :cond_284
    const/4 v14, 0x0

    :goto_285
    iput-boolean v14, v2, Lv5/l$b;->c:Z

    const/4 v8, 0x0

    iput v8, v2, Lv5/l$b;->f:I

    iput-wide v5, v2, Lv5/l$b;->h:J

    move/from16 v3, v16

    move/from16 v2, v17

    goto/16 :goto_27
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/l;->h:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lv5/l;->i:Ll5/w;

    new-instance v1, Lv5/l$b;

    invoke-direct {v1, v0}, Lv5/l$b;-><init>(Ll5/w;)V

    iput-object v1, p0, Lv5/l;->f:Lv5/l$b;

    iget-object v0, p0, Lv5/l;->a:Lv5/e0;

    invoke-virtual {v0, p1, p2}, Lv5/e0;->b(Ll5/j;Lv5/d0$c;)V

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

    iput-wide p2, p0, Lv5/l;->k:J

    :cond_b
    return-void
.end method

###### Class v5.l.a (v5.l$a)
.class public final Lv5/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final f:[B


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:I

.field public e:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lv5/l$a;->f:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x0t
        0x0t
        0x1t
    .end array-data
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 7

    iget-boolean v0, p0, Lv5/l$a;->a:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sub-int/2addr p3, p1

    iget-object v0, p0, Lv5/l$a;->e:[B

    array-length v1, v0

    iget v2, p0, Lv5/l$a;->c:I

    add-int/2addr v2, p3

    if-ge v1, v2, :cond_16

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Lv5/l$a;->e:[B

    :cond_16
    iget-object v0, p0, Lv5/l$a;->e:[B

    iget v1, p0, Lv5/l$a;->c:I

    invoke-static {p2, p1, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lv5/l$a;->c:I

    add-int/2addr p1, p3

    iput p1, p0, Lv5/l$a;->c:I

    return-void
.end method

###### Class v5.l.b (v5.l$b)
.class public final Lv5/l$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ll5/w;

.field public b:Z

.field public c:Z

.field public d:Z

.field public e:I

.field public f:I

.field public g:J

.field public h:J


# direct methods
.method public constructor <init>(Ll5/w;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/l$b;->a:Ll5/w;

    return-void
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 6

    iget-boolean v0, p0, Lv5/l$b;->c:Z

    if-eqz v0, :cond_20

    add-int/lit8 v0, p1, 0x1

    iget v1, p0, Lv5/l$b;->f:I

    sub-int/2addr v0, v1

    if-ge v0, p3, :cond_1c

    aget-byte p1, p2, v0

    and-int/lit16 p1, p1, 0xc0

    shr-int/lit8 p1, p1, 0x6

    const/4 p2, 0x0

    if-nez p1, :cond_16

    const/4 p1, 0x1

    goto :goto_17

    :cond_16
    const/4 p1, 0x0

    :goto_17
    iput-boolean p1, p0, Lv5/l$b;->d:Z

    iput-boolean p2, p0, Lv5/l$b;->c:Z

    return-void

    :cond_1c
    sub-int/2addr p3, p1

    add-int/2addr p3, v1

    iput p3, p0, Lv5/l$b;->f:I

    :cond_20
    return-void
.end method
