###### Class n4.l (n4.l)
.class public final Ln4/l;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# instance fields
.field public final b:Ln4/m;

.field public final c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ln4/l$a;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lb5/m;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:Li4/f;


# direct methods
.method public constructor <init>()V
    .registers 4

    new-instance v0, Ln4/m;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ln4/m;-><init>(J)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ln4/l;->b:Ln4/m;

    new-instance v0, Lb5/m;

    const/16 v1, 0x1000

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Ln4/l;->d:Lb5/m;

    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Ln4/l;->c:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Ln4/l;->b:Ln4/m;

    const-wide/high16 v1, -0x8000000000000000L

    iput-wide v1, v0, Ln4/m;->c:J

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_8
    iget-object v2, p0, Ln4/l;->c:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_22

    iget-object v2, p0, Ln4/l;->c:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ln4/l$a;

    iput-boolean v0, v2, Ln4/l$a;->f:Z

    iget-object v2, v2, Ln4/l$a;->a:Ln4/e;

    invoke-virtual {v2}, Ln4/e;->d()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_22
    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/16 v0, 0xe

    new-array v1, v0, [B

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, v0, v2}, Li4/b;->b([BIIZ)Z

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

    if-eq v7, v0, :cond_2a

    goto :goto_71

    :cond_2a
    const/4 v0, 0x4

    aget-byte v7, v1, v0

    and-int/lit16 v7, v7, 0xc4

    const/16 v8, 0x44

    if-eq v7, v8, :cond_34

    goto :goto_71

    :cond_34
    const/4 v7, 0x6

    aget-byte v7, v1, v7

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_3b

    goto :goto_71

    :cond_3b
    aget-byte v7, v1, v6

    and-int/2addr v7, v0

    if-eq v7, v0, :cond_41

    goto :goto_71

    :cond_41
    const/16 v0, 0x9

    aget-byte v0, v1, v0

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_49

    goto :goto_71

    :cond_49
    const/16 v0, 0xc

    aget-byte v0, v1, v0

    and-int/2addr v0, v5

    if-eq v0, v5, :cond_51

    goto :goto_71

    :cond_51
    const/16 v0, 0xd

    aget-byte v0, v1, v0

    and-int/lit8 v0, v0, 0x7

    invoke-virtual {p1, v0, v2}, Li4/b;->a(IZ)Z

    invoke-virtual {p1, v1, v2, v5, v2}, Li4/b;->b([BIIZ)Z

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

    if-ne v3, p1, :cond_71

    return v3

    :cond_71
    :goto_71
    return v2
.end method

.method public final f(Li4/f;)V
    .registers 3

    iput-object p1, p0, Ln4/l;->h:Li4/f;

    sget-object v0, Li4/l;->a:Li4/l$a;

    invoke-interface {p1, v0}, Li4/f;->d(Li4/l;)V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Ln4/l;->d:Lb5/m;

    iget-object v3, v2, Lb5/m;->a:[B

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x1

    invoke-virtual {v1, v3, v4, v5, v6}, Li4/b;->b([BIIZ)Z

    move-result v3

    if-nez v3, :cond_12

    goto :goto_1d

    :cond_12
    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    const/16 v7, 0x1b9

    if-ne v3, v7, :cond_1f

    :goto_1d
    const/4 v1, -0x1

    return v1

    :cond_1f
    const/16 v7, 0x1ba

    if-ne v3, v7, :cond_3e

    iget-object v3, v2, Lb5/m;->a:[B

    const/16 v5, 0xa

    invoke-virtual {v1, v3, v4, v5, v4}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v2

    and-int/lit8 v2, v2, 0x7

    add-int/lit8 v2, v2, 0xe

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    return v4

    :cond_3e
    const/16 v7, 0x1bb

    const/4 v8, 0x2

    const/4 v9, 0x6

    if-ne v3, v7, :cond_55

    iget-object v3, v2, Lb5/m;->a:[B

    invoke-virtual {v1, v3, v4, v8, v4}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v2

    add-int/2addr v2, v9

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    return v4

    :cond_55
    and-int/lit16 v7, v3, -0x100

    const/16 v10, 0x8

    shr-int/2addr v7, v10

    if-eq v7, v6, :cond_60

    invoke-virtual {v1, v6}, Li4/b;->f(I)V

    return v4

    :cond_60
    and-int/lit16 v7, v3, 0xff

    iget-object v11, v0, Ln4/l;->c:Landroid/util/SparseArray;

    invoke-virtual {v11, v7}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ln4/l$a;

    iget-boolean v13, v0, Ln4/l;->e:Z

    if-nez v13, :cond_d9

    if-nez v12, :cond_c1

    iget-boolean v13, v0, Ln4/l;->f:Z

    if-nez v13, :cond_86

    const/16 v14, 0xbd

    if-ne v7, v14, :cond_86

    new-instance v3, Ln4/a;

    iget-object v13, v0, Ln4/l;->h:Li4/f;

    invoke-interface {v13, v7}, Li4/f;->k(I)Li4/m;

    move-result-object v13

    invoke-direct {v3, v13, v4}, Ln4/a;-><init>(Li4/m;Z)V

    iput-boolean v6, v0, Ln4/l;->f:Z

    goto :goto_b5

    :cond_86
    if-nez v13, :cond_9c

    and-int/lit16 v13, v3, 0xe0

    const/16 v14, 0xc0

    if-ne v13, v14, :cond_9c

    new-instance v3, Ln4/j;

    iget-object v13, v0, Ln4/l;->h:Li4/f;

    invoke-interface {v13, v7}, Li4/f;->k(I)Li4/m;

    move-result-object v13

    invoke-direct {v3, v13}, Ln4/j;-><init>(Li4/m;)V

    iput-boolean v6, v0, Ln4/l;->f:Z

    goto :goto_b5

    :cond_9c
    iget-boolean v13, v0, Ln4/l;->g:Z

    if-nez v13, :cond_b4

    and-int/lit16 v3, v3, 0xf0

    const/16 v13, 0xe0

    if-ne v3, v13, :cond_b4

    new-instance v3, Ln4/f;

    iget-object v13, v0, Ln4/l;->h:Li4/f;

    invoke-interface {v13, v7}, Li4/f;->k(I)Li4/m;

    move-result-object v13

    invoke-direct {v3, v13}, Ln4/f;-><init>(Li4/m;)V

    iput-boolean v6, v0, Ln4/l;->g:Z

    goto :goto_b5

    :cond_b4
    const/4 v3, 0x0

    :goto_b5
    if-eqz v3, :cond_c1

    new-instance v12, Ln4/l$a;

    iget-object v13, v0, Ln4/l;->b:Ln4/m;

    invoke-direct {v12, v3, v13}, Ln4/l$a;-><init>(Ln4/e;Ln4/m;)V

    invoke-virtual {v11, v7, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_c1
    iget-boolean v3, v0, Ln4/l;->f:Z

    if-eqz v3, :cond_c9

    iget-boolean v3, v0, Ln4/l;->g:Z

    if-nez v3, :cond_d2

    :cond_c9
    iget-wide v13, v1, Li4/b;->c:J

    const-wide/32 v15, 0x100000

    cmp-long v3, v13, v15

    if-lez v3, :cond_d9

    :cond_d2
    iput-boolean v6, v0, Ln4/l;->e:Z

    iget-object v3, v0, Ln4/l;->h:Li4/f;

    invoke-interface {v3}, Li4/f;->e()V

    :cond_d9
    iget-object v3, v2, Lb5/m;->a:[B

    invoke-virtual {v1, v3, v4, v8, v4}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v2, v4}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v3

    add-int/2addr v3, v9

    if-nez v12, :cond_ec

    invoke-virtual {v1, v3}, Li4/b;->f(I)V

    return v4

    :cond_ec
    invoke-virtual {v2}, Lb5/m;->b()I

    move-result v7

    if-ge v7, v3, :cond_f7

    new-array v7, v3, [B

    invoke-virtual {v2, v3, v7}, Lb5/m;->u(I[B)V

    :cond_f7
    iget-object v7, v2, Lb5/m;->a:[B

    invoke-virtual {v1, v7, v4, v3, v4}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v2, v9}, Lb5/m;->w(I)V

    invoke-virtual {v2, v3}, Lb5/m;->v(I)V

    iget-object v1, v12, Ln4/l$a;->a:Ln4/e;

    iget-object v3, v12, Ln4/l$a;->c:Lb5/l;

    iget-object v7, v3, Lb5/l;->b:[B

    const/4 v8, 0x3

    invoke-virtual {v2, v4, v7, v8}, Lb5/m;->c(I[BI)V

    invoke-virtual {v3, v4}, Lb5/l;->i(I)V

    invoke-virtual {v3, v10}, Lb5/l;->l(I)V

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v7

    iput-boolean v7, v12, Ln4/l$a;->d:Z

    invoke-virtual {v3}, Lb5/l;->e()Z

    move-result v7

    iput-boolean v7, v12, Ln4/l$a;->e:Z

    invoke-virtual {v3, v9}, Lb5/l;->l(I)V

    invoke-virtual {v3, v10}, Lb5/l;->f(I)I

    move-result v7

    iget-object v9, v3, Lb5/l;->b:[B

    invoke-virtual {v2, v4, v9, v7}, Lb5/m;->c(I[BI)V

    invoke-virtual {v3, v4}, Lb5/l;->i(I)V

    iget-object v7, v12, Ln4/l$a;->b:Ln4/m;

    const-wide/16 v9, 0x0

    iput-wide v9, v12, Ln4/l$a;->g:J

    iget-boolean v9, v12, Ln4/l$a;->d:Z

    if-eqz v9, :cond_192

    invoke-virtual {v3, v5}, Lb5/l;->l(I)V

    invoke-virtual {v3, v8}, Lb5/l;->f(I)I

    move-result v9

    int-to-long v9, v9

    const/16 v11, 0x1e

    shl-long/2addr v9, v11

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    const/16 v13, 0xf

    invoke-virtual {v3, v13}, Lb5/l;->f(I)I

    move-result v14

    shl-int/2addr v14, v13

    int-to-long v14, v14

    or-long/2addr v9, v14

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    invoke-virtual {v3, v13}, Lb5/l;->f(I)I

    move-result v14

    int-to-long v14, v14

    or-long/2addr v9, v14

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    iget-boolean v14, v12, Ln4/l$a;->f:Z

    if-nez v14, :cond_189

    iget-boolean v14, v12, Ln4/l$a;->e:Z

    if-eqz v14, :cond_189

    invoke-virtual {v3, v5}, Lb5/l;->l(I)V

    invoke-virtual {v3, v8}, Lb5/l;->f(I)I

    move-result v5

    int-to-long v14, v5

    shl-long/2addr v14, v11

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    invoke-virtual {v3, v13}, Lb5/l;->f(I)I

    move-result v5

    shl-int/2addr v5, v13

    const/16 p2, 0x0

    int-to-long v4, v5

    or-long/2addr v4, v14

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    invoke-virtual {v3, v13}, Lb5/l;->f(I)I

    move-result v8

    int-to-long v13, v8

    or-long/2addr v4, v13

    invoke-virtual {v3, v6}, Lb5/l;->l(I)V

    invoke-virtual {v7, v4, v5}, Ln4/m;->a(J)J

    iput-boolean v6, v12, Ln4/l$a;->f:Z

    goto :goto_18b

    :cond_189
    const/16 p2, 0x0

    :goto_18b
    invoke-virtual {v7, v9, v10}, Ln4/m;->a(J)J

    move-result-wide v3

    iput-wide v3, v12, Ln4/l$a;->g:J

    goto :goto_194

    :cond_192
    const/16 p2, 0x0

    :goto_194
    iget-wide v3, v12, Ln4/l$a;->g:J

    invoke-virtual {v1, v3, v4, v6}, Ln4/e;->c(JZ)V

    invoke-virtual {v1, v2}, Ln4/e;->a(Lb5/m;)V

    invoke-virtual {v1}, Ln4/e;->b()V

    invoke-virtual {v2}, Lb5/m;->b()I

    move-result v1

    invoke-virtual {v2, v1}, Lb5/m;->v(I)V

    return p2
.end method

###### Class n4.l.a (n4.l$a)
.class public final Ln4/l$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ln4/e;

.field public final b:Ln4/m;

.field public final c:Lb5/l;

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:J


# direct methods
.method public constructor <init>(Ln4/e;Ln4/m;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln4/l$a;->a:Ln4/e;

    iput-object p2, p0, Ln4/l$a;->b:Ln4/m;

    new-instance p1, Lb5/l;

    const/16 p2, 0x40

    new-array v0, p2, [B

    invoke-direct {p1, v0, p2}, Lb5/l;-><init>([BI)V

    iput-object p1, p0, Ln4/l$a;->c:Lb5/l;

    return-void
.end method
