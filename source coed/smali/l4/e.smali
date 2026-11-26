###### Class l4.e (l4.e)
.class public final Ll4/e;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;
.implements Li4/l;


# static fields
.field public static final q:I


# instance fields
.field public final b:Lb5/m;

.field public final c:Lb5/m;

.field public final d:Lb5/m;

.field public final e:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Ll4/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public f:I

.field public g:I

.field public h:J

.field public i:I

.field public j:Lb5/m;

.field public k:I

.field public l:I

.field public m:I

.field public n:Li4/f;

.field public o:[Ll4/e$a;

.field public p:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "qt  "

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Ll4/e;->q:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lb5/m;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Ll4/e;->d:Lb5/m;

    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Ll4/e;->e:Ljava/util/Stack;

    new-instance v0, Lb5/m;

    sget-object v1, Lb5/k;->a:[B

    invoke-direct {v0, v1}, Lb5/m;-><init>([B)V

    iput-object v0, p0, Ll4/e;->b:Lb5/m;

    new-instance v0, Lb5/m;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Ll4/e;->c:Lb5/m;

    const/4 v0, 0x1

    iput v0, p0, Ll4/e;->f:I

    const/4 v0, 0x0

    iput v0, p0, Ll4/e;->i:I

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    iget-object v0, p0, Ll4/e;->e:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Ll4/e;->i:I

    iput v0, p0, Ll4/e;->l:I

    iput v0, p0, Ll4/e;->m:I

    iput v0, p0, Ll4/e;->f:I

    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final e(Li4/b;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ll4/f;->a(Li4/b;Z)Z

    move-result p1

    return p1
.end method

.method public final f(Li4/f;)V
    .registers 2

    iput-object p1, p0, Ll4/e;->n:Li4/f;

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    :cond_6
    :goto_6
    iget v3, v0, Ll4/e;->f:I

    const/4 v4, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v3, :cond_267

    const/16 v9, 0x8

    iget-object v10, v0, Ll4/e;->e:Ljava/util/Stack;

    const/4 v11, -0x1

    const/4 v12, 0x2

    if-eq v3, v8, :cond_16e

    const/4 v15, 0x4

    if-eq v3, v12, :cond_fc

    const-wide v3, 0x7fffffffffffffffL

    const/4 v9, 0x0

    const/4 v10, -0x1

    const-wide/16 v16, 0x0

    :goto_21
    iget-object v5, v0, Ll4/e;->o:[Ll4/e$a;

    array-length v6, v5

    if-ge v9, v6, :cond_41

    aget-object v5, v5, v9

    iget v6, v5, Ll4/e$a;->d:I

    iget-object v5, v5, Ll4/e$a;->b:Ll4/j;

    const-wide/32 v18, 0x40000

    iget v13, v5, Ll4/j;->a:I

    if-ne v6, v13, :cond_34

    goto :goto_3e

    :cond_34
    iget-object v5, v5, Ll4/j;->b:[J

    aget-wide v13, v5, v6

    cmp-long v5, v13, v3

    if-gez v5, :cond_3e

    move v10, v9

    move-wide v3, v13

    :cond_3e
    :goto_3e
    add-int/lit8 v9, v9, 0x1

    goto :goto_21

    :cond_41
    const-wide/32 v18, 0x40000

    if-ne v10, v11, :cond_48

    goto/16 :goto_181

    :cond_48
    aget-object v3, v5, v10

    iget-object v4, v3, Ll4/e$a;->c:Li4/m;

    iget-object v5, v3, Ll4/e$a;->b:Ll4/j;

    iget v6, v3, Ll4/e$a;->d:I

    iget-object v9, v5, Ll4/j;->b:[J

    aget-wide v13, v9, v6

    iget-wide v9, v1, Li4/b;->c:J

    sub-long v9, v13, v9

    const/16 v20, 0x2

    iget v12, v0, Ll4/e;->l:I

    move-wide/from16 v21, v9

    const/16 v27, 0x1

    int-to-long v8, v12

    add-long v8, v21, v8

    cmp-long v10, v8, v16

    if-ltz v10, :cond_f9

    cmp-long v10, v8, v18

    if-ltz v10, :cond_6d

    goto/16 :goto_f9

    :cond_6d
    long-to-int v2, v8

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    iget-object v2, v5, Ll4/j;->c:[I

    aget v2, v2, v6

    iput v2, v0, Ll4/e;->k:I

    iget-object v2, v3, Ll4/e$a;->a:Ll4/g;

    iget v2, v2, Ll4/g;->i:I

    if-eq v2, v11, :cond_c3

    iget-object v8, v0, Ll4/e;->c:Lb5/m;

    iget-object v9, v8, Lb5/m;->a:[B

    aput-byte v7, v9, v7

    aput-byte v7, v9, v27

    aput-byte v7, v9, v20

    rsub-int/lit8 v9, v2, 0x4

    :goto_89
    iget v10, v0, Ll4/e;->l:I

    iget v11, v0, Ll4/e;->k:I

    if-ge v10, v11, :cond_d9

    iget v10, v0, Ll4/e;->m:I

    if-nez v10, :cond_b4

    iget-object v10, v8, Lb5/m;->a:[B

    invoke-virtual {v1, v10, v9, v2, v7}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v8, v7}, Lb5/m;->w(I)V

    invoke-virtual {v8}, Lb5/m;->q()I

    move-result v10

    iput v10, v0, Ll4/e;->m:I

    iget-object v10, v0, Ll4/e;->b:Lb5/m;

    invoke-virtual {v10, v7}, Lb5/m;->w(I)V

    invoke-interface {v4, v15, v10}, Li4/m;->i(ILb5/m;)V

    iget v10, v0, Ll4/e;->l:I

    add-int/2addr v10, v15

    iput v10, v0, Ll4/e;->l:I

    iget v10, v0, Ll4/e;->k:I

    add-int/2addr v10, v9

    iput v10, v0, Ll4/e;->k:I

    goto :goto_89

    :cond_b4
    invoke-interface {v4, v1, v10, v7}, Li4/m;->j(Li4/b;IZ)I

    move-result v10

    iget v11, v0, Ll4/e;->l:I

    add-int/2addr v11, v10

    iput v11, v0, Ll4/e;->l:I

    iget v11, v0, Ll4/e;->m:I

    sub-int/2addr v11, v10

    iput v11, v0, Ll4/e;->m:I

    goto :goto_89

    :cond_c3
    :goto_c3
    iget v2, v0, Ll4/e;->l:I

    iget v8, v0, Ll4/e;->k:I

    if-ge v2, v8, :cond_d9

    sub-int/2addr v8, v2

    invoke-interface {v4, v1, v8, v7}, Li4/m;->j(Li4/b;IZ)I

    move-result v2

    iget v8, v0, Ll4/e;->l:I

    add-int/2addr v8, v2

    iput v8, v0, Ll4/e;->l:I

    iget v8, v0, Ll4/e;->m:I

    sub-int/2addr v8, v2

    iput v8, v0, Ll4/e;->m:I

    goto :goto_c3

    :cond_d9
    iget-object v1, v5, Ll4/j;->e:[J

    aget-wide v21, v1, v6

    iget-object v1, v5, Ll4/j;->f:[I

    aget v23, v1, v6

    iget v1, v0, Ll4/e;->k:I

    const/16 v25, 0x0

    const/16 v26, 0x0

    move/from16 v24, v1

    move-object/from16 v20, v4

    invoke-interface/range {v20 .. v26}, Li4/m;->g(JIII[B)V

    iget v1, v3, Ll4/e$a;->d:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v3, Ll4/e$a;->d:I

    iput v7, v0, Ll4/e;->l:I

    iput v7, v0, Ll4/e;->m:I

    return v7

    :cond_f9
    :goto_f9
    iput-wide v13, v2, Li4/j;->a:J

    return v27

    :cond_fc
    const-wide/32 v18, 0x40000

    const/16 v27, 0x1

    iget-wide v5, v0, Ll4/e;->h:J

    iget v3, v0, Ll4/e;->i:I

    int-to-long v11, v3

    sub-long/2addr v5, v11

    iget-wide v11, v1, Li4/b;->c:J

    add-long/2addr v11, v5

    iget-object v8, v0, Ll4/e;->j:Lb5/m;

    if-eqz v8, :cond_158

    iget-object v8, v8, Lb5/m;->a:[B

    long-to-int v6, v5

    invoke-virtual {v1, v8, v3, v6, v7}, Li4/b;->e([BIIZ)Z

    iget v3, v0, Ll4/e;->g:I

    sget v5, Ll4/a;->b:I

    if-ne v3, v5, :cond_13d

    iget-object v3, v0, Ll4/e;->j:Lb5/m;

    invoke-virtual {v3, v9}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v5

    sget v6, Ll4/e;->q:I

    if-ne v5, v6, :cond_129

    :goto_127
    const/4 v3, 0x1

    goto :goto_13a

    :cond_129
    invoke-virtual {v3, v15}, Lb5/m;->x(I)V

    :cond_12c
    invoke-virtual {v3}, Lb5/m;->a()I

    move-result v5

    if-lez v5, :cond_139

    invoke-virtual {v3}, Lb5/m;->e()I

    move-result v5

    if-ne v5, v6, :cond_12c

    goto :goto_127

    :cond_139
    const/4 v3, 0x0

    :goto_13a
    iput-boolean v3, v0, Ll4/e;->p:Z

    goto :goto_164

    :cond_13d
    invoke-virtual {v10}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_164

    invoke-virtual {v10}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll4/a$a;

    new-instance v5, Ll4/a$b;

    iget v6, v0, Ll4/e;->g:I

    iget-object v8, v0, Ll4/e;->j:Lb5/m;

    invoke-direct {v5, v6, v8}, Ll4/a$b;-><init>(ILb5/m;)V

    iget-object v3, v3, Ll4/a$a;->P0:Ljava/util/ArrayList;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_164

    :cond_158
    cmp-long v3, v5, v18

    if-gez v3, :cond_161

    long-to-int v3, v5

    invoke-virtual {v1, v3}, Li4/b;->f(I)V

    goto :goto_164

    :cond_161
    iput-wide v11, v2, Li4/j;->a:J

    const/4 v7, 0x1

    :cond_164
    :goto_164
    invoke-virtual {v0, v11, v12}, Ll4/e;->i(J)V

    if-eqz v7, :cond_6

    iget v3, v0, Ll4/e;->f:I

    if-eq v3, v4, :cond_6

    return v27

    :cond_16e
    const/16 v20, 0x2

    const/16 v27, 0x1

    iget v3, v0, Ll4/e;->i:I

    iget-object v4, v0, Ll4/e;->d:Lb5/m;

    if-nez v3, :cond_193

    iget-object v3, v4, Lb5/m;->a:[B

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v7, v9, v5}, Li4/b;->e([BIIZ)Z

    move-result v3

    if-nez v3, :cond_182

    :goto_181
    return v11

    :cond_182
    iput v9, v0, Ll4/e;->i:I

    invoke-virtual {v4, v7}, Lb5/m;->w(I)V

    invoke-virtual {v4}, Lb5/m;->o()J

    move-result-wide v5

    iput-wide v5, v0, Ll4/e;->h:J

    invoke-virtual {v4}, Lb5/m;->e()I

    move-result v3

    iput v3, v0, Ll4/e;->g:I

    :cond_193
    iget-wide v5, v0, Ll4/e;->h:J

    const-wide/16 v11, 0x1

    cmp-long v3, v5, v11

    if-nez v3, :cond_1ab

    iget-object v3, v4, Lb5/m;->a:[B

    invoke-virtual {v1, v3, v9, v9, v7}, Li4/b;->e([BIIZ)Z

    iget v3, v0, Ll4/e;->i:I

    add-int/2addr v3, v9

    iput v3, v0, Ll4/e;->i:I

    invoke-virtual {v4}, Lb5/m;->r()J

    move-result-wide v5

    iput-wide v5, v0, Ll4/e;->h:J

    :cond_1ab
    iget v3, v0, Ll4/e;->g:I

    sget v5, Ll4/a;->C:I

    if-eq v3, v5, :cond_23f

    sget v5, Ll4/a;->E:I

    if-eq v3, v5, :cond_23f

    sget v5, Ll4/a;->F:I

    if-eq v3, v5, :cond_23f

    sget v5, Ll4/a;->G:I

    if-eq v3, v5, :cond_23f

    sget v5, Ll4/a;->H:I

    if-eq v3, v5, :cond_23f

    sget v5, Ll4/a;->Q:I

    if-ne v3, v5, :cond_1c7

    goto/16 :goto_23f

    :cond_1c7
    sget v5, Ll4/a;->S:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->D:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->T:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->U:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->m0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->n0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->o0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->R:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->p0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->q0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->r0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->s0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->t0:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->P:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->b:I

    if-eq v3, v5, :cond_210

    sget v5, Ll4/a;->z0:I

    if-ne v3, v5, :cond_208

    goto :goto_210

    :cond_208
    const/4 v3, 0x0

    iput-object v3, v0, Ll4/e;->j:Lb5/m;

    const/4 v3, 0x2

    iput v3, v0, Ll4/e;->f:I

    goto/16 :goto_6

    :cond_210
    :goto_210
    iget v3, v0, Ll4/e;->i:I

    if-ne v3, v9, :cond_216

    const/4 v5, 0x1

    goto :goto_217

    :cond_216
    const/4 v5, 0x0

    :goto_217
    invoke-static {v5}, La1/h;->f(Z)V

    iget-wide v5, v0, Ll4/e;->h:J

    const-wide/32 v10, 0x7fffffff

    cmp-long v3, v5, v10

    if-gtz v3, :cond_225

    const/4 v8, 0x1

    goto :goto_226

    :cond_225
    const/4 v8, 0x0

    :goto_226
    invoke-static {v8}, La1/h;->f(Z)V

    new-instance v3, Lb5/m;

    iget-wide v5, v0, Ll4/e;->h:J

    long-to-int v6, v5

    invoke-direct {v3, v6}, Lb5/m;-><init>(I)V

    iput-object v3, v0, Ll4/e;->j:Lb5/m;

    iget-object v4, v4, Lb5/m;->a:[B

    iget-object v3, v3, Lb5/m;->a:[B

    invoke-static {v4, v7, v3, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v3, 0x2

    iput v3, v0, Ll4/e;->f:I

    goto/16 :goto_6

    :cond_23f
    :goto_23f
    iget-wide v3, v1, Li4/b;->c:J

    iget-wide v5, v0, Ll4/e;->h:J

    add-long/2addr v3, v5

    iget v5, v0, Ll4/e;->i:I

    int-to-long v5, v5

    sub-long/2addr v3, v5

    new-instance v5, Ll4/a$a;

    iget v6, v0, Ll4/e;->g:I

    invoke-direct {v5, v6, v3, v4}, Ll4/a$a;-><init>(IJ)V

    invoke-virtual {v10, v5}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    iget-wide v5, v0, Ll4/e;->h:J

    iget v8, v0, Ll4/e;->i:I

    int-to-long v8, v8

    cmp-long v10, v5, v8

    if-nez v10, :cond_260

    invoke-virtual {v0, v3, v4}, Ll4/e;->i(J)V

    goto/16 :goto_6

    :cond_260
    const/4 v5, 0x1

    iput v5, v0, Ll4/e;->f:I

    iput v7, v0, Ll4/e;->i:I

    goto/16 :goto_6

    :cond_267
    const/4 v5, 0x1

    const-wide/16 v16, 0x0

    iget-wide v8, v1, Li4/b;->c:J

    cmp-long v3, v8, v16

    if-nez v3, :cond_276

    iput v5, v0, Ll4/e;->f:I

    iput v7, v0, Ll4/e;->i:I

    goto/16 :goto_6

    :cond_276
    iput v4, v0, Ll4/e;->f:I

    goto/16 :goto_6
.end method

.method public final h(J)J
    .registers 14

    const-wide v0, 0x7fffffffffffffffL

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    iget-object v4, p0, Ll4/e;->o:[Ll4/e$a;

    array-length v5, v4

    if-ge v3, v5, :cond_4c

    aget-object v4, v4, v3

    iget-object v4, v4, Ll4/e$a;->b:Ll4/j;

    iget-object v5, v4, Ll4/j;->e:[J

    iget-object v6, v4, Ll4/j;->f:[I

    invoke-static {v5, p1, p2, v2}, Lb5/r;->c([JJZ)I

    move-result v7

    :goto_18
    const/4 v8, 0x1

    const/4 v9, -0x1

    if-ltz v7, :cond_25

    aget v10, v6, v7

    and-int/2addr v10, v8

    if-eqz v10, :cond_22

    goto :goto_26

    :cond_22
    add-int/lit8 v7, v7, -0x1

    goto :goto_18

    :cond_25
    const/4 v7, -0x1

    :goto_26
    if-ne v7, v9, :cond_3a

    invoke-static {v5, p1, p2, v8, v2}, Lb5/r;->b([JJZZ)I

    move-result v7

    :goto_2c
    array-length v10, v5

    if-ge v7, v10, :cond_39

    aget v10, v6, v7

    and-int/2addr v10, v8

    if-eqz v10, :cond_36

    move v9, v7

    goto :goto_39

    :cond_36
    add-int/lit8 v7, v7, 0x1

    goto :goto_2c

    :cond_39
    :goto_39
    move v7, v9

    :cond_3a
    iget-object v5, p0, Ll4/e;->o:[Ll4/e$a;

    aget-object v5, v5, v3

    iput v7, v5, Ll4/e$a;->d:I

    iget-object v4, v4, Ll4/j;->b:[J

    aget-wide v5, v4, v7

    cmp-long v4, v5, v0

    if-gez v4, :cond_49

    move-wide v0, v5

    :cond_49
    add-int/lit8 v3, v3, 0x1

    goto :goto_7

    :cond_4c
    return-wide v0
.end method

.method public final i(J)V
    .registers 75
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    move-object/from16 v0, p0

    :cond_2
    :goto_2
    iget-object v1, v0, Ll4/e;->e:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6cf

    invoke-virtual {v1}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll4/a$a;

    iget-wide v6, v2, Ll4/a$a;->O0:J

    cmp-long v2, v6, p1

    if-nez v2, :cond_6cf

    invoke-virtual {v1}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll4/a$a;

    iget v6, v2, Ll4/a;->a:I

    sget v7, Ll4/a;->C:I

    if-ne v6, v7, :cond_6b6

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    sget v7, Ll4/a;->z0:I

    invoke-virtual {v2, v7}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v7

    iget-object v8, v2, Ll4/a$a;->Q0:Ljava/util/ArrayList;

    const/16 v9, 0xc

    if-eqz v7, :cond_119

    iget-boolean v11, v0, Ll4/e;->p:Z

    sget v12, Ll4/b;->a:I

    if-eqz v11, :cond_3e

    const/4 v3, 0x0

    const/16 v17, 0x1

    goto/16 :goto_11c

    :cond_3e
    iget-object v7, v7, Ll4/a$b;->O0:Lb5/m;

    const/16 v11, 0x8

    invoke-virtual {v7, v11}, Lb5/m;->w(I)V

    :goto_45
    invoke-virtual {v7}, Lb5/m;->a()I

    move-result v12

    if-lt v12, v11, :cond_119

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v12

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v13

    sget v14, Ll4/a;->A0:I

    if-ne v13, v14, :cond_10c

    iget v13, v7, Lb5/m;->b:I

    sub-int/2addr v13, v11

    invoke-virtual {v7, v13}, Lb5/m;->w(I)V

    iget v13, v7, Lb5/m;->b:I

    add-int/2addr v13, v12

    invoke-virtual {v7, v13}, Lb5/m;->v(I)V

    invoke-virtual {v7, v9}, Lb5/m;->x(I)V

    new-instance v12, Lb5/m;

    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    :goto_6b
    invoke-virtual {v7}, Lb5/m;->a()I

    move-result v13

    if-lt v13, v11, :cond_119

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v13

    sub-int/2addr v13, v11

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v14

    sget v15, Ll4/a;->B0:I

    if-ne v14, v15, :cond_101

    iget-object v14, v7, Lb5/m;->a:[B

    iget v15, v7, Lb5/m;->b:I

    add-int/2addr v15, v13

    invoke-virtual {v12, v15, v14}, Lb5/m;->u(I[B)V

    iget v14, v7, Lb5/m;->b:I

    invoke-virtual {v12, v14}, Lb5/m;->w(I)V

    :goto_8b
    invoke-virtual {v12}, Lb5/m;->a()I

    move-result v14

    if-lez v14, :cond_fb

    iget v14, v12, Lb5/m;->b:I

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v15

    add-int/2addr v15, v14

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v14

    sget v10, Ll4/a;->N0:I

    if-ne v14, v10, :cond_f1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    :goto_a3
    iget v5, v12, Lb5/m;->b:I

    if-ge v5, v15, :cond_de

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v5

    const/16 v17, 0x1

    add-int/lit8 v4, v5, -0xc

    invoke-virtual {v12}, Lb5/m;->e()I

    move-result v9

    const/4 v3, 0x4

    invoke-virtual {v12, v3}, Lb5/m;->x(I)V

    sget v3, Ll4/a;->C0:I

    if-ne v9, v3, :cond_c0

    invoke-virtual {v12, v4}, Lb5/m;->k(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_db

    :cond_c0
    sget v3, Ll4/a;->D0:I

    if-ne v9, v3, :cond_c9

    invoke-virtual {v12, v4}, Lb5/m;->k(I)Ljava/lang/String;

    move-result-object v10

    goto :goto_db

    :cond_c9
    sget v3, Ll4/a;->E0:I

    if-ne v9, v3, :cond_d8

    const/4 v3, 0x4

    invoke-virtual {v12, v3}, Lb5/m;->x(I)V

    add-int/lit8 v5, v5, -0x10

    invoke-virtual {v12, v5}, Lb5/m;->k(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_db

    :cond_d8
    invoke-virtual {v12, v4}, Lb5/m;->x(I)V

    :goto_db
    const/16 v9, 0xc

    goto :goto_a3

    :cond_de
    const/16 v17, 0x1

    if-eqz v10, :cond_f6

    if-eqz v14, :cond_f6

    const-string v3, "com.apple.iTunes"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f6

    invoke-static {v10, v14}, Li4/i;->a(Ljava/lang/String;Ljava/lang/String;)Li4/i;

    move-result-object v3

    goto :goto_fe

    :cond_f1
    const/16 v17, 0x1

    invoke-virtual {v12, v15}, Lb5/m;->w(I)V

    :cond_f6
    const/16 v9, 0xc

    const/16 v11, 0x8

    goto :goto_8b

    :cond_fb
    const/16 v17, 0x1

    const/4 v3, 0x0

    :goto_fe
    if-eqz v3, :cond_103

    goto :goto_11c

    :cond_101
    const/16 v17, 0x1

    :cond_103
    invoke-virtual {v7, v13}, Lb5/m;->x(I)V

    const/16 v9, 0xc

    const/16 v11, 0x8

    goto/16 :goto_6b

    :cond_10c
    const/16 v17, 0x1

    add-int/lit8 v12, v12, -0x8

    invoke-virtual {v7, v12}, Lb5/m;->x(I)V

    const/16 v9, 0xc

    const/16 v11, 0x8

    goto/16 :goto_45

    :cond_119
    const/16 v17, 0x1

    const/4 v3, 0x0

    :goto_11c
    const-wide v4, 0x7fffffffffffffffL

    const/4 v7, 0x0

    :goto_122
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    if-ge v7, v9, :cond_696

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ll4/a$a;

    iget v10, v9, Ll4/a;->a:I

    sget v11, Ll4/a;->E:I

    if-eq v10, v11, :cond_142

    :goto_134
    move-object/from16 v16, v1

    move-object/from16 v38, v2

    move-wide/from16 v22, v4

    move/from16 v39, v7

    move-object/from16 v24, v8

    move-object v5, v3

    move-object v3, v6

    goto/16 :goto_671

    :cond_142
    sget v10, Ll4/a;->D:I

    invoke-virtual {v2, v10}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v10

    iget-boolean v11, v0, Ll4/e;->p:Z

    const-wide/16 v12, -0x1

    invoke-static {v9, v10, v12, v13, v11}, Ll4/b;->d(Ll4/a$a;Ll4/a$b;JZ)Ll4/g;

    move-result-object v10

    if-nez v10, :cond_153

    goto :goto_134

    :cond_153
    iget-object v11, v10, Ll4/g;->e:Lcom/google/android/exoplayer/MediaFormat;

    sget v14, Ll4/a;->F:I

    invoke-virtual {v9, v14}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v9

    sget v14, Ll4/a;->G:I

    invoke-virtual {v9, v14}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v9

    sget v14, Ll4/a;->H:I

    invoke-virtual {v9, v14}, Ll4/a$a;->c(I)Ll4/a$a;

    move-result-object v9

    sget v14, Ll4/a;->q0:I

    invoke-virtual {v9, v14}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v14

    if-eqz v14, :cond_175

    new-instance v15, Ll4/b$d;

    invoke-direct {v15, v14}, Ll4/b$d;-><init>(Ll4/a$b;)V

    goto :goto_182

    :cond_175
    sget v14, Ll4/a;->r0:I

    invoke-virtual {v9, v14}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v14

    if-eqz v14, :cond_68e

    new-instance v15, Ll4/b$e;

    invoke-direct {v15, v14}, Ll4/b$e;-><init>(Ll4/a$b;)V

    :goto_182
    invoke-interface {v15}, Ll4/b$b;->b()I

    move-result v14

    if-nez v14, :cond_1b4

    new-instance v20, Ll4/j;

    const/4 v9, 0x0

    new-array v12, v9, [J

    new-array v13, v9, [I

    new-array v14, v9, [J

    new-array v15, v9, [I

    const/16 v23, 0x0

    move-object/from16 v21, v12

    move-object/from16 v22, v13

    move-object/from16 v24, v14

    move-object/from16 v25, v15

    invoke-direct/range {v20 .. v25}, Ll4/j;-><init>([J[II[J[I)V

    move-object/from16 v16, v1

    move-object/from16 v38, v2

    move-object/from16 v26, v3

    move-wide/from16 v22, v4

    move-object/from16 v43, v6

    move/from16 v39, v7

    move-object/from16 v24, v8

    move-object/from16 v31, v11

    move-object/from16 v1, v20

    goto/16 :goto_5d4

    :cond_1b4
    move-wide/from16 v20, v12

    sget v12, Ll4/a;->s0:I

    invoke-virtual {v9, v12}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v12

    if-nez v12, :cond_1c6

    sget v12, Ll4/a;->t0:I

    invoke-virtual {v9, v12}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v12

    const/4 v13, 0x1

    goto :goto_1c7

    :cond_1c6
    const/4 v13, 0x0

    :goto_1c7
    iget-object v12, v12, Ll4/a$b;->O0:Lb5/m;

    move-object/from16 v16, v1

    sget v1, Ll4/a;->p0:I

    invoke-virtual {v9, v1}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v1

    iget-object v1, v1, Ll4/a$b;->O0:Lb5/m;

    move-wide/from16 v22, v4

    sget v4, Ll4/a;->m0:I

    invoke-virtual {v9, v4}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v4

    iget-object v4, v4, Ll4/a$b;->O0:Lb5/m;

    sget v5, Ll4/a;->n0:I

    invoke-virtual {v9, v5}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v5

    if-eqz v5, :cond_1ea

    iget-object v5, v5, Ll4/a$b;->O0:Lb5/m;

    :goto_1e7
    move-object/from16 v24, v8

    goto :goto_1ec

    :cond_1ea
    const/4 v5, 0x0

    goto :goto_1e7

    :goto_1ec
    sget v8, Ll4/a;->o0:I

    invoke-virtual {v9, v8}, Ll4/a$a;->d(I)Ll4/a$b;

    move-result-object v8

    if-eqz v8, :cond_1f7

    iget-object v8, v8, Ll4/a$b;->O0:Lb5/m;

    goto :goto_1f8

    :cond_1f7
    const/4 v8, 0x0

    :goto_1f8
    new-instance v9, Ll4/b$a;

    invoke-direct {v9, v1, v12, v13}, Ll4/b$a;-><init>(Lb5/m;Lb5/m;Z)V

    const/16 v1, 0xc

    invoke-virtual {v4, v1}, Lb5/m;->w(I)V

    invoke-virtual {v4}, Lb5/m;->q()I

    move-result v12

    add-int/lit8 v12, v12, -0x1

    invoke-virtual {v4}, Lb5/m;->q()I

    move-result v13

    move-object/from16 v18, v4

    invoke-virtual/range {v18 .. v18}, Lb5/m;->q()I

    move-result v4

    if-eqz v8, :cond_21c

    invoke-virtual {v8, v1}, Lb5/m;->w(I)V

    invoke-virtual {v8}, Lb5/m;->q()I

    move-result v25

    goto :goto_21e

    :cond_21c
    const/16 v25, 0x0

    :goto_21e
    const/16 v26, -0x1

    if-eqz v5, :cond_234

    invoke-virtual {v5, v1}, Lb5/m;->w(I)V

    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v27

    if-lez v27, :cond_232

    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v26

    add-int/lit8 v26, v26, -0x1

    goto :goto_236

    :cond_232
    const/4 v5, 0x0

    goto :goto_236

    :cond_234
    const/16 v27, 0x0

    :goto_236
    invoke-interface {v15}, Ll4/b$b;->c()Z

    move-result v28

    const-wide/16 v29, 0x0

    if-eqz v28, :cond_2fd

    const-string v1, "audio/raw"

    move-object/from16 v31, v5

    iget-object v5, v11, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2ff

    if-nez v12, :cond_2ff

    if-nez v25, :cond_2ff

    if-nez v27, :cond_2ff

    iget v1, v9, Ll4/b$a;->a:I

    new-array v5, v1, [J

    new-array v8, v1, [I

    :goto_256
    invoke-virtual {v9}, Ll4/b$a;->a()Z

    move-result v12

    if-eqz v12, :cond_269

    iget v12, v9, Ll4/b$a;->b:I

    move/from16 v18, v12

    iget-wide v12, v9, Ll4/b$a;->d:J

    aput-wide v12, v5, v18

    iget v12, v9, Ll4/b$a;->c:I

    aput v12, v8, v18

    goto :goto_256

    :cond_269
    invoke-interface {v15}, Ll4/b$b;->a()I

    move-result v9

    int-to-long v12, v4

    const/16 v4, 0x2000

    div-int/2addr v4, v9

    move-object/from16 v18, v5

    const/4 v5, 0x0

    const/4 v15, 0x0

    :goto_275
    if-ge v15, v1, :cond_284

    aget v25, v8, v15

    add-int v25, v25, v4

    add-int/lit8 v25, v25, -0x1

    div-int v25, v25, v4

    add-int v5, v25, v5

    add-int/lit8 v15, v15, 0x1

    goto :goto_275

    :cond_284
    new-array v15, v5, [J

    move-object/from16 v25, v8

    new-array v8, v5, [I

    move-object/from16 v26, v8

    new-array v8, v5, [J

    new-array v5, v5, [I

    move-object/from16 v27, v5

    const/4 v5, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    :goto_299
    if-ge v5, v1, :cond_2ed

    aget v34, v25, v5

    aget-wide v35, v18, v5

    move/from16 v37, v32

    move/from16 v32, v5

    move/from16 v5, v37

    move/from16 v37, v34

    move-object/from16 v34, v8

    move/from16 v8, v37

    move/from16 v37, v1

    move/from16 v1, v31

    :goto_2af
    if-lez v8, :cond_2db

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v31

    aput-wide v35, v15, v33

    move/from16 v38, v4

    mul-int v4, v9, v31

    aput v4, v26, v33

    invoke-static {v1, v4}, Ljava/lang/Math;->max(II)I

    move-result v1

    move v4, v8

    move/from16 v39, v9

    int-to-long v8, v5

    mul-long v8, v8, v12

    aput-wide v8, v34, v33

    aput v17, v27, v33

    aget v8, v26, v33

    int-to-long v8, v8

    add-long v35, v35, v8

    add-int v5, v5, v31

    sub-int v8, v4, v31

    add-int/lit8 v33, v33, 0x1

    move/from16 v4, v38

    move/from16 v9, v39

    goto :goto_2af

    :cond_2db
    move/from16 v38, v4

    move/from16 v39, v9

    add-int/lit8 v4, v32, 0x1

    move/from16 v31, v1

    move/from16 v32, v5

    move-object/from16 v8, v34

    move/from16 v1, v37

    move v5, v4

    move/from16 v4, v38

    goto :goto_299

    :cond_2ed
    move-object/from16 v34, v8

    move-object/from16 v38, v2

    move-object/from16 v43, v6

    move-object/from16 v45, v15

    move-object/from16 v46, v26

    move-object/from16 v49, v27

    move/from16 v47, v31

    goto/16 :goto_40d

    :cond_2fd
    move-object/from16 v31, v5

    :cond_2ff
    new-array v1, v14, [J

    new-array v5, v14, [I

    move-object/from16 v32, v1

    new-array v1, v14, [J

    move-object/from16 v33, v1

    new-array v1, v14, [I

    move-object/from16 v38, v2

    move-object/from16 v34, v8

    move-object/from16 v37, v15

    move/from16 v36, v25

    move/from16 v15, v26

    move/from16 v2, v27

    move-wide/from16 v39, v29

    move-wide/from16 v41, v39

    const/4 v8, 0x0

    const/16 v26, 0x0

    const/16 v35, 0x0

    move-object/from16 v25, v1

    move-object/from16 v27, v5

    const/4 v1, 0x0

    const/4 v5, 0x0

    :goto_326
    if-ge v1, v14, :cond_3a8

    :goto_328
    if-nez v5, :cond_33c

    invoke-virtual {v9}, Ll4/b$a;->a()Z

    move-result v5

    invoke-static {v5}, La1/h;->f(Z)V

    move-object/from16 v43, v6

    iget-wide v5, v9, Ll4/b$a;->d:J

    move-wide/from16 v39, v5

    iget v5, v9, Ll4/b$a;->c:I

    move-object/from16 v6, v43

    goto :goto_328

    :cond_33c
    move-object/from16 v43, v6

    if-eqz v34, :cond_351

    :goto_340
    if-nez v26, :cond_34f

    if-lez v36, :cond_34f

    invoke-virtual/range {v34 .. v34}, Lb5/m;->q()I

    move-result v26

    invoke-virtual/range {v34 .. v34}, Lb5/m;->e()I

    move-result v35

    add-int/lit8 v36, v36, -0x1

    goto :goto_340

    :cond_34f
    add-int/lit8 v26, v26, -0x1

    :cond_351
    move/from16 v6, v35

    aput-wide v39, v32, v1

    move/from16 v35, v5

    invoke-interface/range {v37 .. v37}, Ll4/b$b;->a()I

    move-result v5

    aput v5, v27, v1

    if-le v5, v8, :cond_362

    :goto_35f
    move-object/from16 v44, v9

    goto :goto_364

    :cond_362
    move v5, v8

    goto :goto_35f

    :goto_364
    int-to-long v8, v6

    add-long v8, v41, v8

    aput-wide v8, v33, v1

    if-nez v31, :cond_36d

    const/4 v8, 0x1

    goto :goto_36e

    :cond_36d
    const/4 v8, 0x0

    :goto_36e
    aput v8, v25, v1

    if-ne v1, v15, :cond_37f

    aput v17, v25, v1

    add-int/lit8 v2, v2, -0x1

    if-lez v2, :cond_37f

    invoke-virtual/range {v31 .. v31}, Lb5/m;->q()I

    move-result v8

    add-int/lit8 v8, v8, -0x1

    move v15, v8

    :cond_37f
    int-to-long v8, v4

    add-long v41, v41, v8

    add-int/lit8 v13, v13, -0x1

    if-nez v13, :cond_394

    if-lez v12, :cond_394

    invoke-virtual/range {v18 .. v18}, Lb5/m;->q()I

    move-result v4

    invoke-virtual/range {v18 .. v18}, Lb5/m;->q()I

    move-result v8

    add-int/lit8 v12, v12, -0x1

    move v13, v4

    move v4, v8

    :cond_394
    aget v8, v27, v1

    int-to-long v8, v8

    add-long v39, v39, v8

    add-int/lit8 v8, v35, -0x1

    add-int/lit8 v1, v1, 0x1

    move v9, v8

    move v8, v5

    move v5, v9

    move/from16 v35, v6

    move-object/from16 v6, v43

    move-object/from16 v9, v44

    goto/16 :goto_326

    :cond_3a8
    move-object/from16 v43, v6

    if-nez v26, :cond_3ae

    const/4 v1, 0x1

    goto :goto_3af

    :cond_3ae
    const/4 v1, 0x0

    :goto_3af
    invoke-static {v1}, La1/h;->d(Z)V

    :goto_3b2
    if-lez v36, :cond_3c6

    invoke-virtual/range {v34 .. v34}, Lb5/m;->q()I

    move-result v1

    if-nez v1, :cond_3bc

    const/4 v1, 0x1

    goto :goto_3bd

    :cond_3bc
    const/4 v1, 0x0

    :goto_3bd
    invoke-static {v1}, La1/h;->d(Z)V

    invoke-virtual/range {v34 .. v34}, Lb5/m;->e()I

    add-int/lit8 v36, v36, -0x1

    goto :goto_3b2

    :cond_3c6
    if-nez v2, :cond_3ce

    if-nez v13, :cond_3ce

    if-nez v5, :cond_3ce

    if-eqz v12, :cond_403

    :cond_3ce
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "Inconsistent stbl box for track "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v10, Ll4/g;->a:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ": remainingSynchronizationSamples "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesInChunk "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingTimestampDeltaChanges "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AtomParsers"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_403
    move/from16 v47, v8

    move-object/from16 v49, v25

    move-object/from16 v46, v27

    move-object/from16 v45, v32

    move-object/from16 v8, v33

    :goto_40d
    iget-object v1, v10, Ll4/g;->g:[J

    iget-object v2, v10, Ll4/g;->h:[J

    if-nez v1, :cond_468

    iget-wide v1, v10, Ll4/g;->c:J

    const-wide/32 v4, 0xf4240

    cmp-long v6, v1, v4

    if-ltz v6, :cond_42f

    rem-long v12, v1, v4

    cmp-long v9, v12, v29

    if-nez v9, :cond_42f

    div-long/2addr v1, v4

    const/4 v4, 0x0

    :goto_424
    array-length v5, v8

    if-ge v4, v5, :cond_457

    aget-wide v5, v8, v4

    div-long/2addr v5, v1

    aput-wide v5, v8, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_424

    :cond_42f
    if-gez v6, :cond_445

    rem-long v12, v4, v1

    cmp-long v6, v12, v29

    if-nez v6, :cond_445

    div-long/2addr v4, v1

    const/4 v1, 0x0

    :goto_439
    array-length v2, v8

    if-ge v1, v2, :cond_457

    aget-wide v12, v8, v1

    mul-long v12, v12, v4

    aput-wide v12, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_439

    :cond_445
    long-to-double v4, v4

    long-to-double v1, v1

    div-double/2addr v4, v1

    const/4 v1, 0x0

    :goto_449
    array-length v2, v8

    if-ge v1, v2, :cond_457

    aget-wide v12, v8, v1

    long-to-double v12, v12

    mul-double v12, v12, v4

    double-to-long v12, v12

    aput-wide v12, v8, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_449

    :cond_457
    new-instance v44, Ll4/j;

    move-object/from16 v48, v8

    invoke-direct/range {v44 .. v49}, Ll4/j;-><init>([J[II[J[I)V

    :goto_45e
    move-object/from16 v26, v3

    move/from16 v39, v7

    move-object/from16 v31, v11

    move-object/from16 v1, v44

    goto/16 :goto_5d4

    :cond_468
    move-object v4, v8

    array-length v5, v1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_499

    const/16 v19, 0x0

    aget-wide v5, v1, v19

    cmp-long v8, v5, v29

    if-nez v8, :cond_499

    const/4 v1, 0x0

    :goto_476
    array-length v5, v4

    if-ge v1, v5, :cond_491

    aget-wide v5, v4, v1

    aget-wide v8, v2, v19

    sub-long v29, v5, v8

    const-wide/32 v31, 0xf4240

    iget-wide v5, v10, Ll4/g;->c:J

    move-wide/from16 v33, v5

    invoke-static/range {v29 .. v34}, Lb5/r;->m(JJJ)J

    move-result-wide v5

    aput-wide v5, v4, v1

    add-int/lit8 v1, v1, 0x1

    const/16 v19, 0x0

    goto :goto_476

    :cond_491
    new-instance v44, Ll4/j;

    move-object/from16 v48, v4

    invoke-direct/range {v44 .. v49}, Ll4/j;-><init>([J[II[J[I)V

    goto :goto_45e

    :cond_499
    move-object v6, v4

    move-object/from16 v15, v45

    move-object/from16 v4, v46

    move-object/from16 v5, v49

    move-object/from16 v18, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_4a6
    array-length v2, v1

    if-ge v8, v2, :cond_4f1

    move v2, v8

    move/from16 v25, v9

    aget-wide v8, v18, v2

    cmp-long v26, v8, v20

    if-eqz v26, :cond_4e2

    aget-wide v31, v1, v2

    move/from16 v27, v2

    move-object/from16 v26, v3

    iget-wide v2, v10, Ll4/g;->c:J

    move-wide/from16 v33, v2

    iget-wide v2, v10, Ll4/g;->d:J

    move-wide/from16 v35, v2

    invoke-static/range {v31 .. v36}, Lb5/r;->m(JJJ)J

    move-result-wide v2

    move-wide/from16 v31, v2

    const/4 v2, 0x1

    invoke-static {v6, v8, v9, v2, v2}, Lb5/r;->b([JJZZ)I

    move-result v3

    add-long v8, v8, v31

    move-object/from16 v31, v11

    const/4 v11, 0x0

    invoke-static {v6, v8, v9, v2, v11}, Lb5/r;->b([JJZZ)I

    move-result v8

    sub-int v2, v8, v3

    add-int/2addr v2, v12

    if-eq v13, v3, :cond_4db

    const/4 v3, 0x1

    goto :goto_4dc

    :cond_4db
    const/4 v3, 0x0

    :goto_4dc
    or-int v3, v25, v3

    move v12, v2

    move v9, v3

    move v13, v8

    goto :goto_4ea

    :cond_4e2
    move/from16 v27, v2

    move-object/from16 v26, v3

    move-object/from16 v31, v11

    move/from16 v9, v25

    :goto_4ea
    add-int/lit8 v8, v27, 0x1

    move-object/from16 v3, v26

    move-object/from16 v11, v31

    goto :goto_4a6

    :cond_4f1
    move-object/from16 v26, v3

    move/from16 v25, v9

    move-object/from16 v31, v11

    if-eq v12, v14, :cond_4fb

    const/4 v2, 0x1

    goto :goto_4fc

    :cond_4fb
    const/4 v2, 0x0

    :goto_4fc
    or-int v2, v25, v2

    if-eqz v2, :cond_503

    new-array v3, v12, [J

    goto :goto_504

    :cond_503
    move-object v3, v15

    :goto_504
    if-eqz v2, :cond_509

    new-array v8, v12, [I

    goto :goto_50a

    :cond_509
    move-object v8, v4

    :goto_50a
    if-eqz v2, :cond_50e

    const/16 v47, 0x0

    :cond_50e
    if-eqz v2, :cond_513

    new-array v9, v12, [I

    goto :goto_514

    :cond_513
    move-object v9, v5

    :goto_514
    new-array v11, v12, [J

    move-wide/from16 v32, v29

    move/from16 v35, v47

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_51c
    array-length v14, v1

    if-ge v12, v14, :cond_5a8

    move-object v14, v1

    move/from16 v25, v2

    aget-wide v1, v18, v12

    aget-wide v44, v14, v12

    cmp-long v27, v1, v20

    if-eqz v27, :cond_590

    move-object/from16 v27, v11

    move/from16 v29, v12

    iget-wide v11, v10, Ll4/g;->c:J

    move-wide/from16 v46, v11

    iget-wide v11, v10, Ll4/g;->d:J

    move-wide/from16 v48, v11

    invoke-static/range {v44 .. v49}, Lb5/r;->m(JJJ)J

    move-result-wide v11

    add-long/2addr v11, v1

    move/from16 v39, v7

    move-object/from16 v30, v14

    const/4 v14, 0x1

    invoke-static {v6, v1, v2, v14, v14}, Lb5/r;->b([JJZZ)I

    move-result v7

    move-wide/from16 v40, v1

    const/4 v1, 0x0

    invoke-static {v6, v11, v12, v14, v1}, Lb5/r;->b([JJZZ)I

    move-result v2

    if-eqz v25, :cond_558

    sub-int v1, v2, v7

    invoke-static {v15, v7, v3, v13, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v4, v7, v8, v13, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v5, v7, v9, v13, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_558
    move/from16 v1, v35

    :goto_55a
    if-ge v7, v2, :cond_58c

    const-wide/32 v34, 0xf4240

    iget-wide v11, v10, Ll4/g;->d:J

    move-wide/from16 v36, v11

    invoke-static/range {v32 .. v37}, Lb5/r;->m(JJJ)J

    move-result-wide v11

    aget-wide v34, v6, v7

    sub-long v46, v34, v40

    const-wide/32 v48, 0xf4240

    move/from16 v34, v2

    move-object v14, v3

    iget-wide v2, v10, Ll4/g;->c:J

    move-wide/from16 v50, v2

    invoke-static/range {v46 .. v51}, Lb5/r;->m(JJJ)J

    move-result-wide v2

    add-long/2addr v11, v2

    aput-wide v11, v27, v13

    if-eqz v25, :cond_584

    aget v2, v8, v13

    if-le v2, v1, :cond_584

    aget v1, v4, v7

    :cond_584
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v7, v7, 0x1

    move-object v3, v14

    move/from16 v2, v34

    goto :goto_55a

    :cond_58c
    move/from16 v35, v1

    :goto_58e
    move-object v14, v3

    goto :goto_599

    :cond_590
    move/from16 v39, v7

    move-object/from16 v27, v11

    move/from16 v29, v12

    move-object/from16 v30, v14

    goto :goto_58e

    :goto_599
    add-long v32, v32, v44

    add-int/lit8 v12, v29, 0x1

    move-object v3, v14

    move/from16 v2, v25

    move-object/from16 v11, v27

    move-object/from16 v1, v30

    move/from16 v7, v39

    goto/16 :goto_51c

    :cond_5a8
    move-object v14, v3

    move/from16 v39, v7

    move-object/from16 v27, v11

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_5af
    array-length v3, v9

    if-ge v1, v3, :cond_5c3

    if-nez v2, :cond_5c3

    aget v3, v9, v1

    const/16 v17, 0x1

    and-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_5be

    const/4 v3, 0x1

    goto :goto_5bf

    :cond_5be
    const/4 v3, 0x0

    :goto_5bf
    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_5af

    :cond_5c3
    if-eqz v2, :cond_686

    new-instance v32, Ll4/j;

    move-object/from16 v34, v8

    move-object/from16 v37, v9

    move-object/from16 v33, v14

    move-object/from16 v36, v27

    invoke-direct/range {v32 .. v37}, Ll4/j;-><init>([J[II[J[I)V

    move-object/from16 v1, v32

    :goto_5d4
    iget v2, v1, Ll4/j;->a:I

    if-nez v2, :cond_5de

    move-object/from16 v5, v26

    move-object/from16 v3, v43

    goto/16 :goto_671

    :cond_5de
    new-instance v2, Ll4/e$a;

    iget-object v3, v0, Ll4/e;->n:Li4/f;

    move/from16 v4, v39

    invoke-interface {v3, v4}, Li4/f;->k(I)Li4/m;

    move-result-object v3

    invoke-direct {v2, v10, v1, v3}, Ll4/e$a;-><init>(Ll4/g;Ll4/j;Li4/m;)V

    iget v5, v1, Ll4/j;->d:I

    add-int/lit8 v48, v5, 0x1e

    new-instance v44, Lcom/google/android/exoplayer/MediaFormat;

    move-object/from16 v5, v31

    iget-object v6, v5, Lcom/google/android/exoplayer/MediaFormat;->a:Ljava/lang/String;

    iget-object v7, v5, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    iget v8, v5, Lcom/google/android/exoplayer/MediaFormat;->c:I

    iget-wide v9, v5, Lcom/google/android/exoplayer/MediaFormat;->e:J

    iget v11, v5, Lcom/google/android/exoplayer/MediaFormat;->h:I

    iget v12, v5, Lcom/google/android/exoplayer/MediaFormat;->i:I

    iget v13, v5, Lcom/google/android/exoplayer/MediaFormat;->l:I

    iget v14, v5, Lcom/google/android/exoplayer/MediaFormat;->m:F

    iget v15, v5, Lcom/google/android/exoplayer/MediaFormat;->q:I

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->r:I

    move/from16 v56, v4

    iget-object v4, v5, Lcom/google/android/exoplayer/MediaFormat;->v:Ljava/lang/String;

    move-object/from16 v45, v6

    move-object/from16 v46, v7

    iget-wide v6, v5, Lcom/google/android/exoplayer/MediaFormat;->w:J

    move-object/from16 v57, v4

    iget-object v4, v5, Lcom/google/android/exoplayer/MediaFormat;->f:Ljava/util/List;

    move-object/from16 v60, v4

    iget-boolean v4, v5, Lcom/google/android/exoplayer/MediaFormat;->g:Z

    move/from16 v61, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->j:I

    move/from16 v62, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->k:I

    move/from16 v63, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->s:I

    move/from16 v64, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->t:I

    move/from16 v65, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->u:I

    move/from16 v66, v4

    iget-object v4, v5, Lcom/google/android/exoplayer/MediaFormat;->o:[B

    move-object/from16 v67, v4

    iget v4, v5, Lcom/google/android/exoplayer/MediaFormat;->n:I

    iget-object v5, v5, Lcom/google/android/exoplayer/MediaFormat;->p:Lcom/google/android/exoplayer/ColorInfo;

    move/from16 v68, v4

    move-object/from16 v69, v5

    move-wide/from16 v58, v6

    move/from16 v47, v8

    move-wide/from16 v49, v9

    move/from16 v51, v11

    move/from16 v52, v12

    move/from16 v53, v13

    move/from16 v54, v14

    move/from16 v55, v15

    invoke-direct/range {v44 .. v69}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object/from16 v4, v44

    move-object/from16 v5, v26

    if-eqz v26, :cond_65e

    iget v6, v5, Li4/i;->a:I

    iget v7, v5, Li4/i;->b:I

    invoke-virtual {v4, v6, v7}, Lcom/google/android/exoplayer/MediaFormat;->c(II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v44

    move-object/from16 v4, v44

    :cond_65e
    invoke-interface {v3, v4}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    move-object/from16 v3, v43

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, v1, Ll4/j;->b:[J

    const/16 v19, 0x0

    aget-wide v6, v1, v19

    cmp-long v1, v6, v22

    if-gez v1, :cond_671

    goto :goto_673

    :cond_671
    :goto_671
    move-wide/from16 v6, v22

    :goto_673
    add-int/lit8 v1, v39, 0x1

    move-wide/from16 v70, v6

    move-object v6, v3

    move-object v3, v5

    move-wide/from16 v4, v70

    move v7, v1

    move-object/from16 v1, v16

    move-object/from16 v8, v24

    move-object/from16 v2, v38

    const/16 v17, 0x1

    goto/16 :goto_122

    :cond_686
    new-instance v1, Lc4/b0;

    const-string v2, "The edited sample sequence does not contain a sync sample."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_68e
    new-instance v1, Lc4/b0;

    const-string v2, "Track has no sample table size information"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_696
    move-object/from16 v16, v1

    move-object v3, v6

    const/4 v1, 0x0

    new-array v1, v1, [Ll4/e$a;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ll4/e$a;

    iput-object v1, v0, Ll4/e;->o:[Ll4/e$a;

    iget-object v1, v0, Ll4/e;->n:Li4/f;

    invoke-interface {v1}, Li4/f;->e()V

    iget-object v1, v0, Ll4/e;->n:Li4/f;

    invoke-interface {v1, v0}, Li4/f;->d(Li4/l;)V

    invoke-virtual/range {v16 .. v16}, Ljava/util/AbstractCollection;->clear()V

    const/4 v1, 0x3

    iput v1, v0, Ll4/e;->f:I

    goto/16 :goto_2

    :cond_6b6
    move-object/from16 v16, v1

    move-object/from16 v38, v2

    invoke-virtual/range {v16 .. v16}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual/range {v16 .. v16}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ll4/a$a;

    iget-object v1, v1, Ll4/a$a;->Q0:Ljava/util/ArrayList;

    move-object/from16 v2, v38

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2

    :cond_6cf
    iget v1, v0, Ll4/e;->f:I

    const/4 v2, 0x3

    if-eq v1, v2, :cond_6da

    const/4 v14, 0x1

    iput v14, v0, Ll4/e;->f:I

    const/4 v1, 0x0

    iput v1, v0, Ll4/e;->i:I

    :cond_6da
    return-void
.end method

###### Class l4.e.a (l4.e$a)
.class public final Ll4/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ll4/g;

.field public final b:Ll4/j;

.field public final c:Li4/m;

.field public d:I


# direct methods
.method public constructor <init>(Ll4/g;Ll4/j;Li4/m;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll4/e$a;->a:Ll4/g;

    iput-object p2, p0, Ll4/e$a;->b:Ll4/j;

    iput-object p3, p0, Ll4/e$a;->c:Li4/m;

    return-void
.end method
