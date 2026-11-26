###### Class com.huawei.hms.ads.ds (com.huawei.hms.ads.ds)
.class public Lcom/huawei/hms/ads/ds;
.super Ljava/lang/Object;


# static fields
.field private static final B:I = 0x1

.field private static final C:I = 0x2

.field private static final D:I = 0x21

.field private static final F:I = 0x2c

.field private static final I:I = 0x1000

.field private static final L:I = 0xf9

.field private static final S:I = 0x3

.field private static final Z:I = 0x0

.field private static final a:J = 0x3c00000L

.field private static final b:Ljava/lang/String; = "ds"


# instance fields
.field private A:[I

.field public Code:I

.field private E:[I

.field private G:I

.field private H:I

.field private J:Landroid/graphics/Bitmap;

.field private K:[I

.field private M:I

.field private N:I

.field private O:I

.field private P:I

.field private Q:I

.field private R:I

.field private T:I

.field private U:I

.field public V:I

.field private W:I

.field private X:I

.field private Y:[I

.field private final c:I

.field private d:Ljava/io/InputStream;

.field private final e:Ljava/lang/Object;

.field private final f:Ljava/lang/Object;

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:[S

.field private n:[B

.field private o:[B

.field private p:[B

.field private q:[B

.field private r:I

.field private s:I

.field private t:I

.field private u:I

.field private v:I

.field private w:I

.field private x:I

.field private y:I

.field private z:[I


# direct methods
.method public constructor <init>(Ljava/io/InputStream;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->e:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->f:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ds;->g:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ds;->h:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ds;->i:Z

    const/16 v1, 0x200

    new-array v1, v1, [B

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->o:[B

    const/16 v1, 0x64

    iput v1, p0, Lcom/huawei/hms/ads/ds;->s:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->t:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->z:[I

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->A:[I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->H:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->M:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->X:I

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    iput-object p1, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    iput p2, p0, Lcom/huawei/hms/ads/ds;->c:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->Z()V

    return-void
.end method

.method private B()V
    .registers 4

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v2, 0x6

    if-ge v1, v2, :cond_14

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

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

    iput v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    return-void

    :cond_24
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->S()V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ds;->j:Z

    if-eqz v0, :cond_3f

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v0

    if-nez v0, :cond_3f

    iget v0, p0, Lcom/huawei/hms/ads/ds;->v:I

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ds;->Code(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->z:[I

    iget v1, p0, Lcom/huawei/hms/ads/ds;->x:I

    aget v0, v0, v1

    iput v0, p0, Lcom/huawei/hms/ads/ds;->y:I

    :cond_3f
    return-void
.end method

.method private C()I
    .registers 2

    :try_start_0
    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return v0

    :catch_7
    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    const/4 v0, 0x0

    return v0
.end method

.method private Code([IIILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 13

    if-nez p4, :cond_29

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->V()J

    move-result-wide v0

    const-wide/32 v2, 0x3c00000

    cmp-long p4, v0, v2

    if-lez p4, :cond_10

    sget-object p4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_12

    :cond_10
    sget-object p4, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    :goto_12
    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_25

    sget-object v0, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p4, v1, v2

    const-string v2, "create image with config %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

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

.method private Code(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iput-boolean p1, p0, Lcom/huawei/hms/ads/ds;->h:Z

    monitor-exit v0

    return-void

    :catchall_7
    move-exception p1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p1
.end method

.method private Code(I)[I
    .registers 11

    const/16 v0, 0x100

    new-array v0, v0, [I

    mul-int/lit8 v1, p1, 0x3

    new-array v2, v1, [B

    const/4 v3, 0x0

    :try_start_9
    iget-object v4, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    invoke-virtual {v4, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_10

    goto :goto_18

    :catch_10
    sget-object v4, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    const-string v5, "read color table fail"

    invoke-static {v4, v5}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v4, 0x0

    :goto_18
    if-ge v4, v1, :cond_1e

    const/4 p1, 0x1

    iput p1, p0, Lcom/huawei/hms/ads/ds;->u:I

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

.method private D()Z
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method private F()I
    .registers 3

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private L()Lcom/huawei/hms/ads/du;
    .registers 9

    const-string v0, "read image error"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->a()I

    move-result v3

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v4

    if-eqz v4, :cond_f

    return-object v2

    :cond_f
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->b()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->d()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v4

    if-eqz v4, :cond_1c

    return-object v2

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->e()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v4

    if-eqz v4, :cond_26

    return-object v2

    :cond_26
    iget-object v4, p0, Lcom/huawei/hms/ads/ds;->J:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_37

    iget v5, p0, Lcom/huawei/hms/ads/ds;->M:I

    add-int/2addr v5, v1

    iput v5, p0, Lcom/huawei/hms/ads/ds;->M:I

    new-instance v6, Lcom/huawei/hms/ads/du;

    iget v7, p0, Lcom/huawei/hms/ads/ds;->s:I

    invoke-direct {v6, v5, v4, v7}, Lcom/huawei/hms/ads/du;-><init>(ILandroid/graphics/Bitmap;I)V

    move-object v2, v6

    :cond_37
    iget-boolean v4, p0, Lcom/huawei/hms/ads/ds;->i:Z

    if-eqz v4, :cond_41

    iget-object v4, p0, Lcom/huawei/hms/ads/ds;->E:[I

    iget v5, p0, Lcom/huawei/hms/ads/ds;->G:I

    aput v3, v4, v5

    :cond_41
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->g()V
    :try_end_44
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4 .. :try_end_44} :catch_4d
    .catch Ljava/lang/StackOverflowError; {:try_start_4 .. :try_end_44} :catch_45
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_44} :catch_45

    return-object v2

    :catch_45
    iput v1, p0, Lcom/huawei/hms/ads/ds;->u:I

    sget-object v1, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_59

    :catch_4d
    iput v1, p0, Lcom/huawei/hms/ads/ds;->u:I

    sget-object v0, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    const-string v1, "run out of memory"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->f()V

    :goto_59
    return-object v2
.end method

.method private S()V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->Code:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->V:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    and-int/lit16 v1, v0, 0x80

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    iput-boolean v1, p0, Lcom/huawei/hms/ads/ds;->j:Z

    and-int/lit8 v0, v0, 0x7

    add-int/2addr v0, v2

    int-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->v:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->x:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    return-void
.end method

.method private V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->q:[B

    if-eqz v0, :cond_7

    array-length v0, v0

    if-ge v0, p1, :cond_b

    :cond_7
    new-array p1, p1, [B

    iput-object p1, p0, Lcom/huawei/hms/ads/ds;->q:[B

    :cond_b
    iget-object p1, p0, Lcom/huawei/hms/ads/ds;->m:[S

    const/16 v0, 0x1000

    if-nez p1, :cond_15

    new-array p1, v0, [S

    iput-object p1, p0, Lcom/huawei/hms/ads/ds;->m:[S

    :cond_15
    iget-object p1, p0, Lcom/huawei/hms/ads/ds;->n:[B

    if-nez p1, :cond_1d

    new-array p1, v0, [B

    iput-object p1, p0, Lcom/huawei/hms/ads/ds;->n:[B

    :cond_1d
    iget-object p1, p0, Lcom/huawei/hms/ads/ds;->p:[B

    if-nez p1, :cond_27

    const/16 p1, 0x1001

    new-array p1, p1, [B

    iput-object p1, p0, Lcom/huawei/hms/ads/ds;->p:[B

    :cond_27
    return-void
.end method

.method private Z()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    const/4 v1, 0x1

    if-nez v0, :cond_9

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ds;->Code(Z)V

    return-void

    :cond_9
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->B()V

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-direct {p0, v1}, Lcom/huawei/hms/ads/ds;->Code(Z)V

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ds;->V()V

    :cond_18
    return-void
.end method

.method private a()I
    .registers 7

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->N:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->O:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->P:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->Q:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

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
    iput-boolean v1, p0, Lcom/huawei/hms/ads/ds;->k:Z

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_2d

    const/4 v1, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    :goto_2e
    iput-boolean v1, p0, Lcom/huawei/hms/ads/ds;->l:Z

    and-int/lit8 v0, v0, 0x7

    add-int/2addr v0, v2

    int-to-double v0, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-int v0, v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->w:I

    iget-boolean v1, p0, Lcom/huawei/hms/ads/ds;->k:Z

    if-eqz v1, :cond_4a

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ds;->Code(I)[I

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->A:[I

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->E:[I

    goto :goto_56

    :cond_4a
    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->z:[I

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->E:[I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->x:I

    iget v1, p0, Lcom/huawei/hms/ads/ds;->G:I

    if-ne v0, v1, :cond_56

    iput v3, p0, Lcom/huawei/hms/ads/ds;->y:I

    :cond_56
    :goto_56
    iget-boolean v0, p0, Lcom/huawei/hms/ads/ds;->i:Z

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->E:[I

    if-eqz v0, :cond_6b

    array-length v1, v0

    if-lez v1, :cond_6b

    array-length v1, v0

    iget v4, p0, Lcom/huawei/hms/ads/ds;->G:I

    if-le v1, v4, :cond_6b

    aget v1, v0, v4

    aput v3, v0, v4

    move v3, v1

    :cond_6b
    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->E:[I

    if-nez v0, :cond_71

    iput v2, p0, Lcom/huawei/hms/ads/ds;->u:I

    :cond_71
    return v3
.end method

.method private b()V
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lcom/huawei/hms/ads/ds;->P:I

    iget v2, v0, Lcom/huawei/hms/ads/ds;->Q:I

    mul-int v1, v1, v2

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ds;->V(I)V

    invoke-direct {v0}, Lcom/huawei/hms/ads/ds;->C()I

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

    iget-object v10, v0, Lcom/huawei/hms/ads/ds;->m:[S

    aput-short v8, v10, v9

    iget-object v10, v0, Lcom/huawei/hms/ads/ds;->n:[B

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

    invoke-direct {v0}, Lcom/huawei/hms/ads/ds;->h()I

    move-result v17

    if-gtz v17, :cond_4e

    goto/16 :goto_108

    :cond_4e
    const/16 v18, 0x0

    :cond_50
    const/16 v22, -0x1

    iget-object v9, v0, Lcom/huawei/hms/ads/ds;->o:[B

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

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->p:[B

    add-int/lit8 v8, v11, 0x1

    move-object/from16 v20, v2

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->n:[B

    aget-byte v2, v2, v9

    aput-byte v2, v20, v11

    move v11, v8

    move v8, v9

    move/from16 v20, v8

    move/from16 v2, v23

    goto :goto_3e

    :cond_8c
    if-ne v9, v3, :cond_9d

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->p:[B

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

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->p:[B

    add-int/lit8 v24, v11, 0x1

    move-object/from16 v25, v2

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->n:[B

    aget-byte v2, v2, v20

    aput-byte v2, v25, v11

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->m:[S

    aget-short v2, v2, v20

    goto :goto_9a

    :cond_b3
    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->n:[B

    move-object/from16 v24, v2

    aget-byte v2, v24, v20

    and-int/lit16 v2, v2, 0xff

    move/from16 v20, v4

    const/16 v4, 0x1000

    if-lt v3, v4, :cond_c2

    goto :goto_108

    :cond_c2
    iget-object v4, v0, Lcom/huawei/hms/ads/ds;->p:[B

    add-int/lit8 v26, v11, 0x1

    move/from16 v27, v3

    int-to-byte v3, v2

    aput-byte v3, v4, v11

    iget-object v4, v0, Lcom/huawei/hms/ads/ds;->m:[S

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

    iget-object v4, v0, Lcom/huawei/hms/ads/ds;->q:[B

    add-int/lit8 v9, v21, 0x1

    move/from16 v24, v2

    iget-object v2, v0, Lcom/huawei/hms/ads/ds;->p:[B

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

    iget-object v3, v0, Lcom/huawei/hms/ads/ds;->q:[B

    aput-byte v19, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_10a

    :cond_113
    return-void
.end method

.method private c()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    and-int/lit8 v1, v0, 0x1c

    shr-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/huawei/hms/ads/ds;->t:I

    const/4 v2, 0x1

    if-nez v1, :cond_12

    iput v2, p0, Lcom/huawei/hms/ads/ds;->t:I

    :cond_12
    and-int/2addr v0, v2

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    :goto_17
    iput-boolean v2, p0, Lcom/huawei/hms/ads/ds;->i:Z

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->F()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    iput v0, p0, Lcom/huawei/hms/ads/ds;->s:I

    iget v1, p0, Lcom/huawei/hms/ads/ds;->c:I

    if-le v1, v0, :cond_27

    iput v1, p0, Lcom/huawei/hms/ads/ds;->s:I

    :cond_27
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->G:I

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    return-void
.end method

.method private d()V
    .registers 2

    :cond_0
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->h()I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->X:I

    if-lez v0, :cond_d

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_d
    return-void
.end method

.method private e()V
    .registers 13

    const-string v0, "set pixel error"

    const/4 v1, 0x1

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->i()V

    const/4 v2, 0x0

    const/16 v3, 0x8

    const/4 v3, 0x0

    const/16 v4, 0x8

    const/4 v5, 0x1

    :goto_d
    iget v6, p0, Lcom/huawei/hms/ads/ds;->Q:I

    if-ge v2, v6, :cond_65

    iget-boolean v7, p0, Lcom/huawei/hms/ads/ds;->l:Z

    if-eqz v7, :cond_2d

    if-lt v3, v6, :cond_2a

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x4

    const/4 v7, 0x2

    if-eq v5, v7, :cond_29

    const/4 v8, 0x3

    if-eq v5, v8, :cond_26

    if-eq v5, v6, :cond_23

    goto :goto_2a

    :cond_23
    const/4 v3, 0x1

    const/4 v4, 0x2

    goto :goto_2a

    :cond_26
    const/4 v3, 0x2

    const/4 v4, 0x4

    goto :goto_2a

    :cond_29
    const/4 v3, 0x4

    :cond_2a
    :goto_2a
    add-int v6, v3, v4

    goto :goto_2f

    :cond_2d
    move v6, v3

    move v3, v2

    :goto_2f
    iget v7, p0, Lcom/huawei/hms/ads/ds;->O:I

    add-int/2addr v3, v7

    iget v7, p0, Lcom/huawei/hms/ads/ds;->V:I

    if-ge v3, v7, :cond_61

    iget v7, p0, Lcom/huawei/hms/ads/ds;->Code:I

    mul-int v3, v3, v7

    iget v8, p0, Lcom/huawei/hms/ads/ds;->N:I

    add-int/2addr v8, v3

    iget v9, p0, Lcom/huawei/hms/ads/ds;->P:I

    add-int v10, v8, v9

    add-int v11, v3, v7

    if-ge v11, v10, :cond_47

    add-int v10, v3, v7

    :cond_47
    mul-int v9, v9, v2

    :goto_49
    if-ge v8, v10, :cond_61

    iget-object v3, p0, Lcom/huawei/hms/ads/ds;->q:[B

    add-int/lit8 v7, v9, 0x1

    aget-byte v3, v3, v9

    and-int/lit16 v3, v3, 0xff

    iget-object v9, p0, Lcom/huawei/hms/ads/ds;->E:[I

    aget v3, v9, v3

    if-eqz v3, :cond_5d

    iget-object v9, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    aput v3, v9, v8

    :cond_5d
    add-int/lit8 v8, v8, 0x1

    move v9, v7

    goto :goto_49

    :cond_61
    add-int/lit8 v2, v2, 0x1

    move v3, v6

    goto :goto_d

    :cond_65
    iget-object v2, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    iget v3, p0, Lcom/huawei/hms/ads/ds;->Code:I

    iget v4, p0, Lcom/huawei/hms/ads/ds;->V:I

    iget-object v5, p0, Lcom/huawei/hms/ads/ds;->J:Landroid/graphics/Bitmap;

    invoke-direct {p0, v2, v3, v4, v5}, Lcom/huawei/hms/ads/ds;->Code([IIILandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/hms/ads/ds;->J:Landroid/graphics/Bitmap;
    :try_end_73
    .catch Ljava/lang/StackOverflowError; {:try_start_3 .. :try_end_73} :catch_74
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_73} :catch_74

    return-void

    :catch_74
    iput v1, p0, Lcom/huawei/hms/ads/ds;->u:I

    sget-object v1, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private f()V
    .registers 2

    const/4 v0, 0x3

    iput v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    return-void
.end method

.method private g()V
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/ds;->t:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->H:I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->N:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->R:I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->O:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->T:I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->P:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->U:I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->Q:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->W:I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->y:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->r:I

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->K:[I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/ds;->i:Z

    iput v0, p0, Lcom/huawei/hms/ads/ds;->t:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->A:[I

    iget v0, p0, Lcom/huawei/hms/ads/ds;->c:I

    iput v0, p0, Lcom/huawei/hms/ads/ds;->s:I

    return-void
.end method

.method private h()I
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/ds;->X:I

    const/4 v1, 0x0

    if-lez v0, :cond_30

    :goto_9
    :try_start_9
    iget v0, p0, Lcom/huawei/hms/ads/ds;->X:I

    if-ge v1, v0, :cond_29

    iget-object v2, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    iget-object v3, p0, Lcom/huawei/hms/ads/ds;->o:[B

    sub-int/2addr v0, v1

    invoke-virtual {v2, v3, v1, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_16} :catch_24
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_16} :catch_1c

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1a

    goto :goto_29

    :cond_1a
    add-int/2addr v1, v0

    goto :goto_9

    :catch_1c
    sget-object v0, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    const-string v2, "read block fail"

    :goto_20
    invoke-static {v0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_29

    :catch_24
    sget-object v0, Lcom/huawei/hms/ads/ds;->b:Ljava/lang/String;

    const-string v2, "read block IOException"

    goto :goto_20

    :cond_29
    :goto_29
    iget v0, p0, Lcom/huawei/hms/ads/ds;->X:I

    if-ge v1, v0, :cond_30

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/hms/ads/ds;->u:I

    :cond_30
    return v1
.end method

.method private i()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    if-nez v0, :cond_e

    iget v0, p0, Lcom/huawei/hms/ads/ds;->Code:I

    iget v1, p0, Lcom/huawei/hms/ads/ds;->V:I

    mul-int v0, v0, v1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    :cond_e
    iget v0, p0, Lcom/huawei/hms/ads/ds;->H:I

    if-lez v0, :cond_47

    const/4 v1, 0x3

    if-ne v1, v0, :cond_18

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->K:[I

    :cond_18
    iget-object v1, p0, Lcom/huawei/hms/ads/ds;->K:[I

    if-eqz v1, :cond_47

    iput-object v1, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    const/4 v1, 0x2

    if-ne v1, v0, :cond_47

    iget-boolean v0, p0, Lcom/huawei/hms/ads/ds;->i:Z

    const/4 v1, 0x0

    if-nez v0, :cond_29

    iget v0, p0, Lcom/huawei/hms/ads/ds;->r:I

    goto :goto_2a

    :cond_29
    const/4 v0, 0x0

    :goto_2a
    iget v2, p0, Lcom/huawei/hms/ads/ds;->W:I

    if-ge v1, v2, :cond_47

    iget v2, p0, Lcom/huawei/hms/ads/ds;->T:I

    add-int/2addr v2, v1

    iget v3, p0, Lcom/huawei/hms/ads/ds;->Code:I

    mul-int v2, v2, v3

    iget v3, p0, Lcom/huawei/hms/ads/ds;->R:I

    add-int/2addr v2, v3

    iget v3, p0, Lcom/huawei/hms/ads/ds;->U:I

    add-int/2addr v3, v2

    :goto_3b
    if-ge v2, v3, :cond_44

    iget-object v4, p0, Lcom/huawei/hms/ads/ds;->Y:[I

    aput v0, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3b

    :cond_44
    add-int/lit8 v1, v1, 0x1

    goto :goto_2a

    :cond_47
    return-void
.end method

.method private j()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/hms/ads/ds;->h:Z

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
.method public Code()Lcom/huawei/hms/ads/du;
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ds;->I()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_c

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/ds;->Code(Z)V

    return-object v1

    :cond_c
    :goto_c
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->j()Z

    move-result v0

    if-nez v0, :cond_4c

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->D()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/ds;->Code(Z)V

    goto :goto_4c

    :cond_1c
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    if-eqz v0, :cond_c

    const/16 v3, 0x21

    if-eq v0, v3, :cond_3c

    const/16 v3, 0x2c

    if-eq v0, v3, :cond_35

    const/16 v3, 0x3b

    if-eq v0, v3, :cond_31

    iput v2, p0, Lcom/huawei/hms/ads/ds;->u:I

    goto :goto_c

    :cond_31
    invoke-direct {p0, v2}, Lcom/huawei/hms/ads/ds;->Code(Z)V

    goto :goto_c

    :cond_35
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->L()Lcom/huawei/hms/ads/du;

    move-result-object v0

    if-eqz v0, :cond_c

    return-object v0

    :cond_3c
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->C()I

    move-result v0

    const/16 v3, 0xf9

    if-ne v3, v0, :cond_48

    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->c()V

    goto :goto_c

    :cond_48
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->d()V

    goto :goto_c

    :cond_4c
    :goto_4c
    invoke-direct {p0}, Lcom/huawei/hms/ads/ds;->j()Z

    move-result v0

    if-eqz v0, :cond_55

    invoke-virtual {p0}, Lcom/huawei/hms/ads/ds;->V()V

    :cond_55
    return-object v1
.end method

.method public I()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/hms/ads/ds;->g:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public V()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/ds;->e:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lcom/huawei/hms/ads/ds;->g:Z

    if-nez v1, :cond_12

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/huawei/hms/ads/ds;->g:Z

    iget-object v1, p0, Lcom/huawei/hms/ads/ds;->d:Ljava/io/InputStream;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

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
