###### Class ge.b (ge.b)
.class public final Lge/b;
.super Lge/f;


# virtual methods
.method public final b(Lle/f;)Ljava/security/PublicKey;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;,
            Lfe/e$d;
        }
    .end annotation

    invoke-virtual {p1}, Lle/f;->c()Ljava/io/DataInputStream;

    move-result-object v0

    :try_start_4
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v1

    const/16 v2, 0x14

    new-array v2, v2, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v3, Ljava/math/BigInteger;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    mul-int/lit8 v1, v1, 0x8

    add-int/lit8 v1, v1, 0x40

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v5, Ljava/math/BigInteger;

    invoke-direct {v5, v4, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v6, Ljava/math/BigInteger;

    invoke-direct {v6, v4, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    new-array v1, v1, [B

    invoke-virtual {v0, v1}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v0, Ljava/math/BigInteger;

    invoke-direct {v0, v4, v1}, Ljava/math/BigInteger;-><init>(I[B)V
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_37} :catch_4a

    :try_start_37
    iget-object p1, p0, Lge/f;->a:Ljava/security/KeyFactory;

    new-instance v1, Ljava/security/spec/DSAPublicKeySpec;

    invoke-direct {v1, v0, v5, v3, v6}, Ljava/security/spec/DSAPublicKeySpec;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    invoke-virtual {p1, v1}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1
    :try_end_42
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_37 .. :try_end_42} :catch_43

    return-object p1

    :catch_43
    move-exception p1

    new-instance v0, Lfe/e$d;

    invoke-direct {v0, p1}, Lfe/e$d;-><init>(Ljava/security/spec/InvalidKeySpecException;)V

    throw v0

    :catch_4a
    move-exception v0

    new-instance v1, Lfe/e$b;

    iget-object p1, p1, Lle/f;->g:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, v0}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public final c(Lle/s;)[B
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    iget-object p1, p1, Lle/s;->l:[B

    invoke-direct {v1, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_f
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readByte()B

    const/16 v1, 0x14

    new-array v2, v1, [B

    invoke-virtual {v0, v2}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v3, 0x0

    aget-byte v4, v2, v3

    const/16 v5, 0x15

    if-nez v4, :cond_2f

    const/4 v4, 0x0

    :goto_21
    if-ge v4, v1, :cond_2c

    aget-byte v6, v2, v4

    if-nez v6, :cond_2c

    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    :catch_2a
    move-exception v0

    goto :goto_91

    :cond_2c
    rsub-int/lit8 v6, v4, 0x14

    goto :goto_38

    :cond_2f
    if-gez v4, :cond_35

    const/4 v4, 0x0

    const/16 v6, 0x15

    goto :goto_38

    :cond_35
    const/4 v4, 0x0

    const/16 v6, 0x14

    :goto_38
    new-array v7, v1, [B

    invoke-virtual {v0, v7}, Ljava/io/DataInputStream;->readFully([B)V

    aget-byte v0, v7, v3

    if-nez v0, :cond_4e

    const/4 v0, 0x0

    :goto_42
    if-ge v0, v1, :cond_4b

    aget-byte v5, v7, v0

    if-nez v5, :cond_4b

    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    :cond_4b
    rsub-int/lit8 v5, v0, 0x14

    goto :goto_55

    :cond_4e
    if-gez v0, :cond_52

    const/4 v0, 0x0

    goto :goto_55

    :cond_52
    const/4 v0, 0x0

    const/16 v5, 0x14

    :goto_55
    new-instance v8, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v8}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v9, Ljava/io/DataOutputStream;

    invoke-direct {v9, v8}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    const/16 v10, 0x30

    invoke-virtual {v9, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int v10, v6, v5

    add-int/lit8 v10, v10, 0x4

    invoke-virtual {v9, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v9, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    if-le v6, v1, :cond_77

    invoke-virtual {v9, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    :cond_77
    rsub-int/lit8 v6, v4, 0x14

    invoke-virtual {v9, v2, v4, v6}, Ljava/io/DataOutputStream;->write([BII)V

    invoke-virtual {v9, v10}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v9, v5}, Ljava/io/DataOutputStream;->writeByte(I)V

    if-le v5, v1, :cond_87

    invoke-virtual {v9, v3}, Ljava/io/DataOutputStream;->writeByte(I)V

    :cond_87
    rsub-int/lit8 v1, v0, 0x14

    invoke-virtual {v9, v7, v0, v1}, Ljava/io/DataOutputStream;->write([BII)V
    :try_end_8c
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_8c} :catch_2a

    invoke-virtual {v8}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :goto_91
    new-instance v1, Lfe/e$b;

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, v0}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

    throw v1
.end method
