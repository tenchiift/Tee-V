###### Class com.huawei.openalliance.ad.ppskit.utils.k (com.huawei.openalliance.ad.ppskit.utils.k)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/k;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "GCMKS"

.field private static final b:Ljava/lang/String; = "AndroidKeyStore"

.field private static final c:Ljava/lang/String; = "AES/GCM/NoPadding"

.field private static final d:Ljava/lang/String; = ""

.field private static final e:I = 0xc

.field private static final f:I = 0x100

.field private static g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljavax/crypto/SecretKey;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/k;->g:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    const-string v2, "GCMKS"

    if-nez v0, :cond_35

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_35

    :cond_11
    :try_start_11
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a(Ljava/lang/String;[B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0
    :try_end_1f
    .catchall {:try_start_11 .. :try_end_1f} :catchall_20

    return-object p0

    :catchall_20
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string p0, "encrypt ex: %s"

    invoke-static {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_35
    :goto_35
    const-string p0, "alias or encrypt content is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static a(Ljava/lang/String;)Ljavax/crypto/SecretKey;
    .registers 6
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    const-string v0, "AndroidKeyStore"

    const-string v1, "load key"

    const-string v2, "GCMKS"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    :try_start_a
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    invoke-virtual {v3, p0, v1}, Ljava/security/KeyStore;->getKey(Ljava/lang/String;[C)Ljava/security/Key;

    move-result-object v3

    instance-of v4, v3, Ljavax/crypto/SecretKey;

    if-eqz v4, :cond_1f

    check-cast v3, Ljavax/crypto/SecretKey;

    move-object v1, v3

    goto :goto_6c

    :catchall_1d
    move-exception v0

    goto :goto_59

    :cond_1f
    const-string v3, "generate key"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "AES"

    invoke-static {v3, v0}, Ljavax/crypto/KeyGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljavax/crypto/KeyGenerator;

    move-result-object v0

    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    new-instance v3, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    const/4 v4, 0x3

    invoke-direct {v3, p0, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    const-string v4, "GCM"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setBlockModes([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    const-string v4, "NoPadding"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setEncryptionPaddings([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    const/16 v4, 0x100

    invoke-virtual {v3, v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setKeySize(I)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljavax/crypto/KeyGenerator;->init(Ljava/security/spec/AlgorithmParameterSpec;)V

    invoke-virtual {v0}, Ljavax/crypto/KeyGenerator;->generateKey()Ljavax/crypto/SecretKey;

    move-result-object v0
    :try_end_57
    .catchall {:try_start_a .. :try_end_57} :catchall_1d

    move-object v1, v0

    goto :goto_6c

    :goto_59
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const-string v0, "generateKey ex %s: "

    invoke-static {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6c
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/k;->g:Ljava/util/Map;

    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private static a()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static a(Ljava/lang/String;[B)[B
    .registers 5

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "GCMKS"

    if-nez v1, :cond_23

    if-nez p1, :cond_e

    goto :goto_23

    :cond_e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a()Z

    move-result v1

    if-nez v1, :cond_1a

    const-string p0, "sdk version is too low"

    :goto_16
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1a
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->b(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a(Ljavax/crypto/SecretKey;[B)[B

    move-result-object p0

    return-object p0

    :cond_23
    :goto_23
    const-string p0, "alias or encrypt content is null"

    goto :goto_16
.end method

.method public static a(Ljavax/crypto/SecretKey;[B)[B
    .registers 8

    const/4 v0, 0x0

    new-array v1, v0, [B

    const-string v2, "GCMKS"

    if-nez p1, :cond_d

    const-string p0, "content is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_d
    if-nez p0, :cond_15

    const-string p0, "secret key is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_15
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a()Z

    move-result v3

    if-nez v3, :cond_21

    const-string p0, "sdk version is too low"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_21
    const/4 v3, 0x1

    :try_start_22
    const-string v4, "AES/GCM/NoPadding"

    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v4

    invoke-virtual {v4, v3, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    invoke-virtual {v4, p1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    move-result-object p0

    invoke-virtual {v4}, Ljavax/crypto/Cipher;->getIV()[B

    move-result-object p1

    if-eqz p1, :cond_4a

    array-length v4, p1

    const/16 v5, 0xc

    if-eq v4, v5, :cond_3b

    goto :goto_4a

    :cond_3b
    array-length v4, p1

    array-length v5, p0

    add-int/2addr v4, v5

    invoke-static {p1, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v1

    array-length p1, p1

    array-length v4, p0

    invoke-static {p0, v0, v1, p1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :catchall_48
    move-exception p0

    goto :goto_50

    :cond_4a
    :goto_4a
    const-string p0, "IV is invalid."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_22 .. :try_end_4f} :catchall_48

    return-object v1

    :goto_50
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array p1, v3, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string p0, "encrypt ex: %s"

    invoke-static {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, ""

    const-string v2, "GCMKS"

    if-nez v0, :cond_36

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_36

    :cond_11
    :try_start_11
    new-instance v0, Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->b(Ljava/lang/String;[B)[B

    move-result-object p0

    const-string p1, "UTF-8"

    invoke-direct {v0, p0, p1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_20
    .catchall {:try_start_11 .. :try_end_20} :catchall_21

    return-object v0

    :catchall_21
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p0, p1, v0

    const-string p0, "decrypt ex: %s"

    invoke-static {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1

    :cond_36
    :goto_36
    const-string p0, "alias or encrypt content is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method private static b(Ljava/lang/String;)Ljavax/crypto/SecretKey;
    .registers 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/k;->g:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_13

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    :cond_13
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/k;->g:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljavax/crypto/SecretKey;

    return-object p0
.end method

.method public static b(Ljava/lang/String;[B)[B
    .registers 6

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "GCMKS"

    if-nez v1, :cond_2b

    if-nez p1, :cond_e

    goto :goto_2b

    :cond_e
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a()Z

    move-result v1

    if-nez v1, :cond_1a

    const-string p0, "sdk version is too low"

    :goto_16
    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_1a
    array-length v1, p1

    const/16 v3, 0xc

    if-gt v1, v3, :cond_22

    const-string p0, "Decrypt source data is invalid."

    goto :goto_16

    :cond_22
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->b(Ljava/lang/String;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->b(Ljavax/crypto/SecretKey;[B)[B

    move-result-object p0

    return-object p0

    :cond_2b
    :goto_2b
    const-string p0, "alias or encrypt content is null"

    goto :goto_16
.end method

.method public static b(Ljavax/crypto/SecretKey;[B)[B
    .registers 10

    const/4 v0, 0x0

    new-array v1, v0, [B

    const-string v2, "GCMKS"

    if-nez p0, :cond_d

    const-string p0, "Decrypt secret key is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_d
    if-nez p1, :cond_15

    const-string p0, "content is null"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_15
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a()Z

    move-result v3

    if-nez v3, :cond_21

    const-string p0, "sdk version is too low"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_21
    array-length v3, p1

    const/16 v4, 0xc

    if-gt v3, v4, :cond_2c

    const-string p0, "Decrypt source data is invalid."

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_2c
    invoke-static {p1, v4}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v3

    :try_start_30
    const-string v5, "AES/GCM/NoPadding"

    invoke-static {v5}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v5

    new-instance v6, Ljavax/crypto/spec/GCMParameterSpec;

    const/16 v7, 0x80

    invoke-direct {v6, v7, v3}, Ljavax/crypto/spec/GCMParameterSpec;-><init>(I[B)V

    const/4 v3, 0x2

    invoke-virtual {v5, v3, p0, v6}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    array-length p0, p1

    sub-int/2addr p0, v4

    invoke-virtual {v5, p1, v4, p0}, Ljavax/crypto/Cipher;->doFinal([BII)[B

    move-result-object p0
    :try_end_47
    .catchall {:try_start_30 .. :try_end_47} :catchall_48

    return-object p0

    :catchall_48
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string p0, "decrypt ex:%s"

    invoke-static {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v1
.end method
