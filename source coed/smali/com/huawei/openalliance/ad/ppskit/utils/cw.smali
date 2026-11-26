###### Class com.huawei.openalliance.ad.ppskit.utils.cw (com.huawei.openalliance.ad.ppskit.utils.cw)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/cw;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "RSAPubStore"

.field private static final b:Ljava/lang/String; = "RSAPriStore"

.field private static final c:Ljava/lang/String; = "publicKey"

.field private static final d:Ljava/lang/String; = "privateKey"

.field private static final e:I = 0x40

.field private static final f:I = 0x2710

.field private static final g:I = 0x100

.field private static final h:I = 0x10

.field private static final i:I = 0x10

.field private static final j:I = 0xc00

.field private static final k:I = 0xc00

.field private static final l:Ljava/lang/String; = "SecretUtil"

.field private static final m:[B

.field private static final n:[B

.field private static final o:Ljava/lang/String; = "RSA"

.field private static p:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "[B>;"
        }
    .end annotation
.end field

.field private static q:Ljava/lang/ref/SoftReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/SoftReference<",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->n:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b()[B

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->g(Landroid/content/Context;)[B

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_37

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_37

    :cond_e
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->n:[B

    monitor-enter v0

    :try_start_11
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->b(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_1d

    :try_start_19
    monitor-exit v0

    return-object p0

    :catchall_1b
    move-exception p0

    goto :goto_35

    :catchall_1d
    move-exception p0

    const-string p1, "SecretUtil"

    const-string v2, "decrypt oaid ex: %s"

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object p0, v3, v4

    invoke-static {p1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    monitor-exit v0

    return-object v1

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_19 .. :try_end_36} :catchall_1b

    throw p0

    :cond_37
    :goto_37
    return-object v1
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Z)V
    .registers 4

    if-nez p0, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Ljava/lang/String;Z)V

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_6 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public static a(Ljava/lang/String;)Z
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "CBC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_17

    return v1

    :cond_17
    const-string v0, "LOW"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "MD5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "EXP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "SRP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "DSS"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "PSK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "RC4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "DES"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "TLS_EMPTY_RENEGOTIATION_INFO_SCSV"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "TEA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "SHA0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "MD2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "MD4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "RIPEMD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "DESX"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "DES40"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "RC2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "ANON"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "NULL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_ba

    const-string v0, "TLS_RSA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_b8

    goto :goto_ba

    :cond_b8
    const/4 p0, 0x0

    return p0

    :cond_ba
    :goto_ba
    return v1
.end method

.method public static a()[B
    .registers 1

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(I)[B

    move-result-object v0

    return-object v0
.end method

.method public static a(I)[B
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->d()Ljava/security/SecureRandom;

    move-result-object v0

    new-array p0, p0, [B

    invoke-virtual {v0, p0}, Ljava/security/SecureRandom;->nextBytes([B)V

    return-object p0
.end method

.method public static a(Landroid/content/Context;)[B
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dd;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 4

    const v0, 0x7f1302b0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f1302b1

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Z)[B
    .registers 2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Z)[B

    move-result-object p0

    return-object p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p0

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p2

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a([B[B)[B

    move-result-object p0

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a([B[B)[B

    move-result-object p0

    return-object p0
.end method

.method private static a([B[B)[B
    .registers 8

    array-length v0, p0

    array-length v1, p1

    if-le v0, v1, :cond_5

    goto :goto_8

    :cond_5
    move-object v5, p1

    move-object p1, p0

    move-object p0, v5

    :goto_8
    array-length v0, p0

    array-length v1, p1

    new-array v0, v0, [B

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1a

    aget-byte v3, p1, v2

    aget-byte v4, p0, v2

    xor-int/2addr v3, v4

    int-to-byte v3, v3

    aput-byte v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1a
    :goto_1a
    array-length p1, p0

    if-ge v2, p1, :cond_24

    aget-byte p1, p0, v2

    aput-byte p1, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_24
    return-object v0
.end method

.method public static a([C[B)[B
    .registers 5

    new-instance v0, Ljavax/crypto/spec/PBEKeySpec;

    const/16 v1, 0x2710

    const/16 v2, 0x100

    invoke-direct {v0, p0, p1, v1, v2}, Ljavax/crypto/spec/PBEKeySpec;-><init>([C[BII)V

    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p1, 0x1a

    if-le p0, p1, :cond_16

    const-string p0, "PBKDF2WithHmacSHA256"

    :goto_11
    invoke-static {p0}, Ljavax/crypto/SecretKeyFactory;->getInstance(Ljava/lang/String;)Ljavax/crypto/SecretKeyFactory;

    move-result-object p0

    goto :goto_19

    :cond_16
    const-string p0, "PBKDF2WithHmacSHA1"

    goto :goto_11

    :goto_19
    invoke-virtual {p0, v0}, Ljavax/crypto/SecretKeyFactory;->generateSecret(Ljava/security/spec/KeySpec;)Ljavax/crypto/SecretKey;

    move-result-object p0

    invoke-interface {p0}, Ljava/security/Key;->getEncoded()[B

    move-result-object p0

    return-object p0
.end method

.method private static b(I)Ljava/lang/String;
    .registers 5

    :try_start_0
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->d()Ljava/security/SecureRandom;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    :goto_a
    if-ge v2, p0, :cond_1c

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_1c
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_21

    return-object p0

    :catchall_21
    move-exception p0

    const-string v0, "SecretUtil"

    const-string v1, "generate aes key1 err:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const-string p0, ""

    return-object p0
.end method

.method public static b(Landroid/content/Context;Z)Ljava/lang/String;
    .registers 3

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Z)Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :catchall_12
    move-exception p0

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_12

    throw p0
.end method

.method public static b(Ljava/lang/String;)Ljava/security/interfaces/RSAPrivateKey;
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p0

    new-instance v0, Ljava/security/spec/PKCS8EncodedKeySpec;

    invoke-direct {v0, p0}, Ljava/security/spec/PKCS8EncodedKeySpec;-><init>([B)V

    const-string p0, "RSA"

    invoke-static {p0}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/security/KeyFactory;->generatePrivate(Ljava/security/spec/KeySpec;)Ljava/security/PrivateKey;

    move-result-object p0

    check-cast p0, Ljava/security/interfaces/RSAPrivateKey;
    :try_end_15
    .catchall {:try_start_0 .. :try_end_15} :catchall_16

    return-object p0

    :catchall_16
    move-exception p0

    const-string v0, "SecretUtil"

    const-string v1, "loadPrivateKeyByStr "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static b()[B
    .registers 1

    const/16 v0, 0x10

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(I)[B

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/content/Context;)[B
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Z)[B

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 5

    :try_start_0
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->b(Ljava/lang/String;)[B

    move-result-object p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p0

    :catchall_9
    move-exception v0

    const-string v1, "SecretUtil"

    const-string v2, "getWorkKeyBytes "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->d(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1d

    :goto_16
    invoke-static {p0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2d

    :catchall_1b
    move-exception p0

    goto :goto_2f

    :cond_1d
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->g(Landroid/content/Context;)[B

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_16

    :cond_2c
    move-object p0, v2

    :goto_2d
    monitor-exit v0

    return-object p0

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_8 .. :try_end_30} :catchall_1b

    throw p0
.end method

.method public static c(Ljava/lang/String;)Ljava/security/interfaces/RSAPublicKey;
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p0

    array-length v1, p0

    if-nez v1, :cond_9

    return-object v0

    :cond_9
    const-string v1, "RSA"

    invoke-static {v1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object v1

    new-instance v2, Ljava/security/spec/X509EncodedKeySpec;

    invoke-direct {v2, p0}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    invoke-virtual {v1, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p0

    check-cast p0, Ljava/security/interfaces/RSAPublicKey;
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1b

    return-object p0

    :catchall_1b
    move-exception p0

    const-string v1, "SecretUtil"

    const-string v2, "load public key err:"

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static c(I)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/security/Key;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    const/16 v1, 0xc00

    const-string v2, "SecretUtil"

    if-ge p0, v1, :cond_12

    const-string p0, "generateRSAKeyPair: key length is too short"

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_12
    :try_start_12
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->d()Ljava/security/SecureRandom;

    move-result-object v1

    const-string v3, "RSA"

    invoke-static {v3}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    move-result-object v3

    invoke-virtual {v3, p0, v1}, Ljava/security/KeyPairGenerator;->initialize(ILjava/security/SecureRandom;)V

    invoke-virtual {v3}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    move-result-object p0

    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v1

    invoke-virtual {p0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object p0

    const-string v3, "publicKey"

    invoke-virtual {v0, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "privateKey"

    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_12 .. :try_end_35} :catchall_36

    return-object v0

    :catchall_36
    move-exception p0

    const-string v1, "generateRSAKeyPair error:"

    invoke-static {v1, v2, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->e()Ljava/util/Map;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 p0, 0x0

    return-object p0

    :cond_8
    const-string v1, "RSAPubStore"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "RSAPriStore"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->g(Landroid/content/Context;)[B

    move-result-object p0

    invoke-static {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->c(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->d(Ljava/lang/String;)V

    return-object v0
.end method

.method public static c()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->p:Ljava/lang/ref/SoftReference;

    return-void
.end method

.method public static c(Landroid/content/Context;)[B
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->p:Ljava/lang/ref/SoftReference;

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_11

    :catchall_e
    move-exception p0

    goto :goto_22

    :cond_10
    const/4 v1, 0x0

    :goto_11
    if-nez v1, :cond_20

    const-string v1, "get_a_book"

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    new-instance p0, Ljava/lang/ref/SoftReference;

    invoke-direct {p0, v1}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->p:Ljava/lang/ref/SoftReference;

    :cond_20
    monitor-exit v0

    return-object v1

    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_e

    throw p0
.end method

.method private static c(Landroid/content/Context;Z)[B
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    if-eqz p1, :cond_15

    :try_start_5
    const-string p1, "op_wk"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->d(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    new-instance p1, Ljava/lang/ref/SoftReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    :goto_10
    sput-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->q:Ljava/lang/ref/SoftReference;

    goto :goto_30

    :catchall_13
    move-exception p0

    goto :goto_32

    :cond_15
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->q:Ljava/lang/ref/SoftReference;

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/ref/SoftReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    if-nez p1, :cond_2f

    const-string p1, "op_wk"

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    new-instance p1, Ljava/lang/ref/SoftReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/SoftReference;-><init>(Ljava/lang/Object;)V

    goto :goto_10

    :cond_2f
    move-object p0, p1

    :goto_30
    monitor-exit v0

    return-object p0

    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_5 .. :try_end_33} :catchall_13

    throw p0
.end method

.method private static d()Ljava/security/SecureRandom;
    .registers 3

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_b

    invoke-static {}, Ljava/security/SecureRandom;->getInstanceStrong()Ljava/security/SecureRandom;

    move-result-object v0

    goto :goto_29

    :cond_b
    const-string v0, "SHA1PRNG"

    invoke-static {v0}, Ljava/security/SecureRandom;->getInstance(Ljava/lang/String;)Ljava/security/SecureRandom;

    move-result-object v0
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_29

    :catch_12
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "SecretUtil"

    const-string v2, "getInstanceStrong, exception: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v0, 0x0

    :goto_29
    if-nez v0, :cond_30

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    :cond_30
    return-object v0
.end method

.method public static d(Landroid/content/Context;)Ljava/security/interfaces/RSAPrivateKey;
    .registers 5

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->b()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_20

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "RSAPriStore"

    :goto_17
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_35

    :catchall_1e
    move-exception p0

    goto :goto_3e

    :cond_20
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->g(Landroid/content/Context;)[B

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "RSAPriStore"

    goto :goto_17

    :cond_35
    :goto_35
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Ljava/lang/String;)Ljava/security/interfaces/RSAPrivateKey;

    move-result-object p0

    monitor-exit v0

    return-object p0

    :goto_3e
    monitor-exit v0
    :try_end_3f
    .catchall {:try_start_7 .. :try_end_3f} :catchall_1e

    throw p0
.end method

.method private static d(Landroid/content/Context;Ljava/lang/String;)[B
    .registers 6

    const-string v0, "regenerateWorkKey"

    const-string v1, "SecretUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "regenerate %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static e(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    if-nez p0, :cond_5

    const-string p0, ""

    return-object p0

    :cond_5
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->m:[B

    monitor-enter v0

    :try_start_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->c()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_21

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "RSAPubStore"

    :goto_18
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_2e

    :catchall_1f
    move-exception p0

    goto :goto_33

    :cond_21
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    move-result-object v2

    const-string v3, "RSAPubStore"

    goto :goto_18

    :cond_2e
    :goto_2e
    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V

    monitor-exit v0

    return-object v2

    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_8 .. :try_end_34} :catchall_1f

    throw p0
.end method

.method private static e()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 v0, 0xc00

    :try_start_2
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(I)Ljava/util/Map;

    move-result-object v0

    const-string v1, "publicKey"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/Key;

    const-string v2, "privateKey"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/Key;

    invoke-interface {v1}, Ljava/security/Key;->getEncoded()[B

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string v3, "RSAPubStore"

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "RSAPriStore"

    invoke-virtual {v2, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_35
    .catchall {:try_start_2 .. :try_end_35} :catchall_36

    return-object v2

    :catchall_36
    move-exception v0

    const-string v1, "SecretUtil"

    const-string v2, "generateRSAKeyPair "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    return-object v0
.end method

.method private static f(Landroid/content/Context;)[B
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static g(Landroid/content/Context;)[B
    .registers 3

    const-string v0, "SecretUtil"

    if-nez p0, :cond_8

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0

    :cond_8
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object v1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->f(Landroid/content/Context;)[B

    move-result-object p0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a()Ljava/lang/String;

    move-result-object v1

    :try_start_14
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toCharArray()[C

    move-result-object p0

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a([C[B)[B

    move-result-object p0
    :try_end_24
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_14 .. :try_end_24} :catch_2c
    .catchall {:try_start_14 .. :try_end_24} :catchall_25

    return-object p0

    :catchall_25
    move-exception p0

    const-string v1, "get userRootKey "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_31

    :catch_2c
    const-string p0, "get userRootKey NoSuchAlgorithmException"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_31
    const/4 p0, 0x0

    return-object p0
.end method

.method private static h(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const/16 v0, 0x40

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->b(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_1c
    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cw.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.cw$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->a:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v2

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->A()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v6, v2, v4

    if-eqz v6, :cond_1d

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x240c8400

    cmp-long v4, v0, v2

    if-gez v4, :cond_1d

    return-void

    :cond_1d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->f(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$1;->b:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;)Ljava/util/Map;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cw.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.utils.cw$2)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

.field final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;->a:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$2;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->g(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.cw.a (com.huawei.openalliance.ad.ppskit.utils.cw$a)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Ljava/lang/String; = "get_a_book"

.field private static final b:Ljava/lang/String; = "catch_a_cat"

.field private static final c:Ljava/lang/String; = "drink_coffee"

.field private static final d:Ljava/lang/String; = "eat_cake"

.field private static final e:Ljava/lang/String; = "pub_store_door"

.field private static final f:Ljava/lang/String; = "pub_store_door_ks"

.field private static final g:Ljava/lang/String; = "read_first_chapter"

.field private static final h:Ljava/lang/String; = "watch_movie"

.field private static final i:Ljava/lang/String; = "sing_song"

.field private static final j:Ljava/lang/String; = "aes_work_key1"

.field private static final k:Ljava/lang/String; = "op_wk"

.field private static final l:Ljava/lang/String; = "worklifebalance"

.field private static final p:[B

.field private static q:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;


# instance fields
.field private final m:[B

.field private final n:[B

.field private final o:[B

.field private r:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->p:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->n:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->o:[B

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/q;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;-><init>(Landroid/content/Context;)V

    const-string v1, "hiad_sp_story_book_file"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/q;->a(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->p:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->q:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->q:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->q:Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private i()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    const-string v1, "hiad_sp_story_book_file"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private j()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    const-string v1, "hiad_sp_bed_rock_file"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private k()Landroid/content/SharedPreferences;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    const-string v1, "hiad_sp_red_stone_file"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "catch_a_cat"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1e

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->a()[B

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->b(Ljava/lang/String;)V

    goto :goto_1e

    :catchall_1c
    move-exception v1

    goto :goto_20

    :cond_1e
    :goto_1e
    monitor-exit v0

    return-object v1

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1c

    throw v1
.end method

.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->n:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->j()Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_e
    move-exception p1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw p1
.end method

.method public a(Z)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz p1, :cond_e

    const-string p1, "sing_song"

    goto :goto_10

    :catchall_c
    move-exception p1

    goto :goto_17

    :cond_e
    const-string p1, "watch_movie"

    :goto_10
    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_c

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ApplySharedPref"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->n:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->j()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw p1
.end method

.method public a(Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-eqz p2, :cond_12

    const-string p2, "sing_song"

    goto :goto_14

    :catchall_10
    move-exception p1

    goto :goto_1d

    :cond_12
    const-string p2, "watch_movie"

    :goto_14
    invoke-interface {v1, p2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_10

    throw p1
.end method

.method public b()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "drink_coffee"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public b(Ljava/lang/String;)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "ApplySharedPref"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "catch_a_cat"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public c()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "eat_cake"

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public c(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "drink_coffee"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public d()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "pub_store_door"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public d(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "eat_cake"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public e()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "pub_store_door_ks"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public e(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pub_store_door"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public f()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "aes_work_key1"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public f(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "pub_store_door_ks"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public g()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->o:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->k()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "read_first_chapter"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_19

    :goto_15
    monitor-exit v0

    return-object v1

    :catchall_17
    move-exception v1

    goto :goto_24

    :cond_19
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v1

    goto :goto_15

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_17

    throw v1
.end method

.method public g(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "aes_work_key1"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public h()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "worklifebalance"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1b

    const-string v1, ""

    :goto_17
    monitor-exit v0

    return-object v1

    :catchall_19
    move-exception v1

    goto :goto_26

    :cond_1b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->b(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object v1

    goto :goto_17

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_19

    throw v1
.end method

.method public h(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->o:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->k()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    const-string v3, "read_first_chapter"

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_20
    move-exception p1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_3 .. :try_end_22} :catchall_20

    throw p1
.end method

.method public i(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->m:[B

    monitor-enter v0

    :try_start_3
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->i()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/cw$a;->r:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v2

    const-string v3, "SecretUtil"

    const-string v4, "put dpch"

    invoke-static {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "worklifebalance"

    invoke-static {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/j;->a(Ljava/lang/String;[B)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    monitor-exit v0

    return-void

    :catchall_27
    move-exception p1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_27

    throw p1
.end method
