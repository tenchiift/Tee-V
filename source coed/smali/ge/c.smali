###### Class ge.c (ge.c)
.class public abstract Lge/c;
.super Lge/f;


# instance fields
.field public final c:Ljava/security/spec/ECParameterSpec;

.field public final d:I


# direct methods
.method public constructor <init>([Ljava/math/BigInteger;ILjava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    new-instance v0, Ljava/security/spec/ECParameterSpec;

    new-instance v1, Ljava/security/spec/EllipticCurve;

    new-instance v2, Ljava/security/spec/ECFieldFp;

    const/4 v3, 0x0

    aget-object v3, p1, v3

    invoke-direct {v2, v3}, Ljava/security/spec/ECFieldFp;-><init>(Ljava/math/BigInteger;)V

    const/4 v3, 0x1

    aget-object v4, p1, v3

    const/4 v5, 0x2

    aget-object v5, p1, v5

    invoke-direct {v1, v2, v4, v5}, Ljava/security/spec/EllipticCurve;-><init>(Ljava/security/spec/ECField;Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    new-instance v2, Ljava/security/spec/ECPoint;

    const/4 v4, 0x3

    aget-object v4, p1, v4

    const/4 v5, 0x4

    aget-object v5, p1, v5

    invoke-direct {v2, v4, v5}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    const/4 v4, 0x5

    aget-object p1, p1, v4

    invoke-direct {v0, v1, v2, p1, v3}, Ljava/security/spec/ECParameterSpec;-><init>(Ljava/security/spec/EllipticCurve;Ljava/security/spec/ECPoint;Ljava/math/BigInteger;I)V

    const-string p1, "EC"

    invoke-direct {p0, p1, p3}, Lge/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput p2, p0, Lge/c;->d:I

    iput-object v0, p0, Lge/c;->c:Ljava/security/spec/ECParameterSpec;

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

    iget v0, p0, Lge/c;->d:I

    invoke-virtual {p1}, Lle/f;->c()Ljava/io/DataInputStream;

    move-result-object v1

    :try_start_6
    new-array v2, v0, [B

    invoke-virtual {v1, v2}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v3, Ljava/math/BigInteger;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    new-array v0, v0, [B

    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V

    new-instance v1, Ljava/math/BigInteger;

    invoke-direct {v1, v4, v0}, Ljava/math/BigInteger;-><init>(I[B)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1b} :catch_35

    :try_start_1b
    iget-object p1, p0, Lge/f;->a:Ljava/security/KeyFactory;

    new-instance v0, Ljava/security/spec/ECPublicKeySpec;

    new-instance v2, Ljava/security/spec/ECPoint;

    invoke-direct {v2, v3, v1}, Ljava/security/spec/ECPoint;-><init>(Ljava/math/BigInteger;Ljava/math/BigInteger;)V

    iget-object v1, p0, Lge/c;->c:Ljava/security/spec/ECParameterSpec;

    invoke-direct {v0, v2, v1}, Ljava/security/spec/ECPublicKeySpec;-><init>(Ljava/security/spec/ECPoint;Ljava/security/spec/ECParameterSpec;)V

    invoke-virtual {p1, v0}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    move-result-object p1
    :try_end_2d
    .catch Ljava/security/spec/InvalidKeySpecException; {:try_start_1b .. :try_end_2d} :catch_2e

    return-object p1

    :catch_2e
    move-exception p1

    new-instance v0, Lfe/e$d;

    invoke-direct {v0, p1}, Lfe/e$d;-><init>(Ljava/security/spec/InvalidKeySpecException;)V

    throw v0

    :catch_35
    move-exception v0

    new-instance v1, Lfe/e$b;

    iget-object p1, p1, Lle/f;->g:[B

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, v0}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

.method public final c(Lle/s;)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;
        }
    .end annotation

    iget v0, p0, Lge/c;->d:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/io/DataInputStream;

    new-instance v2, Ljava/io/ByteArrayInputStream;

    iget-object p1, p1, Lle/s;->l:[B

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v1, v2}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    new-instance v3, Ljava/io/DataOutputStream;

    invoke-direct {v3, v2}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    :try_start_1b
    new-array v4, v0, [B

    invoke-virtual {v1, v4}, Ljava/io/DataInputStream;->readFully([B)V

    const/4 v5, 0x0

    aget-byte v6, v4, v5

    if-gez v6, :cond_28

    add-int/lit8 v6, v0, 0x1

    goto :goto_29

    :cond_28
    move v6, v0

    :goto_29
    new-array v7, v0, [B

    invoke-virtual {v1, v7}, Ljava/io/DataInputStream;->readFully([B)V

    aget-byte v1, v7, v5

    if-gez v1, :cond_35

    add-int/lit8 v1, v0, 0x1

    goto :goto_36

    :cond_35
    move v1, v0

    :goto_36
    const/16 v8, 0x30

    invoke-virtual {v3, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    add-int v8, v6, v1

    add-int/lit8 v8, v8, 0x4

    invoke-virtual {v3, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    const/4 v8, 0x2

    invoke-virtual {v3, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3, v6}, Ljava/io/DataOutputStream;->writeByte(I)V

    if-le v6, v0, :cond_51

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeByte(I)V

    goto :goto_51

    :catch_4f
    move-exception v0

    goto :goto_67

    :cond_51
    :goto_51
    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    invoke-virtual {v3, v8}, Ljava/io/DataOutputStream;->writeByte(I)V

    invoke-virtual {v3, v1}, Ljava/io/DataOutputStream;->writeByte(I)V

    if-le v1, v0, :cond_5f

    invoke-virtual {v3, v5}, Ljava/io/DataOutputStream;->writeByte(I)V

    :cond_5f
    invoke-virtual {v3, v7}, Ljava/io/OutputStream;->write([B)V
    :try_end_62
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_62} :catch_4f

    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    return-object p1

    :goto_67
    new-instance v1, Lfe/e$b;

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    invoke-direct {v1, v0}, Lfe/e$b;-><init>(Ljava/io/IOException;)V

    throw v1
.end method

###### Class ge.c.a (ge.c$a)
.class public final Lge/c$a;
.super Lge/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final e:[Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "FFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFF"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v1, Ljava/math/BigInteger;

    const-string v3, "FFFFFFFF00000001000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFC"

    invoke-direct {v1, v3, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "5AC635D8AA3A93E7B3EBBD55769886BC651D06B0CC53B0F63BCE3C3E27D2604B"

    invoke-direct {v3, v4, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v4, Ljava/math/BigInteger;

    const-string v5, "6B17D1F2E12C4247F8BCE6E563A440F277037D812DEB33A0F4A13945D898C296"

    invoke-direct {v4, v5, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v5, Ljava/math/BigInteger;

    const-string v6, "4FE342E2FE1A7F9B8EE7EB4A7C0F9E162BCE33576B315ECECBB6406837BF51F5"

    invoke-direct {v5, v6, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v6, Ljava/math/BigInteger;

    const-string v7, "FFFFFFFF00000000FFFFFFFFFFFFFFFFBCE6FAADA7179E84F3B9CAC2FC632551"

    invoke-direct {v6, v7, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/math/BigInteger;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v4, v2, v0

    const/4 v0, 0x4

    aput-object v5, v2, v0

    const/4 v0, 0x5

    aput-object v6, v2, v0

    sput-object v2, Lge/c$a;->e:[Ljava/math/BigInteger;

    return-void
.end method

###### Class ge.c.b (ge.c$b)
.class public final Lge/c$b;
.super Lge/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field public static final e:[Ljava/math/BigInteger;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Ljava/math/BigInteger;

    const-string v1, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFF"

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v1, Ljava/math/BigInteger;

    const-string v3, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFFFFFFFF0000000000000000FFFFFFFC"

    invoke-direct {v1, v3, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v3, Ljava/math/BigInteger;

    const-string v4, "B3312FA7E23EE7E4988E056BE3F82D19181D9C6EFE8141120314088F5013875AC656398D8A2ED19D2A85C8EDD3EC2AEF"

    invoke-direct {v3, v4, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v4, Ljava/math/BigInteger;

    const-string v5, "AA87CA22BE8B05378EB1C71EF320AD746E1D3B628BA79B9859F741E082542A385502F25DBF55296C3A545E3872760AB7"

    invoke-direct {v4, v5, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v5, Ljava/math/BigInteger;

    const-string v6, "3617DE4A96262C6F5D9E98BF9292DC29F8F41DBD289A147CE9DA3113B5F0B8C00A60B1CE1D7E819D7A431D7C90EA0E5F"

    invoke-direct {v5, v6, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    new-instance v6, Ljava/math/BigInteger;

    const-string v7, "FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC7634D81F4372DDF581A0DB248B0A77AECEC196ACCC52973"

    invoke-direct {v6, v7, v2}, Ljava/math/BigInteger;-><init>(Ljava/lang/String;I)V

    const/4 v2, 0x6

    new-array v2, v2, [Ljava/math/BigInteger;

    const/4 v7, 0x0

    aput-object v0, v2, v7

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v3, v2, v0

    const/4 v0, 0x3

    aput-object v4, v2, v0

    const/4 v0, 0x4

    aput-object v5, v2, v0

    const/4 v0, 0x5

    aput-object v6, v2, v0

    sput-object v2, Lge/c$b;->e:[Ljava/math/BigInteger;

    return-void
.end method
