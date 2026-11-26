###### Class com.huawei.openalliance.ad.utils.q (com.huawei.openalliance.ad.utils.q)
.class public abstract Lcom/huawei/openalliance/ad/utils/q;
.super Ljava/lang/Object;


# static fields
.field public static final Code:Ljava/lang/String; = "FileUtil"

.field private static final V:I = 0xa


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static B(Ljava/io/File;)V
    .registers 5

    if-nez p0, :cond_3

    goto :goto_49

    :cond_3
    const/4 v0, 0x0

    :goto_4
    const/16 v1, 0xa

    if-ge v0, v1, :cond_49

    if-eqz p0, :cond_49

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->V(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/av;->Code(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_49

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    const-string v2, "FileUtil"

    if-eqz v1, :cond_2d

    const-string v0, "current file exists"

    invoke-static {v2, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_49

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->I(Ljava/io/File;)Z

    return-void

    :cond_2d
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_47

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/q;->V(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->V(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_47

    const-string p0, "parent file is the same as current"

    invoke-static {v2, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_47
    move-object p0, v1

    goto :goto_4

    :cond_49
    :goto_49
    return-void
.end method

.method public static Code(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_13

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getDataDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->V(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->V(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_24

    return-object p0

    :cond_24
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Ljava/io/InputStream;)Ljava/lang/String;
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

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/v;->Code([B)Ljava/lang/String;

    move-result-object p0
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_12} :catch_14

    return-object p0

    :cond_13
    return-object v0

    :catch_14
    const-string p0, "FileUtil"

    const-string v1, "fail to read file header"

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static Code(Ljava/lang/String;)V
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/q;->Z(Ljava/io/File;)V

    return-void
.end method

.method public static Code(Ljava/io/File;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->B(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    return p0

    :cond_12
    return v0
.end method

.method private static I(Ljava/io/File;)Z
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

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2e
    const/4 p0, 0x0

    return p0
.end method

.method public static V(Ljava/io/File;)Ljava/lang/String;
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

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method private static Z(Ljava/io/File;)V
    .registers 6

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_25

    array-length v1, v0

    if-lez v1, :cond_25

    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_25

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1f

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/q;->Z(Ljava/io/File;)V

    goto :goto_22

    :cond_1f
    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/q;->I(Ljava/io/File;)Z

    :goto_22
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_25
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/q;->I(Ljava/io/File;)Z

    :cond_28
    return-void
.end method
