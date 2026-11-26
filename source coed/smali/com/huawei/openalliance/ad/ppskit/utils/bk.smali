###### Class com.huawei.openalliance.ad.ppskit.utils.bk (com.huawei.openalliance.ad.ppskit.utils.bk)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bk;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ImageUtil"

.field private static b:Ljava/lang/String; = null

.field private static final c:Ljava/lang/String; = "__source__"

.field private static final d:Ljava/lang/String; = "heif"

.field private static final e:Ljava/lang/String; = "webp"

.field private static final f:[B

.field private static final g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/utils/ch;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/io/InputStream;)I
    .registers 3

    const/16 v0, 0x64

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/InputStream;)Ljava/lang/String;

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

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_16

    const-string v0, "ImageUtil"

    const-string v1, "BitmapDrawable"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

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

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;)Landroid/graphics/Rect;
    .registers 4

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    new-instance p0, Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v2, 0x0

    invoke-direct {p0, v2, v2, v1, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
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

    const-string v2, "res://"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->c(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_1b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_9 .. :try_end_1b} :catch_6c
    .catchall {:try_start_9 .. :try_end_1b} :catchall_25

    :try_start_1b
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    :goto_1d
    check-cast p0, Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1b .. :try_end_1f} :catch_23
    .catchall {:try_start_1b .. :try_end_1f} :catchall_20

    goto :goto_72

    :catchall_20
    move-exception p0

    move-object v3, p1

    goto :goto_58

    :catch_23
    move-object v3, p1

    goto :goto_6c

    :catchall_25
    move-exception p0

    goto :goto_58

    :cond_27
    :try_start_27
    const-string v2, "asset://"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_37
    .catch Ljava/lang/OutOfMemoryError; {:try_start_27 .. :try_end_37} :catch_6c
    .catchall {:try_start_27 .. :try_end_37} :catchall_25

    :try_start_37
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;
    :try_end_39
    .catch Ljava/lang/OutOfMemoryError; {:try_start_37 .. :try_end_39} :catch_23
    .catchall {:try_start_37 .. :try_end_39} :catchall_20

    goto :goto_1d

    :cond_3a
    :try_start_3a
    const-string v2, "content://"

    invoke-virtual {p1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4d

    invoke-static {v1, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_4a
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3a .. :try_end_4a} :catch_6c
    .catchall {:try_start_3a .. :try_end_4a} :catchall_25

    :try_start_4a
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;
    :try_end_4c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4a .. :try_end_4c} :catch_23
    .catchall {:try_start_4a .. :try_end_4c} :catchall_20

    goto :goto_1d

    :cond_4d
    :try_start_4d
    invoke-static {v1, p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    iget-object p1, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;
    :try_end_55
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4d .. :try_end_55} :catch_6c
    .catchall {:try_start_4d .. :try_end_55} :catchall_25

    :try_start_55
    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;
    :try_end_57
    .catch Ljava/lang/OutOfMemoryError; {:try_start_55 .. :try_end_57} :catch_23
    .catchall {:try_start_55 .. :try_end_57} :catchall_20

    goto :goto_1d

    :goto_58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "loadImageFromDisk "

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p0, p1

    :goto_6a
    move-object p1, v3

    goto :goto_72

    :catch_6c
    :goto_6c
    const-string p0, "OOM read image"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6a

    :goto_72
    new-instance p2, Landroid/util/Pair;

    invoke-direct {p2, p1, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2
.end method

.method private static a(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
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
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Ljava/io/InputStream;)I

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

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    invoke-interface {v4, v5, v7}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;I)V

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

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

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
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_66
    .catch Ljava/io/FileNotFoundException; {:try_start_5c .. :try_end_66} :catch_59
    .catch Ljava/lang/Exception; {:try_start_5c .. :try_end_66} :catch_56
    .catchall {:try_start_5c .. :try_end_66} :catchall_53

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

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
    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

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
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a9
    .catchall {:try_start_98 .. :try_end_a9} :catchall_36

    goto :goto_91

    :goto_aa
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v3, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_b0
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static a(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/BitmapFactory$Options;",
            "Ljava/lang/String;",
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

    const-string v1, "lfP "

    const-string v2, "loadDiskImg "

    const/4 v3, 0x0

    :try_start_7
    invoke-static {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_24

    const-string p0, "File is null"

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v3, p0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_14
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_14} :catch_1f
    .catchall {:try_start_7 .. :try_end_14} :catchall_1b

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    :goto_17
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p1

    :catchall_1b
    move-exception p0

    move-object p1, v3

    move-object v5, p1

    goto :goto_84

    :catch_1f
    move-exception p0

    move-object p1, v3

    move-object v5, p1

    goto/16 :goto_a8

    :cond_24
    :try_start_24
    invoke-static {p1}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v5
    :try_end_30
    .catch Ljava/io/FileNotFoundException; {:try_start_24 .. :try_end_30} :catch_1f
    .catchall {:try_start_24 .. :try_end_30} :catchall_1b

    :try_start_30
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/io/InputStream;)I

    move-result v6

    const/4 v7, 0x4

    if-eq v6, v7, :cond_72

    invoke-virtual {v4, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_3b
    .catch Ljava/io/FileNotFoundException; {:try_start_30 .. :try_end_3b} :catch_6f
    .catchall {:try_start_30 .. :try_end_3b} :catchall_6c

    :try_start_3b
    invoke-static {p1, v3, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_57

    const-string p3, "Image decode fail"

    invoke-static {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p3

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    invoke-interface {p3, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;I)V

    goto :goto_57

    :catchall_53
    move-exception p0

    goto :goto_84

    :catch_55
    move-exception p0

    goto :goto_a8

    :cond_57
    :goto_57
    new-instance p3, Landroid/util/Pair;

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {v4, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {p3, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_65
    .catch Ljava/io/FileNotFoundException; {:try_start_3b .. :try_end_65} :catch_55
    .catchall {:try_start_3b .. :try_end_65} :catchall_53

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p3

    :catchall_6c
    move-exception p0

    move-object p1, v3

    goto :goto_84

    :catch_6f
    move-exception p0

    move-object p1, v3

    goto :goto_a8

    :cond_72
    :try_start_72
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_80
    .catch Ljava/io/FileNotFoundException; {:try_start_72 .. :try_end_80} :catch_6f
    .catchall {:try_start_72 .. :try_end_80} :catchall_6c

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_17

    :goto_84
    :try_start_84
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

    :goto_9c
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9f
    .catchall {:try_start_84 .. :try_end_9f} :catchall_a6

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_b7

    :catchall_a6
    move-exception p0

    goto :goto_bd

    :goto_a8
    :try_start_a8
    const-string p2, "loadDiskImg FileNotFoundException"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_b6
    .catchall {:try_start_a8 .. :try_end_b6} :catchall_a6

    goto :goto_9c

    :goto_b7
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v3, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_bd
    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "ImageUtil"

    if-nez v1, :cond_57

    const-string v1, "__source__"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_57

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->s()I

    move-result p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v4, p0}, Lcom/huawei/openalliance/ad/ppskit/kl;->bZ(Ljava/lang/String;)I

    move-result p0

    and-int/2addr p0, p1

    const/16 p1, 0x1c

    const/4 v4, 0x1

    if-lt v3, p1, :cond_33

    if-ne p0, v4, :cond_33

    const-string p0, "heif"

    :goto_30
    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b:Ljava/lang/String;

    goto :goto_36

    :cond_33
    const-string p0, "webp"

    goto :goto_30

    :goto_36
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_51

    new-array p0, v4, [Ljava/lang/Object;

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b:Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, p0, v3

    const-string p1, "dealUri replaceAll by replacedImageType %s"

    invoke-static {v2, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_51
    const-string p0, "replacedImageType is null, return original url"

    :goto_53
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_57
    const-string p0, "do not need dealUri"

    goto :goto_53
.end method

.method public static synthetic a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 13

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_c

    :cond_8
    move-object v5, p0

    move-object v3, p1

    move-object v4, p4

    goto :goto_35

    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "load: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ImageUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;

    move-object v5, p0

    move-object v3, p1

    move-object v6, p2

    move-object v7, p3

    move-object v4, p4

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void

    :goto_35
    if-eqz v4, :cond_3a

    invoke-interface {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ch;->a()V

    :cond_3a
    const-string p0, "url is null"

    const/4 p1, 0x0

    const/4 p2, 0x1

    invoke-static {v5, p2, v3, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;

    invoke-direct {v0, p1, p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;-><init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static a(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap;)V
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

.method public static a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a()Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    move-result-object v0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->b(Ljava/lang/String;)V

    return-void
.end method

.method private static a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g(Ljava/lang/String;)Ljava/util/Set;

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

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-interface {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ch;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method public static synthetic a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 5

    invoke-static {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a()[B
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    return-object v0
.end method

.method private static b(Ljava/io/InputStream;)I
    .registers 3

    const/16 v0, 0x64

    :try_start_2
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/InputStream;)Ljava/lang/String;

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

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static b(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    .registers 9

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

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

.method private static b(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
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

    const-string v0, "loadAssetImg IOException"

    const-string v1, "ImageUtil"

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :try_start_b
    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_13
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_13} :catch_57
    .catchall {:try_start_b .. :try_end_13} :catchall_55

    :try_start_13
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/io/InputStream;)I

    move-result v4

    const/4 v5, 0x4

    if-eq v4, v5, :cond_47

    invoke-static {v2, v3, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_35

    const-string p1, "Image decode fail"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {p1, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;I)V

    goto :goto_35

    :catchall_32
    move-exception p0

    move-object v3, v2

    goto :goto_64

    :cond_35
    :goto_35
    new-instance p1, Landroid/util/Pair;

    new-instance v4, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {v4, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {p1, v4, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_43} :catch_58
    .catchall {:try_start_13 .. :try_end_43} :catchall_32

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p1

    :cond_47
    :try_start_47
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_51
    .catch Ljava/io/IOException; {:try_start_47 .. :try_end_51} :catch_58
    .catchall {:try_start_47 .. :try_end_51} :catchall_32

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p1

    :catchall_55
    move-exception p0

    goto :goto_64

    :catch_57
    move-object v2, v3

    :catch_58
    :try_start_58
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5b
    .catchall {:try_start_58 .. :try_end_5b} :catchall_32

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v3, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_64
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method private static b(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    if-eqz p2, :cond_18

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-eqz v0, :cond_18

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->h()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v4

    const/4 v5, 0x1

    move v2, p1

    move-object v3, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(ILjava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;ZLjava/lang/String;)V

    :cond_18
    return-void
.end method

.method private static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_42

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_16

    const/4 p2, 0x0

    goto :goto_20

    :cond_16
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p2

    const-string p3, "normal"

    invoke-static {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    :goto_20
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->h(Ljava/lang/String;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "fromNet url is not http | "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->r()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x2

    invoke-static {p0, v0, p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_42
    const-string v0, "loadImageFromNet"

    const-string v1, "ImageUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    :try_start_4e
    const-string v2, "content_id"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "slotid"

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string p2, "content"

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object p2

    const-string p3, "downSourceFetcher"

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;

    invoke-direct {v2, p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Landroid/content/Context;)V

    const-class p0, Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v2, p0}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V
    :try_end_75
    .catch Lorg/json/JSONException; {:try_start_4e .. :try_end_75} :catch_76

    return-void

    :catch_76
    const-string p0, "loadImageInfo jsonex"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 5

    if-eqz p1, :cond_28

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_28

    :cond_9
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    monitor-enter v0

    :try_start_c
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g:Ljava/util/Map;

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

.method private static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 9

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->i(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "ImageUtil"

    if-eqz v0, :cond_12

    const-string p0, "get drawable from cache"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return v1

    :cond_12
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1a

    return v3

    :cond_1a
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string p3, "normal"

    :cond_22
    invoke-static {p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object p0

    iget-object p2, p0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p4, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->f(Ljava/lang/String;)V

    if-eqz p2, :cond_47

    const-string p0, "get drawable from disk"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a()Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    move-result-object p0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return v1

    :cond_47
    return v3
.end method

.method public static synthetic b(Ljava/lang/String;)Z
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->e(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static c(Landroid/graphics/BitmapFactory$Options;Ljava/lang/String;Landroid/content/Context;)Landroid/util/Pair;
    .registers 10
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

    const-string v0, "loadImage NumberFormatException"

    const-string v1, "ImageUtil"

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    :try_start_e
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v2
    :try_end_16
    .catch Ljava/lang/NumberFormatException; {:try_start_e .. :try_end_16} :catch_60
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_e .. :try_end_16} :catch_5e
    .catchall {:try_start_e .. :try_end_16} :catchall_5c

    :try_start_16
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/io/InputStream;)I

    move-result v5

    const/4 v6, 0x4

    if-eq v5, v6, :cond_4e

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, v3, p0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    if-nez p0, :cond_3c

    const-string p1, "Image decode fail"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    invoke-interface {p1, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;I)V

    goto :goto_3c

    :catchall_39
    move-exception p0

    move-object v4, v2

    goto :goto_77

    :cond_3c
    :goto_3c
    new-instance p1, Landroid/util/Pair;

    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-direct {v3, p2, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    invoke-direct {p1, v3, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_4a
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_4a} :catch_6d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_16 .. :try_end_4a} :catch_62
    .catchall {:try_start_16 .. :try_end_4a} :catchall_39

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p1

    :cond_4e
    :try_start_4e
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/jk;

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jk;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, p0, v4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_58
    .catch Ljava/lang/NumberFormatException; {:try_start_4e .. :try_end_58} :catch_6d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_4e .. :try_end_58} :catch_62
    .catchall {:try_start_4e .. :try_end_58} :catchall_39

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p1

    :catchall_5c
    move-exception p0

    goto :goto_77

    :catch_5e
    move-object v2, v4

    goto :goto_62

    :catch_60
    move-object v2, v4

    goto :goto_6d

    :catch_62
    :goto_62
    :try_start_62
    const-string v0, "loadImage Resources.NotFoundException"

    const-string p0, "loadImage NotFoundException"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_69
    .catchall {:try_start_62 .. :try_end_69} :catchall_39

    :goto_69
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_71

    :catch_6d
    :goto_6d
    :try_start_6d
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_70
    .catchall {:try_start_6d .. :try_end_70} :catchall_39

    goto :goto_69

    :goto_71
    new-instance p0, Landroid/util/Pair;

    invoke-direct {p0, v4, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :goto_77
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static synthetic c(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->h(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->i(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private static e(Ljava/lang/String;)Z
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g:Ljava/util/Map;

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

.method private static f(Ljava/lang/String;)V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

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
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_b

    throw p0
.end method

.method private static g(Ljava/lang/String;)Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/utils/ch;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    return-object p0
.end method

.method private static h(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f:[B

    monitor-enter v0

    :try_start_3
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->g(Ljava/lang/String;)Ljava/util/Set;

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

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ch;->a()V

    goto :goto_d

    :catchall_1d
    move-exception p0

    goto :goto_24

    :cond_1f
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->f(Ljava/lang/String;)V

    monitor-exit v0

    return-void

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_1d

    throw p0
.end method

.method private static i(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a()Lcom/huawei/openalliance/ad/ppskit/utils/bj;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bj;->a(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bk.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bk$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

.field final synthetic c:Landroid/content/Context;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Lcom/huawei/openalliance/ad/ppskit/utils/ch;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->c:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a()[B

    move-result-object v0

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->b(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    monitor-exit v0

    return-void

    :catchall_18
    move-exception v1

    goto :goto_45

    :cond_1a
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v0

    if-nez v0, :cond_44

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    :cond_44
    return-void

    :goto_45
    :try_start_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_18

    throw v1
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bk.AnonymousClass1.RunnableC01651 (com.huawei.openalliance.ad.ppskit.utils.bk$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/utils/bk$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->c:Landroid/content/Context;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->d:Ljava/lang/String;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$1;->e:Ljava/lang/String;

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bk.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.bk$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ppskit/lf<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

.field final synthetic b:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lb;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/lb<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->a()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/lb;->b()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    const/4 p2, 0x1

    aput-object v0, v1, p2

    const-string p2, "ImageUtil"

    const-string v0, "get drawable from net, errorCode: %s filePath: %s"

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p2, 0x0

    if-nez p1, :cond_39

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->b:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    const-string v1, "filepath is null"

    const/4 v2, 0x3

    :goto_35
    invoke-static {p1, v2, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_39
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->n()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p1

    if-nez p1, :cond_60

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->b:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$2;->a:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    const-string v1, "image not download"

    const/4 v2, 0x4

    goto :goto_35

    :cond_60
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bk.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.utils.bk$3)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->d:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v0, "ImageUtil"

    :try_start_2
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_19

    const-string v1, "load image, filePath:%s"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->a:Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_19
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->a:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->d(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_2f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->a:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->c:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v1

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/drawable/Drawable;

    :cond_2f
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bk$3;->d:Lcom/huawei/openalliance/ad/ppskit/utils/ch;

    if-eqz v2, :cond_3e

    if-nez v1, :cond_39

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ch;->a()V

    return-void

    :cond_39
    const-string v3, ""

    invoke-interface {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ch;->a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    :try_end_3e
    .catchall {:try_start_2 .. :try_end_3e} :catchall_3f

    :cond_3e
    return-void

    :catchall_3f
    const-string v1, "loadImage from filePath error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
