###### Class ge.d (ge.d)
.class public final Lge/d;
.super Lge/f;


# static fields
.field public static final c:Ljava/security/spec/ECParameterSpec;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Ljava/security/spec/ECParameterSpec;

    new-instance v1, Ljava/security/spec/EllipticCurve;

    new-instance v2, Ljava/security/spec/ECFieldFp;

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD97"

    const/16 v5, 0x10

    invoke-direct {v3, v4, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3}, Ljava/security/spec/ECFieldFp;-><init>(Ljava/math/BigInteger;)V

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFD94"

    invoke-direct {v3, v4, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v4, Ljava/math/BigInteger;

    const-string v6, "A6"

    invoke-direct {v4, v6, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-direct {v1, v2, v3, v4}, Ljava/security/spec/EllipticCurve;-><init>(Ljava/security/spec/ECField;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    new-instance v2, Ljava/security/spec/ECPoint;

    sget-object v3, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    new-instance v4, Ljava/math/BigInteger;

    const-string v6, "8D91E471E0989CDA27DF505A453F2B7635294F2DDF23E3B122ACC99C9E9F1E14"

    invoke-direct {v4, v6, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    invoke-direct {v2, v3, v4}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF6C611070995AD10045841B09B761B893"

    invoke-direct {v3, v4, v5}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v3, v4}, Ljava/security/spec/ECParameterSpec;-><init>(Ljava/security/spec/EllipticCurve;Ljava/security/spec/ECPoint;Ljava/math/BigInteger;I)V

    sput-object v0, Lge/d;->c:Ljava/security/spec/ECParameterSpec;

    return-void
.end method


# virtual methods
.method public final b(Lle/f;)Ljava/security/PublicKey;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;,
            Lfe/e$d;
        }
    .end annotation

    invoke-virtual {p1}, Lle/f;->c()Ljava/io/DataInputStream;

    move-result-object v0

    const/16 v1, 0x20

    :try_start_6
    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_d
    const/16 v5, 0x10

    if-ge v4, v5, :cond_1e

    rsub-int/lit8 v5, v4, 0x1f

    aget-byte v6, v2, v4

    aget-byte v7, v2, v5

    aput-byte v7, v2, v4

    aput-byte v6, v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_d

    :cond_1e
    new-instance v4, Ljava/math/BigInteger;

    const/4 v6, 0x1

    invoke-direct {v4, v6, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->readFully([B)V

    :goto_29
    if-ge v3, v5, :cond_38

    rsub-int/lit8 v0, v3, 0x1f

    aget-byte v2, v1, v3

    aget-byte v7, v1, v0

    aput-byte v7, v1, v3

    aput-byte v2, v1, v0

    add-int/lit8 v3, v3, 0x1

    goto :goto_29

    :cond_38
    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v6, v1}, Ljava/math/BigInteger;-><init>(I[B)V
    :try_end_3d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_3d} :catch_57

    :try_start_3d
    iget-object p1, p0, Lge/f;->a:Ljava/security/KeyFactory;

    new-instance v1, Ljava/security/spec/ECPublicKeySpec;

    new-instance v2, Ljava/security/spec/ECPoint;

    invoke-direct {v2, v4, v0}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    sget-object v0, Lge/d;->c:Ljava/security/spec/ECParameterSpec;

    invoke-direct {v1, v2, v0}, Ljava/security/spec/ECPublicKeySpec;-><init>(Ljava/security/spec/ECPoint;Ljava/security/spec/ECParameterSpec;)V

    invoke-virtual {p1, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1
    :try_end_4f
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_3d .. :try_end_4f} :catch_50

    return-object p1

    :catch_50
    move-exception p1

    new-instance v0, Lfe/e$d;

    invoke-direct {v0, p1}, Lfe/e$d;-><init>(Ljava/security/spec/InvalidKeySpecException;)V

    throw v0

    :catch_57
    move-exception v0

    new-instance v1, Lfe/e$b;

    iget-object p1, p1, Lle/f;->g:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, v0}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public final c(Lle/s;)[B
    .registers 2

    iget-object p1, p1, Lle/s;->l:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method
