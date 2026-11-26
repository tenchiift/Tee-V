###### Class com.huawei.openalliance.ad.ppskit.jk (com.huawei.openalliance.ad.ppskit.jk)
.class public Lcom/huawei/openalliance/ad/ppskit/jk;
.super Landroid/graphics/drawable/Drawable;

# interfaces
.implements Landroid/graphics/drawable/Animatable;
.implements Landroid/graphics/drawable/Drawable$Callback;


# static fields
.field private static final a:Ljava/lang/String; = "GifDrawable"

.field private static final b:I = 0x0

.field private static final c:I = 0x280

.field private static final d:I = 0x3c0

.field private static final e:I = 0x2

.field private static final f:I = 0x77

.field private static final g:Ljava/lang/String; = "render_frame"

.field private static final h:I = 0x5

.field private static final i:I = 0x2

.field private static final j:I = 0x4


# instance fields
.field private A:J

.field private B:Lcom/huawei/openalliance/ad/ppskit/jl;

.field private C:Z

.field private D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

.field private final E:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/graphics/drawable/Drawable$Callback;",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private F:Lcom/huawei/openalliance/ad/ppskit/jm;

.field private final k:Ljava/lang/String;

.field private l:Landroid/graphics/Canvas;

.field private m:Landroid/graphics/Rect;

.field private n:Landroid/graphics/Rect;

.field private o:Landroid/graphics/Rect;

.field private p:Landroid/graphics/Paint;

.field private q:Z

.field private r:I

.field private s:Ljava/lang/String;

.field private t:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Lcom/huawei/openalliance/ad/ppskit/jl;",
            ">;"
        }
    .end annotation
.end field

.field private u:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private v:I

.field private w:I

.field private x:Z

.field private y:Lcom/huawei/openalliance/ad/ppskit/jj;

.field private z:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "render_frame"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->k:Ljava/lang/String;

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->l:Landroid/graphics/Canvas;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->m:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->n:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->o:Landroid/graphics/Rect;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->q:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->r:I

    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->x:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->A:J

    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->E:Ljava/util/WeakHashMap;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->z:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/utils/av;

    const-string p2, "gif-thread"

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/av;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a()V

    invoke-virtual {p0, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method

.method private a(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .registers 12

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1f

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v4, v2, [Ljava/lang/Object;

    aput-object v3, v4, v1

    const-string v3, "image pool size: %d"

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_89

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v3, "cache bitmap null"

    invoke-static {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_80

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-ge p2, v0, :cond_43

    const/16 v3, 0x280

    if-le p2, v3, :cond_48

    goto :goto_49

    :cond_43
    const/16 v3, 0x3c0

    if-le p2, v3, :cond_48

    goto :goto_49

    :cond_48
    move v3, p2

    :goto_49
    mul-int v4, v3, v0

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    mul-float v4, v4, v5

    int-to-float v5, p2

    div-float/2addr v4, v5

    float-to-int v4, v4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v8, 0x4

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v6, v8, v1

    aput-object v7, v8, v2

    const/4 v1, 0x2

    aput-object p2, v8, v1

    const/4 p2, 0x3

    aput-object v0, v8, p2

    const-string p2, "reduce image size to w: %d, h: %d src w: %d, h: %d"

    invoke-static {v5, p2, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, p2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_89

    :cond_80
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object p2

    invoke-virtual {p1, p2, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_89
    :goto_89
    invoke-direct {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/jk;Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .registers 7

    if-eqz p2, :cond_33

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->l:Landroid/graphics/Canvas;

    invoke-virtual {v0, p2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->l:Landroid/graphics/Canvas;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->n:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->o:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-virtual {v0, v2, v2, v1, p2}, Landroid/graphics/Rect;->set(IIII)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->l:Landroid/graphics/Canvas;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->n:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->o:Landroid/graphics/Rect;

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_33
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->h()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/jk;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/jl;)V
    .registers 12

    if-nez p1, :cond_c

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p1

    const-string v0, "invalid frame."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    iget v1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->i()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const-string v2, "onFrameDecoded index: %d isstop: %s"

    invoke-static {v0, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->i()Z

    move-result v0

    if-eqz v0, :cond_33

    return-void

    :cond_33
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->A:J

    sub-long/2addr v6, v8

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_59

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->w:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v5

    aput-object v4, v3, v1

    const-string v2, "onFrameDecoded decodeInterval: %d currentFrameDuration: %d"

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_59
    iget v0, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    if-ne v0, v1, :cond_64

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->m()V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void

    :cond_64
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->w:I

    int-to-long v1, v0

    cmp-long v3, v6, v1

    if-gez v3, :cond_7a

    int-to-long v0, v0

    sub-long/2addr v0, v6

    :try_start_6d
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_70
    .catch Ljava/lang/InterruptedException; {:try_start_6d .. :try_end_70} :catch_71

    goto :goto_7a

    :catch_71
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "sleep InterruptedException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7a
    :goto_7a
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jk$2;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private declared-synchronized a(Z)V
    .registers 2

    monitor-enter p0

    :try_start_1
    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->x:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-void

    :catchall_5
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;J)Z
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jl;J)Z

    move-result p0

    return p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/jl;J)Z
    .registers 11

    iget-object v0, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x2

    if-ne v0, v1, :cond_d

    const/4 v0, 0x2

    goto :goto_e

    :cond_d
    const/4 v0, 0x4

    :goto_e
    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-long v3, v1

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-long v5, v1

    mul-long v3, v3, v5

    int-to-long v0, v0

    mul-long v3, v3, v0

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    int-to-long v0, p1

    const/4 v5, 0x1

    cmp-long v6, p2, v0

    if-lez v6, :cond_3a

    long-to-double p2, p2

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    mul-double p2, p2, v0

    int-to-double v0, p1

    div-double/2addr p2, v0

    invoke-static {p2, p3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    const/4 p2, 0x5

    if-le p1, p2, :cond_3b

    const/4 p1, 0x5

    goto :goto_3b

    :cond_3a
    const/4 p1, 0x1

    :cond_3b
    :goto_3b
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-long p1, p1

    mul-long v3, v3, p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b()J

    move-result-wide p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p3

    const/4 v0, 0x0

    if-eqz p3, :cond_6a

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v0

    aput-object v6, v2, v5

    const-string v1, "max frame mem: %d unused memory: %d"

    invoke-static {p3, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6a
    cmp-long p3, v3, p1

    if-ltz p3, :cond_6f

    return v5

    :cond_6f
    return v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)Lcom/huawei/openalliance/ad/ppskit/jl;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    return-object p1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->F:Lcom/huawei/openalliance/ad/ppskit/jm;

    return-object p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/jl;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jl;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    iget p1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->w:I

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/jk$7;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->k:Ljava/lang/String;

    const-wide/16 v1, 0x0

    invoke-static {p1, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;Ljava/lang/String;J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->A:J

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->h()V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_50

    :cond_a
    const-string v0, "asset://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->f(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_35

    :cond_17
    const-string v0, "res://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->e(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_35

    :cond_24
    const-string v0, "content://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    goto :goto_35

    :cond_31
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :goto_35
    if-eqz p1, :cond_50

    :try_start_37
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jj;

    const/16 v1, 0x64

    invoke-direct {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/jj;-><init>(Ljava/io/InputStream;I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->y:Lcom/huawei/openalliance/ad/ppskit/jj;
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_40} :catch_44

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->k()V

    return-void

    :catch_44
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p1

    const-string v0, "exception in creating gif decoder"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->j()V

    :cond_50
    :goto_50
    return-void
.end method

.method private c(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->z:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_e
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_e} :catch_f

    return-object p1

    :catch_f
    move-exception p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "oPIs "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/jl;)V
    .registers 4

    if-eqz p1, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_c

    goto :goto_2a

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    iget-object v1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-interface {v0, v1}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-interface {v0, p1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p1

    const-string v0, "fail to release frame to pool"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    return-void

    :cond_2a
    :goto_2a
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object p1

    const-string v0, "drop frame"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private d(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_5
    new-instance p1, Ljava/io/FileInputStream;

    invoke-direct {p1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_a} :catch_b

    return-object p1

    :catch_b
    move-exception p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "loadFile "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    return-object p0
.end method

.method private e()Landroid/graphics/Paint;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->p:Landroid/graphics/Paint;

    if-nez v0, :cond_c

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->p:Landroid/graphics/Paint;

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->p:Landroid/graphics/Paint;

    return-object v0
.end method

.method private e(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 4

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :try_start_5
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->z:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object p1
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_14

    return-object p1

    :catchall_14
    move-exception p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "loadFile "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->k()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/jk;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->A:J

    return-wide v0
.end method

.method private f(Ljava/lang/String;)Ljava/io/InputStream;
    .registers 4

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    :try_start_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->z:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_10} :catch_11

    return-object p1

    :catch_11
    move-exception p1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "loadFile "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private f()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "replay "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic g(Lcom/huawei/openalliance/ad/ppskit/jk;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->w:I

    return p0
.end method

.method private g()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Z)V

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->v:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    return-void
.end method

.method private h()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->y:Lcom/huawei/openalliance/ad/ppskit/jj;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/jj;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->y:Lcom/huawei/openalliance/ad/ppskit/jj;

    :cond_a
    return-void
.end method

.method public static synthetic h(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->l()V

    return-void
.end method

.method public static synthetic i(Lcom/huawei/openalliance/ad/ppskit/jk;)I
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->v:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->v:I

    return v0
.end method

.method private declared-synchronized i()Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->x:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public static synthetic j(Lcom/huawei/openalliance/ad/ppskit/jk;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->r:I

    return p0
.end method

.method private j()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jk$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic k(Lcom/huawei/openalliance/ad/ppskit/jk;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->v:I

    return p0
.end method

.method private k()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->i()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_b

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->y:Lcom/huawei/openalliance/ad/ppskit/jj;

    if-nez v0, :cond_c

    :goto_b
    return-void

    :cond_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/jk$4;

    invoke-direct {v2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jj;)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private l()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jk$5;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic l(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->f()V

    return-void
.end method

.method private m()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jk$6;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic m(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->o()V

    return-void
.end method

.method private n()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    return-void
.end method

.method public static synthetic n(Lcom/huawei/openalliance/ad/ppskit/jk;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->i()Z

    move-result p0

    return p0
.end method

.method private o()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "on play end"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->n()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/jk$8;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private p()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GifDrawable_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "play "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->g()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->r:I

    return-void
.end method

.method public a(Landroid/graphics/drawable/Drawable$Callback;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->E:Ljava/util/WeakHashMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/jm;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->F:Lcom/huawei/openalliance/ad/ppskit/jm;

    return-void
.end method

.method public b()V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "stop play "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->s:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->k:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Z)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/jk$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/jk$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public c()I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->t:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->getIntrinsicWidth()I

    move-result v0

    mul-int v0, v0, v1

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->getIntrinsicHeight()I

    move-result v1

    mul-int v1, v1, v0

    mul-int/lit8 v1, v1, 0x4

    if-lez v1, :cond_1e

    return v1

    :cond_1e
    const/4 v0, 0x1

    return v0
.end method

.method public d()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_e

    :try_start_1c
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_20

    goto :goto_e

    :catchall_20
    move-exception v1

    const-string v2, "GifDrawable"

    const-string v3, "recycle bitmap error:"

    invoke-static {v3, v2, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_e

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->u:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    :cond_2e
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    if-eqz v0, :cond_4d

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    if-nez v0, :cond_9

    goto :goto_4d

    :cond_9
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_26

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    iget v2, v2, Lcom/huawei/openalliance/ad/ppskit/jl;->a:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v2, "draw frame: %d"

    invoke-static {v0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->C:Z

    if-eqz v0, :cond_3f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->getIntrinsicHeight()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->m:Landroid/graphics/Rect;

    const/16 v5, 0x77

    invoke-static {v5, v0, v2, v3, v4}, Landroid/view/Gravity;->apply(IIILandroid/graphics/Rect;Landroid/graphics/Rect;)V

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->C:Z

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->m:Landroid/graphics/Rect;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->e()Landroid/graphics/Paint;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method public finalize()V
    .registers 2

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->D:Lcom/huawei/openalliance/ad/ppskit/utils/av;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/av;->b()V

    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    return v0

    :cond_b
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->B:Lcom/huawei/openalliance/ad/ppskit/jl;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    return v0

    :cond_b
    invoke-super {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    return v0
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x2

    return v0
.end method

.method public invalidateDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->E:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1}, Landroid/graphics/drawable/Drawable$Callback;->invalidateDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public isRunning()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->q:Z

    return v0
.end method

.method public onBoundsChange(Landroid/graphics/Rect;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/graphics/drawable/Drawable;->onBoundsChange(Landroid/graphics/Rect;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->C:Z

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->E:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1, p2, p3, p4}, Landroid/graphics/drawable/Drawable$Callback;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public setAlpha(I)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->e()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->e()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method public setVisible(ZZ)Z
    .registers 6

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setVisible "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_1b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->stop()V

    goto :goto_22

    :cond_1b
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->q:Z

    if-nez v0, :cond_22

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->start()V

    :cond_22
    :goto_22
    invoke-super {p0, p1, p2}, Landroid/graphics/drawable/Drawable;->setVisible(ZZ)Z

    move-result p1

    return p1
.end method

.method public start()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->q:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a()V

    return-void
.end method

.method public stop()V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->p()Ljava/lang/String;

    move-result-object v0

    const-string v1, "stop"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->q:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b()V

    return-void
.end method

.method public unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk;->E:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/Drawable$Callback;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1, p2}, Landroid/graphics/drawable/Drawable$Callback;->unscheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.jk$1)
.class Lcom/huawei/openalliance/ad/ppskit/jk$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$1;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$1;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.jk$2)
.class Lcom/huawei/openalliance/ad/ppskit/jk$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$2;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$2;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$2;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$2;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.jk$3)
.class Lcom/huawei/openalliance/ad/ppskit/jk$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$3;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$3;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$3;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jm;->b()V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$3;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.jk$4)
.class Lcom/huawei/openalliance/ad/ppskit/jk$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jj;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jj;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->a:Lcom/huawei/openalliance/ad/ppskit/jj;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "fetch next"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->a:Lcom/huawei/openalliance/ad/ppskit/jj;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/jj;->a()Lcom/huawei/openalliance/ad/ppskit/jl;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v1, v5, v6

    const/4 v1, 0x1

    aput-object v2, v5, v1

    const-string v7, "frame fetch - decoding duration: %d gif: %s"

    invoke-static {v0, v7, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    if-eqz v2, :cond_d5

    invoke-static {v0, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;J)Z

    move-result v0

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    new-array v8, v1, [Ljava/lang/Object;

    aput-object v7, v8, v6

    const-string v7, "need reduce size: %s"

    invoke-static {v5, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/jl;->a()Lcom/huawei/openalliance/ad/ppskit/jl;

    move-result-object v5

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    invoke-static {v7, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Landroid/graphics/Bitmap;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v5, Lcom/huawei/openalliance/ad/ppskit/jl;->b:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0, v5}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "fail to add frame to cache"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_72
    iget v0, v5, Lcom/huawei/openalliance/ad/ppskit/jl;->c:I

    int-to-long v7, v0

    cmp-long v2, v3, v7

    if-gtz v2, :cond_94

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "send to render directly"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/jl;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void

    :cond_94
    long-to-double v2, v3

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    mul-double v2, v2, v4

    int-to-double v4, v0

    div-double/2addr v2, v4

    double-to-int v0, v2

    const/4 v2, 0x5

    if-le v0, v2, :cond_a0

    const/4 v0, 0x5

    :cond_a0
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v6

    const-string v3, "preferred cached frame num: %d"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v1

    if-lt v1, v0, :cond_cf

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/jl;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void

    :cond_cf
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->e(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void

    :cond_d5
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->d(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/util/Queue;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/jl;

    if-eqz v0, :cond_e7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->a(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)V

    return-void

    :cond_e7
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/jk;->f(Lcom/huawei/openalliance/ad/ppskit/jk;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/jk;->g(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    move-result v2

    int-to-long v2, v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_114

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/jk;->g(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v2, v0

    :try_start_105
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_108
    .catch Ljava/lang/InterruptedException; {:try_start_105 .. :try_end_108} :catch_109

    goto :goto_114

    :catch_109
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->c(Lcom/huawei/openalliance/ad/ppskit/jk;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "InterruptedException"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_114
    :goto_114
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$4;->b:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->h(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.jk$5)
.class Lcom/huawei/openalliance/ad/ppskit/jk$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->i(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->j(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->k(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    move-result v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->j(Lcom/huawei/openalliance/ad/ppskit/jk;)I

    move-result v1

    if-ge v0, v1, :cond_1c

    goto :goto_27

    :cond_1c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->m(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void

    :cond_27
    :goto_27
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$5;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->l(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.jk$6)
.class Lcom/huawei/openalliance/ad/ppskit/jk$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$6;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$6;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$6;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jm;->a()V

    :cond_11
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.jk$7)
.class Lcom/huawei/openalliance/ad/ppskit/jk$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$7;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$7;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->n(Lcom/huawei/openalliance/ad/ppskit/jk;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$7;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;Lcom/huawei/openalliance/ad/ppskit/jl;)Lcom/huawei/openalliance/ad/ppskit/jl;

    return-void

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$7;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$7;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->e(Lcom/huawei/openalliance/ad/ppskit/jk;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.jk.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.jk$8)
.class Lcom/huawei/openalliance/ad/ppskit/jk$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/jk;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/jk;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/jk$8;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$8;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/jk$8;->a:Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/jk;->b(Lcom/huawei/openalliance/ad/ppskit/jk;)Lcom/huawei/openalliance/ad/ppskit/jm;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jm;->c()V

    :cond_11
    return-void
.end method
