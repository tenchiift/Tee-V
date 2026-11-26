###### Class ge.g (ge.g)
.class public final Lge/g;
.super Lge/f;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    const-string v0, "RSA"

    invoke-direct {p0, v0, p1}, Lge/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final b(Lle/f;)Ljava/security/PublicKey;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;,
            Lfe/e$d;
        }
    .end annotation

    iget-object v0, p1, Lle/f;->g:[B

    invoke-virtual {p1}, Lle/f;->c()Ljava/io/DataInputStream;

    move-result-object p1

    :try_start_6
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_15

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedShort()I

    move-result v1

    const/4 v3, 0x3

    goto :goto_16

    :catch_13
    move-exception p1

    goto :goto_40

    :cond_15
    const/4 v3, 0x1

    :goto_16
    new-array v4, v1, [B

    invoke-virtual {p1, v4}, Ljava/io/DataInputStream;->readFully([B)V

    add-int/2addr v3, v1

    new-instance v1, Ljava/math/BigInteger;

    invoke-direct {v1, v2, v4}, Ljava/math/BigInteger;-><init>(I[B)V

    array-length v4, v0

    sub-int/2addr v4, v3

    new-array v3, v4, [B

    invoke-virtual {p1, v3}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance p1, Ljava/math/BigInteger;

    invoke-direct {p1, v2, v3}, Ljava/math/BigInteger;-><init>(I[B)V
    :try_end_2d
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_2d} :catch_13

    :try_start_2d
    iget-object v0, p0, Lge/f;->a:Ljava/security/KeyFactory;

    new-instance v2, Ljava/security/spec/RSAPublicKeySpec;

    invoke-direct {v2, p1, v1}, Ljava/security/spec/RSAPublicKeySpec;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    invoke-virtual {v0, v2}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1
    :try_end_38
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_2d .. :try_end_38} :catch_39

    return-object p1

    :catch_39
    move-exception p1

    new-instance v0, Lfe/e$d;

    invoke-direct {v0, p1}, Lfe/e$d;-><init>(Ljava/security/spec/InvalidKeySpecException;)V

    throw v0

    :goto_40
    new-instance v1, Lfe/e$b;

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, p1}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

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
