###### Class com.huawei.openalliance.ad.ppskit.utils.da (com.huawei.openalliance.ad.ppskit.utils.da)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/da;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "Sha256Util"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/io/File;)Ljava/lang/String;
    .registers 9

    const-string v0, "fail to get file sha256"

    const-string v1, "Sha256Util"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/io/File;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_c

    goto :goto_49

    :cond_c
    :try_start_c
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    new-instance v4, Ljava/io/FileInputStream;

    invoke-direct {v4, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_17
    .catch Ljava/io/FileNotFoundException; {:try_start_c .. :try_end_17} :catch_3f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_17} :catch_3d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c .. :try_end_17} :catch_3b
    .catchall {:try_start_c .. :try_end_17} :catchall_39

    const/16 p0, 0x2000

    :try_start_19
    new-array p0, p0, [B

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1d
    invoke-virtual {v4, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v7

    if-lez v7, :cond_2b

    invoke-virtual {v2, p0, v5, v7}, Ljava/security/MessageDigest;->update([BII)V

    const/4 v6, 0x1

    goto :goto_1d

    :catchall_28
    move-exception p0

    move-object v3, v4

    goto :goto_4a

    :cond_2b
    if-eqz v6, :cond_35

    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v3
    :try_end_35
    .catch Ljava/io/FileNotFoundException; {:try_start_19 .. :try_end_35} :catch_45
    .catch Ljava/io/IOException; {:try_start_19 .. :try_end_35} :catch_45
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_19 .. :try_end_35} :catch_45
    .catchall {:try_start_19 .. :try_end_35} :catchall_28

    :cond_35
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    return-object v3

    :catchall_39
    move-exception p0

    goto :goto_4a

    :catch_3b
    move-object v4, v3

    goto :goto_45

    :catch_3d
    move-object v4, v3

    goto :goto_45

    :catch_3f
    move-object v4, v3

    goto :goto_45

    :goto_41
    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    goto :goto_49

    :catch_45
    :goto_45
    :try_start_45
    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_28

    goto :goto_41

    :goto_49
    return-object v3

    :goto_4a
    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a(Ljava/io/Closeable;)V

    throw p0
.end method

.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_9

    return-object v1

    :cond_9
    :try_start_9
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0
    :try_end_17
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_9 .. :try_end_17} :catch_18

    return-object p0

    :catch_18
    const-string p0, "Sha256Util"

    const-string v0, "digest UnsupportedEncodingException"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public static a([B)[B
    .registers 2

    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0
    :try_end_a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_a} :catch_b

    return-object p0

    :catch_b
    const-string p0, "Sha256Util"

    const-string v0, "sha256 NoSuchAlgorithmException"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0
.end method
