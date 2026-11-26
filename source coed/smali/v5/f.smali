###### Class v5.f (v5.f)
.class public final Lv5/f;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# static fields
.field public static final v:[B


# instance fields
.field public final a:Z

.field public final b:Ld7/w;

.field public final c:Ld7/x;

.field public final d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ll5/w;

.field public g:Ll5/w;

.field public h:I

.field public i:I

.field public j:I

.field public k:Z

.field public l:Z

.field public m:I

.field public n:I

.field public o:I

.field public p:Z

.field public q:J

.field public r:I

.field public s:J

.field public t:Ll5/w;

.field public u:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lv5/f;->v:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x49t
        0x44t
        0x33t
    .end array-data
.end method

.method public constructor <init>(ZLjava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/w;

    const/4 v1, 0x7

    new-array v2, v1, [B

    invoke-direct {v0, v2, v1}, Ld7/w;-><init>([BI)V

    iput-object v0, p0, Lv5/f;->b:Ld7/w;

    new-instance v0, Ld7/x;

    sget-object v1, Lv5/f;->v:[B

    const/16 v2, 0xa

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    invoke-direct {v0, v1}, Ld7/x;-><init>([B)V

    iput-object v0, p0, Lv5/f;->c:Ld7/x;

    const/4 v0, 0x0

    iput v0, p0, Lv5/f;->h:I

    iput v0, p0, Lv5/f;->i:I

    const/16 v0, 0x100

    iput v0, p0, Lv5/f;->j:I

    const/4 v0, -0x1

    iput v0, p0, Lv5/f;->m:I

    iput v0, p0, Lv5/f;->n:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/f;->q:J

    iput-wide v0, p0, Lv5/f;->s:J

    iput-boolean p1, p0, Lv5/f;->a:Z

    iput-object p2, p0, Lv5/f;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/f;->s:J

    const/4 v0, 0x0

    iput-boolean v0, p0, Lv5/f;->l:Z

    iput v0, p0, Lv5/f;->h:I

    iput v0, p0, Lv5/f;->i:I

    const/16 v0, 0x100

    iput v0, p0, Lv5/f;->j:I

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/f;->f:Ll5/w;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Ld7/j0;->a:I

    :cond_b
    :goto_b
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    if-lez v2, :cond_2f6

    iget v2, v0, Lv5/f;->h:I

    const/16 v3, 0x100

    const/4 v4, -0x1

    const/16 v5, 0xd

    iget-object v6, v0, Lv5/f;->c:Ld7/x;

    const/4 v7, 0x0

    const/4 v9, 0x3

    iget-object v10, v0, Lv5/f;->b:Ld7/w;

    const/4 v11, 0x4

    const/4 v12, 0x2

    const/4 v13, 0x1

    if-eqz v2, :cond_19c

    if-eq v2, v13, :cond_161

    const/16 v4, 0xa

    if-eq v2, v12, :cond_129

    if-eq v2, v9, :cond_6f

    if-ne v2, v11, :cond_69

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    iget v4, v0, Lv5/f;->r:I

    iget v5, v0, Lv5/f;->i:I

    sub-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v4, v0, Lv5/f;->t:Ll5/w;

    invoke-interface {v4, v2, v1}, Ll5/w;->a(ILd7/x;)V

    iget v4, v0, Lv5/f;->i:I

    add-int/2addr v4, v2

    iput v4, v0, Lv5/f;->i:I

    iget v12, v0, Lv5/f;->r:I

    if-ne v4, v12, :cond_b

    iget-wide v9, v0, Lv5/f;->s:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v9, v4

    if-eqz v2, :cond_62

    iget-object v8, v0, Lv5/f;->t:Ll5/w;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v11, 0x1

    invoke-interface/range {v8 .. v14}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v4, v0, Lv5/f;->s:J

    iget-wide v8, v0, Lv5/f;->u:J

    add-long/2addr v4, v8

    iput-wide v4, v0, Lv5/f;->s:J

    :cond_62
    iput v7, v0, Lv5/f;->h:I

    iput v7, v0, Lv5/f;->i:I

    iput v3, v0, Lv5/f;->j:I

    goto :goto_b

    :cond_69
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_6f
    iget-boolean v2, v0, Lv5/f;->k:Z

    const/4 v3, 0x5

    if-eqz v2, :cond_76

    const/4 v8, 0x7

    goto :goto_77

    :cond_76
    const/4 v8, 0x5

    :goto_77
    iget-object v2, v10, Ld7/w;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    iget v14, v0, Lv5/f;->i:I

    sub-int v14, v8, v14

    invoke-static {v6, v14}, Ljava/lang/Math;->min(II)I

    move-result v6

    iget v14, v0, Lv5/f;->i:I

    invoke-virtual {v1, v14, v2, v6}, Ld7/x;->c(I[BI)V

    iget v2, v0, Lv5/f;->i:I

    add-int/2addr v2, v6

    iput v2, v0, Lv5/f;->i:I

    if-ne v2, v8, :cond_b

    invoke-virtual {v10, v7}, Ld7/w;->j(I)V

    iget-boolean v2, v0, Lv5/f;->p:Z

    if-nez v2, :cond_107

    invoke-virtual {v10, v12}, Ld7/w;->f(I)I

    move-result v2

    add-int/2addr v2, v13

    if-eq v2, v12, :cond_b8

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "Detected audio object type: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", but assuming AAC LC."

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "AdtsReader"

    invoke-static {v4, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x2

    :cond_b8
    invoke-virtual {v10, v3}, Ld7/w;->l(I)V

    invoke-virtual {v10, v9}, Ld7/w;->f(I)I

    move-result v3

    iget v4, v0, Lv5/f;->n:I

    invoke-static {v2, v4, v3}, Le5/a;->b(III)[B

    move-result-object v2

    new-instance v3, Ld7/w;

    invoke-direct {v3, v2, v12}, Ld7/w;-><init>([BI)V

    invoke-static {v3, v7}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v3

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget-object v6, v0, Lv5/f;->e:Ljava/lang/String;

    iput-object v6, v4, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v6, "audio/mp4a-latm"

    iput-object v6, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget-object v6, v3, Le5/a$a;->c:Ljava/lang/String;

    iput-object v6, v4, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iget v6, v3, Le5/a$a;->b:I

    iput v6, v4, Lcom/google/android/exoplayer2/Format$b;->x:I

    iget v3, v3, Le5/a$a;->a:I

    iput v3, v4, Lcom/google/android/exoplayer2/Format$b;->y:I

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iget-object v2, v0, Lv5/f;->d:Ljava/lang/String;

    iput-object v2, v4, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iget v3, v2, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v3, v3

    const-wide/32 v8, 0x3d090000

    div-long/2addr v8, v3

    iput-wide v8, v0, Lv5/f;->q:J

    iget-object v3, v0, Lv5/f;->f:Ll5/w;

    invoke-interface {v3, v2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iput-boolean v13, v0, Lv5/f;->p:Z

    goto :goto_10a

    :cond_107
    invoke-virtual {v10, v4}, Ld7/w;->l(I)V

    :goto_10a
    invoke-virtual {v10, v11}, Ld7/w;->l(I)V

    invoke-virtual {v10, v5}, Ld7/w;->f(I)I

    move-result v2

    add-int/lit8 v3, v2, -0x7

    iget-boolean v4, v0, Lv5/f;->k:Z

    if-eqz v4, :cond_119

    add-int/lit8 v3, v2, -0x9

    :cond_119
    iget-object v2, v0, Lv5/f;->f:Ll5/w;

    iget-wide v4, v0, Lv5/f;->q:J

    iput v11, v0, Lv5/f;->h:I

    iput v7, v0, Lv5/f;->i:I

    iput-object v2, v0, Lv5/f;->t:Ll5/w;

    iput-wide v4, v0, Lv5/f;->u:J

    iput v3, v0, Lv5/f;->r:I

    goto/16 :goto_b

    :cond_129
    iget-object v2, v6, Ld7/x;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v3

    iget v5, v0, Lv5/f;->i:I

    rsub-int/lit8 v5, v5, 0xa

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v5, v0, Lv5/f;->i:I

    invoke-virtual {v1, v5, v2, v3}, Ld7/x;->c(I[BI)V

    iget v2, v0, Lv5/f;->i:I

    add-int/2addr v2, v3

    iput v2, v0, Lv5/f;->i:I

    if-ne v2, v4, :cond_b

    iget-object v2, v0, Lv5/f;->g:Ll5/w;

    invoke-interface {v2, v4, v6}, Ll5/w;->a(ILd7/x;)V

    const/4 v2, 0x6

    invoke-virtual {v6, v2}, Ld7/x;->A(I)V

    iget-object v2, v0, Lv5/f;->g:Ll5/w;

    invoke-virtual {v6}, Ld7/x;->p()I

    move-result v3

    add-int/2addr v3, v4

    iput v11, v0, Lv5/f;->h:I

    iput v4, v0, Lv5/f;->i:I

    iput-object v2, v0, Lv5/f;->t:Ll5/w;

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Lv5/f;->u:J

    iput v3, v0, Lv5/f;->r:I

    goto/16 :goto_b

    :cond_161
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    if-nez v2, :cond_169

    goto/16 :goto_b

    :cond_169
    iget-object v2, v10, Ld7/w;->a:[B

    iget-object v5, v1, Ld7/x;->a:[B

    iget v6, v1, Ld7/x;->b:I

    aget-byte v5, v5, v6

    aput-byte v5, v2, v7

    invoke-virtual {v10, v12}, Ld7/w;->j(I)V

    invoke-virtual {v10, v11}, Ld7/w;->f(I)I

    move-result v2

    iget v5, v0, Lv5/f;->n:I

    if-eq v5, v4, :cond_18a

    if-eq v2, v5, :cond_18a

    iput-boolean v7, v0, Lv5/f;->l:Z

    iput v7, v0, Lv5/f;->h:I

    iput v7, v0, Lv5/f;->i:I

    iput v3, v0, Lv5/f;->j:I

    goto/16 :goto_b

    :cond_18a
    iget-boolean v3, v0, Lv5/f;->l:Z

    if-nez v3, :cond_196

    iput-boolean v13, v0, Lv5/f;->l:Z

    iget v3, v0, Lv5/f;->o:I

    iput v3, v0, Lv5/f;->m:I

    iput v2, v0, Lv5/f;->n:I

    :cond_196
    iput v9, v0, Lv5/f;->h:I

    iput v7, v0, Lv5/f;->i:I

    goto/16 :goto_b

    :cond_19c
    iget-object v2, v1, Ld7/x;->a:[B

    iget v14, v1, Ld7/x;->b:I

    iget v15, v1, Ld7/x;->c:I

    :goto_1a2
    if-ge v14, v15, :cond_2f1

    add-int/lit8 v3, v14, 0x1

    const/16 v16, 0x3

    aget-byte v9, v2, v14

    and-int/lit16 v8, v9, 0xff

    iget v5, v0, Lv5/f;->j:I

    const/16 v12, 0x200

    if-ne v5, v12, :cond_293

    int-to-byte v5, v8

    and-int/lit16 v5, v5, 0xff

    const v17, 0xff00

    or-int v5, v17, v5

    const v18, 0xfff6

    and-int v5, v5, v18

    const v12, 0xfff0

    if-ne v5, v12, :cond_293

    iget-boolean v5, v0, Lv5/f;->l:Z

    if-nez v5, :cond_26e

    add-int/lit8 v5, v14, -0x1

    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    iget-object v12, v10, Ld7/w;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v4

    if-ge v4, v13, :cond_1d8

    :goto_1d5
    const/4 v7, -0x1

    goto/16 :goto_26c

    :cond_1d8
    invoke-virtual {v1, v7, v12, v13}, Ld7/x;->c(I[BI)V

    invoke-virtual {v10, v11}, Ld7/w;->j(I)V

    invoke-virtual {v10, v13}, Ld7/w;->f(I)I

    move-result v4

    iget v12, v0, Lv5/f;->m:I

    const/4 v11, -0x1

    if-eq v12, v11, :cond_1ea

    if-eq v4, v12, :cond_1ea

    goto :goto_1d5

    :cond_1ea
    iget v12, v0, Lv5/f;->n:I

    if-eq v12, v11, :cond_20d

    iget-object v11, v10, Ld7/w;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v12

    if-ge v12, v13, :cond_1f8

    goto/16 :goto_26e

    :cond_1f8
    invoke-virtual {v1, v7, v11, v13}, Ld7/x;->c(I[BI)V

    const/4 v11, 0x2

    invoke-virtual {v10, v11}, Ld7/w;->j(I)V

    const/4 v11, 0x4

    invoke-virtual {v10, v11}, Ld7/w;->f(I)I

    move-result v12

    iget v13, v0, Lv5/f;->n:I

    if-eq v12, v13, :cond_209

    goto :goto_1d5

    :cond_209
    invoke-virtual {v1, v3}, Ld7/x;->A(I)V

    goto :goto_20e

    :cond_20d
    const/4 v11, 0x4

    :goto_20e
    iget-object v12, v10, Ld7/w;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v13

    if-ge v13, v11, :cond_217

    goto :goto_26e

    :cond_217
    invoke-virtual {v1, v7, v12, v11}, Ld7/x;->c(I[BI)V

    const/16 v12, 0xe

    invoke-virtual {v10, v12}, Ld7/w;->j(I)V

    const/16 v12, 0xd

    invoke-virtual {v10, v12}, Ld7/w;->f(I)I

    move-result v13

    const/4 v11, 0x7

    if-ge v13, v11, :cond_229

    goto :goto_1d5

    :cond_229
    iget-object v11, v1, Ld7/x;->a:[B

    iget v12, v1, Ld7/x;->c:I

    add-int/2addr v5, v13

    if-lt v5, v12, :cond_231

    goto :goto_26e

    :cond_231
    aget-byte v13, v11, v5

    const/4 v7, -0x1

    if-ne v13, v7, :cond_24f

    add-int/lit8 v5, v5, 0x1

    if-ne v5, v12, :cond_23b

    goto :goto_26e

    :cond_23b
    aget-byte v5, v11, v5

    and-int/lit16 v11, v5, 0xff

    or-int v11, v17, v11

    and-int v11, v11, v18

    const v12, 0xfff0

    if-ne v11, v12, :cond_26c

    and-int/lit8 v5, v5, 0x8

    shr-int/lit8 v5, v5, 0x3

    if-ne v5, v4, :cond_26c

    goto :goto_26e

    :cond_24f
    const/16 v4, 0x49

    if-eq v13, v4, :cond_254

    goto :goto_26c

    :cond_254
    add-int/lit8 v4, v5, 0x1

    if-ne v4, v12, :cond_259

    goto :goto_26e

    :cond_259
    aget-byte v4, v11, v4

    const/16 v13, 0x44

    if-eq v4, v13, :cond_260

    goto :goto_26c

    :cond_260
    add-int/lit8 v5, v5, 0x2

    if-ne v5, v12, :cond_265

    goto :goto_26e

    :cond_265
    aget-byte v4, v11, v5

    const/16 v5, 0x33

    if-ne v4, v5, :cond_26c

    goto :goto_26e

    :cond_26c
    :goto_26c
    const/4 v4, 0x1

    goto :goto_295

    :cond_26e
    :goto_26e
    and-int/lit8 v2, v9, 0x8

    shr-int/lit8 v2, v2, 0x3

    iput v2, v0, Lv5/f;->o:I

    and-int/lit8 v2, v9, 0x1

    if-nez v2, :cond_27a

    const/4 v2, 0x1

    goto :goto_27b

    :cond_27a
    const/4 v2, 0x0

    :goto_27b
    iput-boolean v2, v0, Lv5/f;->k:Z

    iget-boolean v2, v0, Lv5/f;->l:Z

    if-nez v2, :cond_288

    const/4 v4, 0x1

    iput v4, v0, Lv5/f;->h:I

    const/4 v2, 0x0

    iput v2, v0, Lv5/f;->i:I

    goto :goto_28e

    :cond_288
    const/4 v2, 0x0

    const/4 v4, 0x3

    iput v4, v0, Lv5/f;->h:I

    iput v2, v0, Lv5/f;->i:I

    :goto_28e
    invoke-virtual {v1, v3}, Ld7/x;->A(I)V

    goto/16 :goto_b

    :cond_293
    const/4 v4, 0x1

    const/4 v7, -0x1

    :goto_295
    iget v5, v0, Lv5/f;->j:I

    or-int/2addr v8, v5

    const/16 v9, 0x149

    if-eq v8, v9, :cond_2db

    const/16 v9, 0x1ff

    if-eq v8, v9, :cond_2d1

    const/16 v9, 0x344

    if-eq v8, v9, :cond_2c7

    const/16 v9, 0x433

    if-eq v8, v9, :cond_2b6

    const/16 v8, 0x100

    if-eq v5, v8, :cond_2b2

    iput v8, v0, Lv5/f;->j:I

    const/4 v5, 0x3

    const/4 v9, 0x0

    const/4 v11, 0x2

    goto :goto_2e5

    :cond_2b2
    const/4 v5, 0x3

    const/4 v9, 0x0

    const/4 v11, 0x2

    goto :goto_2e4

    :cond_2b6
    const/4 v11, 0x2

    iput v11, v0, Lv5/f;->h:I

    const/4 v5, 0x3

    iput v5, v0, Lv5/f;->i:I

    const/4 v9, 0x0

    iput v9, v0, Lv5/f;->r:I

    invoke-virtual {v6, v9}, Ld7/x;->A(I)V

    invoke-virtual {v1, v3}, Ld7/x;->A(I)V

    goto/16 :goto_b

    :cond_2c7
    const/4 v5, 0x3

    const/16 v8, 0x100

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/16 v12, 0x400

    iput v12, v0, Lv5/f;->j:I

    goto :goto_2e4

    :cond_2d1
    const/4 v5, 0x3

    const/16 v8, 0x100

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/16 v12, 0x200

    iput v12, v0, Lv5/f;->j:I

    goto :goto_2e4

    :cond_2db
    const/4 v5, 0x3

    const/16 v8, 0x100

    const/4 v9, 0x0

    const/4 v11, 0x2

    const/16 v12, 0x300

    iput v12, v0, Lv5/f;->j:I

    :goto_2e4
    move v14, v3

    :goto_2e5
    const/16 v3, 0x100

    const/4 v4, -0x1

    const/16 v5, 0xd

    const/4 v7, 0x0

    const/4 v9, 0x3

    const/4 v11, 0x4

    const/4 v12, 0x2

    const/4 v13, 0x1

    goto/16 :goto_1a2

    :cond_2f1
    invoke-virtual {v1, v14}, Ld7/x;->A(I)V

    goto/16 :goto_b

    :cond_2f6
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/f;->e:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lv5/f;->f:Ll5/w;

    iput-object v0, p0, Lv5/f;->t:Ll5/w;

    iget-boolean v0, p0, Lv5/f;->a:Z

    if-eqz v0, :cond_44

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x5

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/f;->g:Ll5/w;

    new-instance v0, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object p2, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object p2, v0, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string p2, "application/id3"

    iput-object p2, v0, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance p2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {p2, v0}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-interface {p1, p2}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    return-void

    :cond_44
    new-instance p1, Ll5/g;

    invoke-direct {p1}, Ll5/g;-><init>()V

    iput-object p1, p0, Lv5/f;->g:Ll5/w;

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

    iput-wide p2, p0, Lv5/f;->s:J

    :cond_b
    return-void
.end method
