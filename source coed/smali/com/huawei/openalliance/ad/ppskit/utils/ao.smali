###### Class com.huawei.openalliance.ad.ppskit.utils.ao (com.huawei.openalliance.ad.ppskit.utils.ao)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ao;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "FileUtil"

.field private static final b:Ljava/lang/String; = "B"

.field private static final c:Ljava/lang/String; = "K"

.field private static final d:Ljava/lang/String; = "M"

.field private static final e:Ljava/lang/String; = "G"

.field private static final f:Ljava/lang/String; = "T"

.field private static final g:I = 0xa

.field private static final h:Ljava/lang/String; = "../"

.field private static final i:Ljava/lang/String; = "..\\"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 9

    const-string v0, "FileUtil"

    const/4 v1, 0x0

    if-eqz p1, :cond_98

    const/16 v2, 0x2000

    new-array v2, v2, [B

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_18

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1c

    :cond_18
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    :goto_1c
    invoke-static {p0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v4, "pps"

    invoke-static {p0, v3, v4, v3, p3}, Landroidx/transition/j;->g(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, p3, v3

    const-string v4, "root=%s"

    invoke-static {v0, v4, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_4a

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_4a

    const-string p0, "mkdir error"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_4a
    new-instance p3, Ljava/io/File;

    invoke-direct {p3, p0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_58

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    :cond_58
    :try_start_58
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5d
    .catchall {:try_start_58 .. :try_end_5d} :catchall_72

    :goto_5d
    :try_start_5d
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result p2

    const/4 v1, -0x1

    if-eq p2, v1, :cond_6b

    invoke-virtual {p0, v2, v3, p2}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_5d

    :catchall_68
    move-exception p1

    move-object v1, p0

    goto :goto_73

    :cond_6b
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_6e
    .catchall {:try_start_5d .. :try_end_6e} :catchall_68

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_92

    :catchall_72
    move-exception p1

    :goto_73
    :try_start_73
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "write file:"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8f
    .catchall {:try_start_73 .. :try_end_8f} :catchall_93

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    :goto_92
    return-object p3

    :catchall_93
    move-exception p0

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0

    :cond_98
    const-string p0, "inputStream is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static a(J)Ljava/lang/String;
    .registers 4

    long-to-float p0, p0

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p0, p0, p1

    const/high16 p1, 0x49800000    # 1048576.0f

    div-float/2addr p0, p1

    const p1, 0x3dcccccd    # 0.1f

    cmpg-float v0, p0, p1

    if-gez v0, :cond_12

    const p0, 0x3dcccccd    # 0.1f

    :cond_12
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "%.1f"

    invoke-static {p1, p0, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;J)Ljava/lang/String;
    .registers 4

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const p1, 0x7f130241

    invoke-virtual {p0, p1, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "apk"

    invoke-static {p0, p1, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8

    const-string v0, "FileUtil"

    const-string v1, "target file path:"

    const/4 v2, 0x0

    if-eqz p0, :cond_4c

    if-nez p1, :cond_a

    goto :goto_4c

    :cond_a
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4c

    :try_start_10
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_18
    .catch Ljava/io/FileNotFoundException; {:try_start_10 .. :try_end_18} :catch_3e
    .catchall {:try_start_10 .. :try_end_18} :catchall_3c

    :try_start_18
    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/io/InputStream;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_31
    .catch Ljava/io/FileNotFoundException; {:try_start_18 .. :try_end_31} :catch_35
    .catchall {:try_start_18 .. :try_end_31} :catchall_32

    goto :goto_38

    :catchall_32
    move-exception p0

    move-object v2, p1

    goto :goto_48

    :catch_35
    move-object p0, v2

    move-object v2, p1

    goto :goto_3f

    :cond_38
    :goto_38
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v2

    :catchall_3c
    move-exception p0

    goto :goto_48

    :catch_3e
    move-object p0, v2

    :goto_3f
    :try_start_3f
    const-string p1, "copy file error"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_44
    .catchall {:try_start_3f .. :try_end_44} :catchall_3c

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p0

    :goto_48
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0

    :cond_4c
    :goto_4c
    return-object v2
.end method

.method public static a(Landroid/net/Uri;)Ljava/lang/String;
    .registers 2

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_16
    return-object p0
.end method

.method public static a(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    const/4 v1, 0x4

    :try_start_5
    new-array v2, v1, [B

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result p0

    if-lez p0, :cond_13

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_12} :catch_14

    return-object p0

    :cond_13
    return-object v0

    :catch_14
    const-string p0, "FileUtil"

    const-string v1, "fail to read file header"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    const-string v0, "normal"

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    :goto_13
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p2

    goto :goto_1b

    :cond_18
    const-string p2, "normal"

    goto :goto_13

    :goto_1b
    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->j(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1f
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    return-void
.end method

.method public static a(Ljava/lang/String;J)V
    .registers 11

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_39

    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_39

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_19

    goto :goto_39

    :cond_19
    array-length v0, p0

    const/4 v1, 0x0

    :goto_1b
    if-ge v1, v0, :cond_39

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_26

    goto :goto_36

    :cond_26
    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    add-long/2addr v3, p1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-gez v7, :cond_36

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    :cond_36
    :goto_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :cond_39
    :goto_39
    return-void
.end method

.method public static a(JLjava/lang/String;)Z
    .registers 5

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p2

    if-eqz p2, :cond_10

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long p2, p0, v0

    if-lez p2, :cond_10

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x1

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_19

    :goto_14
    invoke-static {p0, p4}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p4

    goto :goto_1c

    :cond_19
    const-string p4, "normal"

    goto :goto_14

    :goto_1c
    invoke-virtual {p4, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;)Z

    move-result p0

    return p0

    :cond_21
    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static a(Ljava/io/File;)Z
    .registers 5

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/io/File;J)Z
    .registers 8

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1a

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-gtz p0, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/io/File;Ljava/io/File;)Z
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static a(Ljava/io/File;Ljava/lang/String;)Z
    .registers 3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static a(Ljava/io/File;Ljava/lang/String;Z)Z
    .registers 8

    const-string v0, "Exception when writing the log file. "

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return v1

    :cond_6
    const/4 v2, 0x0

    :try_start_7
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_33

    :try_start_c
    new-instance p0, Ljava/io/BufferedOutputStream;

    invoke-direct {p0, v3}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_11
    .catchall {:try_start_c .. :try_end_11} :catchall_2f

    :try_start_11
    new-instance p2, Ljava/io/OutputStreamWriter;

    const-string v4, "UTF-8"

    invoke-direct {p2, p0, v4}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/lang/String;)V
    :try_end_18
    .catchall {:try_start_11 .. :try_end_18} :catchall_2c

    :try_start_18
    invoke-virtual {p2, p1}, Ljava/io/Writer;->write(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/OutputStreamWriter;->flush()V
    :try_end_1e
    .catchall {:try_start_18 .. :try_end_1e} :catchall_29

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    const/4 p0, 0x1

    return p0

    :catchall_29
    move-exception p1

    :goto_2a
    move-object v2, v3

    goto :goto_36

    :catchall_2c
    move-exception p1

    move-object p2, v2

    goto :goto_2a

    :catchall_2f
    move-exception p1

    move-object p0, v2

    move-object p2, p0

    goto :goto_2a

    :catchall_33
    move-exception p1

    move-object p0, v2

    move-object p2, p0

    :goto_36
    :try_start_36
    const-string v3, "FileUtil"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_47
    .catchall {:try_start_36 .. :try_end_47} :catchall_51

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v1

    :catchall_51
    move-exception p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static a(Ljava/lang/String;Ljava/io/File;)Z
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "FileUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {p0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dv;->a(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0
    :try_end_7
    .catch Lcom/huawei/openalliance/ad/ppskit/jb; {:try_start_3 .. :try_end_7} :catch_e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_8

    return p0

    :catch_8
    const-string p0, "unzip file error"

    :goto_a
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :catch_e
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "unzip SecurityCommonException:"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_a

    :goto_1e
    return v1
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    :goto_c
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p2

    goto :goto_14

    :cond_11
    const-string p2, "normal"

    goto :goto_c

    :goto_14
    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_18
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_24

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_24
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(J)Ljava/lang/String;
    .registers 9

    const-wide/16 v0, 0x400

    cmp-long v2, p0, v0

    if-gez v2, :cond_11

    :try_start_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "B"

    goto :goto_70

    :cond_11
    long-to-double p0, p0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    mul-double p0, p0, v2

    const-wide/high16 v4, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-long p0, p0

    cmp-long v6, p0, v0

    if-gez v6, :cond_2d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "K"

    goto :goto_70

    :cond_2d
    long-to-double p0, p0

    mul-double p0, p0, v2

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-long p0, p0

    cmp-long v6, p0, v0

    if-gez v6, :cond_45

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "M"

    goto :goto_70

    :cond_45
    long-to-double p0, p0

    mul-double p0, p0, v2

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-long p0, p0

    cmp-long v6, p0, v0

    if-gez v6, :cond_5d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "G"

    goto :goto_70

    :cond_5d
    long-to-double p0, p0

    mul-double p0, p0, v2

    div-double/2addr p0, v4

    invoke-static {p0, p1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p0

    double-to-long p0, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "T"

    :goto_70
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_77
    .catchall {:try_start_6 .. :try_end_77} :catchall_78

    return-object p0

    :catchall_78
    move-exception p0

    const-string p1, "FileUtil"

    const-string v0, "getFileSize "

    invoke-static {v0, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const-string v0, "content://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    if-nez v1, :cond_12

    goto :goto_22

    :cond_12
    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_22

    const-string p0, "diskcache://"

    invoke-static {p0, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_22
    :goto_22
    return-object p0
.end method

.method public static b(Ljava/io/File;)V
    .registers 5

    if-eqz p0, :cond_52

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_52

    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    const-string v1, "FileUtil"

    if-eqz v0, :cond_47

    new-instance v0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_delete"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    const-string v3, "fail to delete file"

    if-eqz v2, :cond_3d

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_52

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3d
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_52

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_47
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    if-nez p0, :cond_52

    const-string p0, "cannot delete file"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_52
    :goto_52
    return-void
.end method

.method public static b(Ljava/io/File;J)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/aj;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/aj;-><init>()V

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/aj;->a(Ljava/io/File;J)V

    return-void
.end method

.method public static b(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "normal"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_11
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static b(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_33
    .catchall {:try_start_2 .. :try_end_7} :catchall_30

    :try_start_7
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_c} :catch_2e
    .catchall {:try_start_7 .. :try_end_c} :catchall_2b

    const/16 p1, 0x1000

    :try_start_e
    new-array p1, p1, [B

    :goto_10
    invoke-virtual {v2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v3, -0x1

    if-eq v1, v3, :cond_20

    invoke-virtual {p0, p1, v0, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_10

    :catchall_1b
    move-exception p1

    :goto_1c
    move-object v1, v2

    goto :goto_43

    :catch_1e
    :goto_1e
    move-object v1, v2

    goto :goto_34

    :cond_20
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_23} :catch_1e
    .catchall {:try_start_e .. :try_end_23} :catchall_1b

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    const/4 p0, 0x1

    return p0

    :catchall_2b
    move-exception p1

    move-object p0, v1

    goto :goto_1c

    :catch_2e
    move-object p0, v1

    goto :goto_1e

    :catchall_30
    move-exception p1

    move-object p0, v1

    goto :goto_43

    :catch_33
    move-object p0, v1

    :goto_34
    :try_start_34
    const-string p1, "FileUtil"

    const-string v2, "copy file error"

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3b
    .catchall {:try_start_34 .. :try_end_3b} :catchall_42

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return v0

    :catchall_42
    move-exception p1

    :goto_43
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p1
.end method

.method public static c(J)Ljava/lang/String;
    .registers 11

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(J)Ljava/lang/String;

    move-result-object p0

    const-string p1, "T"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    return-object p0

    :cond_d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    const-string v0, ""

    if-nez p1, :cond_66

    const-string p1, "G"

    invoke-virtual {p0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto :goto_66

    :cond_1e
    :try_start_1e
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    long-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->log(D)D

    move-result-wide v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    div-double/2addr v3, v7

    double-to-int p0, v3

    int-to-double v3, p0

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-long v3, v3

    cmp-long v7, v1, v3

    if-lez v7, :cond_4f

    add-int/lit8 p0, p0, 0x1

    int-to-double v1, p0

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-long v3, v1

    goto :goto_4f

    :catchall_4d
    move-exception p0

    goto :goto_5f

    :cond_4f
    :goto_4f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_5e
    .catchall {:try_start_1e .. :try_end_5e} :catchall_4d

    return-object p0

    :goto_5f
    const-string p1, "FileUtil"

    const-string v1, "getStorageSize "

    invoke-static {v1, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_66
    :goto_66
    return-object v0
.end method

.method public static c(Ljava/io/File;)V
    .registers 8

    const-string v0, "FileUtil"

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "rw"

    invoke-direct {v2, p0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_a} :catch_2d
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_a} :catch_24
    .catchall {:try_start_3 .. :try_end_a} :catchall_22

    :try_start_a
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x1

    add-long/2addr v5, v3

    invoke-virtual {v2, v5, v6}, Ljava/io/RandomAccessFile;->setLength(J)V

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_17
    .catch Ljava/io/FileNotFoundException; {:try_start_a .. :try_end_17} :catch_20
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_17} :catch_1e
    .catchall {:try_start_a .. :try_end_17} :catchall_1b

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_1b
    move-exception p0

    move-object v1, v2

    goto :goto_31

    :catch_1e
    move-object v1, v2

    goto :goto_24

    :catch_20
    move-object v1, v2

    goto :goto_2d

    :catchall_22
    move-exception p0

    goto :goto_31

    :catch_24
    :goto_24
    :try_start_24
    const-string p0, "fail to update modify time, read file exception"

    :goto_26
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_29
    .catchall {:try_start_24 .. :try_end_29} :catchall_22

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_30

    :catch_2d
    :goto_2d
    :try_start_2d
    const-string p0, "fail to update modify time, file not exist"
    :try_end_2f
    .catchall {:try_start_2d .. :try_end_2f} :catchall_22

    goto :goto_26

    :goto_30
    return-void

    :goto_31
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_36

    const-string v0, "content://"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_36

    :cond_10
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-lt v0, v2, :cond_1d

    return v1

    :cond_1d
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "diskcache://"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_36
    :goto_36
    return v1
.end method

.method public static c(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8

    return v0

    :cond_8
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_12

    return p0

    :catch_12
    const-string p0, "FileUtil"

    const-string v1, "check file exists error"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    :goto_c
    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p2

    goto :goto_14

    :cond_11
    const-string p2, "normal"

    goto :goto_c

    :goto_14
    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->g(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_19
    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;)Z

    move-result p0

    return p0
.end method

.method public static d(Ljava/io/File;)Z
    .registers 5

    :try_start_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_2e

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_26} :catch_27

    return p0

    :catch_27
    const-string p0, "FileUtil"

    const-string v0, "deleteSingleFile IOException"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method public static d(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const-string v0, "file://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    const-string v0, "diskcache://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_22

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_22

    :cond_21
    return v1

    :cond_22
    :goto_22
    const/4 p0, 0x1

    return p0
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/Long;
    .registers 8

    const-string v0, "getDiskFreeSpace "

    const-string v1, "FileUtil"

    :try_start_4
    new-instance v2, Landroid/os/StatFs;

    invoke-direct {v2, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSizeLong()J

    move-result-wide v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocksLong()J

    move-result-wide v5

    mul-long v5, v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_17
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_17} :catch_1a
    .catchall {:try_start_4 .. :try_end_17} :catchall_18

    return-object p0

    :catchall_18
    move-exception p0

    goto :goto_1c

    :catch_1a
    move-exception p0

    goto :goto_20

    :goto_1c
    invoke-static {v0, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2f

    :goto_20
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2f
    const/4 p0, 0x0

    return-object p0
.end method

.method public static e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->f(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_f
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static e(Ljava/io/File;)Z
    .registers 5

    const-string v0, "FileUtil"

    const/4 v1, 0x0

    if-nez p0, :cond_6

    return v1

    :cond_6
    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_14

    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    move-result v2

    if-eqz v2, :cond_14

    return v3

    :cond_14
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-virtual {p0}, Ljava/io/File;->createNewFile()Z

    move-result p0
    :try_end_1e
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1e} :catch_27
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1e} :catch_21

    if-eqz p0, :cond_2a

    return v3

    :catch_21
    const-string p0, "reCreateFile Exception"

    :goto_23
    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2a

    :catch_27
    const-string p0, "reCreateFile IOException"

    goto :goto_23

    :cond_2a
    :goto_2a
    return v1
.end method

.method public static f(Ljava/lang/String;)Ljava/lang/Long;
    .registers 5

    const-string v0, "getDiskTotalSpace "

    const-string v1, "FileUtil"

    :try_start_4
    new-instance v2, Landroid/os/StatFs;

    invoke-direct {v2, p0}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getTotalBytes()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0
    :try_end_11
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_11} :catch_14
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    return-object p0

    :catchall_12
    move-exception p0

    goto :goto_16

    :catch_14
    move-exception p0

    goto :goto_1a

    :goto_16
    invoke-static {v0, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_29

    :goto_1a
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_29
    const/4 p0, 0x0

    return-object p0
.end method

.method public static f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p2

    invoke-virtual {p2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Ljava/io/File;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->i(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    return p0

    :cond_12
    return v0
.end method

.method public static g(Ljava/io/File;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    :try_start_4
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    const-string p0, "FileUtil"

    const-string v1, "get path error"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static g(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_17
    return-object v0
.end method

.method public static h(Ljava/io/File;)V
    .registers 6

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2b

    array-length v1, v0

    if-lez v1, :cond_2b

    array-length v1, v0

    const/4 v2, 0x0

    :goto_17
    if-ge v2, v1, :cond_2b

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_25

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/io/File;)V

    goto :goto_28

    :cond_25
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    :goto_28
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_2b
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    :cond_2e
    return-void
.end method

.method public static h(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/io/File;)V

    return-void
.end method

.method public static i(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static i(Ljava/io/File;)V
    .registers 5

    if-nez p0, :cond_3

    goto :goto_49

    :cond_3
    const/4 v0, 0x0

    :goto_4
    const/16 v1, 0xa

    if-ge v0, v1, :cond_49

    if-eqz p0, :cond_49

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dc;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_49

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "FileUtil"

    if-eqz v1, :cond_2d

    const-string v0, "current file exists"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Ljava/io/File;)Z

    return-void

    :cond_2d
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_47

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_47

    const-string p0, "parent file is the same as current"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_47
    move-object p0, v1

    goto :goto_4

    :cond_49
    :goto_49
    return-void
.end method

.method public static j(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k(Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "../"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "..\\"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "./"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, ".\\.\\"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "%00"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_35

    goto :goto_36

    :cond_35
    return v0

    :cond_36
    :goto_36
    const/4 p0, 0x1

    return p0
.end method

.method public static l(Ljava/lang/String;)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "FileUtil"

    const-string v4, "read local file: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_21

    const-string p0, "local file not exist"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_21
    const/4 p0, 0x0

    :try_start_22
    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_5c

    :try_start_27
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v4, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_33
    .catchall {:try_start_27 .. :try_end_33} :catchall_59

    :goto_33
    :try_start_33
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4f

    if-nez p0, :cond_47

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object p0, v6

    goto :goto_47

    :catchall_42
    move-exception v5

    move-object v7, v2

    move-object v2, p0

    move-object p0, v7

    goto :goto_5f

    :cond_47
    :goto_47
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    :cond_4f
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_52
    .catchall {:try_start_33 .. :try_end_52} :catchall_42

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object p0

    :catchall_59
    move-exception v5

    move-object v2, p0

    goto :goto_5f

    :catchall_5c
    move-exception v5

    move-object v2, p0

    move-object v4, v2

    :goto_5f
    :try_start_5f
    const-string v6, "read file error: %s"

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v5, v1, v3

    invoke-static {v0, v6, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_70
    .catchall {:try_start_5f .. :try_end_70} :catchall_77

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v2

    :catchall_77
    move-exception v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw v0
.end method
