###### Class com.huawei.openalliance.ad.ppskit.jj (com.huawei.openalliance.ad.ppskit.jj)
.class public Lcom/huawei/openalliance/ad/ppskit/jj;
.super Ljava/lang/Object;


# static fields
.field private static final c:I = 0x1000

.field private static final d:I = 0x0

.field private static final e:I = 0x1

.field private static final f:I = 0x2

.field private static final g:I = 0x3

.field private static final h:I = 0x2c

.field private static final i:I = 0x21

.field private static final j:I = 0xf9

.field private static final k:J = 0x3c00000L

.field private static final l:Ljava/lang/String; = "jj"


# instance fields
.field private A:[B

.field private B:I

.field private C:I

.field private D:I

.field private E:I

.field private F:I

.field private G:I

.field private H:I

.field private I:I

.field private J:[I

.field private K:[I

.field private L:[I

.field private M:I

.field private N:I

.field private O:Landroid/graphics/Bitmap;

.field private P:[I

.field private Q:I

.field private R:I

.field private S:I

.field private T:I

.field private U:I

.field private V:I

.field private W:I

.field private X:I

.field private Y:I

.field private Z:I

.field public a:I

.field private aa:[I

.field public b:I

.field private final m:I

.field private n:Ljava/io/InputStream;

.field private final o:Ljava/lang/Object;

.field private final p:Ljava/lang/Object;

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:Z

.field private w:[S

.field private x:[B

.field private y:[B

.field private z:[B


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->o:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->p:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->q:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->r:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    const/16 v1, 0x200

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->y:[B

    const/16 v1, 0x64

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->C:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->D:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->J:[I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->K:[I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->N:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Q:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Z:I

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->m:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->c()V

    return-void
.end method

.method private a([IIILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 13

    if-nez p4, :cond_29

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b()J

    move-result-wide v0

    const-wide/32 v2, 0x3c00000

    cmp-long p4, v0, v2

    if-lez p4, :cond_10

    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_12

    :cond_10
    sget-object p4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    :goto_12
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_25

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p4, v1, v2

    const-string v2, "create image with config %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    invoke-static {p2, p3, p4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p4

    :cond_29
    move-object v0, p4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, p2

    move-object v1, p1

    move v3, p2

    move v7, p3

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v0
.end method

.method private a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->p:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->r:Z

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private a(I)[I
    .registers 11

    const/16 v0, 0x100

    new-array v0, v0, [I

    mul-int/lit8 v1, p1, 0x3

    new-array v2, v1, [B

    const/4 v3, 0x0

    :try_start_9
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_10

    goto :goto_18

    :catch_10
    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const-string v5, "read color table fail"

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    :goto_18
    if-ge v4, v1, :cond_1e

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    goto :goto_42

    :cond_1e
    const/4 v1, 0x0

    :goto_1f
    if-ge v3, p1, :cond_42

    add-int/lit8 v4, v1, 0x1

    aget-byte v5, v2, v1

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v6, v1, 0x2

    aget-byte v4, v2, v4

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v1, v1, 0x3

    aget-byte v6, v2, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v3, 0x1

    shl-int/lit8 v5, v5, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v5, v8

    shl-int/lit8 v4, v4, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v6

    aput v4, v0, v3

    move v3, v7

    goto :goto_1f

    :cond_42
    :goto_42
    return-object v0
.end method

.method private b(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->A:[B

    if-eqz v0, :cond_7

    array-length v0, v0

    if-ge v0, p1, :cond_b

    :cond_7
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->A:[B

    :cond_b
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->w:[S

    const/16 v0, 0x1000

    if-nez p1, :cond_15

    new-array p1, v0, [S

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->w:[S

    :cond_15
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    if-nez p1, :cond_1d

    new-array p1, v0, [B

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    if-nez p1, :cond_27

    const/16 p1, 0x1001

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    :cond_27
    return-void
.end method

.method private c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    const/4 v1, 0x1

    if-nez v0, :cond_9

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(Z)V

    return-void

    :cond_9
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->d()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(Z)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->b()V

    :cond_18
    return-void
.end method

.method private d()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x6

    if-ge v1, v2, :cond_14

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_14
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "GIF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    return-void

    :cond_24
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->f()V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->t:Z

    if-eqz v0, :cond_3f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v0

    if-nez v0, :cond_3f

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->F:I

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->J:[I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->H:I

    aget v0, v0, v1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->I:I

    :cond_3f
    return-void
.end method

.method private e()I
    .registers 2

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    :catch_7
    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    const/4 v0, 0x0

    return v0
.end method

.method private f()V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->a:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->b:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->t:Z

    and-int/lit8 v0, v0, 0x7

    add-int/2addr v0, v2

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->F:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->H:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    return-void
.end method

.method private g()I
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private h()Z
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private i()Lcom/huawei/openalliance/ad/ppskit/jl;
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->j()I

    move-result v2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v3

    if-eqz v3, :cond_d

    return-object v1

    :cond_d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->k()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->m()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v3

    if-eqz v3, :cond_1a

    return-object v1

    :cond_1a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->n()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v3

    if-eqz v3, :cond_24

    return-object v1

    :cond_24
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->O:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_35

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Q:I

    add-int/2addr v4, v0

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Q:I

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/jl;

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->C:I

    invoke-direct {v5, v4, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/jl;-><init>(ILandroid/graphics/Bitmap;I)V

    move-object v1, v5

    :cond_35
    iget-boolean v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    if-eqz v3, :cond_3f

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->M:I

    aput v2, v3, v4

    :cond_3f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->p()V
    :try_end_42
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_42} :catch_4d
    .catchall {:try_start_2 .. :try_end_42} :catchall_43

    return-object v1

    :catchall_43
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const-string v2, "set pixel error"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_59

    :catch_4d
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const-string v2, "run out of memory"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->o()V

    :goto_59
    return-object v1
.end method

.method private j()I
    .registers 7

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->R:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->S:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->T:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->U:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    const/4 v1, 0x1

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->u:Z

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_2d

    const/4 v1, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    :goto_2e
    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->v:Z

    and-int/lit8 v0, v0, 0x7

    add-int/2addr v0, v2

    int-to-double v0, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->G:I

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->u:Z

    if-eqz v1, :cond_4a

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->K:[I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    goto :goto_56

    :cond_4a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->J:[I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->H:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->M:I

    if-ne v0, v1, :cond_56

    iput v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->I:I

    :cond_56
    :goto_56
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    if-eqz v0, :cond_6b

    array-length v1, v0

    if-lez v1, :cond_6b

    array-length v1, v0

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->M:I

    if-le v1, v4, :cond_6b

    aget v1, v0, v4

    aput v3, v0, v4

    move v3, v1

    :cond_6b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    if-nez v0, :cond_71

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    :cond_71
    return v3
.end method

.method private k()V
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->T:I

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->U:I

    mul-int v1, v1, v2

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jj;->b(I)V

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v2

    const/4 v3, 0x1

    shl-int v4, v3, v2

    add-int/lit8 v5, v4, 0x1

    add-int/lit8 v6, v4, 0x2

    add-int/2addr v2, v3

    shl-int v7, v3, v2

    sub-int/2addr v7, v3

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_1c
    if-ge v9, v4, :cond_2a

    iget-object v10, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->w:[S

    aput-short v8, v10, v9

    iget-object v10, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    int-to-byte v11, v9

    aput-byte v11, v10, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1c

    :cond_2a
    move v13, v2

    move v3, v6

    move v15, v7

    const/4 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    :goto_3e
    if-ge v10, v1, :cond_108

    if-nez v11, :cond_e5

    if-ge v12, v13, :cond_61

    if-nez v17, :cond_50

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/jj;->q()I

    move-result v17

    if-gtz v17, :cond_4e

    goto/16 :goto_108

    :cond_4e
    const/16 v18, 0x0

    :cond_50
    const/16 v22, -0x1

    iget-object v9, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->y:[B

    aget-byte v9, v9, v18

    and-int/lit16 v9, v9, 0xff

    shl-int/2addr v9, v12

    add-int/2addr v14, v9

    add-int/lit8 v12, v12, 0x8

    add-int/lit8 v18, v18, 0x1

    add-int/lit8 v17, v17, -0x1

    goto :goto_3e

    :cond_61
    const/16 v22, -0x1

    and-int v9, v14, v15

    shr-int/2addr v14, v13

    sub-int/2addr v12, v13

    if-gt v9, v3, :cond_108

    if-ne v9, v5, :cond_6d

    goto/16 :goto_108

    :cond_6d
    if-ne v9, v4, :cond_74

    move v13, v2

    move v3, v6

    move v15, v7

    const/4 v8, -0x1

    goto :goto_3e

    :cond_74
    move/from16 v23, v2

    const/4 v2, -0x1

    if-ne v8, v2, :cond_8c

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    add-int/lit8 v8, v11, 0x1

    move-object/from16 v20, v2

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    aget-byte v2, v2, v9

    aput-byte v2, v20, v11

    move v11, v8

    move v8, v9

    move/from16 v20, v8

    move/from16 v2, v23

    goto :goto_3e

    :cond_8c
    if-ne v9, v3, :cond_9d

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    add-int/lit8 v24, v11, 0x1

    move-object/from16 v25, v2

    move/from16 v2, v20

    int-to-byte v2, v2

    aput-byte v2, v25, v11

    move v2, v8

    :goto_9a
    move/from16 v11, v24

    goto :goto_9e

    :cond_9d
    move v2, v9

    :goto_9e
    move/from16 v20, v2

    if-le v2, v4, :cond_b3

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    add-int/lit8 v24, v11, 0x1

    move-object/from16 v25, v2

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    aget-byte v2, v2, v20

    aput-byte v2, v25, v11

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->w:[S

    aget-short v2, v2, v20

    goto :goto_9a

    :cond_b3
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->x:[B

    move-object/from16 v24, v2

    aget-byte v2, v24, v20

    and-int/lit16 v2, v2, 0xff

    move/from16 v20, v4

    const/16 v4, 0x1000

    if-lt v3, v4, :cond_c2

    goto :goto_108

    :cond_c2
    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    add-int/lit8 v26, v11, 0x1

    move/from16 v27, v3

    int-to-byte v3, v2

    aput-byte v3, v4, v11

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->w:[S

    int-to-short v8, v8

    aput-short v8, v4, v27

    aput-byte v3, v24, v27

    add-int/lit8 v3, v27, 0x1

    and-int v4, v3, v15

    if-nez v4, :cond_df

    const/16 v4, 0x1000

    if-ge v3, v4, :cond_df

    add-int/lit8 v13, v13, 0x1

    add-int/2addr v15, v3

    :cond_df
    move v8, v9

    move/from16 v11, v26

    :goto_e2
    const/16 v22, -0x1

    goto :goto_ee

    :cond_e5
    move/from16 v23, v2

    move/from16 v27, v3

    move/from16 v2, v20

    move/from16 v20, v4

    goto :goto_e2

    :goto_ee
    add-int/lit8 v11, v11, -0x1

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->A:[B

    add-int/lit8 v9, v21, 0x1

    move/from16 v24, v2

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->z:[B

    aget-byte v2, v2, v11

    aput-byte v2, v4, v21

    add-int/lit8 v10, v10, 0x1

    move/from16 v21, v9

    move/from16 v4, v20

    move/from16 v2, v23

    move/from16 v20, v24

    goto/16 :goto_3e

    :cond_108
    :goto_108
    move/from16 v2, v21

    :goto_10a
    if-ge v2, v1, :cond_113

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/jj;->A:[B

    aput-byte v19, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_10a

    :cond_113
    return-void
.end method

.method private l()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    and-int/lit8 v1, v0, 0x1c

    shr-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->D:I

    const/4 v2, 0x1

    if-nez v1, :cond_12

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->D:I

    :cond_12
    and-int/2addr v0, v2

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->g()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->C:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->m:I

    if-le v1, v0, :cond_27

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->C:I

    :cond_27
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->M:I

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    return-void
.end method

.method private m()V
    .registers 2

    :cond_0
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->q()I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Z:I

    if-lez v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_d
    return-void
.end method

.method private n()V
    .registers 12

    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->r()V

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/4 v4, 0x1

    :goto_b
    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->U:I

    if-ge v1, v5, :cond_63

    iget-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->v:Z

    if-eqz v6, :cond_2b

    if-lt v2, v5, :cond_28

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x2

    if-eq v4, v6, :cond_27

    const/4 v7, 0x3

    if-eq v4, v7, :cond_24

    if-eq v4, v5, :cond_21

    goto :goto_28

    :cond_21
    const/4 v2, 0x1

    const/4 v3, 0x2

    goto :goto_28

    :cond_24
    const/4 v2, 0x2

    const/4 v3, 0x4

    goto :goto_28

    :cond_27
    const/4 v2, 0x4

    :cond_28
    :goto_28
    add-int v5, v2, v3

    goto :goto_2d

    :cond_2b
    move v5, v2

    move v2, v1

    :goto_2d
    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->S:I

    add-int/2addr v2, v6

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->b:I

    if-ge v2, v6, :cond_5f

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->a:I

    mul-int v2, v2, v6

    iget v7, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->R:I

    add-int/2addr v7, v2

    iget v8, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->T:I

    add-int v9, v7, v8

    add-int v10, v2, v6

    if-ge v10, v9, :cond_45

    add-int v9, v2, v6

    :cond_45
    mul-int v8, v8, v1

    :goto_47
    if-ge v7, v9, :cond_5f

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->A:[B

    add-int/lit8 v6, v8, 0x1

    aget-byte v2, v2, v8

    and-int/lit16 v2, v2, 0xff

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->L:[I

    aget v2, v8, v2

    if-eqz v2, :cond_5b

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    aput v2, v8, v7

    :cond_5b
    add-int/lit8 v7, v7, 0x1

    move v8, v6

    goto :goto_47

    :cond_5f
    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_b

    :cond_63
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->a:I

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->b:I

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->O:Landroid/graphics/Bitmap;

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/jj;->a([IIILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->O:Landroid/graphics/Bitmap;
    :try_end_71
    .catchall {:try_start_1 .. :try_end_71} :catchall_72

    return-void

    :catchall_72
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const-string v1, "set pixel error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private o()V
    .registers 2

    const/4 v0, 0x3

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    return-void
.end method

.method private p()V
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->D:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->N:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->R:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->V:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->S:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->W:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->T:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->X:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->U:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Y:I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->I:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->B:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->P:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->D:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->K:[I

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->m:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->C:I

    return-void
.end method

.method private q()I
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Z:I

    const/4 v1, 0x0

    if-lez v0, :cond_2b

    :goto_9
    :try_start_9
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Z:I

    if-ge v1, v0, :cond_24

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->y:[B

    sub-int/2addr v0, v1

    invoke-virtual {v2, v3, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_16
    .catchall {:try_start_9 .. :try_end_16} :catchall_1c

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    goto :goto_24

    :cond_1a
    add-int/2addr v1, v0

    goto :goto_9

    :catchall_1c
    move-exception v0

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/jj;->l:Ljava/lang/String;

    const-string v3, "read block:"

    invoke-static {v3, v2, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_24
    :goto_24
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Z:I

    if-ge v1, v0, :cond_2b

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    :cond_2b
    return v1
.end method

.method private r()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    if-nez v0, :cond_e

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->a:I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->b:I

    mul-int v0, v0, v1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    :cond_e
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->N:I

    if-lez v0, :cond_47

    const/4 v1, 0x3

    if-ne v1, v0, :cond_18

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->P:[I

    :cond_18
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->P:[I

    if-eqz v1, :cond_47

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    const/4 v1, 0x2

    if-ne v1, v0, :cond_47

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->s:Z

    const/4 v1, 0x0

    if-nez v0, :cond_29

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->B:I

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->Y:I

    if-ge v1, v2, :cond_47

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->W:I

    add-int/2addr v2, v1

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->a:I

    mul-int v2, v2, v3

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->V:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->X:I

    add-int/2addr v3, v2

    :goto_3b
    if-ge v2, v3, :cond_44

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->aa:[I

    aput v0, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_47
    return-void
.end method

.method private s()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->p:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->r:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private t()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->q:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/jl;
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->t()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(Z)V

    return-object v1

    :cond_c
    :goto_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->s()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->h()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(Z)V

    goto :goto_4c

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    if-eqz v0, :cond_c

    const/16 v3, 0x21

    if-eq v0, v3, :cond_3c

    const/16 v3, 0x2c

    if-eq v0, v3, :cond_35

    const/16 v3, 0x3b

    if-eq v0, v3, :cond_31

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->E:I

    goto :goto_c

    :cond_31
    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/jj;->a(Z)V

    goto :goto_c

    :cond_35
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->i()Lcom/huawei/openalliance/ad/ppskit/jl;

    move-result-object v0

    if-eqz v0, :cond_c

    return-object v0

    :cond_3c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->e()I

    move-result v0

    const/16 v3, 0xf9

    if-ne v3, v0, :cond_48

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->l()V

    goto :goto_c

    :cond_48
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->m()V

    goto :goto_c

    :cond_4c
    :goto_4c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->s()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jj;->b()V

    :cond_55
    return-object v1
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->o:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->q:Z

    if-nez v1, :cond_12

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->q:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jj;->n:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_12

    :catchall_10
    move-exception v1

    goto :goto_14

    :cond_12
    :goto_12
    monitor-exit v0

    return-void

    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_10

    throw v1
.end method
