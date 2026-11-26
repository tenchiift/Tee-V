###### Class com.huawei.openalliance.ad.utils.y (com.huawei.openalliance.ad.utils.y)
.class public Lcom/huawei/openalliance/ad/utils/y;
.super Ljava/lang/Object;


# static fields
.field private static final B:[B

.field private static final I:I = 0x1e00000

.field private static final V:Ljava/lang/String; = "y"

.field private static Z:Lcom/huawei/openalliance/ad/utils/y;


# instance fields
.field Code:Landroid/util/LruCache;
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

    sput-object v0, Lcom/huawei/openalliance/ad/utils/y;->B:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/utils/y;->V()V

    return-void
.end method

.method public static Code()Lcom/huawei/openalliance/ad/utils/y;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/utils/y;->B:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/utils/y;->Z:Lcom/huawei/openalliance/ad/utils/y;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/utils/y;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/utils/y;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/utils/y;->Z:Lcom/huawei/openalliance/ad/utils/y;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/utils/y;->Z:Lcom/huawei/openalliance/ad/utils/y;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method private V()V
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

    new-instance v1, Lcom/huawei/openalliance/ad/utils/y$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/utils/y$1;-><init>(Lcom/huawei/openalliance/ad/utils/y;I)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/utils/y;->Code:Landroid/util/LruCache;

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/y;->Code:Landroid/util/LruCache;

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
    sget-object v1, Lcom/huawei/openalliance/ad/utils/y;->V:Ljava/lang/String;

    const-string v2, "get cache encounter: "

    invoke-static {v2, v1, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/y;->Code:Landroid/util/LruCache;

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception p1

    sget-object p2, Lcom/huawei/openalliance/ad/utils/y;->V:Ljava/lang/String;

    const-string v0, "put cache encounter: "

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.y.AnonymousClass1 (com.huawei.openalliance.ad.utils.y$1)
.class Lcom/huawei/openalliance/ad/utils/y$1;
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
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/y;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/y;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/y$1;->Code:Lcom/huawei/openalliance/ad/utils/y;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method public Code(Ljava/lang/String;Ljava/lang/ref/WeakReference;)I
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
    instance-of p2, p1, Lcom/huawei/hms/ads/dt;

    if-eqz p2, :cond_26

    check-cast p1, Lcom/huawei/hms/ads/dt;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/dt;->I()I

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

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/utils/y$1;->Code(Ljava/lang/String;Ljava/lang/ref/WeakReference;)I

    move-result p1

    return p1
.end method
