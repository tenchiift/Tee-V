###### Class com.huawei.openalliance.ad.ppskit.utils.bj (com.huawei.openalliance.ad.ppskit.utils.bj)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bj;
.super Ljava/lang/Object;


# static fields
.field private static final b:Ljava/lang/String; = "bj"

.field private static final c:I = 0x1e00000

.field private static d:Lcom/huawei/openalliance/ad/ppskit/utils/bj;

.field private static final e:[B


# instance fields
.field a:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->e:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/utils/bj;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->e:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->d:Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method private b()V
    .registers 3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    long-to-int v1, v0

    const/high16 v0, 0x1e00000

    if-lez v1, :cond_10

    div-int/lit8 v1, v1, 0x4

    goto :goto_12

    :cond_10
    const/high16 v1, 0x1e00000

    :goto_12
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bj$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bj;I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a:Landroid/util/LruCache;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a:Landroid/util/LruCache;

    invoke-virtual {v1, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_12

    return-object p1

    :catchall_12
    move-exception p1

    goto :goto_15

    :cond_14
    return-object v0

    :goto_15
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b:Ljava/lang/String;

    const-string v2, "get cache encounter: "

    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception p1

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b:Ljava/lang/String;

    const-string v0, "put cache encounter: "

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b()V

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_34

    :cond_7
    :try_start_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_34

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_34

    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_2b

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_34

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    return-void

    :catchall_29
    move-exception p1

    goto :goto_35

    :cond_2b
    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/jk;

    if-eqz v0, :cond_34

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->d()V
    :try_end_34
    .catchall {:try_start_7 .. :try_end_34} :catchall_29

    :cond_34
    :goto_34
    return-void

    :goto_35
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b:Ljava/lang/String;

    const-string v1, "get cache encounter: "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bj.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bj$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bj$1;
.super Landroid/util/LruCache;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Ljava/lang/String;",
        "Ljava/lang/ref/WeakReference<",
        "Landroid/graphics/drawable/Drawable;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bj;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bj;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bj$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/ref/WeakReference;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/drawable/Drawable;",
            ">;)I"
        }
    .end annotation

    if-eqz p2, :cond_26

    invoke-virtual {p2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_26

    instance-of p2, p1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz p2, :cond_1b

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getByteCount()I

    move-result p1

    return p1

    :cond_1b
    instance-of p2, p1, Lcom/huawei/openalliance/ad/ppskit/jk;

    if-eqz p2, :cond_26

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/jk;->c()I

    move-result p1

    return p1

    :cond_26
    const/4 p1, 0x1

    return p1
.end method

.method public synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/ref/WeakReference;

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bj$1;->a(Ljava/lang/String;Ljava/lang/ref/WeakReference;)I

    move-result p1

    return p1
.end method
