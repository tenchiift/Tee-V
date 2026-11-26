###### Class com.huawei.openalliance.ad.ppskit.utils.az (com.huawei.openalliance.ad.ppskit.utils.az)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/az;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "az"

.field private static final b:Ljava/lang/String; = "HmacSHA256"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "UTF-8"

    const-string v1, "HmacSHA256"

    :try_start_4
    invoke-static {v1}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    move-result-object v2

    new-instance v3, Ljavax/crypto/spec/SecretKeySpec;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-direct {v3, p0, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    invoke-virtual {v2, v3}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljavax/crypto/Mac;->doFinal([B)[B

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ax;->a([B)Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_4 .. :try_end_20} :catch_2e
    .catch Ljava/security/InvalidKeyException; {:try_start_4 .. :try_end_20} :catch_29
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_4 .. :try_end_20} :catch_21

    return-object p0

    :catch_21
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/az;->a:Ljava/lang/String;

    const-string p1, "fail to cipher UnsupportedEncodingException"

    :goto_25
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_33

    :catch_29
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/az;->a:Ljava/lang/String;

    const-string p1, "fail to cipher InvalidKeyException"

    goto :goto_25

    :catch_2e
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/utils/az;->a:Ljava/lang/String;

    const-string p1, "fail to cipher NoSuchAlgorithmException"

    goto :goto_25

    :goto_33
    const/4 p0, 0x0

    return-object p0
.end method
