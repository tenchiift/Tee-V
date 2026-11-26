###### Class com.huawei.openalliance.ad.utils.z (com.huawei.openalliance.ad.utils.z)
.class public Lcom/huawei/openalliance/ad/utils/z;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "ImageUtil"

.field private static final I:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/utils/am;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final V:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/utils/z;->I:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static B(Ljava/lang/String;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/utils/am;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->I:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static C(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->B(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/utils/am;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/utils/am;->Code()V

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->Z(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method private static Code(Ljava/io/InputStream;)I
    .registers 3

    const/16 v0, 0x64

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->Code(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "47494638"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_c} :catch_15

    if-eqz v1, :cond_10

    const/4 p0, 0x4

    return p0

    :cond_10
    if-eqz p0, :cond_14

    const/4 p0, 0x2

    return p0

    :cond_14
    return v0

    :catch_15
    const-string p0, "ImageUtil"

    const-string v1, "resId is not found"

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static Code(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_16

    const-string v0, "ImageUtil"

    const-string v1, "BitmapDrawable"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    check-cast p0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_16
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    const/4 v1, 0x1

    if-lez v0, :cond_1e

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x1

    :goto_1f
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    if-lez v2, :cond_26

    move v1, v2

    :cond_26
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method private static Code(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "ImageUtil"

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_9
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    sget-object v4, Lcom/huawei/openalliance/ad/constant/bx;->C:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/utils/z;->I(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_1f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_1f} :catch_91
    .catchall {:try_start_9 .. :try_end_1f} :catchall_2b

    :try_start_1f
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    :goto_21
    move-object v3, p0

    check-cast v3, Ljava/lang/String;
    :try_end_24
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1f .. :try_end_24} :catch_29
    .catchall {:try_start_1f .. :try_end_24} :catchall_26

    goto/16 :goto_98

    :catchall_26
    move-exception p0

    move-object v3, p1

    goto :goto_7c

    :catch_29
    move-object v3, p1

    goto :goto_91

    :catchall_2b
    move-exception p0

    goto :goto_7c

    :cond_2d
    :try_start_2d
    sget-object v4, Lcom/huawei/openalliance/ad/constant/bx;->B:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_44

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_41
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2d .. :try_end_41} :catch_91
    .catchall {:try_start_2d .. :try_end_41} :catchall_2b

    :try_start_41
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;
    :try_end_43
    .catch Ljava/lang/OutOfMemoryError; {:try_start_41 .. :try_end_43} :catch_29
    .catchall {:try_start_41 .. :try_end_43} :catchall_26

    goto :goto_21

    :cond_44
    :try_start_44
    sget-object v4, Lcom/huawei/openalliance/ad/constant/bx;->Z:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5b

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_58
    .catch Ljava/lang/OutOfMemoryError; {:try_start_44 .. :try_end_58} :catch_91
    .catchall {:try_start_44 .. :try_end_58} :catchall_2b

    :try_start_58
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;
    :try_end_5a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_58 .. :try_end_5a} :catch_29
    .catchall {:try_start_58 .. :try_end_5a} :catchall_26

    goto :goto_21

    :cond_5b
    :try_start_5b
    invoke-static {p1, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_71

    const-string v1, "Image decode fail"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/utils/ap;->V(Ljava/lang/Integer;)V

    :cond_71
    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v1, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_7a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_5b .. :try_end_7a} :catch_91
    .catchall {:try_start_5b .. :try_end_7a} :catchall_2b

    move-object p1, v1

    goto :goto_98

    :goto_7c
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "loadImageFromDisk "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v5, v3

    move-object v3, p1

    move-object p1, v5

    goto :goto_98

    :catch_91
    :goto_91
    const-string p0, "OOM read image"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    move-object p1, v3

    move-object v3, p0

    :goto_98
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, p1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0
.end method

.method private static Code(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/BitmapFactory$Options;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "ImageUtil"

    const-string v1, "lfP "

    const-string v2, "loadFromProvider "

    const/4 v3, 0x0

    :try_start_7
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v6
    :try_end_13
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_13} :catch_74
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_13} :catch_70
    .catchall {:try_start_7 .. :try_end_13} :catchall_6d

    :try_start_13
    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/io/InputStream;)I

    move-result v7

    const/4 v8, 0x4

    if-eq v7, v8, :cond_5c

    invoke-virtual {v5, v4}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1e
    .catch Ljava/io/FileNotFoundException; {:try_start_13 .. :try_end_1e} :catch_59
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1e} :catch_56
    .catchall {:try_start_13 .. :try_end_1e} :catchall_53

    :try_start_1e
    invoke-static {p1, v3, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_3e

    const-string v4, "Image decode fail"

    invoke-static {v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/utils/ap;->V(Ljava/lang/Integer;)V

    goto :goto_3e

    :catchall_36
    move-exception p0

    :goto_37
    move-object v3, v6

    goto/16 :goto_b0

    :catch_3a
    move-exception p0

    goto :goto_78

    :catch_3c
    move-exception p0

    goto :goto_98

    :cond_3e
    :goto_3e
    new-instance v4, Landroid/util/Pair;

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {v5, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {v4, v5, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4c
    .catch Ljava/io/FileNotFoundException; {:try_start_1e .. :try_end_4c} :catch_3c
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_4c} :catch_3a
    .catchall {:try_start_1e .. :try_end_4c} :catchall_36

    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    return-object v4

    :catchall_53
    move-exception p0

    move-object p1, v3

    goto :goto_37

    :catch_56
    move-exception p0

    move-object p1, v3

    goto :goto_78

    :catch_59
    move-exception p0

    move-object p1, v3

    goto :goto_98

    :cond_5c
    :try_start_5c
    new-instance p0, Lcom/huawei/hms/ads/dt;

    invoke-direct {p0, p2, p1}, Lcom/huawei/hms/ads/dt;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_66
    .catch Ljava/io/FileNotFoundException; {:try_start_5c .. :try_end_66} :catch_59
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_66} :catch_56
    .catchall {:try_start_5c .. :try_end_66} :catchall_53

    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    return-object p1

    :catchall_6d
    move-exception p0

    move-object p1, v3

    goto :goto_b0

    :catch_70
    move-exception p0

    move-object p1, v3

    move-object v6, p1

    goto :goto_78

    :catch_74
    move-exception p0

    move-object p1, v3

    move-object v6, p1

    goto :goto_98

    :goto_78
    :try_start_78
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_90
    .catchall {:try_start_78 .. :try_end_90} :catchall_36

    goto :goto_a6

    :goto_91
    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    goto :goto_aa

    :goto_98
    :try_start_98
    const-string p2, "loadFromProvider FileNotFoundException"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_a6
    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a9
    .catchall {:try_start_98 .. :try_end_a9} :catchall_36

    goto :goto_91

    :goto_aa
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v3, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_b0
    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static synthetic Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0, p2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 11

    if-nez p0, :cond_4

    :goto_2
    move-object v3, p0

    goto :goto_9

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_2

    :goto_9
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_14

    :cond_11
    move-object v1, p1

    move-object v2, p4

    goto :goto_3c

    :cond_14
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "load: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ImageUtil"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/utils/z$1;

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/utils/z$1;-><init>(Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void

    :goto_3c
    invoke-interface {v2}, Lcom/huawei/openalliance/ad/utils/am;->Code()V

    const/4 p0, 0x1

    const-string p1, "url is null"

    invoke-static {v3, p0, v1, p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V

    return-void
.end method

.method private static Code(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;)V
    .registers 5

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getWidth()I

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v2, p1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private static Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->B(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_1f

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/utils/am;

    invoke-interface {v2, p0, p1}, Lcom/huawei/openalliance/ad/utils/am;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->Z(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method public static synthetic Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    return-void
.end method

.method public static synthetic Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;)Z
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;)Z

    move-result p0

    return p0
.end method

.method public static synthetic Code(Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->I(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic Code()[B
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    return-object v0
.end method

.method private static I(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/BitmapFactory$Options;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "loadImage "

    const-string v1, "ImageUtil"

    sget-object v2, Lcom/huawei/openalliance/ad/constant/bx;->C:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    :try_start_13
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-static {v3, p1, p0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_37

    const-string p1, "Image decode fail"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object p1

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/utils/ap;->V(Ljava/lang/Integer;)V

    goto :goto_37

    :catch_33
    move-exception p0

    goto :goto_43

    :catch_35
    move-exception p0

    goto :goto_55

    :cond_37
    :goto_37
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {p1, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_40
    .catch Ljava/lang/NumberFormatException; {:try_start_13 .. :try_end_40} :catch_35
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_13 .. :try_end_40} :catch_33

    move-object p0, v2

    move-object v2, p1

    goto :goto_66

    :goto_43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "loadResImg Resources.NotFoundException"

    goto :goto_66

    :goto_55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, "loadResImg NumberFormatException"

    :goto_66
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v2, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method private static I(Ljava/lang/String;)Z
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/utils/z;->I:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_b
    move-exception p0

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p0
.end method

.method private static S(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/y;->Code()Lcom/huawei/openalliance/ad/utils/y;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/at;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/utils/y;->Code(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static V(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_26

    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    const/high16 p0, -0x40800000    # -1.0f

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {v6, p0, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_26
    return-object v0
.end method

.method private static V(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/BitmapFactory$Options;",
            "Ljava/lang/String;",
            "Landroid/content/Context;",
            ")",
            "Landroid/util/Pair<",
            "Landroid/graphics/drawable/Drawable;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "ImageUtil"

    const-string v1, "lAI "

    const-string v2, "loadAssetImg "

    sget-object v3, Lcom/huawei/openalliance/ad/constant/bx;->B:Lcom/huawei/openalliance/ad/constant/bx;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/constant/bx;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x0

    :try_start_15
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_1d} :catch_4b
    .catchall {:try_start_15 .. :try_end_1d} :catchall_49

    :try_start_1d
    invoke-static {p1, v3, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_3a

    const-string v4, "Image decode fail"

    invoke-static {v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/huawei/openalliance/ad/utils/ap;->V(Ljava/lang/Integer;)V

    goto :goto_3a

    :catchall_35
    move-exception p0

    move-object v3, p1

    goto :goto_71

    :catch_38
    move-exception p0

    goto :goto_4d

    :cond_3a
    :goto_3a
    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {v4, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_1d .. :try_end_43} :catch_38
    .catchall {:try_start_1d .. :try_end_43} :catchall_35

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    move-object p2, v3

    move-object v3, v4

    goto :goto_6b

    :catchall_49
    move-exception p0

    goto :goto_71

    :catch_4b
    move-exception p0

    move-object p1, v3

    :goto_4d
    :try_start_4d
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_68
    .catchall {:try_start_4d .. :try_end_68} :catchall_35

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    :goto_6b
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v3, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_71
    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aw;->Code(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static V(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V
    .registers 5

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->F()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->F()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p2

    invoke-static {p0, p1, p3, p2}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    :cond_f
    return-void
.end method

.method private static V(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/z;->C(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "fromNet url is not http | "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->D()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x2

    invoke-static {p0, p3, p1, p2}, Lcom/huawei/openalliance/ad/utils/z;->V(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V

    return-void

    :cond_28
    const-string v0, "loadImageFromNet"

    const-string v1, "ImageUtil"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_34
    const-string v2, "content_id"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "slotid"

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "content"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object p2

    const-string p3, "downSourceFetcher"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/utils/z$2;

    invoke-direct {v2, p1, p0}, Lcom/huawei/openalliance/ad/utils/z$2;-><init>(Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Landroid/content/Context;)V

    const-class p0, Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v2, p0}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V
    :try_end_5b
    .catch Lorg/json/JSONException; {:try_start_34 .. :try_end_5b} :catch_5c

    return-void

    :catch_5c
    const-string p0, "loadImageInfo jsonex"

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic V(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/z;->C(Ljava/lang/String;)V

    return-void
.end method

.method private static V(Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V
    .registers 5

    if-eqz p1, :cond_28

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_28

    :cond_9
    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    monitor-enter v0

    :try_start_c
    sget-object v1, Lcom/huawei/openalliance/ad/utils/z;->I:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    if-nez v2, :cond_21

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_21

    :catchall_1f
    move-exception p0

    goto :goto_26

    :cond_21
    :goto_21
    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_c .. :try_end_27} :catchall_1f

    throw p0

    :cond_28
    :goto_28
    return-void
.end method

.method private static V(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;)Z
    .registers 8

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->c()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->V(I)V

    :cond_11
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->S(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "ImageUtil"

    if-eqz v0, :cond_23

    const-string p0, "get drawable from cache"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return v1

    :cond_23
    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ax;->B(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_2b

    return v3

    :cond_2b
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    iget-object p2, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p3, p0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->Z(Ljava/lang/String;)V

    if-eqz p2, :cond_50

    const-string p0, "get drawable from disk"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/y;->Code()Lcom/huawei/openalliance/ad/utils/y;

    move-result-object p0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/at;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3, p2}, Lcom/huawei/openalliance/ad/utils/y;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return v1

    :cond_50
    return v3
.end method

.method private static Z(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/utils/z;->V:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_d

    :goto_9
    monitor-exit v0

    return-void

    :catchall_b
    move-exception p0

    goto :goto_13

    :cond_d
    sget-object v1, Lcom/huawei/openalliance/ad/utils/z;->I:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_b

    throw p0
.end method

###### Class com.huawei.openalliance.ad.utils.z.AnonymousClass1 (com.huawei.openalliance.ad.utils.z$1)
.class final Lcom/huawei/openalliance/ad/utils/z$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic B:Ljava/lang/String;

.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

.field final synthetic I:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/am;

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Lcom/huawei/openalliance/ad/utils/am;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/z$1;->V:Lcom/huawei/openalliance/ad/utils/am;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/utils/z$1;->I:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Z:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/utils/z$1;->B:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/z;->Code()[B

    move-result-object v0

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/z$1;->V:Lcom/huawei/openalliance/ad/utils/am;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    monitor-exit v0

    return-void

    :catchall_18
    move-exception v1

    goto :goto_3f

    :cond_1a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/z$1;->V:Lcom/huawei/openalliance/ad/utils/am;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/utils/z;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/am;)V

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/z$1;->I:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;)Z

    move-result v0

    if-nez v0, :cond_3e

    new-instance v0, Lcom/huawei/openalliance/ad/utils/z$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/utils/z$1$1;-><init>(Lcom/huawei/openalliance/ad/utils/z$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->V(Ljava/lang/Runnable;)V

    :cond_3e
    return-void

    :goto_3f
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_18

    throw v1
.end method

###### Class com.huawei.openalliance.ad.utils.z.AnonymousClass1.RunnableC01821 (com.huawei.openalliance.ad.utils.z$1$1)
.class Lcom/huawei/openalliance/ad/utils/z$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/z$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/z$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$1$1;->Code:Lcom/huawei/openalliance/ad/utils/z$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/z$1$1;->Code:Lcom/huawei/openalliance/ad/utils/z$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/utils/z$1;->I:Landroid/content/Context;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/utils/z$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    iget-object v3, v0, Lcom/huawei/openalliance/ad/utils/z$1;->Z:Ljava/lang/String;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/utils/z$1;->B:Ljava/lang/String;

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.z.AnonymousClass2 (com.huawei.openalliance.ad.utils.z$2)
.class final Lcom/huawei/openalliance/ad/utils/z$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

.field final synthetic V:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/beans/inner/SourceParam;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/z$2;->V:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bf;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    aput-object v0, v1, p2

    const-string p2, "ImageUtil"

    const-string v0, "get drawable from net, errorCode: %s filePath: %s"

    invoke-static {p2, v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p1, :cond_3c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->V:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    const-string v0, "filepath is null"

    const/4 v1, 0x3

    :goto_38
    invoke-static {p1, v1, p2, v0}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;ILcom/huawei/openalliance/ad/beans/inner/SourceParam;Ljava/lang/String;)V

    return-void

    :cond_3c
    iget-object p2, p0, Lcom/huawei/openalliance/ad/utils/z$2;->V:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-static {p2, v0, p1, v1}, Lcom/huawei/openalliance/ad/utils/z;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/beans/inner/SourceParam;)Z

    move-result p1

    if-nez p1, :cond_65

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/beans/inner/SourceParam;->B()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/z;->V(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/z$2;->V:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iget-object p2, p0, Lcom/huawei/openalliance/ad/utils/z$2;->Code:Lcom/huawei/openalliance/ad/beans/inner/SourceParam;

    const-string v0, "image not download"

    const/4 v1, 0x4

    goto :goto_38

    :cond_65
    return-void
.end method
