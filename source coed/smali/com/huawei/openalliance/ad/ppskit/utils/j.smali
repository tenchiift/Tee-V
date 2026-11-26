###### Class com.huawei.openalliance.ad.ppskit.utils.j (com.huawei.openalliance.ad.ppskit.utils.j)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/j;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "Aes128"

.field private static final b:I = 0x10

.field private static final c:Ljava/lang/String; = "AES/GCM/NoPadding"

.field private static final d:Ljava/lang/String; = "AES"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x18

    if-lt v0, v1, :cond_14

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    const-string p0, "Aes128"

    const-string v0, "IV is invalid."

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static a(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 7

    const-string v0, "fail to cipher: "

    const-string v1, "Aes128"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    const-string v3, ""

    if-nez v2, :cond_33

    if-eqz p1, :cond_33

    array-length v2, p1

    if-nez v2, :cond_12

    goto :goto_33

    :cond_12
    const/4 v2, 0x3

    :try_start_13
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->d(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1d} :catch_20
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1e

    return-object p0

    :catchall_1e
    move-exception p0

    goto :goto_21

    :catch_20
    move-exception p0

    :goto_21
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    :cond_33
    :goto_33
    return-object v3
.end method

.method private static a([B)Ljava/security/spec/AlgorithmParameterSpec;
    .registers 3

    new-instance v0, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v1, 0x80

    invoke-direct {v0, v1, p0}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    return-object v0
.end method

.method private static a()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method private static a(Ljava/lang/String;[B[B)[B
    .registers 7

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Aes128"

    if-nez v0, :cond_41

    if-eqz p1, :cond_41

    array-length v0, p1

    const/16 v3, 0x10

    if-lt v0, v3, :cond_41

    if-eqz p2, :cond_41

    array-length v0, p2

    const/16 v3, 0xc

    if-lt v0, v3, :cond_41

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v0

    if-eqz v0, :cond_41

    :try_start_1d
    const-string v0, "UTF-8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a([B[B[B)[B

    move-result-object p0
    :try_end_27
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_1d .. :try_end_27} :catch_28

    return-object p0

    :catch_28
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "GCM encrypt data error"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3e
    new-array p0, v1, [B

    return-object p0

    :cond_41
    const-string p0, "gcm encrypt param is not right"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e
.end method

.method public static a([B[B[B)[B
    .registers 7

    const/4 v0, 0x0

    const-string v1, "Aes128"

    if-eqz p0, :cond_4f

    array-length v2, p0

    if-eqz v2, :cond_4f

    if-eqz p1, :cond_4f

    array-length v2, p1

    const/16 v3, 0x10

    if-lt v2, v3, :cond_4f

    if-eqz p2, :cond_4f

    array-length v2, p2

    const/16 v3, 0xc

    if-lt v2, v3, :cond_4f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v2

    if-eqz v2, :cond_4f

    :try_start_1c
    new-instance v2, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v2, p1, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p1, "AES/GCM/NoPadding"

    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a([B)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object p2

    const/4 v3, 0x1

    invoke-virtual {p1, v3, v2, p2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {p1, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0
    :try_end_35
    .catch Ljava/security/GeneralSecurityException; {:try_start_1c .. :try_end_35} :catch_36

    return-object p0

    :catch_36
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "GCM encrypt data error"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4c
    new-array p0, v0, [B

    return-object p0

    :cond_4f
    const-string p0, "gcm encrypt param is not right"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4c
.end method

.method private static b(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x18

    if-lt v0, v1, :cond_13

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_13
    const-string p0, ""

    return-object p0
.end method

.method public static b(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 10

    const-string v0, "input: %s"

    const-string v1, "fail to decrypt: "

    const-string v2, "Aes128"

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    const-string v4, ""

    if-nez v3, :cond_6f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v5, 0x20

    if-lt v3, v5, :cond_6f

    if-eqz p1, :cond_6f

    array-length v3, p1

    if-nez v3, :cond_1c

    goto :goto_6f

    :cond_1c
    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x3

    :try_start_1f
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v7

    if-eqz v7, :cond_6f

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->e(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_29} :catch_2c
    .catchall {:try_start_1f .. :try_end_29} :catchall_2a

    return-object p0

    :catchall_2a
    move-exception p0

    goto :goto_2e

    :catch_2c
    move-exception p0

    goto :goto_50

    :goto_2e
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4c
    invoke-static {v6, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/Throwable;)V

    goto :goto_6f

    :goto_50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-array v1, v5, [Ljava/lang/Object;

    aput-object p1, v1, v3

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4c

    :cond_6f
    :goto_6f
    return-object v4
.end method

.method public static c(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v2, 0x20

    if-lt v0, v2, :cond_21

    if-eqz p1, :cond_21

    array-length v0, p1

    if-nez v0, :cond_16

    goto :goto_21

    :cond_16
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->e(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    :goto_21
    return-object v1
.end method

.method private static d(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_31

    if-eqz p1, :cond_31

    array-length v0, p1

    const/16 v2, 0x10

    if-lt v0, v2, :cond_31

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v0

    if-eqz v0, :cond_31

    const/16 v0, 0xc

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(I)[B

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B[B)[B

    move-result-object p0

    if-eqz p0, :cond_31

    array-length p1, p0

    if-eqz p1, :cond_31

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_31
    return-object v1
.end method

.method private static e(Ljava/lang/String;[B)Ljava/lang/String;
    .registers 7

    const-string v0, "Aes128"

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, ""

    if-nez v1, :cond_73

    if-eqz p1, :cond_73

    array-length v1, p1

    const/16 v3, 0x10

    if-lt v1, v3, :cond_73

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a()Z

    move-result v1

    if-eqz v1, :cond_73

    :try_start_17
    new-instance v1, Ljavax/crypto/spec/SecretKeySpec;

    const-string v3, "AES"

    invoke-direct {v1, p1, v3}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const-string p1, "AES/GCM/NoPadding"

    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_58

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_58

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a([B)Ljava/security/spec/AlgorithmParameterSpec;

    move-result-object v3

    const/4 v4, 0x2

    invoke-virtual {p1, v4, v1, v3}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    new-instance p1, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {p1, p0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p1

    :catch_54
    move-exception p0

    goto :goto_5e

    :catch_56
    move-exception p0

    goto :goto_5e

    :cond_58
    const-string p0, "ivParameter or encrypedWord is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5d
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_17 .. :try_end_5d} :catch_56
    .catch Ljava/security/GeneralSecurityException; {:try_start_17 .. :try_end_5d} :catch_54

    return-object v2

    :goto_5e
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "GCM decrypt data exception: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_73
    return-object v2
.end method
