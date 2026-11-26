###### Class p4.d (p4.d)
.class public final Lp4/d;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final b0:[B

.field public static final c0:[B

.field public static final d0:Ljava/util/UUID;


# instance fields
.field public A:J

.field public B:J

.field public C:J

.field public D:Lb5/g;

.field public E:Lb5/g;

.field public F:Z

.field public G:I

.field public H:J

.field public I:J

.field public J:I

.field public K:I

.field public L:[I

.field public M:I

.field public N:I

.field public O:I

.field public P:I

.field public Q:Z

.field public R:Z

.field public S:Z

.field public T:Z

.field public U:B

.field public V:I

.field public W:I

.field public X:I

.field public Y:Z

.field public Z:Z

.field public a0:Li4/f;

.field public final b:Lp4/a;

.field public final c:Lp4/c;

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lp4/d$b;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Z

.field public final f:Lb5/m;

.field public final g:Lb5/m;

.field public final h:Lb5/m;

.field public final i:Lb5/m;

.field public final j:Lb5/m;

.field public final k:Lb5/m;

.field public final l:Lb5/m;

.field public final m:Lb5/m;

.field public final n:Lb5/m;

.field public o:Ljava/nio/ByteBuffer;

.field public p:J

.field public q:J

.field public r:J

.field public s:J

.field public t:J

.field public u:Lp4/d$b;

.field public v:Z

.field public w:Z

.field public x:I

.field public y:J

.field public z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/16 v0, 0x20

    new-array v0, v0, [B

    fill-array-data v0, :array_24

    sput-object v0, Lp4/d;->b0:[B

    const/16 v0, 0xc

    new-array v0, v0, [B

    fill-array-data v0, :array_38

    sput-object v0, Lp4/d;->c0:[B

    new-instance v0, Ljava/util/UUID;

    const-wide v1, 0x100000000001000L

    const-wide v3, -0x7fffff55ffc7648fL    # -3.607411173533E-312

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/util/UUID;-><init>(JJ)V

    sput-object v0, Lp4/d;->d0:Ljava/util/UUID;

    return-void

    :array_24
    .array-data 1
        0x31t
        0xat
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0x20t
        0x2dt
        0x2dt
        0x3et
        0x20t
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x3at
        0x30t
        0x30t
        0x2ct
        0x30t
        0x30t
        0x30t
        0xat
    .end array-data

    :array_38
    .array-data 1
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
        0x20t
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    new-instance v0, Lp4/a;

    invoke-direct {v0}, Lp4/a;-><init>()V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lp4/d;-><init>(Lp4/a;I)V

    return-void
.end method

.method public constructor <init>(Lp4/a;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lp4/d;->p:J

    iput-wide v0, p0, Lp4/d;->q:J

    iput-wide v0, p0, Lp4/d;->r:J

    iput-wide v0, p0, Lp4/d;->s:J

    iput-wide v0, p0, Lp4/d;->t:J

    iput-wide v0, p0, Lp4/d;->A:J

    iput-wide v0, p0, Lp4/d;->B:J

    iput-wide v0, p0, Lp4/d;->C:J

    iput-object p1, p0, Lp4/d;->b:Lp4/a;

    new-instance v0, Lp4/d$a;

    invoke-direct {v0, p0}, Lp4/d$a;-><init>(Lp4/d;)V

    iput-object v0, p1, Lp4/a;->d:Lp4/d$a;

    const/4 p1, 0x1

    and-int/2addr p2, p1

    if-nez p2, :cond_23

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    iput-boolean p1, p0, Lp4/d;->e:Z

    new-instance p1, Lp4/c;

    invoke-direct {p1}, Lp4/c;-><init>()V

    iput-object p1, p0, Lp4/d;->c:Lp4/c;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lp4/d;->d:Landroid/util/SparseArray;

    new-instance p1, Lb5/m;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lp4/d;->h:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-static {p2}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-direct {p1, v0}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Lp4/d;->i:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lp4/d;->j:Lb5/m;

    new-instance p1, Lb5/m;

    sget-object v0, Lb5/k;->a:[B

    invoke-direct {p1, v0}, Lb5/m;-><init>([B)V

    iput-object p1, p0, Lp4/d;->f:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lp4/d;->g:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/d;->k:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/d;->l:Lb5/m;

    new-instance p1, Lb5/m;

    const/16 p2, 0x8

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lp4/d;->m:Lb5/m;

    new-instance p1, Lb5/m;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/d;->n:Lb5/m;

    return-void
.end method


# virtual methods
.method public final a(Lp4/d$b;J)V
    .registers 16

    const-string v0, "S_TEXT/UTF8"

    iget-object v1, p1, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_83

    iget-object v0, p0, Lp4/d;->l:Lb5/m;

    iget-object v3, v0, Lb5/m;->a:[B

    iget-wide v4, p0, Lp4/d;->I:J

    const-wide/16 v6, -0x1

    cmp-long v8, v4, v6

    if-nez v8, :cond_1b

    sget-object v4, Lp4/d;->c0:[B

    goto :goto_6e

    :cond_1b
    const-wide v6, 0xd693a400L

    div-long v8, v4, v6

    long-to-int v9, v8

    int-to-long v10, v9

    mul-long v10, v10, v6

    sub-long/2addr v4, v10

    const-wide/32 v6, 0x3938700

    div-long v6, v4, v6

    long-to-int v7, v6

    const v6, 0x3938700

    mul-int v6, v6, v7

    int-to-long v10, v6

    sub-long/2addr v4, v10

    const-wide/32 v10, 0xf4240

    div-long v10, v4, v10

    long-to-int v6, v10

    const v8, 0xf4240

    mul-int v8, v8, v6

    int-to-long v10, v8

    sub-long/2addr v4, v10

    const-wide/16 v10, 0x3e8

    div-long/2addr v4, v10

    long-to-int v5, v4

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v9, 0x4

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v8, v9, v2

    aput-object v7, v9, v1

    const/4 v7, 0x2

    aput-object v6, v9, v7

    const/4 v6, 0x3

    aput-object v5, v9, v6

    const-string v5, "%02d:%02d:%02d,%03d"

    invoke-static {v4, v5, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    :goto_6e
    const/16 v5, 0x13

    const/16 v6, 0xc

    invoke-static {v4, v2, v3, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, p1, Lp4/d$b;->L:Li4/m;

    iget v4, v0, Lb5/m;->c:I

    invoke-interface {v3, v4, v0}, Li4/m;->i(ILb5/m;)V

    iget v3, p0, Lp4/d;->X:I

    iget v0, v0, Lb5/m;->c:I

    add-int/2addr v3, v0

    iput v3, p0, Lp4/d;->X:I

    :cond_83
    iget-object v4, p1, Lp4/d$b;->L:Li4/m;

    iget v7, p0, Lp4/d;->O:I

    iget v8, p0, Lp4/d;->X:I

    const/4 v9, 0x0

    iget-object v10, p1, Lp4/d$b;->g:[B

    move-wide v5, p2

    invoke-interface/range {v4 .. v10}, Li4/m;->g(JIII[B)V

    iput-boolean v1, p0, Lp4/d;->Y:Z

    iput v2, p0, Lp4/d;->P:I

    iput v2, p0, Lp4/d;->X:I

    iput v2, p0, Lp4/d;->W:I

    iput-boolean v2, p0, Lp4/d;->Q:Z

    iput-boolean v2, p0, Lp4/d;->R:Z

    iput-boolean v2, p0, Lp4/d;->T:Z

    iput v2, p0, Lp4/d;->V:I

    iput-byte v2, p0, Lp4/d;->U:B

    iput-boolean v2, p0, Lp4/d;->S:Z

    iget-object p1, p0, Lp4/d;->k:Lb5/m;

    invoke-virtual {p1}, Lb5/m;->t()V

    return-void
.end method

.method public final b()V
    .registers 4

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lp4/d;->C:J

    const/4 v0, 0x0

    iput v0, p0, Lp4/d;->G:I

    iget-object v1, p0, Lp4/d;->b:Lp4/a;

    iput v0, v1, Lp4/a;->e:I

    iget-object v2, v1, Lp4/a;->b:Ljava/util/Stack;

    invoke-virtual {v2}, Ljava/util/AbstractCollection;->clear()V

    iget-object v1, v1, Lp4/a;->c:Lp4/c;

    iput v0, v1, Lp4/c;->b:I

    iput v0, v1, Lp4/c;->c:I

    iget-object v1, p0, Lp4/d;->c:Lp4/c;

    iput v0, v1, Lp4/c;->b:I

    iput v0, v1, Lp4/c;->c:I

    iput v0, p0, Lp4/d;->P:I

    iput v0, p0, Lp4/d;->X:I

    iput v0, p0, Lp4/d;->W:I

    iput-boolean v0, p0, Lp4/d;->Q:Z

    iput-boolean v0, p0, Lp4/d;->R:Z

    iput-boolean v0, p0, Lp4/d;->T:Z

    iput v0, p0, Lp4/d;->V:I

    iput-byte v0, p0, Lp4/d;->U:B

    iput-boolean v0, p0, Lp4/d;->S:Z

    iget-object v0, p0, Lp4/d;->k:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->t()V

    return-void
.end method

.method public final c(Li4/b;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lp4/d;->h:Lb5/m;

    iget v1, v0, Lb5/m;->c:I

    if-lt v1, p2, :cond_7

    return-void

    :cond_7
    invoke-virtual {v0}, Lb5/m;->b()I

    move-result v1

    if-ge v1, p2, :cond_1f

    iget-object v1, v0, Lb5/m;->a:[B

    array-length v2, v1

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    iget v2, v0, Lb5/m;->c:I

    invoke-virtual {v0, v2, v1}, Lb5/m;->u(I[B)V

    :cond_1f
    iget-object v1, v0, Lb5/m;->a:[B

    iget v2, v0, Lb5/m;->c:I

    sub-int v3, p2, v2

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v2, v3, v4}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v0, p2}, Lb5/m;->v(I)V

    return-void
.end method

.method public final d(Li4/b;Li4/m;I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Lp4/d;->k:Lb5/m;

    invoke-virtual {v0}, Lb5/m;->a()I

    move-result v1

    if-lez v1, :cond_10

    invoke-static {p3, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-interface {p2, p1, v0}, Li4/m;->i(ILb5/m;)V

    goto :goto_15

    :cond_10
    const/4 v0, 0x0

    invoke-interface {p2, p1, p3, v0}, Li4/m;->j(Li4/b;IZ)I

    move-result p1

    :goto_15
    iget p2, p0, Lp4/d;->P:I

    add-int/2addr p2, p1

    iput p2, p0, Lp4/d;->P:I

    iget p2, p0, Lp4/d;->X:I

    add-int/2addr p2, p1

    iput p2, p0, Lp4/d;->X:I

    return p1
.end method

.method public final e(Li4/b;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p1

    new-instance v1, Lp4/b;

    invoke-direct {v1}, Lp4/b;-><init>()V

    iget-wide v2, v0, Li4/b;->b:J

    const-wide/16 v4, -0x1

    const-wide/16 v6, 0x400

    cmp-long v8, v2, v4

    if-eqz v8, :cond_17

    cmp-long v4, v2, v6

    if-lez v4, :cond_16

    goto :goto_17

    :cond_16
    move-wide v6, v2

    :cond_17
    :goto_17
    long-to-int v4, v6

    iget-object v5, v1, Lp4/b;->a:Lb5/m;

    iget-object v6, v5, Lb5/m;->a:[B

    const/4 v7, 0x0

    const/4 v9, 0x4

    invoke-virtual {v0, v6, v7, v9, v7}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v5}, Lb5/m;->o()J

    move-result-wide v10

    iput v9, v1, Lp4/b;->b:I

    :goto_27
    const-wide/32 v12, 0x1a45dfa3

    const/4 v6, 0x1

    cmp-long v9, v10, v12

    if-eqz v9, :cond_4d

    iget v9, v1, Lp4/b;->b:I

    add-int/2addr v9, v6

    iput v9, v1, Lp4/b;->b:I

    if-ne v9, v4, :cond_37

    goto :goto_98

    :cond_37
    iget-object v9, v5, Lb5/m;->a:[B

    invoke-virtual {v0, v9, v7, v6, v7}, Li4/b;->b([BIIZ)Z

    const/16 v6, 0x8

    shl-long v9, v10, v6

    const-wide/16 v11, -0x100

    and-long/2addr v9, v11

    iget-object v6, v5, Lb5/m;->a:[B

    aget-byte v6, v6, v7

    and-int/lit16 v6, v6, 0xff

    int-to-long v11, v6

    or-long/2addr v9, v11

    move-wide v10, v9

    goto :goto_27

    :cond_4d
    invoke-virtual {v1, v0}, Lp4/b;->a(Li4/b;)J

    move-result-wide v4

    iget v9, v1, Lp4/b;->b:I

    int-to-long v9, v9

    const-wide/high16 v11, -0x8000000000000000L

    cmp-long v13, v4, v11

    if-eqz v13, :cond_98

    if-eqz v8, :cond_63

    add-long v13, v9, v4

    cmp-long v8, v13, v2

    if-ltz v8, :cond_63

    goto :goto_98

    :cond_63
    :goto_63
    iget v2, v1, Lp4/b;->b:I

    int-to-long v2, v2

    add-long v13, v9, v4

    cmp-long v8, v2, v13

    if-gez v8, :cond_95

    invoke-virtual {v1, v0}, Lp4/b;->a(Li4/b;)J

    move-result-wide v2

    cmp-long v8, v2, v11

    if-nez v8, :cond_75

    goto :goto_98

    :cond_75
    invoke-virtual {v1, v0}, Lp4/b;->a(Li4/b;)J

    move-result-wide v2

    const-wide/16 v13, 0x0

    cmp-long v8, v2, v13

    if-ltz v8, :cond_98

    const-wide/32 v13, 0x7fffffff

    cmp-long v15, v2, v13

    if-lez v15, :cond_87

    goto :goto_98

    :cond_87
    if-eqz v8, :cond_63

    long-to-int v8, v2

    invoke-virtual {v0, v8, v7}, Li4/b;->a(IZ)Z

    iget v8, v1, Lp4/b;->b:I

    int-to-long v13, v8

    add-long/2addr v13, v2

    long-to-int v2, v13

    iput v2, v1, Lp4/b;->b:I

    goto :goto_63

    :cond_95
    if-nez v8, :cond_98

    return v6

    :cond_98
    :goto_98
    return v7
.end method

.method public final f(Li4/f;)V
    .registers 2

    iput-object p1, p0, Lp4/d;->a0:Li4/f;

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 59
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x0

    iput-boolean v3, v0, Lp4/d;->Y:Z

    const/4 v5, 0x1

    :goto_8
    if-eqz v5, :cond_c06

    iget-boolean v7, v0, Lp4/d;->Y:Z

    if-nez v7, :cond_c06

    iget-object v7, v0, Lp4/d;->b:Lp4/a;

    iget-object v8, v7, Lp4/a;->c:Lp4/c;

    iget-object v9, v7, Lp4/a;->b:Ljava/util/Stack;

    iget-object v5, v7, Lp4/a;->d:Lp4/d$a;

    if-eqz v5, :cond_1a

    const/4 v5, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v5, 0x0

    :goto_1b
    invoke-static {v5}, La1/h;->f(Z)V

    :goto_1e
    invoke-virtual {v9}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v5

    const/16 v16, 0x8

    const-wide/16 v17, -0x1

    sget-object v14, Li4/l;->a:Li4/l$a;

    const v15, 0x1654ae6b

    const/16 v11, 0x4dbb

    const/16 v3, 0xae

    const/16 v10, 0xa0

    if-nez v5, :cond_931

    iget-wide v4, v1, Li4/b;->c:J

    invoke-virtual {v9}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v25

    move-object/from16 v6, v25

    check-cast v6, Lp4/a$a;

    iget-wide v12, v6, Lp4/a$a;->b:J

    cmp-long v6, v4, v12

    if-ltz v6, :cond_931

    iget-object v4, v7, Lp4/a;->d:Lp4/d$a;

    invoke-virtual {v9}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lp4/a$a;

    iget v5, v5, Lp4/a$a;->a:I

    iget-object v4, v4, Lp4/d$a;->a:Lp4/d;

    iget-object v6, v4, Lp4/d;->d:Landroid/util/SparseArray;

    if-eq v5, v10, :cond_907

    if-eq v5, v3, :cond_17e

    if-eq v5, v11, :cond_162

    const/16 v3, 0x6240

    if-eq v5, v3, :cond_135

    const/16 v3, 0x6d80

    if-eq v5, v3, :cond_121

    const v3, 0x1549a966

    if-eq v5, v3, :cond_109

    if-eq v5, v15, :cond_f5

    const v3, 0x1c53bb6b

    if-eq v5, v3, :cond_6d

    goto/16 :goto_90d

    :cond_6d
    iget-boolean v3, v4, Lp4/d;->w:Z

    if-nez v3, :cond_f2

    iget-object v3, v4, Lp4/d;->a0:Li4/f;

    iget-wide v5, v4, Lp4/d;->p:J

    cmp-long v8, v5, v17

    if-eqz v8, :cond_8f

    iget-wide v5, v4, Lp4/d;->t:J

    cmp-long v8, v5, v17

    if-eqz v8, :cond_8f

    iget-object v5, v4, Lp4/d;->D:Lb5/g;

    if-eqz v5, :cond_8f

    iget v5, v5, Lb5/g;->a:I

    if-eqz v5, :cond_8f

    iget-object v6, v4, Lp4/d;->E:Lb5/g;

    if-eqz v6, :cond_8f

    iget v6, v6, Lb5/g;->a:I

    if-eq v6, v5, :cond_91

    :cond_8f
    const/4 v5, 0x0

    goto :goto_e8

    :cond_91
    new-array v6, v5, [I

    new-array v8, v5, [J

    new-array v9, v5, [J

    new-array v10, v5, [J

    const/4 v11, 0x0

    :goto_9a
    if-ge v11, v5, :cond_b2

    iget-object v12, v4, Lp4/d;->D:Lb5/g;

    invoke-virtual {v12, v11}, Lb5/g;->a(I)J

    move-result-wide v12

    aput-wide v12, v10, v11

    iget-wide v12, v4, Lp4/d;->p:J

    iget-object v14, v4, Lp4/d;->E:Lb5/g;

    invoke-virtual {v14, v11}, Lb5/g;->a(I)J

    move-result-wide v14

    add-long/2addr v14, v12

    aput-wide v14, v8, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_9a

    :cond_b2
    const/4 v11, 0x0

    :goto_b3
    add-int/lit8 v12, v5, -0x1

    if-ge v11, v12, :cond_ca

    add-int/lit8 v12, v11, 0x1

    aget-wide v13, v8, v12

    aget-wide v15, v8, v11

    sub-long/2addr v13, v15

    long-to-int v14, v13

    aput v14, v6, v11

    aget-wide v13, v10, v12

    aget-wide v15, v10, v11

    sub-long/2addr v13, v15

    aput-wide v13, v9, v11

    move v11, v12

    goto :goto_b3

    :cond_ca
    iget-wide v13, v4, Lp4/d;->p:J

    move-object v11, v8

    iget-wide v7, v4, Lp4/d;->q:J

    add-long/2addr v13, v7

    aget-wide v7, v11, v12

    sub-long/2addr v13, v7

    long-to-int v7, v13

    aput v7, v6, v12

    iget-wide v7, v4, Lp4/d;->t:J

    aget-wide v13, v10, v12

    sub-long/2addr v7, v13

    aput-wide v7, v9, v12

    const/4 v5, 0x0

    iput-object v5, v4, Lp4/d;->D:Lb5/g;

    iput-object v5, v4, Lp4/d;->E:Lb5/g;

    new-instance v14, Li4/a;

    invoke-direct {v14, v6, v11, v9, v10}, Li4/a;-><init>([I[J[J[J)V

    goto :goto_ec

    :goto_e8
    iput-object v5, v4, Lp4/d;->D:Lb5/g;

    iput-object v5, v4, Lp4/d;->E:Lb5/g;

    :goto_ec
    invoke-interface {v3, v14}, Li4/f;->d(Li4/l;)V

    const/4 v3, 0x1

    iput-boolean v3, v4, Lp4/d;->w:Z

    :cond_f2
    :goto_f2
    const/4 v0, 0x0

    goto/16 :goto_92b

    :cond_f5
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-eqz v3, :cond_101

    iget-object v3, v4, Lp4/d;->a0:Li4/f;

    invoke-interface {v3}, Li4/f;->e()V

    goto :goto_f2

    :cond_101
    new-instance v1, Lc4/b0;

    const-string v2, "No valid tracks were found"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_109
    iget-wide v5, v4, Lp4/d;->r:J

    cmp-long v3, v5, v17

    if-nez v3, :cond_114

    const-wide/32 v5, 0xf4240

    iput-wide v5, v4, Lp4/d;->r:J

    :cond_114
    iget-wide v5, v4, Lp4/d;->s:J

    cmp-long v3, v5, v17

    if-eqz v3, :cond_f2

    invoke-virtual {v4, v5, v6}, Lp4/d;->h(J)J

    move-result-wide v5

    iput-wide v5, v4, Lp4/d;->t:J

    goto :goto_f2

    :cond_121
    iget-object v3, v4, Lp4/d;->u:Lp4/d$b;

    iget-boolean v4, v3, Lp4/d$b;->e:Z

    if-eqz v4, :cond_f2

    iget-object v3, v3, Lp4/d$b;->f:[B

    if-nez v3, :cond_12d

    goto/16 :goto_90d

    :cond_12d
    new-instance v1, Lc4/b0;

    const-string v2, "Combining encryption and compression is not supported"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_135
    iget-object v3, v4, Lp4/d;->u:Lp4/d$b;

    iget-boolean v5, v3, Lp4/d$b;->e:Z

    if-eqz v5, :cond_f2

    iget-object v3, v3, Lp4/d$b;->g:[B

    if-eqz v3, :cond_15a

    iget-boolean v5, v4, Lp4/d;->v:Z

    if-nez v5, :cond_f2

    iget-object v5, v4, Lp4/d;->a0:Li4/f;

    new-instance v6, Lh4/a$c;

    new-instance v7, Lh4/a$b;

    const-string v8, "video/webm"

    invoke-direct {v7, v8, v3}, Lh4/a$b;-><init>(Ljava/lang/String;[B)V

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    iput-object v7, v6, Lh4/a$c;->a:Lh4/a$b;

    invoke-interface {v5, v6}, Li4/f;->f(Lh4/a;)V

    const/4 v3, 0x1

    iput-boolean v3, v4, Lp4/d;->v:Z

    goto :goto_f2

    :cond_15a
    new-instance v1, Lc4/b0;

    const-string v2, "Encrypted Track found but ContentEncKeyID was not found"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_162
    iget v3, v4, Lp4/d;->x:I

    const/4 v5, -0x1

    if-eq v3, v5, :cond_176

    iget-wide v5, v4, Lp4/d;->y:J

    cmp-long v7, v5, v17

    if-eqz v7, :cond_176

    const v7, 0x1c53bb6b

    if-ne v3, v7, :cond_f2

    iput-wide v5, v4, Lp4/d;->A:J

    goto/16 :goto_f2

    :cond_176
    new-instance v1, Lc4/b0;

    const-string v2, "Mandatory element SeekID or SeekPosition not found"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_17e
    iget-object v3, v4, Lp4/d;->u:Lp4/d$b;

    iget-object v3, v3, Lp4/d$b;->a:Ljava/lang/String;

    const-string v7, "V_VP8"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "A_AC3"

    const-string v10, "A_MPEG/L3"

    const-string v11, "A_AAC"

    const-string v12, "A_VORBIS"

    const-string v13, "A_OPUS"

    const-string v14, "V_MS/VFW/FOURCC"

    const-string v15, "V_MPEGH/ISO/HEVC"

    const-string v5, "V_MPEG4/ISO/AVC"

    move/from16 v27, v8

    const-string v8, "V_MPEG4/ISO/AP"

    const-string v2, "V_MPEG4/ISO/ASP"

    const-string v0, "V_MPEG4/ISO/SP"

    const-string v1, "V_MPEG2"

    move-object/from16 v28, v6

    const-string v6, "V_VP9"

    if-nez v27, :cond_254

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v14, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v10, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v27

    if-nez v27, :cond_254

    move-object/from16 v27, v8

    const-string v8, "A_EAC3"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_TRUEHD"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_DTS"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_DTS/EXPRESS"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_DTS/LOSSLESS"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_FLAC"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_MS/ACM"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "A_PCM/INT/LIT"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "S_TEXT/UTF8"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "S_VOBSUB"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_256

    const-string v8, "S_HDMV/PGS"

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_251

    goto :goto_256

    :cond_251
    :goto_251
    const/4 v5, 0x0

    goto/16 :goto_903

    :cond_254
    move-object/from16 v27, v8

    :cond_256
    :goto_256
    iget-object v3, v4, Lp4/d;->u:Lp4/d$b;

    iget-object v8, v4, Lp4/d;->a0:Li4/f;

    move-object/from16 v29, v8

    iget v8, v3, Lp4/d$b;->b:I

    move-object/from16 v30, v10

    move-object/from16 v31, v11

    iget-wide v10, v4, Lp4/d;->t:J

    move/from16 v32, v8

    iget-object v8, v3, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v33

    sparse-switch v33, :sswitch_data_c0e

    :goto_272
    const/4 v0, -0x1

    goto/16 :goto_3a1

    :sswitch_275
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27c

    goto :goto_272

    :cond_27c
    const/16 v0, 0x18

    goto/16 :goto_3a1

    :sswitch_280
    const-string v0, "A_FLAC"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_289

    goto :goto_272

    :cond_289
    const/16 v0, 0x17

    goto/16 :goto_3a1

    :sswitch_28d
    const-string v0, "A_EAC3"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_296

    goto :goto_272

    :cond_296
    const/16 v0, 0x16

    goto/16 :goto_3a1

    :sswitch_29a
    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a1

    goto :goto_272

    :cond_2a1
    const/16 v0, 0x15

    goto/16 :goto_3a1

    :sswitch_2a5
    const-string v0, "S_TEXT/UTF8"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ae

    goto :goto_272

    :cond_2ae
    const/16 v0, 0x14

    goto/16 :goto_3a1

    :sswitch_2b2
    invoke-virtual {v8, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b9

    goto :goto_272

    :cond_2b9
    const/16 v0, 0x13

    goto/16 :goto_3a1

    :sswitch_2bd
    const-string v0, "A_PCM/INT/LIT"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c6

    goto :goto_272

    :cond_2c6
    const/16 v0, 0x12

    goto/16 :goto_3a1

    :sswitch_2ca
    const-string v0, "A_DTS/EXPRESS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d3

    goto :goto_272

    :cond_2d3
    const/16 v0, 0x11

    goto/16 :goto_3a1

    :sswitch_2d7
    const-string v0, "S_HDMV/PGS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e0

    goto :goto_272

    :cond_2e0
    const/16 v0, 0x10

    goto/16 :goto_3a1

    :sswitch_2e4
    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2eb

    goto :goto_272

    :cond_2eb
    const/16 v0, 0xf

    goto/16 :goto_3a1

    :sswitch_2ef
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f7

    goto/16 :goto_272

    :cond_2f7
    const/16 v0, 0xe

    goto/16 :goto_3a1

    :sswitch_2fb
    const-string v0, "A_DTS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_305

    goto/16 :goto_272

    :cond_305
    const/16 v0, 0xd

    goto/16 :goto_3a1

    :sswitch_309
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_311

    goto/16 :goto_272

    :cond_311
    const/16 v0, 0xc

    goto/16 :goto_3a1

    :sswitch_315
    move-object/from16 v0, v31

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_31f

    goto/16 :goto_272

    :cond_31f
    const/16 v0, 0xb

    goto/16 :goto_3a1

    :sswitch_323
    const-string v0, "A_DTS/LOSSLESS"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_32d

    goto/16 :goto_272

    :cond_32d
    const/16 v0, 0xa

    goto/16 :goto_3a1

    :sswitch_331
    const-string v0, "S_VOBSUB"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33b

    goto/16 :goto_272

    :cond_33b
    const/16 v0, 0x9

    goto/16 :goto_3a1

    :sswitch_33f
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_347

    goto/16 :goto_272

    :cond_347
    const/16 v0, 0x8

    goto :goto_3a1

    :sswitch_34a
    invoke-virtual {v8, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_352

    goto/16 :goto_272

    :cond_352
    const/4 v0, 0x7

    goto :goto_3a1

    :sswitch_354
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_35c

    goto/16 :goto_272

    :cond_35c
    const/4 v0, 0x6

    goto :goto_3a1

    :sswitch_35e
    move-object/from16 v0, v30

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_368

    goto/16 :goto_272

    :cond_368
    const/4 v0, 0x5

    goto :goto_3a1

    :sswitch_36a
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_372

    goto/16 :goto_272

    :cond_372
    const/4 v0, 0x4

    goto :goto_3a1

    :sswitch_374
    const-string v0, "A_TRUEHD"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_37e

    goto/16 :goto_272

    :cond_37e
    const/4 v0, 0x3

    goto :goto_3a1

    :sswitch_380
    const-string v0, "A_MS/ACM"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38a

    goto/16 :goto_272

    :cond_38a
    const/4 v0, 0x2

    goto :goto_3a1

    :sswitch_38c
    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_394

    goto/16 :goto_272

    :cond_394
    const/4 v0, 0x1

    goto :goto_3a1

    :sswitch_396
    move-object/from16 v0, v27

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3a0

    goto/16 :goto_272

    :cond_3a0
    const/4 v0, 0x0

    :goto_3a1
    const-string v1, "application/vobsub"

    const-string v2, "application/pgs"

    const-string v5, "Unsupported PCM bit depth: "

    const-string v6, "audio/raw"

    const-string v7, "application/x-subrip"

    packed-switch v0, :pswitch_data_c74

    new-instance v0, Lc4/b0;

    const-string v1, "Unrecognized codec identifier."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_3b6
    new-instance v5, Ljava/util/ArrayList;

    const/4 v0, 0x3

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, v3, Lp4/d$b;->h:[B

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v16 .. v16}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-wide v8, v3, Lp4/d$b;->I:J

    invoke-virtual {v0, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v16 .. v16}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    iget-wide v8, v3, Lp4/d$b;->J:J

    invoke-virtual {v0, v8, v9}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v6, "audio/opus"

    const/16 v0, 0x1680

    move-object/from16 v38, v5

    move-object/from16 v31, v6

    move-wide/from16 v34, v10

    const/16 v33, 0x1680

    :goto_3ff
    const/16 v40, -0x1

    goto/16 :goto_726

    :pswitch_403
    iget-object v0, v3, Lp4/d$b;->h:[B

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const-string v6, "audio/x-flac"

    move-object/from16 v38, v5

    move-object/from16 v31, v6

    move-wide/from16 v34, v10

    :goto_411
    const/16 v33, -0x1

    goto :goto_3ff

    :pswitch_414
    const-string v6, "audio/eac3"

    :goto_416
    move-object/from16 v31, v6

    :goto_418
    move-wide/from16 v34, v10

    :goto_41a
    const/16 v33, -0x1

    :goto_41c
    const/16 v38, 0x0

    goto :goto_3ff

    :pswitch_41f
    const-string v6, "video/mpeg2"

    goto :goto_416

    :pswitch_422
    move-object/from16 v31, v7

    goto :goto_418

    :pswitch_425
    new-instance v0, Lb5/m;

    iget-object v5, v3, Lp4/d$b;->h:[B

    invoke-direct {v0, v5}, Lb5/m;-><init>([B)V

    const/16 v5, 0x15

    :try_start_42e
    invoke-virtual {v0, v5}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->n()I

    move-result v5

    const/16 v23, 0x3

    and-int/lit8 v5, v5, 0x3

    invoke-virtual {v0}, Lb5/m;->n()I

    move-result v6

    iget v8, v0, Lb5/m;->b:I

    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_441
    if-ge v9, v6, :cond_45f

    const/4 v13, 0x1

    invoke-virtual {v0, v13}, Lb5/m;->x(I)V

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v13

    const/4 v14, 0x0

    :goto_44c
    if-ge v14, v13, :cond_45c

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v15

    add-int/lit8 v16, v15, 0x4

    add-int v12, v16, v12

    invoke-virtual {v0, v15}, Lb5/m;->x(I)V

    add-int/lit8 v14, v14, 0x1

    goto :goto_44c

    :cond_45c
    add-int/lit8 v9, v9, 0x1

    goto :goto_441

    :cond_45f
    invoke-virtual {v0, v8}, Lb5/m;->w(I)V

    new-array v8, v12, [B

    const/4 v9, 0x0

    const/4 v13, 0x0

    :goto_466
    if-ge v9, v6, :cond_4a9

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Lb5/m;->x(I)V

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v14

    const/4 v15, 0x0

    :goto_471
    if-ge v15, v14, :cond_49e

    move/from16 v16, v5

    invoke-virtual {v0}, Lb5/m;->s()I

    move-result v5

    move/from16 v19, v6

    sget-object v6, Lb5/k;->a:[B

    move/from16 v20, v9

    move-wide/from16 v34, v10

    const/4 v9, 0x4

    const/4 v10, 0x0

    invoke-static {v6, v10, v8, v13, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v13, v13, 0x4

    iget-object v6, v0, Lb5/m;->a:[B

    iget v9, v0, Lb5/m;->b:I

    invoke-static {v6, v9, v8, v13, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v13, v5

    invoke-virtual {v0, v5}, Lb5/m;->x(I)V

    add-int/lit8 v15, v15, 0x1

    move/from16 v5, v16

    move/from16 v6, v19

    move/from16 v9, v20

    move-wide/from16 v10, v34

    goto :goto_471

    :cond_49e
    move/from16 v16, v5

    move/from16 v19, v6

    move/from16 v20, v9

    move-wide/from16 v34, v10

    add-int/lit8 v9, v20, 0x1

    goto :goto_466

    :cond_4a9
    move/from16 v16, v5

    move-wide/from16 v34, v10

    if-nez v12, :cond_4b3

    const/4 v5, 0x0

    :goto_4b0
    const/16 v24, 0x1

    goto :goto_4b8

    :cond_4b3
    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    goto :goto_4b0

    :goto_4b8
    add-int/lit8 v0, v16, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0
    :try_end_4c2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_42e .. :try_end_4c2} :catch_4d8

    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v3, Lp4/d$b;->M:I

    const-string v6, "video/hevc"

    :goto_4d2
    move-object/from16 v38, v5

    move-object/from16 v31, v6

    goto/16 :goto_411

    :catch_4d8
    new-instance v0, Lc4/b0;

    const-string v1, "Error parsing HEVC codec private"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_4e0
    move-wide/from16 v34, v10

    iget v0, v3, Lp4/d$b;->G:I

    invoke-static {v0}, Lb5/r;->h(I)I

    move-result v0

    if-eqz v0, :cond_4f4

    :goto_4ea
    move/from16 v40, v0

    move-object/from16 v31, v6

    const/16 v33, -0x1

    const/16 v38, 0x0

    goto/16 :goto_726

    :cond_4f4
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v3, Lp4/d$b;->G:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_508
    move-wide/from16 v34, v10

    move-object/from16 v31, v2

    goto/16 :goto_41a

    :pswitch_50e
    move-wide/from16 v34, v10

    const-string v6, "video/x-vnd.on2.vp9"

    :goto_512
    move-object/from16 v31, v6

    goto/16 :goto_41a

    :pswitch_516
    move-wide/from16 v34, v10

    const-string v6, "video/x-vnd.on2.vp8"

    goto :goto_512

    :pswitch_51b
    move-wide/from16 v34, v10

    const-string v6, "audio/vnd.dts"

    goto :goto_512

    :pswitch_520
    move-wide/from16 v34, v10

    const-string v6, "audio/ac3"

    goto :goto_512

    :pswitch_525
    move-wide/from16 v34, v10

    iget-object v0, v3, Lp4/d$b;->h:[B

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const-string v6, "audio/mp4a-latm"

    goto :goto_4d2

    :pswitch_530
    move-wide/from16 v34, v10

    const-string v6, "audio/vnd.dts.hd"

    goto :goto_512

    :pswitch_535
    move-wide/from16 v34, v10

    iget-object v0, v3, Lp4/d$b;->h:[B

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object/from16 v31, v1

    move-object/from16 v38, v5

    goto/16 :goto_411

    :pswitch_543
    move-wide/from16 v34, v10

    new-instance v0, Lb5/m;

    iget-object v5, v3, Lp4/d$b;->h:[B

    invoke-direct {v0, v5}, Lb5/m;-><init>([B)V

    const/4 v9, 0x4

    :try_start_54d
    invoke-virtual {v0, v9}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->n()I

    move-result v5

    const/4 v6, 0x3

    and-int/2addr v5, v6

    const/16 v24, 0x1

    add-int/lit8 v5, v5, 0x1

    if-eq v5, v6, :cond_59f

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Lb5/m;->n()I

    move-result v8

    and-int/lit8 v8, v8, 0x1f

    const/4 v9, 0x0

    :goto_568
    if-ge v9, v8, :cond_574

    invoke-static {v0}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_568

    :cond_574
    invoke-virtual {v0}, Lb5/m;->n()I

    move-result v8

    const/4 v9, 0x0

    :goto_579
    if-ge v9, v8, :cond_585

    invoke-static {v0}, Lb5/k;->c(Lb5/m;)[B

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_579

    :cond_585
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0
    :try_end_58d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_54d .. :try_end_58d} :catch_5a5

    iget-object v5, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, v3, Lp4/d$b;->M:I

    const-string v6, "video/avc"

    goto/16 :goto_4d2

    :cond_59f
    :try_start_59f
    new-instance v0, Lc4/b0;

    invoke-direct {v0}, Ljava/io/IOException;-><init>()V

    throw v0
    :try_end_5a5
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_59f .. :try_end_5a5} :catch_5a5

    :catch_5a5
    new-instance v0, Lc4/b0;

    const-string v1, "Error parsing AVC codec private"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_5ad
    move-wide/from16 v34, v10

    new-instance v0, Lb5/m;

    iget-object v5, v3, Lp4/d$b;->h:[B

    invoke-direct {v0, v5}, Lb5/m;-><init>([B)V

    const-string v5, "Unsupported FourCC compression type: "

    const/16 v6, 0x10

    :try_start_5ba
    invoke-virtual {v0, v6}, Lb5/m;->x(I)V

    invoke-virtual {v0}, Lb5/m;->h()J

    move-result-wide v8

    const-wide/32 v10, 0x31435657

    cmp-long v6, v8, v10

    if-nez v6, :cond_606

    iget v5, v0, Lb5/m;->b:I

    add-int/lit8 v5, v5, 0x14

    iget-object v0, v0, Lb5/m;->a:[B

    :goto_5ce
    array-length v6, v0

    const/16 v22, 0x4

    add-int/lit8 v6, v6, -0x4

    if-ge v5, v6, :cond_5fe

    aget-byte v6, v0, v5

    if-nez v6, :cond_5fb

    add-int/lit8 v6, v5, 0x1

    aget-byte v6, v0, v6

    if-nez v6, :cond_5fb

    add-int/lit8 v6, v5, 0x2

    aget-byte v6, v0, v6

    const/4 v13, 0x1

    if-ne v6, v13, :cond_5fb

    add-int/lit8 v6, v5, 0x3

    aget-byte v6, v0, v6

    const/16 v8, 0xf

    if-ne v6, v8, :cond_5fb

    array-length v6, v0

    invoke-static {v0, v5, v6}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5
    :try_end_5f7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_5ba .. :try_end_5f7} :catch_618

    const-string v6, "video/wvc1"

    goto/16 :goto_4d2

    :cond_5fb
    add-int/lit8 v5, v5, 0x1

    goto :goto_5ce

    :cond_5fe
    :try_start_5fe
    new-instance v0, Lc4/b0;

    const-string v1, "Failed to find FourCC VC1 initialization data"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_606
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_618
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_5fe .. :try_end_618} :catch_618

    :catch_618
    new-instance v0, Lc4/b0;

    const-string v1, "Error parsing FourCC VC1 codec private"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_620
    move-wide/from16 v34, v10

    const-string v6, "audio/mpeg"

    const/16 v0, 0x1000

    move-object/from16 v31, v6

    const/16 v33, 0x1000

    goto/16 :goto_41c

    :pswitch_62c
    move-wide/from16 v34, v10

    iget-object v0, v3, Lp4/d$b;->h:[B

    const-string v5, "Error parsing vorbis codec private"

    const/16 v21, 0x0

    :try_start_634
    aget-byte v6, v0, v21

    const/4 v8, 0x2

    if-ne v6, v8, :cond_6a1

    const/4 v6, 0x0

    const/4 v8, 0x1

    :goto_63b
    aget-byte v9, v0, v8

    const/4 v10, -0x1

    if-ne v9, v10, :cond_645

    add-int/lit16 v6, v6, 0xff

    add-int/lit8 v8, v8, 0x1

    goto :goto_63b

    :cond_645
    add-int/lit8 v8, v8, 0x1

    add-int/2addr v6, v9

    const/4 v9, 0x0

    :goto_649
    aget-byte v10, v0, v8

    const/4 v11, -0x1

    if-ne v10, v11, :cond_653

    add-int/lit16 v9, v9, 0xff

    add-int/lit8 v8, v8, 0x1

    goto :goto_649

    :cond_653
    add-int/lit8 v8, v8, 0x1

    add-int/2addr v9, v10

    aget-byte v10, v0, v8

    const/4 v13, 0x1

    if-ne v10, v13, :cond_69b

    new-array v10, v6, [B

    const/4 v11, 0x0

    invoke-static {v0, v8, v10, v11, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v8, v6

    aget-byte v6, v0, v8

    const/4 v11, 0x3

    if-ne v6, v11, :cond_695

    add-int/2addr v8, v9

    aget-byte v6, v0, v8

    const/4 v9, 0x5

    if-ne v6, v9, :cond_68f

    array-length v6, v0

    sub-int/2addr v6, v8

    new-array v6, v6, [B

    array-length v9, v0

    sub-int/2addr v9, v8

    const/4 v11, 0x0

    invoke-static {v0, v8, v6, v11, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v8, 0x2

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_683
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_634 .. :try_end_683} :catch_6a7

    const-string v6, "audio/vorbis"

    const/16 v5, 0x2000

    move-object/from16 v38, v0

    move-object/from16 v31, v6

    const/16 v33, 0x2000

    goto/16 :goto_3ff

    :cond_68f
    :try_start_68f
    new-instance v0, Lc4/b0;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_695
    new-instance v0, Lc4/b0;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_69b
    new-instance v0, Lc4/b0;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6a1
    new-instance v0, Lc4/b0;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6a7
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_68f .. :try_end_6a7} :catch_6a7

    :catch_6a7
    new-instance v0, Lc4/b0;

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_6ad
    move-wide/from16 v34, v10

    const-string v6, "audio/true-hd"

    goto/16 :goto_512

    :pswitch_6b3
    move-wide/from16 v34, v10

    new-instance v0, Lb5/m;

    iget-object v8, v3, Lp4/d$b;->h:[B

    invoke-direct {v0, v8}, Lb5/m;-><init>([B)V

    :try_start_6bc
    invoke-virtual {v0}, Lb5/m;->i()I

    move-result v8

    const/4 v13, 0x1

    if-ne v8, v13, :cond_6c4

    goto :goto_6e8

    :cond_6c4
    const v9, 0xfffe

    if-ne v8, v9, :cond_706

    const/16 v8, 0x18

    invoke-virtual {v0, v8}, Lb5/m;->w(I)V

    invoke-virtual {v0}, Lb5/m;->j()J

    move-result-wide v8

    sget-object v10, Lp4/d;->d0:Ljava/util/UUID;

    invoke-virtual {v10}, Ljava/util/UUID;->getMostSignificantBits()J

    move-result-wide v11

    cmp-long v13, v8, v11

    if-nez v13, :cond_706

    invoke-virtual {v0}, Lb5/m;->j()J

    move-result-wide v8

    invoke-virtual {v10}, Ljava/util/UUID;->getLeastSignificantBits()J

    move-result-wide v10
    :try_end_6e4
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_6bc .. :try_end_6e4} :catch_70e

    cmp-long v0, v8, v10

    if-nez v0, :cond_706

    :goto_6e8
    iget v0, v3, Lp4/d$b;->G:I

    invoke-static {v0}, Lb5/r;->h(I)I

    move-result v0

    if-eqz v0, :cond_6f2

    goto/16 :goto_4ea

    :cond_6f2
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v3, Lp4/d$b;->G:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_706
    new-instance v0, Lc4/b0;

    const-string v1, "Non-PCM MS/ACM is unsupported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_70e
    new-instance v0, Lc4/b0;

    const-string v1, "Error parsing MS/ACM codec private"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_716
    move-wide/from16 v34, v10

    iget-object v0, v3, Lp4/d$b;->h:[B

    if-nez v0, :cond_71e

    const/4 v5, 0x0

    goto :goto_722

    :cond_71e
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    :goto_722
    const-string v6, "video/mp4v-es"

    goto/16 :goto_4d2

    :goto_726
    invoke-static/range {v31 .. v31}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "audio"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74a

    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    iget v0, v3, Lp4/d$b;->F:I

    iget v1, v3, Lp4/d$b;->H:I

    iget-object v2, v3, Lp4/d$b;->K:Ljava/lang/String;

    const/16 v32, -0x1

    move/from16 v36, v0

    move/from16 v37, v1

    move-object/from16 v39, v2

    invoke-static/range {v30 .. v40}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    goto/16 :goto_8eb

    :cond_74a
    invoke-static/range {v31 .. v31}, Lb5/i;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "video"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_876

    iget v0, v3, Lp4/d$b;->m:I

    if-nez v0, :cond_76c

    iget v0, v3, Lp4/d$b;->k:I

    const/4 v5, -0x1

    if-ne v0, v5, :cond_761

    iget v0, v3, Lp4/d$b;->i:I

    :cond_761
    iput v0, v3, Lp4/d$b;->k:I

    iget v0, v3, Lp4/d$b;->l:I

    if-ne v0, v5, :cond_769

    iget v0, v3, Lp4/d$b;->j:I

    :cond_769
    iput v0, v3, Lp4/d$b;->l:I

    goto :goto_76d

    :cond_76c
    const/4 v5, -0x1

    :goto_76d
    iget v0, v3, Lp4/d$b;->k:I

    const/high16 v1, -0x40800000    # -1.0f

    if-eq v0, v5, :cond_785

    iget v2, v3, Lp4/d$b;->l:I

    if-eq v2, v5, :cond_785

    iget v5, v3, Lp4/d$b;->j:I

    mul-int v5, v5, v0

    int-to-float v0, v5

    iget v5, v3, Lp4/d$b;->i:I

    mul-int v5, v5, v2

    int-to-float v2, v5

    div-float/2addr v0, v2

    move/from16 v40, v0

    goto :goto_787

    :cond_785
    const/high16 v40, -0x40800000    # -1.0f

    :goto_787
    iget-boolean v0, v3, Lp4/d$b;->p:Z

    if-eqz v0, :cond_856

    iget v0, v3, Lp4/d$b;->v:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->w:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->x:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->y:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->z:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->A:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->B:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->C:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->D:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_847

    iget v0, v3, Lp4/d$b;->E:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_7c9

    goto/16 :goto_847

    :cond_7c9
    const/16 v0, 0x19

    new-array v5, v0, [B

    invoke-static {v5}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v11, 0x0

    invoke-virtual {v0, v11}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->v:F

    const v2, 0x47435000    # 50000.0f

    mul-float v1, v1, v2

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->w:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->x:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->y:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->z:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->A:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->B:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->C:F

    mul-float v1, v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->D:F

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->E:F

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->t:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget v1, v3, Lp4/d$b;->u:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_848

    :cond_847
    :goto_847
    const/4 v5, 0x0

    :goto_848
    new-instance v0, Lcom/google/android/exoplayer/ColorInfo;

    iget v1, v3, Lp4/d$b;->q:I

    iget v2, v3, Lp4/d$b;->s:I

    iget v6, v3, Lp4/d$b;->r:I

    invoke-direct {v0, v1, v2, v5, v6}, Lcom/google/android/exoplayer/ColorInfo;-><init>(II[BI)V

    move-object/from16 v43, v0

    goto :goto_858

    :cond_856
    const/16 v43, 0x0

    :goto_858
    invoke-static/range {v32 .. v32}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v30

    iget v0, v3, Lp4/d$b;->i:I

    iget v1, v3, Lp4/d$b;->j:I

    iget-object v2, v3, Lp4/d$b;->n:[B

    iget v5, v3, Lp4/d$b;->o:I

    const/16 v32, -0x1

    const/16 v39, -0x1

    move/from16 v36, v0

    move/from16 v37, v1

    move-object/from16 v41, v2

    move/from16 v42, v5

    invoke-static/range {v30 .. v43}, Lcom/google/android/exoplayer/MediaFormat;->i(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;IF[BILcom/google/android/exoplayer/ColorInfo;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    goto/16 :goto_8eb

    :cond_876
    move-object/from16 v6, v31

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_898

    move/from16 v0, v32

    move-wide/from16 v31, v34

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v35

    iget-object v0, v3, Lp4/d$b;->K:Ljava/lang/String;

    const-wide v33, 0x7fffffffffffffffL

    const/16 v30, -0x1

    move-object/from16 v37, v0

    move-object/from16 v36, v6

    invoke-static/range {v30 .. v37}, Lcom/google/android/exoplayer/MediaFormat;->g(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v0

    goto :goto_8eb

    :cond_898
    move/from16 v0, v32

    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8af

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8a7

    goto :goto_8af

    :cond_8a7
    new-instance v0, Lc4/b0;

    const-string v1, "Unexpected MIME type."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8af
    :goto_8af
    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v31

    iget-object v0, v3, Lp4/d$b;->K:Ljava/lang/String;

    new-instance v30, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v54, -0x1

    const/16 v55, 0x0

    const/16 v33, -0x1

    move-wide/from16 v35, v34

    const/16 v34, -0x1

    const/16 v37, -0x1

    move-object/from16 v46, v38

    const/16 v38, -0x1

    const/16 v39, -0x1

    const/high16 v40, -0x40800000    # -1.0f

    const/16 v41, -0x1

    const/16 v42, -0x1

    const-wide v44, 0x7fffffffffffffffL

    const/16 v47, 0x0

    const/16 v48, -0x1

    const/16 v49, -0x1

    const/16 v50, -0x1

    const/16 v51, -0x1

    const/16 v52, -0x1

    const/16 v53, 0x0

    move-object/from16 v43, v0

    move-object/from16 v32, v6

    invoke-direct/range {v30 .. v55}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object/from16 v0, v30

    :goto_8eb
    iget v1, v3, Lp4/d$b;->b:I

    move-object/from16 v2, v29

    invoke-interface {v2, v1}, Li4/f;->k(I)Li4/m;

    move-result-object v1

    iput-object v1, v3, Lp4/d$b;->L:Li4/m;

    invoke-interface {v1, v0}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-object v0, v4, Lp4/d;->u:Lp4/d$b;

    iget v1, v0, Lp4/d$b;->b:I

    move-object/from16 v2, v28

    invoke-virtual {v2, v1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto/16 :goto_251

    :goto_903
    iput-object v5, v4, Lp4/d;->u:Lp4/d$b;

    goto/16 :goto_f2

    :cond_907
    move-object v2, v6

    iget v0, v4, Lp4/d;->G:I

    const/4 v8, 0x2

    if-eq v0, v8, :cond_90f

    :goto_90d
    goto/16 :goto_f2

    :cond_90f
    iget-boolean v0, v4, Lp4/d;->Z:Z

    if-nez v0, :cond_91b

    iget v0, v4, Lp4/d;->O:I

    const/16 v24, 0x1

    or-int/lit8 v0, v0, 0x1

    iput v0, v4, Lp4/d;->O:I

    :cond_91b
    iget v0, v4, Lp4/d;->M:I

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lp4/d$b;

    iget-wide v1, v4, Lp4/d;->H:J

    invoke-virtual {v4, v0, v1, v2}, Lp4/d;->a(Lp4/d$b;J)V

    const/4 v0, 0x0

    iput v0, v4, Lp4/d;->G:I

    :goto_92b
    move-object/from16 v1, p1

    const/4 v5, 0x1

    :goto_92e
    const/4 v11, 0x0

    goto/16 :goto_bbf

    :cond_931
    const/4 v0, 0x0

    iget v1, v7, Lp4/a;->e:I

    const v2, 0x1f43b675

    if-nez v1, :cond_9a9

    move-object/from16 v1, p1

    const/4 v4, 0x4

    const/4 v13, 0x1

    invoke-virtual {v8, v1, v13, v0, v4}, Lp4/c;->b(Li4/b;ZZI)J

    move-result-wide v5

    const-wide/16 v12, -0x2

    cmp-long v21, v5, v12

    if-nez v21, :cond_98f

    iget-object v12, v7, Lp4/a;->a:[B

    iput v0, v1, Li4/b;->e:I

    :goto_94b
    invoke-virtual {v1, v12, v0, v4, v0}, Li4/b;->b([BIIZ)Z

    aget-byte v4, v12, v0

    const/4 v0, 0x0

    :goto_951
    const/16 v5, 0x8

    if-ge v0, v5, :cond_969

    sget-object v5, Lp4/c;->d:[J

    aget-wide v28, v5, v0

    int-to-long v5, v4

    and-long v5, v28, v5

    const-wide/16 v28, 0x0

    cmp-long v13, v5, v28

    if-eqz v13, :cond_966

    add-int/lit8 v0, v0, 0x1

    :goto_964
    const/4 v5, -0x1

    goto :goto_96b

    :cond_966
    add-int/lit8 v0, v0, 0x1

    goto :goto_951

    :cond_969
    const/4 v0, -0x1

    goto :goto_964

    :goto_96b
    if-eq v0, v5, :cond_991

    const/4 v4, 0x4

    if-gt v0, v4, :cond_991

    const/4 v4, 0x0

    invoke-static {v0, v4, v12}, Lp4/c;->a(IZ[B)J

    move-result-wide v5

    long-to-int v4, v5

    iget-object v5, v7, Lp4/a;->d:Lp4/d$a;

    iget-object v5, v5, Lp4/d$a;->a:Lp4/d;

    const v13, 0x1549a966

    if-eq v4, v13, :cond_98b

    if-eq v4, v2, :cond_98b

    const v5, 0x1c53bb6b

    if-eq v4, v5, :cond_98b

    if-ne v4, v15, :cond_989

    goto :goto_98b

    :cond_989
    :goto_989
    const/4 v0, 0x1

    goto :goto_995

    :cond_98b
    :goto_98b
    invoke-virtual {v1, v0}, Li4/b;->f(I)V

    int-to-long v5, v4

    :cond_98f
    const/4 v0, 0x1

    goto :goto_99d

    :cond_991
    const v13, 0x1549a966

    goto :goto_989

    :goto_995
    invoke-virtual {v1, v0}, Li4/b;->f(I)V

    const/4 v0, 0x0

    const/4 v4, 0x4

    const/16 v16, 0x8

    goto :goto_94b

    :goto_99d
    cmp-long v4, v5, v17

    if-nez v4, :cond_9a3

    const/4 v5, 0x0

    goto :goto_92e

    :cond_9a3
    long-to-int v4, v5

    iput v4, v7, Lp4/a;->f:I

    iput v0, v7, Lp4/a;->e:I

    goto :goto_9ac

    :cond_9a9
    move-object/from16 v1, p1

    const/4 v0, 0x1

    :goto_9ac
    iget v4, v7, Lp4/a;->e:I

    if-ne v4, v0, :cond_9bc

    const/4 v4, 0x0

    const/16 v5, 0x8

    invoke-virtual {v8, v1, v4, v0, v5}, Lp4/c;->b(Li4/b;ZZI)J

    move-result-wide v5

    iput-wide v5, v7, Lp4/a;->g:J

    const/4 v0, 0x2

    iput v0, v7, Lp4/a;->e:I

    :cond_9bc
    iget-object v0, v7, Lp4/a;->d:Lp4/d$a;

    iget v4, v7, Lp4/a;->f:I

    iget-object v5, v0, Lp4/d$a;->a:Lp4/d;

    sparse-switch v4, :sswitch_data_caa

    const/4 v5, 0x0

    goto :goto_9d0

    :sswitch_9c7
    const/4 v5, 0x5

    goto :goto_9d0

    :sswitch_9c9
    const/4 v5, 0x4

    goto :goto_9d0

    :sswitch_9cb
    const/4 v5, 0x1

    goto :goto_9d0

    :sswitch_9cd
    const/4 v5, 0x3

    goto :goto_9d0

    :sswitch_9cf
    const/4 v5, 0x2

    :goto_9d0
    if-eqz v5, :cond_bf4

    const/4 v13, 0x1

    if-eq v5, v13, :cond_b20

    const-wide/16 v2, 0x8

    const/4 v8, 0x2

    if-eq v5, v8, :cond_af7

    const/4 v6, 0x3

    if-eq v5, v6, :cond_a89

    const/4 v9, 0x4

    if-eq v5, v9, :cond_a7f

    const/4 v9, 0x5

    if-ne v5, v9, :cond_a73

    iget-wide v5, v7, Lp4/a;->g:J

    const-wide/16 v8, 0x4

    cmp-long v10, v5, v8

    if-eqz v10, :cond_a06

    cmp-long v8, v5, v2

    if-nez v8, :cond_9f0

    goto :goto_a06

    :cond_9f0
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid float size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v7, Lp4/a;->g:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a06
    :goto_a06
    long-to-int v2, v5

    invoke-virtual {v7, v1, v2}, Lp4/a;->a(Li4/b;I)J

    move-result-wide v5

    const/4 v9, 0x4

    if-ne v2, v9, :cond_a15

    long-to-int v2, v5

    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    float-to-double v2, v2

    goto :goto_a19

    :cond_a15
    invoke-static {v5, v6}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v2

    :goto_a19
    iget-object v0, v0, Lp4/d$a;->a:Lp4/d;

    const/16 v5, 0xb5

    if-eq v4, v5, :cond_a68

    const/16 v5, 0x4489

    if-eq v4, v5, :cond_a64

    packed-switch v4, :pswitch_data_ddc

    :goto_a26
    const/4 v11, 0x0

    goto :goto_a6e

    :pswitch_a28
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->E:F

    goto :goto_a26

    :pswitch_a2e
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->D:F

    goto :goto_a26

    :pswitch_a34
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->C:F

    goto :goto_a26

    :pswitch_a3a
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->B:F

    goto :goto_a26

    :pswitch_a40
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->A:F

    goto :goto_a26

    :pswitch_a46
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->z:F

    goto :goto_a26

    :pswitch_a4c
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->y:F

    goto :goto_a26

    :pswitch_a52
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->x:F

    goto :goto_a26

    :pswitch_a58
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->w:F

    goto :goto_a26

    :pswitch_a5e
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-float v2, v2

    iput v2, v0, Lp4/d$b;->v:F

    goto :goto_a26

    :cond_a64
    double-to-long v2, v2

    iput-wide v2, v0, Lp4/d;->s:J

    goto :goto_a26

    :cond_a68
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    double-to-int v2, v2

    iput v2, v0, Lp4/d$b;->H:I

    goto :goto_a26

    :goto_a6e
    iput v11, v7, Lp4/a;->e:I

    :goto_a70
    const/4 v5, 0x1

    goto/16 :goto_bbf

    :cond_a73
    new-instance v0, Lc4/b0;

    const-string v1, "Invalid element type "

    invoke-static {v5, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a7f
    const/4 v11, 0x0

    iget-wide v2, v7, Lp4/a;->g:J

    long-to-int v3, v2

    invoke-virtual {v0, v4, v3, v1}, Lp4/d$a;->a(IILi4/b;)V

    iput v11, v7, Lp4/a;->e:I

    goto :goto_a70

    :cond_a89
    const/4 v11, 0x0

    iget-wide v2, v7, Lp4/a;->g:J

    const-wide/32 v5, 0x7fffffff

    cmp-long v8, v2, v5

    if-gtz v8, :cond_ae1

    long-to-int v3, v2

    if-nez v3, :cond_a99

    const-string v2, ""

    goto :goto_aa4

    :cond_a99
    new-array v2, v3, [B

    invoke-virtual {v1, v2, v11, v3, v11}, Li4/b;->e([BIIZ)Z

    new-instance v3, Ljava/lang/String;

    invoke-direct {v3, v2}, Ljava/lang/String;-><init>([B)V

    move-object v2, v3

    :goto_aa4
    iget-object v0, v0, Lp4/d$a;->a:Lp4/d;

    const/16 v3, 0x86

    if-eq v4, v3, :cond_ad9

    const/16 v3, 0x4282

    if-eq v4, v3, :cond_aba

    const v3, 0x22b59c

    if-eq v4, v3, :cond_ab4

    goto :goto_ab8

    :cond_ab4
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    iput-object v2, v0, Lp4/d$b;->K:Ljava/lang/String;

    :cond_ab8
    :goto_ab8
    const/4 v11, 0x0

    goto :goto_ade

    :cond_aba
    const-string v0, "webm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab8

    const-string v0, "matroska"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_acb

    goto :goto_ab8

    :cond_acb
    new-instance v0, Lc4/b0;

    const-string v1, "DocType "

    const-string v3, " not supported"

    invoke-static {v1, v2, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_ad9
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    iput-object v2, v0, Lp4/d$b;->a:Ljava/lang/String;

    goto :goto_ab8

    :goto_ade
    iput v11, v7, Lp4/a;->e:I

    goto :goto_a70

    :cond_ae1
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "String element size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v7, Lp4/a;->g:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_af7
    iget-wide v5, v7, Lp4/a;->g:J

    cmp-long v8, v5, v2

    if-gtz v8, :cond_b0a

    long-to-int v2, v5

    invoke-virtual {v7, v1, v2}, Lp4/a;->a(Li4/b;I)J

    move-result-wide v2

    invoke-virtual {v0, v4, v2, v3}, Lp4/d$a;->b(IJ)V

    const/4 v11, 0x0

    iput v11, v7, Lp4/a;->e:I

    goto/16 :goto_a70

    :cond_b0a
    new-instance v0, Lc4/b0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid integer size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, v7, Lp4/a;->g:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b20
    iget-wide v5, v1, Li4/b;->c:J

    iget-wide v12, v7, Lp4/a;->g:J

    add-long/2addr v12, v5

    new-instance v0, Lp4/a$a;

    invoke-direct {v0, v4, v12, v13}, Lp4/a$a;-><init>(IJ)V

    invoke-virtual {v9, v0}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    iget-object v0, v7, Lp4/a;->d:Lp4/d$a;

    iget v4, v7, Lp4/a;->f:I

    iget-wide v8, v7, Lp4/a;->g:J

    iget-object v0, v0, Lp4/d$a;->a:Lp4/d;

    if-eq v4, v10, :cond_bb8

    if-eq v4, v3, :cond_baf

    const/16 v3, 0xbb

    if-eq v4, v3, :cond_bab

    if-eq v4, v11, :cond_ba3

    const/16 v3, 0x5035

    if-eq v4, v3, :cond_b9d

    const/16 v3, 0x55d0

    if-eq v4, v3, :cond_b97

    const v3, 0x18538067

    if-eq v4, v3, :cond_b7f

    const v3, 0x1c53bb6b

    if-eq v4, v3, :cond_b70

    if-eq v4, v2, :cond_b54

    goto :goto_b65

    :cond_b54
    iget-boolean v2, v0, Lp4/d;->w:Z

    if-nez v2, :cond_b65

    iget-boolean v2, v0, Lp4/d;->e:Z

    if-eqz v2, :cond_b67

    iget-wide v2, v0, Lp4/d;->A:J

    cmp-long v4, v2, v17

    if-eqz v4, :cond_b67

    const/4 v13, 0x1

    iput-boolean v13, v0, Lp4/d;->z:Z

    :cond_b65
    :goto_b65
    const/4 v11, 0x0

    goto :goto_bbb

    :cond_b67
    const/4 v13, 0x1

    iget-object v2, v0, Lp4/d;->a0:Li4/f;

    invoke-interface {v2, v14}, Li4/f;->d(Li4/l;)V

    iput-boolean v13, v0, Lp4/d;->w:Z

    goto :goto_b65

    :cond_b70
    new-instance v2, Lb5/g;

    invoke-direct {v2}, Lb5/g;-><init>()V

    iput-object v2, v0, Lp4/d;->D:Lb5/g;

    new-instance v2, Lb5/g;

    invoke-direct {v2}, Lb5/g;-><init>()V

    iput-object v2, v0, Lp4/d;->E:Lb5/g;

    goto :goto_b65

    :cond_b7f
    iget-wide v2, v0, Lp4/d;->p:J

    cmp-long v4, v2, v17

    if-eqz v4, :cond_b92

    cmp-long v4, v2, v5

    if-nez v4, :cond_b8a

    goto :goto_b92

    :cond_b8a
    new-instance v0, Lc4/b0;

    const-string v1, "Multiple Segment elements not supported"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_b92
    :goto_b92
    iput-wide v5, v0, Lp4/d;->p:J

    iput-wide v8, v0, Lp4/d;->q:J

    goto :goto_b65

    :cond_b97
    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    const/4 v13, 0x1

    iput-boolean v13, v0, Lp4/d$b;->p:Z

    goto :goto_b65

    :cond_b9d
    const/4 v13, 0x1

    iget-object v0, v0, Lp4/d;->u:Lp4/d$b;

    iput-boolean v13, v0, Lp4/d$b;->e:Z

    goto :goto_b65

    :cond_ba3
    const/4 v5, -0x1

    iput v5, v0, Lp4/d;->x:I

    move-wide/from16 v2, v17

    iput-wide v2, v0, Lp4/d;->y:J

    goto :goto_b65

    :cond_bab
    const/4 v11, 0x0

    iput-boolean v11, v0, Lp4/d;->F:Z

    goto :goto_bbb

    :cond_baf
    const/4 v11, 0x0

    new-instance v2, Lp4/d$b;

    invoke-direct {v2}, Lp4/d$b;-><init>()V

    iput-object v2, v0, Lp4/d;->u:Lp4/d$b;

    goto :goto_bbb

    :cond_bb8
    const/4 v11, 0x0

    iput-boolean v11, v0, Lp4/d;->Z:Z

    :goto_bbb
    iput v11, v7, Lp4/a;->e:I

    goto/16 :goto_a70

    :goto_bbf
    if-eqz v5, :cond_beb

    iget-wide v2, v1, Li4/b;->c:J

    move-object/from16 v0, p0

    iget-boolean v4, v0, Lp4/d;->z:Z

    if-eqz v4, :cond_bd6

    iput-wide v2, v0, Lp4/d;->B:J

    iget-wide v1, v0, Lp4/d;->A:J

    move-object/from16 v3, p2

    iput-wide v1, v3, Li4/j;->a:J

    iput-boolean v11, v0, Lp4/d;->z:Z

    const/16 v24, 0x1

    return v24

    :cond_bd6
    move-object/from16 v3, p2

    const/16 v24, 0x1

    iget-boolean v2, v0, Lp4/d;->w:Z

    if-eqz v2, :cond_bf1

    iget-wide v6, v0, Lp4/d;->B:J

    const-wide/16 v8, -0x1

    cmp-long v2, v6, v8

    if-eqz v2, :cond_bf1

    iput-wide v6, v3, Li4/j;->a:J

    iput-wide v8, v0, Lp4/d;->B:J

    return v24

    :cond_beb
    move-object/from16 v0, p0

    move-object/from16 v3, p2

    const/16 v24, 0x1

    :cond_bf1
    const/4 v3, 0x0

    goto/16 :goto_8

    :cond_bf4
    move-object/from16 v0, p0

    move-object/from16 v3, p2

    const/16 v24, 0x1

    iget-wide v4, v7, Lp4/a;->g:J

    long-to-int v2, v4

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    const/4 v11, 0x0

    iput v11, v7, Lp4/a;->e:I

    const/4 v3, 0x0

    goto/16 :goto_1e

    :cond_c06
    const/4 v11, 0x0

    if-eqz v5, :cond_c0a

    return v11

    :cond_c0a
    const/16 v26, -0x1

    return v26

    nop

    :sswitch_data_c0e
    .sparse-switch
        -0x7ce7f5de -> :sswitch_396
        -0x7ce7f3b0 -> :sswitch_38c
        -0x76567dc0 -> :sswitch_380
        -0x6a615338 -> :sswitch_374
        -0x672350af -> :sswitch_36a
        -0x585f4fcd -> :sswitch_35e
        -0x51dc40b2 -> :sswitch_354
        -0x2016c535 -> :sswitch_34a
        -0x2016c4e5 -> :sswitch_33f
        -0x19552dbd -> :sswitch_331
        -0x1538b2ba -> :sswitch_323
        0x3c02325 -> :sswitch_315
        0x3c02353 -> :sswitch_309
        0x3c030c5 -> :sswitch_2fb
        0x4e86155 -> :sswitch_2ef
        0x4e86156 -> :sswitch_2e4
        0x5e8da3e -> :sswitch_2d7
        0x2056f406 -> :sswitch_2ca
        0x2b453ce4 -> :sswitch_2bd
        0x32fdf009 -> :sswitch_2b2
        0x54c61e47 -> :sswitch_2a5
        0x6bd6c624 -> :sswitch_29a
        0x7446132a -> :sswitch_28d
        0x7446b0a6 -> :sswitch_280
        0x744ad97d -> :sswitch_275
    .end sparse-switch

    :pswitch_data_c74
    .packed-switch 0x0
        :pswitch_716
        :pswitch_716
        :pswitch_6b3
        :pswitch_6ad
        :pswitch_62c
        :pswitch_620
        :pswitch_5ad
        :pswitch_716
        :pswitch_543
        :pswitch_535
        :pswitch_530
        :pswitch_525
        :pswitch_520
        :pswitch_51b
        :pswitch_516
        :pswitch_50e
        :pswitch_508
        :pswitch_51b
        :pswitch_4e0
        :pswitch_425
        :pswitch_422
        :pswitch_41f
        :pswitch_414
        :pswitch_403
        :pswitch_3b6
    .end packed-switch

    :sswitch_data_caa
    .sparse-switch
        0x83 -> :sswitch_9cf
        0x86 -> :sswitch_9cd
        0x9b -> :sswitch_9cf
        0x9f -> :sswitch_9cf
        0xa0 -> :sswitch_9cb
        0xa1 -> :sswitch_9c9
        0xa3 -> :sswitch_9c9
        0xae -> :sswitch_9cb
        0xb0 -> :sswitch_9cf
        0xb3 -> :sswitch_9cf
        0xb5 -> :sswitch_9c7
        0xb7 -> :sswitch_9cb
        0xba -> :sswitch_9cf
        0xbb -> :sswitch_9cb
        0xd7 -> :sswitch_9cf
        0xe0 -> :sswitch_9cb
        0xe1 -> :sswitch_9cb
        0xe7 -> :sswitch_9cf
        0xf1 -> :sswitch_9cf
        0xfb -> :sswitch_9cf
        0x4254 -> :sswitch_9cf
        0x4255 -> :sswitch_9c9
        0x4282 -> :sswitch_9cd
        0x4285 -> :sswitch_9cf
        0x42f7 -> :sswitch_9cf
        0x4489 -> :sswitch_9c7
        0x47e1 -> :sswitch_9cf
        0x47e2 -> :sswitch_9c9
        0x47e7 -> :sswitch_9cb
        0x47e8 -> :sswitch_9cf
        0x4dbb -> :sswitch_9cb
        0x5031 -> :sswitch_9cf
        0x5032 -> :sswitch_9cf
        0x5034 -> :sswitch_9cb
        0x5035 -> :sswitch_9cb
        0x53ab -> :sswitch_9c9
        0x53ac -> :sswitch_9cf
        0x53b8 -> :sswitch_9cf
        0x54b0 -> :sswitch_9cf
        0x54b2 -> :sswitch_9cf
        0x54ba -> :sswitch_9cf
        0x55b0 -> :sswitch_9cb
        0x55b9 -> :sswitch_9cf
        0x55ba -> :sswitch_9cf
        0x55bb -> :sswitch_9cf
        0x55bc -> :sswitch_9cf
        0x55bd -> :sswitch_9cf
        0x55d0 -> :sswitch_9cb
        0x55d1 -> :sswitch_9c7
        0x55d2 -> :sswitch_9c7
        0x55d3 -> :sswitch_9c7
        0x55d4 -> :sswitch_9c7
        0x55d5 -> :sswitch_9c7
        0x55d6 -> :sswitch_9c7
        0x55d7 -> :sswitch_9c7
        0x55d8 -> :sswitch_9c7
        0x55d9 -> :sswitch_9c7
        0x55da -> :sswitch_9c7
        0x56aa -> :sswitch_9cf
        0x56bb -> :sswitch_9cf
        0x6240 -> :sswitch_9cb
        0x6264 -> :sswitch_9cf
        0x63a2 -> :sswitch_9c9
        0x6d80 -> :sswitch_9cb
        0x7670 -> :sswitch_9cb
        0x7672 -> :sswitch_9c9
        0x22b59c -> :sswitch_9cd
        0x23e383 -> :sswitch_9cf
        0x2ad7b1 -> :sswitch_9cf
        0x114d9b74 -> :sswitch_9cb
        0x1549a966 -> :sswitch_9cb
        0x1654ae6b -> :sswitch_9cb
        0x18538067 -> :sswitch_9cb
        0x1a45dfa3 -> :sswitch_9cb
        0x1c53bb6b -> :sswitch_9cb
        0x1f43b675 -> :sswitch_9cb
    .end sparse-switch

    :pswitch_data_ddc
    .packed-switch 0x55d1
        :pswitch_a5e
        :pswitch_a58
        :pswitch_a52
        :pswitch_a4c
        :pswitch_a46
        :pswitch_a40
        :pswitch_a3a
        :pswitch_a34
        :pswitch_a2e
        :pswitch_a28
    .end packed-switch
.end method

.method public final h(J)J
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    iget-wide v2, p0, Lp4/d;->r:J

    const-wide/16 v0, -0x1

    cmp-long v4, v2, v0

    if-eqz v4, :cond_10

    const-wide/16 v4, 0x3e8

    move-wide v0, p1

    invoke-static/range {v0 .. v5}, Lb5/r;->m(JJJ)J

    move-result-wide p1

    return-wide p1

    :cond_10
    new-instance p1, Lc4/b0;

    const-string p2, "Can\'t scale timecode prior to timecodeScale being set."

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final i(Li4/b;Lp4/d$b;I)V
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const-string v0, "S_TEXT/UTF8"

    iget-object v1, p2, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    const/16 p2, 0x20

    add-int v0, p2, p3

    iget-object v2, p0, Lp4/d;->l:Lb5/m;

    invoke-virtual {v2}, Lb5/m;->b()I

    move-result v3

    if-ge v3, v0, :cond_21

    add-int v3, v0, p3

    sget-object v4, Lp4/d;->b0:[B

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    iput-object v3, v2, Lb5/m;->a:[B

    :cond_21
    iget-object v3, v2, Lb5/m;->a:[B

    invoke-virtual {p1, v3, p2, p3, v1}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v2, v1}, Lb5/m;->w(I)V

    invoke-virtual {v2, v0}, Lb5/m;->v(I)V

    return-void

    :cond_2d
    iget-object v0, p2, Lp4/d$b;->L:Li4/m;

    iget-boolean v2, p0, Lp4/d;->Q:Z

    iget-object v3, p0, Lp4/d;->k:Lb5/m;

    const/4 v4, 0x4

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-nez v2, :cond_161

    iget-boolean v2, p2, Lp4/d$b;->e:Z

    if-eqz v2, :cond_157

    iget v2, p0, Lp4/d;->O:I

    and-int/lit8 v2, v2, -0x3

    iput v2, p0, Lp4/d;->O:I

    iget-boolean v2, p0, Lp4/d;->R:Z

    const/16 v7, 0x80

    iget-object v8, p0, Lp4/d;->h:Lb5/m;

    if-nez v2, :cond_69

    iget-object v2, v8, Lb5/m;->a:[B

    invoke-virtual {p1, v2, v1, v6, v1}, Li4/b;->e([BIIZ)Z

    iget v2, p0, Lp4/d;->P:I

    add-int/2addr v2, v6

    iput v2, p0, Lp4/d;->P:I

    iget-object v2, v8, Lb5/m;->a:[B

    aget-byte v2, v2, v1

    and-int/lit16 v9, v2, 0x80

    if-eq v9, v7, :cond_61

    iput-byte v2, p0, Lp4/d;->U:B

    iput-boolean v6, p0, Lp4/d;->R:Z

    goto :goto_69

    :cond_61
    new-instance p1, Lc4/b0;

    const-string p2, "Extension bit is set in signal byte"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_69
    :goto_69
    iget-byte v2, p0, Lp4/d;->U:B

    and-int/lit8 v9, v2, 0x1

    if-ne v9, v6, :cond_15f

    and-int/2addr v2, v5

    if-ne v2, v5, :cond_74

    const/4 v2, 0x1

    goto :goto_75

    :cond_74
    const/4 v2, 0x0

    :goto_75
    iget v9, p0, Lp4/d;->O:I

    or-int/2addr v9, v5

    iput v9, p0, Lp4/d;->O:I

    iget-boolean v9, p0, Lp4/d;->S:Z

    if-nez v9, :cond_ae

    iget-object v9, p0, Lp4/d;->m:Lb5/m;

    iget-object v10, v9, Lb5/m;->a:[B

    const/16 v11, 0x8

    invoke-virtual {p1, v10, v1, v11, v1}, Li4/b;->e([BIIZ)Z

    iget v10, p0, Lp4/d;->P:I

    add-int/2addr v10, v11

    iput v10, p0, Lp4/d;->P:I

    iput-boolean v6, p0, Lp4/d;->S:Z

    iget-object v10, v8, Lb5/m;->a:[B

    if-eqz v2, :cond_93

    goto :goto_94

    :cond_93
    const/4 v7, 0x0

    :goto_94
    or-int/2addr v7, v11

    int-to-byte v7, v7

    aput-byte v7, v10, v1

    invoke-virtual {v8, v1}, Lb5/m;->w(I)V

    invoke-interface {v0, v6, v8}, Li4/m;->i(ILb5/m;)V

    iget v7, p0, Lp4/d;->X:I

    add-int/2addr v7, v6

    iput v7, p0, Lp4/d;->X:I

    invoke-virtual {v9, v1}, Lb5/m;->w(I)V

    invoke-interface {v0, v11, v9}, Li4/m;->i(ILb5/m;)V

    iget v7, p0, Lp4/d;->X:I

    add-int/2addr v7, v11

    iput v7, p0, Lp4/d;->X:I

    :cond_ae
    if-eqz v2, :cond_15f

    iget-boolean v2, p0, Lp4/d;->T:Z

    if-nez v2, :cond_c9

    iget-object v2, v8, Lb5/m;->a:[B

    invoke-virtual {p1, v2, v1, v6, v1}, Li4/b;->e([BIIZ)Z

    iget v2, p0, Lp4/d;->P:I

    add-int/2addr v2, v6

    iput v2, p0, Lp4/d;->P:I

    invoke-virtual {v8, v1}, Lb5/m;->w(I)V

    invoke-virtual {v8}, Lb5/m;->n()I

    move-result v2

    iput v2, p0, Lp4/d;->V:I

    iput-boolean v6, p0, Lp4/d;->T:Z

    :cond_c9
    iget v2, p0, Lp4/d;->V:I

    mul-int/lit8 v2, v2, 0x4

    iget v7, v8, Lb5/m;->c:I

    if-ge v7, v2, :cond_d6

    new-array v7, v2, [B

    invoke-virtual {v8, v2, v7}, Lb5/m;->u(I[B)V

    :cond_d6
    iget-object v7, v8, Lb5/m;->a:[B

    invoke-virtual {p1, v7, v1, v2, v1}, Li4/b;->e([BIIZ)Z

    iget v7, p0, Lp4/d;->P:I

    add-int/2addr v7, v2

    iput v7, p0, Lp4/d;->P:I

    invoke-virtual {v8, v1}, Lb5/m;->w(I)V

    invoke-virtual {v8, v2}, Lb5/m;->v(I)V

    iget v2, p0, Lp4/d;->V:I

    div-int/2addr v2, v5

    add-int/2addr v2, v6

    int-to-short v2, v2

    mul-int/lit8 v7, v2, 0x6

    add-int/2addr v7, v5

    iget-object v9, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    if-eqz v9, :cond_f8

    invoke-virtual {v9}, Ljava/nio/Buffer;->capacity()I

    move-result v9

    if-ge v9, v7, :cond_fe

    :cond_f8
    invoke-static {v7}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    iput-object v9, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    :cond_fe
    iget-object v9, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v9, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v9, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v9, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    const/4 v2, 0x0

    const/4 v9, 0x0

    :goto_10a
    iget v10, p0, Lp4/d;->V:I

    if-ge v2, v10, :cond_12a

    invoke-virtual {v8}, Lb5/m;->q()I

    move-result v10

    rem-int/lit8 v11, v2, 0x2

    if-nez v11, :cond_11f

    iget-object v11, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    sub-int v9, v10, v9

    int-to-short v9, v9

    invoke-virtual {v11, v9}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    goto :goto_126

    :cond_11f
    iget-object v11, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    sub-int v9, v10, v9

    invoke-virtual {v11, v9}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_126
    add-int/lit8 v2, v2, 0x1

    move v9, v10

    goto :goto_10a

    :cond_12a
    iget v2, p0, Lp4/d;->P:I

    sub-int v2, p3, v2

    sub-int/2addr v2, v9

    rem-int/2addr v10, v5

    if-ne v10, v6, :cond_138

    iget-object v8, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    goto :goto_143

    :cond_138
    iget-object v8, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    int-to-short v2, v2

    invoke-virtual {v8, v2}, Ljava/nio/ByteBuffer;->putShort(S)Ljava/nio/ByteBuffer;

    iget-object v2, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    :goto_143
    iget-object v2, p0, Lp4/d;->o:Ljava/nio/ByteBuffer;

    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v2

    iget-object v8, p0, Lp4/d;->n:Lb5/m;

    invoke-virtual {v8, v7, v2}, Lb5/m;->u(I[B)V

    invoke-interface {v0, v7, v8}, Li4/m;->i(ILb5/m;)V

    iget v2, p0, Lp4/d;->X:I

    add-int/2addr v2, v7

    iput v2, p0, Lp4/d;->X:I

    goto :goto_15f

    :cond_157
    iget-object v2, p2, Lp4/d$b;->f:[B

    if-eqz v2, :cond_15f

    array-length v7, v2

    invoke-virtual {v3, v7, v2}, Lb5/m;->u(I[B)V

    :cond_15f
    :goto_15f
    iput-boolean v6, p0, Lp4/d;->Q:Z

    :cond_161
    iget v2, v3, Lb5/m;->c:I

    add-int/2addr p3, v2

    const-string v2, "V_MPEG4/ISO/AVC"

    iget-object v7, p2, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_183

    const-string v2, "V_MPEGH/ISO/HEVC"

    iget-object v7, p2, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_179

    goto :goto_183

    :cond_179
    :goto_179
    iget v2, p0, Lp4/d;->P:I

    if-ge v2, p3, :cond_1d1

    sub-int v2, p3, v2

    invoke-virtual {p0, p1, v0, v2}, Lp4/d;->d(Li4/b;Li4/m;I)I

    goto :goto_179

    :cond_183
    :goto_183
    iget-object v2, p0, Lp4/d;->g:Lb5/m;

    iget-object v7, v2, Lb5/m;->a:[B

    aput-byte v1, v7, v1

    aput-byte v1, v7, v6

    aput-byte v1, v7, v5

    iget v5, p2, Lp4/d$b;->M:I

    rsub-int/lit8 v6, v5, 0x4

    :goto_191
    iget v8, p0, Lp4/d;->P:I

    if-ge v8, p3, :cond_1d1

    iget v8, p0, Lp4/d;->W:I

    if-nez v8, :cond_1c9

    invoke-virtual {v3}, Lb5/m;->a()I

    move-result v8

    invoke-static {v5, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    add-int v9, v6, v8

    sub-int v10, v5, v8

    invoke-virtual {p1, v7, v9, v10, v1}, Li4/b;->e([BIIZ)Z

    if-lez v8, :cond_1ad

    invoke-virtual {v3, v6, v7, v8}, Lb5/m;->c(I[BI)V

    :cond_1ad
    iget v8, p0, Lp4/d;->P:I

    add-int/2addr v8, v5

    iput v8, p0, Lp4/d;->P:I

    invoke-virtual {v2, v1}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v8

    iput v8, p0, Lp4/d;->W:I

    iget-object v8, p0, Lp4/d;->f:Lb5/m;

    invoke-virtual {v8, v1}, Lb5/m;->w(I)V

    invoke-interface {v0, v4, v8}, Li4/m;->i(ILb5/m;)V

    iget v8, p0, Lp4/d;->X:I

    add-int/2addr v8, v4

    iput v8, p0, Lp4/d;->X:I

    goto :goto_191

    :cond_1c9
    invoke-virtual {p0, p1, v0, v8}, Lp4/d;->d(Li4/b;Li4/m;I)I

    move-result v9

    sub-int/2addr v8, v9

    iput v8, p0, Lp4/d;->W:I

    goto :goto_191

    :cond_1d1
    const-string p1, "A_VORBIS"

    iget-object p2, p2, Lp4/d$b;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e8

    iget-object p1, p0, Lp4/d;->i:Lb5/m;

    invoke-virtual {p1, v1}, Lb5/m;->w(I)V

    invoke-interface {v0, v4, p1}, Li4/m;->i(ILb5/m;)V

    iget p1, p0, Lp4/d;->X:I

    add-int/2addr p1, v4

    iput p1, p0, Lp4/d;->X:I

    :cond_1e8
    return-void
.end method

###### Class p4.d.a (p4.d$a)
.class public final Lp4/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lp4/d;


# direct methods
.method public constructor <init>(Lp4/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp4/d$a;->a:Lp4/d;

    return-void
.end method


# virtual methods
.method public final a(IILi4/b;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p0

    move-object/from16 v3, p3

    iget-object v4, v2, Lp4/d$a;->a:Lp4/d;

    iget-object v5, v4, Lp4/d;->c:Lp4/c;

    iget-object v6, v4, Lp4/d;->j:Lb5/m;

    iget-object v7, v4, Lp4/d;->h:Lb5/m;

    const/16 v8, 0xa1

    const/16 v9, 0xa3

    const/4 v10, 0x0

    if-eq v0, v8, :cond_78

    if-eq v0, v9, :cond_78

    const/16 v5, 0x4255

    if-eq v0, v5, :cond_6e

    const/16 v5, 0x47e2

    if-eq v0, v5, :cond_64

    const/16 v5, 0x53ab

    if-eq v0, v5, :cond_4d

    const/16 v5, 0x63a2

    if-eq v0, v5, :cond_43

    const/16 v5, 0x7672

    if-ne v0, v5, :cond_37

    iget-object v0, v4, Lp4/d;->u:Lp4/d$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lp4/d$b;->n:[B

    invoke-virtual {v3, v4, v10, v1, v10}, Li4/b;->e([BIIZ)Z

    return-void

    :cond_37
    new-instance v1, Lc4/b0;

    const-string v3, "Unexpected id: "

    invoke-static {v0, v3}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_43
    iget-object v0, v4, Lp4/d;->u:Lp4/d$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lp4/d$b;->h:[B

    invoke-virtual {v3, v4, v10, v1, v10}, Li4/b;->e([BIIZ)Z

    return-void

    :cond_4d
    iget-object v0, v6, Lb5/m;->a:[B

    invoke-static {v0, v10}, Ljava/util/Arrays;->fill([BB)V

    iget-object v0, v6, Lb5/m;->a:[B

    rsub-int/lit8 v5, v1, 0x4

    invoke-virtual {v3, v0, v5, v1, v10}, Li4/b;->e([BIIZ)Z

    invoke-virtual {v6, v10}, Lb5/m;->w(I)V

    invoke-virtual {v6}, Lb5/m;->o()J

    move-result-wide v0

    long-to-int v1, v0

    iput v1, v4, Lp4/d;->x:I

    return-void

    :cond_64
    iget-object v0, v4, Lp4/d;->u:Lp4/d$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lp4/d$b;->g:[B

    invoke-virtual {v3, v4, v10, v1, v10}, Li4/b;->e([BIIZ)Z

    return-void

    :cond_6e
    iget-object v0, v4, Lp4/d;->u:Lp4/d$b;

    new-array v4, v1, [B

    iput-object v4, v0, Lp4/d$b;->f:[B

    invoke-virtual {v3, v4, v10, v1, v10}, Li4/b;->e([BIIZ)Z

    return-void

    :cond_78
    iget v6, v4, Lp4/d;->G:I

    const/16 v8, 0x8

    const/4 v11, 0x1

    if-nez v6, :cond_93

    invoke-virtual {v5, v3, v10, v11, v8}, Lp4/c;->b(Li4/b;ZZI)J

    move-result-wide v12

    long-to-int v6, v12

    iput v6, v4, Lp4/d;->M:I

    iget v5, v5, Lp4/c;->c:I

    iput v5, v4, Lp4/d;->N:I

    const-wide/16 v5, -0x1

    iput-wide v5, v4, Lp4/d;->I:J

    iput v11, v4, Lp4/d;->G:I

    invoke-virtual {v7}, Lb5/m;->t()V

    :cond_93
    iget-object v5, v4, Lp4/d;->d:Landroid/util/SparseArray;

    iget v6, v4, Lp4/d;->M:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lp4/d$b;

    if-nez v5, :cond_a9

    iget v0, v4, Lp4/d;->N:I

    sub-int v0, v1, v0

    invoke-virtual {v3, v0}, Li4/b;->f(I)V

    iput v10, v4, Lp4/d;->G:I

    return-void

    :cond_a9
    iget v6, v4, Lp4/d;->G:I

    if-ne v6, v11, :cond_25f

    const/4 v6, 0x3

    invoke-virtual {v4, v3, v6}, Lp4/d;->c(Li4/b;I)V

    iget-object v12, v7, Lb5/m;->a:[B

    const/4 v13, 0x2

    aget-byte v12, v12, v13

    and-int/lit8 v12, v12, 0x6

    shr-int/2addr v12, v11

    const/16 v14, 0xff

    if-nez v12, :cond_e3

    iput v11, v4, Lp4/d;->K:I

    iget-object v12, v4, Lp4/d;->L:[I

    if-nez v12, :cond_c6

    new-array v12, v11, [I

    goto :goto_d3

    :cond_c6
    array-length v15, v12

    if-lt v15, v11, :cond_ca

    goto :goto_d3

    :cond_ca
    array-length v12, v12

    mul-int/lit8 v12, v12, 0x2

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v12

    new-array v12, v12, [I

    :goto_d3
    iput-object v12, v4, Lp4/d;->L:[I

    iget v15, v4, Lp4/d;->N:I

    sub-int/2addr v1, v15

    sub-int/2addr v1, v6

    aput v1, v12, v10

    :goto_db
    const/16 v16, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x2

    goto/16 :goto_202

    :cond_e3
    if-ne v0, v9, :cond_257

    const/4 v15, 0x4

    invoke-virtual {v4, v3, v15}, Lp4/d;->c(Li4/b;I)V

    const/16 v16, 0x4

    iget-object v15, v7, Lb5/m;->a:[B

    aget-byte v15, v15, v6

    and-int/2addr v15, v14

    add-int/2addr v15, v11

    iput v15, v4, Lp4/d;->K:I

    iget-object v9, v4, Lp4/d;->L:[I

    if-nez v9, :cond_fa

    new-array v9, v15, [I

    goto :goto_107

    :cond_fa
    array-length v8, v9

    if-lt v8, v15, :cond_fe

    goto :goto_107

    :cond_fe
    array-length v8, v9

    mul-int/lit8 v8, v8, 0x2

    invoke-static {v8, v15}, Ljava/lang/Math;->max(II)I

    move-result v8

    new-array v9, v8, [I

    :goto_107
    iput-object v9, v4, Lp4/d;->L:[I

    if-ne v12, v13, :cond_117

    iget v6, v4, Lp4/d;->N:I

    sub-int/2addr v1, v6

    add-int/lit8 v1, v1, -0x4

    iget v6, v4, Lp4/d;->K:I

    div-int/2addr v1, v6

    invoke-static {v9, v10, v6, v1}, Ljava/util/Arrays;->fill([IIII)V

    goto :goto_db

    :cond_117
    if-ne v12, v11, :cond_14b

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v15, 0x4

    :goto_11c
    iget v9, v4, Lp4/d;->K:I

    sub-int/2addr v9, v11

    if-ge v6, v9, :cond_141

    iget-object v9, v4, Lp4/d;->L:[I

    aput v10, v9, v6

    :goto_125
    add-int/lit8 v9, v15, 0x1

    invoke-virtual {v4, v3, v9}, Lp4/d;->c(Li4/b;I)V

    iget-object v12, v7, Lb5/m;->a:[B

    aget-byte v12, v12, v15

    and-int/2addr v12, v14

    iget-object v15, v4, Lp4/d;->L:[I

    aget v16, v15, v6

    add-int v16, v16, v12

    aput v16, v15, v6

    if-eq v12, v14, :cond_13f

    add-int v8, v8, v16

    add-int/lit8 v6, v6, 0x1

    move v15, v9

    goto :goto_11c

    :cond_13f
    move v15, v9

    goto :goto_125

    :cond_141
    iget-object v6, v4, Lp4/d;->L:[I

    iget v12, v4, Lp4/d;->N:I

    sub-int/2addr v1, v12

    sub-int/2addr v1, v15

    sub-int/2addr v1, v8

    aput v1, v6, v9

    goto :goto_db

    :cond_14b
    if-ne v12, v6, :cond_24b

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v15, 0x4

    :goto_150
    iget v9, v4, Lp4/d;->K:I

    sub-int/2addr v9, v11

    if-ge v6, v9, :cond_1f3

    iget-object v9, v4, Lp4/d;->L:[I

    aput v10, v9, v6

    add-int/lit8 v9, v15, 0x1

    invoke-virtual {v4, v3, v9}, Lp4/d;->c(Li4/b;I)V

    iget-object v12, v7, Lb5/m;->a:[B

    aget-byte v12, v12, v15

    if-eqz v12, :cond_1eb

    const/4 v12, 0x0

    const/16 v16, 0x1

    :goto_167
    const/16 v11, 0x8

    if-ge v12, v11, :cond_1b6

    rsub-int/lit8 v11, v12, 0x7

    shl-int v11, v16, v11

    const/16 v18, 0x0

    iget-object v10, v7, Lb5/m;->a:[B

    aget-byte v10, v10, v15

    and-int/2addr v10, v11

    if-eqz v10, :cond_1ad

    add-int v10, v9, v12

    invoke-virtual {v4, v3, v10}, Lp4/d;->c(Li4/b;I)V

    const/16 v19, 0x2

    iget-object v13, v7, Lb5/m;->a:[B

    aget-byte v13, v13, v15

    and-int/2addr v13, v14

    not-int v11, v11

    and-int/2addr v11, v13

    int-to-long v14, v11

    :goto_187
    if-ge v9, v10, :cond_19f

    const/16 v17, 0x8

    shl-long v14, v14, v17

    iget-object v11, v7, Lb5/m;->a:[B

    add-int/lit8 v20, v9, 0x1

    aget-byte v9, v11, v9

    const/16 v13, 0xff

    and-int/2addr v9, v13

    move-wide/from16 v21, v14

    int-to-long v13, v9

    or-long v13, v21, v13

    move-wide v14, v13

    move/from16 v9, v20

    goto :goto_187

    :cond_19f
    if-lez v6, :cond_1bd

    mul-int/lit8 v12, v12, 0x7

    add-int/lit8 v12, v12, 0x6

    const-wide/16 v20, 0x1

    shl-long v12, v20, v12

    sub-long v12, v12, v20

    sub-long/2addr v14, v12

    goto :goto_1bd

    :cond_1ad
    const/16 v19, 0x2

    add-int/lit8 v12, v12, 0x1

    const/4 v10, 0x0

    const/4 v13, 0x2

    const/16 v14, 0xff

    goto :goto_167

    :cond_1b6
    const/16 v18, 0x0

    const/16 v19, 0x2

    const-wide/16 v14, 0x0

    move v10, v9

    :cond_1bd
    :goto_1bd
    const-wide/32 v12, -0x80000000

    cmp-long v9, v14, v12

    if-ltz v9, :cond_1e3

    const-wide/32 v12, 0x7fffffff

    cmp-long v9, v14, v12

    if-gtz v9, :cond_1e3

    long-to-int v9, v14

    iget-object v12, v4, Lp4/d;->L:[I

    if-nez v6, :cond_1d1

    goto :goto_1d6

    :cond_1d1
    add-int/lit8 v13, v6, -0x1

    aget v13, v12, v13

    add-int/2addr v9, v13

    :goto_1d6
    aput v9, v12, v6

    add-int/2addr v8, v9

    add-int/lit8 v6, v6, 0x1

    move v15, v10

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x2

    const/16 v14, 0xff

    goto/16 :goto_150

    :cond_1e3
    new-instance v0, Lc4/b0;

    const-string v1, "EBML lacing sample size out of range."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1eb
    new-instance v0, Lc4/b0;

    const-string v1, "No valid varint length mask found"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f3
    const/16 v16, 0x1

    const/16 v18, 0x0

    const/16 v19, 0x2

    iget-object v6, v4, Lp4/d;->L:[I

    iget v10, v4, Lp4/d;->N:I

    sub-int/2addr v1, v10

    sub-int/2addr v1, v15

    sub-int/2addr v1, v8

    aput v1, v6, v9

    :goto_202
    iget-object v1, v7, Lb5/m;->a:[B

    aget-byte v6, v1, v18

    const/16 v17, 0x8

    shl-int/lit8 v6, v6, 0x8

    aget-byte v1, v1, v16

    const/16 v13, 0xff

    and-int/2addr v1, v13

    or-int/2addr v1, v6

    iget-wide v8, v4, Lp4/d;->C:J

    int-to-long v10, v1

    invoke-virtual {v4, v10, v11}, Lp4/d;->h(J)J

    move-result-wide v10

    add-long/2addr v10, v8

    iput-wide v10, v4, Lp4/d;->H:J

    iget-object v1, v7, Lb5/m;->a:[B

    aget-byte v1, v1, v19

    and-int/lit8 v6, v1, 0x8

    const/16 v11, 0x8

    if-ne v6, v11, :cond_226

    const/4 v6, 0x1

    goto :goto_227

    :cond_226
    const/4 v6, 0x0

    :goto_227
    iget v7, v5, Lp4/d$b;->c:I

    const/4 v8, 0x2

    if-eq v7, v8, :cond_238

    const/16 v7, 0xa3

    if-ne v0, v7, :cond_236

    const/16 v7, 0x80

    and-int/2addr v1, v7

    if-ne v1, v7, :cond_236

    goto :goto_238

    :cond_236
    const/4 v1, 0x0

    goto :goto_239

    :cond_238
    :goto_238
    const/4 v1, 0x1

    :goto_239
    if-eqz v6, :cond_23e

    const/high16 v6, 0x8000000

    goto :goto_23f

    :cond_23e
    const/4 v6, 0x0

    :goto_23f
    or-int/2addr v1, v6

    iput v1, v4, Lp4/d;->O:I

    const/4 v8, 0x2

    iput v8, v4, Lp4/d;->G:I

    const/4 v1, 0x0

    iput v1, v4, Lp4/d;->J:I

    :goto_248
    const/16 v7, 0xa3

    goto :goto_262

    :cond_24b
    new-instance v0, Lc4/b0;

    const-string v1, "Unexpected lacing value: "

    invoke-static {v12, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_257
    new-instance v0, Lc4/b0;

    const-string v1, "Lacing only supported in SimpleBlocks."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_25f
    const/16 v16, 0x1

    goto :goto_248

    :goto_262
    if-ne v0, v7, :cond_28b

    :goto_264
    iget v0, v4, Lp4/d;->J:I

    iget v1, v4, Lp4/d;->K:I

    if-ge v0, v1, :cond_287

    iget-object v1, v4, Lp4/d;->L:[I

    aget v0, v1, v0

    invoke-virtual {v4, v3, v5, v0}, Lp4/d;->i(Li4/b;Lp4/d$b;I)V

    iget-wide v0, v4, Lp4/d;->H:J

    iget v6, v4, Lp4/d;->J:I

    iget v7, v5, Lp4/d$b;->d:I

    mul-int v6, v6, v7

    div-int/lit16 v6, v6, 0x3e8

    int-to-long v6, v6

    add-long/2addr v0, v6

    invoke-virtual {v4, v5, v0, v1}, Lp4/d;->a(Lp4/d$b;J)V

    iget v0, v4, Lp4/d;->J:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v4, Lp4/d;->J:I

    goto :goto_264

    :cond_287
    const/4 v1, 0x0

    iput v1, v4, Lp4/d;->G:I

    return-void

    :cond_28b
    const/4 v1, 0x0

    iget-object v0, v4, Lp4/d;->L:[I

    aget v0, v0, v1

    invoke-virtual {v4, v3, v5, v0}, Lp4/d;->i(Li4/b;Lp4/d$b;I)V

    return-void
.end method

.method public final b(IJ)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/b0;
        }
    .end annotation

    const/16 v0, 0x5031

    const-string v1, " not supported"

    if-eq p1, v0, :cond_1b1

    const/16 v0, 0x5032

    const-wide/16 v2, 0x1

    if-eq p1, v0, :cond_1a0

    iget-object v0, p0, Lp4/d$a;->a:Lp4/d;

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    sparse-switch p1, :sswitch_data_1c4

    const/4 v1, 0x7

    const/4 v2, 0x6

    packed-switch p1, :pswitch_data_22a

    goto/16 :goto_1b7

    :pswitch_1b
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->u:I

    return-void

    :pswitch_21
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->t:I

    return-void

    :pswitch_27
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput-boolean v6, p1, Lp4/d$b;->p:Z

    long-to-int p3, p2

    if-eq p3, v6, :cond_44

    const/16 p2, 0x9

    if-eq p3, p2, :cond_41

    const/4 p2, 0x4

    if-eq p3, p2, :cond_3e

    const/4 p2, 0x5

    if-eq p3, p2, :cond_3e

    if-eq p3, v2, :cond_3e

    if-eq p3, v1, :cond_3e

    goto/16 :goto_1b7

    :cond_3e
    iput v5, p1, Lp4/d$b;->q:I

    return-void

    :cond_41
    iput v2, p1, Lp4/d$b;->q:I

    return-void

    :cond_44
    iput v6, p1, Lp4/d$b;->q:I

    return-void

    :pswitch_47
    long-to-int p1, p2

    if-eq p1, v6, :cond_62

    const/16 p2, 0x10

    if-eq p1, p2, :cond_5d

    const/16 p2, 0x12

    if-eq p1, p2, :cond_58

    if-eq p1, v2, :cond_62

    if-eq p1, v1, :cond_62

    goto/16 :goto_1b7

    :cond_58
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v1, p1, Lp4/d$b;->r:I

    return-void

    :cond_5d
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v2, p1, Lp4/d$b;->r:I

    return-void

    :cond_62
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v4, p1, Lp4/d$b;->r:I

    return-void

    :pswitch_67
    long-to-int p1, p2

    if-eq p1, v6, :cond_73

    if-eq p1, v5, :cond_6e

    goto/16 :goto_1b7

    :cond_6e
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v6, p1, Lp4/d$b;->s:I

    return-void

    :cond_73
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v5, p1, Lp4/d$b;->s:I

    return-void

    :sswitch_78
    iput-wide p2, v0, Lp4/d;->r:J

    return-void

    :sswitch_7b
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->d:I

    return-void

    :sswitch_81
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->G:I

    return-void

    :sswitch_87
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput-wide p2, p1, Lp4/d$b;->J:J

    return-void

    :sswitch_8c
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput-wide p2, p1, Lp4/d$b;->I:J

    return-void

    :sswitch_91
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->l:I

    return-void

    :sswitch_97
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->m:I

    return-void

    :sswitch_9d
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->k:I

    return-void

    :sswitch_a3
    long-to-int p1, p2

    if-eqz p1, :cond_bf

    if-eq p1, v6, :cond_ba

    if-eq p1, v4, :cond_b5

    const/16 p2, 0xf

    if-eq p1, p2, :cond_b0

    goto/16 :goto_1b7

    :cond_b0
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v4, p1, Lp4/d$b;->o:I

    return-void

    :cond_b5
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v6, p1, Lp4/d$b;->o:I

    return-void

    :cond_ba
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    iput v5, p1, Lp4/d$b;->o:I

    return-void

    :cond_bf
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    const/4 p2, 0x0

    iput p2, p1, Lp4/d$b;->o:I

    return-void

    :sswitch_c5
    iget-wide v1, v0, Lp4/d;->p:J

    add-long/2addr p2, v1

    iput-wide p2, v0, Lp4/d;->y:J

    return-void

    :sswitch_cb
    cmp-long p1, p2, v2

    if-nez p1, :cond_d1

    goto/16 :goto_1b7

    :cond_d1
    new-instance p1, Lc4/b0;

    const-string v0, "AESSettingsCipherMode "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_dd
    const-wide/16 v2, 0x5

    cmp-long p1, p2, v2

    if-nez p1, :cond_e5

    goto/16 :goto_1b7

    :cond_e5
    new-instance p1, Lc4/b0;

    const-string v0, "ContentEncAlgo "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_f1
    cmp-long p1, p2, v2

    if-nez p1, :cond_f7

    goto/16 :goto_1b7

    :cond_f7
    new-instance p1, Lc4/b0;

    const-string v0, "EBMLReadVersion "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_103
    cmp-long p1, p2, v2

    if-ltz p1, :cond_10f

    const-wide/16 v2, 0x2

    cmp-long p1, p2, v2

    if-gtz p1, :cond_10f

    goto/16 :goto_1b7

    :cond_10f
    new-instance p1, Lc4/b0;

    const-string v0, "DocTypeReadVersion "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_11b
    const-wide/16 v2, 0x3

    cmp-long p1, p2, v2

    if-nez p1, :cond_123

    goto/16 :goto_1b7

    :cond_123
    new-instance p1, Lc4/b0;

    const-string v0, "ContentCompAlgo "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_12f
    iput-boolean v6, v0, Lp4/d;->Z:Z

    return-void

    :sswitch_132
    iget-boolean p1, v0, Lp4/d;->F:Z

    if-nez p1, :cond_1b7

    iget-object p1, v0, Lp4/d;->E:Lb5/g;

    iget v1, p1, Lb5/g;->a:I

    iget-object v2, p1, Lb5/g;->b:[J

    array-length v3, v2

    if-ne v1, v3, :cond_147

    mul-int/lit8 v1, v1, 0x2

    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v1

    iput-object v1, p1, Lb5/g;->b:[J

    :cond_147
    iget-object v1, p1, Lb5/g;->b:[J

    iget v2, p1, Lb5/g;->a:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p1, Lb5/g;->a:I

    aput-wide p2, v1, v2

    iput-boolean v6, v0, Lp4/d;->F:Z

    return-void

    :sswitch_154
    invoke-virtual {v0, p2, p3}, Lp4/d;->h(J)J

    move-result-wide p1

    iput-wide p1, v0, Lp4/d;->C:J

    return-void

    :sswitch_15b
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->b:I

    return-void

    :sswitch_161
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->j:I

    return-void

    :sswitch_167
    iget-object p1, v0, Lp4/d;->D:Lb5/g;

    invoke-virtual {v0, p2, p3}, Lp4/d;->h(J)J

    move-result-wide p2

    iget v0, p1, Lb5/g;->a:I

    iget-object v1, p1, Lb5/g;->b:[J

    array-length v2, v1

    if-ne v0, v2, :cond_17c

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v0

    iput-object v0, p1, Lb5/g;->b:[J

    :cond_17c
    iget-object v0, p1, Lb5/g;->b:[J

    iget v1, p1, Lb5/g;->a:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p1, Lb5/g;->a:I

    aput-wide p2, v0, v1

    return-void

    :sswitch_187
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->i:I

    return-void

    :sswitch_18d
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->F:I

    return-void

    :sswitch_193
    invoke-virtual {v0, p2, p3}, Lp4/d;->h(J)J

    move-result-wide p1

    iput-wide p1, v0, Lp4/d;->I:J

    return-void

    :sswitch_19a
    iget-object p1, v0, Lp4/d;->u:Lp4/d$b;

    long-to-int p3, p2

    iput p3, p1, Lp4/d$b;->c:I

    return-void

    :cond_1a0
    cmp-long p1, p2, v2

    if-nez p1, :cond_1a5

    goto :goto_1b7

    :cond_1a5
    new-instance p1, Lc4/b0;

    const-string v0, "ContentEncodingScope "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1b1
    const-wide/16 v2, 0x0

    cmp-long p1, p2, v2

    if-nez p1, :cond_1b8

    :cond_1b7
    :goto_1b7
    return-void

    :cond_1b8
    new-instance p1, Lc4/b0;

    const-string v0, "ContentEncodingOrder "

    invoke-static {v0, p2, p3, v1}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :sswitch_data_1c4
    .sparse-switch
        0x83 -> :sswitch_19a
        0x9b -> :sswitch_193
        0x9f -> :sswitch_18d
        0xb0 -> :sswitch_187
        0xb3 -> :sswitch_167
        0xba -> :sswitch_161
        0xd7 -> :sswitch_15b
        0xe7 -> :sswitch_154
        0xf1 -> :sswitch_132
        0xfb -> :sswitch_12f
        0x4254 -> :sswitch_11b
        0x4285 -> :sswitch_103
        0x42f7 -> :sswitch_f1
        0x47e1 -> :sswitch_dd
        0x47e8 -> :sswitch_cb
        0x53ac -> :sswitch_c5
        0x53b8 -> :sswitch_a3
        0x54b0 -> :sswitch_9d
        0x54b2 -> :sswitch_97
        0x54ba -> :sswitch_91
        0x56aa -> :sswitch_8c
        0x56bb -> :sswitch_87
        0x6264 -> :sswitch_81
        0x23e383 -> :sswitch_7b
        0x2ad7b1 -> :sswitch_78
    .end sparse-switch

    :pswitch_data_22a
    .packed-switch 0x55b9
        :pswitch_67
        :pswitch_47
        :pswitch_27
        :pswitch_21
        :pswitch_1b
    .end packed-switch
.end method

###### Class p4.d.b (p4.d$b)
.class public final Lp4/d$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public A:F

.field public B:F

.field public C:F

.field public D:F

.field public E:F

.field public F:I

.field public G:I

.field public H:I

.field public I:J

.field public J:J

.field public K:Ljava/lang/String;

.field public L:Li4/m;

.field public M:I

.field public a:Ljava/lang/String;

.field public b:I

.field public c:I

.field public d:I

.field public e:Z

.field public f:[B

.field public g:[B

.field public h:[B

.field public i:I

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:[B

.field public o:I

.field public p:Z

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:F

.field public w:F

.field public x:F

.field public y:F

.field public z:F


# direct methods
.method public constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lp4/d$b;->i:I

    iput v0, p0, Lp4/d$b;->j:I

    iput v0, p0, Lp4/d$b;->k:I

    iput v0, p0, Lp4/d$b;->l:I

    const/4 v1, 0x0

    iput v1, p0, Lp4/d$b;->m:I

    const/4 v2, 0x0

    iput-object v2, p0, Lp4/d$b;->n:[B

    iput v0, p0, Lp4/d$b;->o:I

    iput-boolean v1, p0, Lp4/d$b;->p:Z

    iput v0, p0, Lp4/d$b;->q:I

    iput v0, p0, Lp4/d$b;->r:I

    iput v0, p0, Lp4/d$b;->s:I

    const/16 v1, 0x3e8

    iput v1, p0, Lp4/d$b;->t:I

    const/16 v1, 0xc8

    iput v1, p0, Lp4/d$b;->u:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lp4/d$b;->v:F

    iput v1, p0, Lp4/d$b;->w:F

    iput v1, p0, Lp4/d$b;->x:F

    iput v1, p0, Lp4/d$b;->y:F

    iput v1, p0, Lp4/d$b;->z:F

    iput v1, p0, Lp4/d$b;->A:F

    iput v1, p0, Lp4/d$b;->B:F

    iput v1, p0, Lp4/d$b;->C:F

    iput v1, p0, Lp4/d$b;->D:F

    iput v1, p0, Lp4/d$b;->E:F

    const/4 v1, 0x1

    iput v1, p0, Lp4/d$b;->F:I

    iput v0, p0, Lp4/d$b;->G:I

    const/16 v0, 0x1f40

    iput v0, p0, Lp4/d$b;->H:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lp4/d$b;->I:J

    iput-wide v0, p0, Lp4/d$b;->J:J

    const-string v0, "eng"

    iput-object v0, p0, Lp4/d$b;->K:Ljava/lang/String;

    return-void
.end method
