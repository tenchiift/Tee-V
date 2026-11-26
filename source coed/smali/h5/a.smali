###### Class h5.a (h5.a)
.class public final Lh5/a;
.super Ljava/lang/Object;


# static fields
.field public static final b:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "[B>;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    sput-object v0, Lh5/a;->b:Ljava/util/concurrent/atomic/AtomicReference;

    return-void
.end method

.method public constructor <init>([B)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    :try_start_8
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "keys"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1b
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4f

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "k"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lh5/a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v3, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v3

    const-string v5, "kid"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lh5/a;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    new-instance v4, Lh5/a$a;

    invoke-direct {v4, v2}, Lh5/a$a;-><init>([B)V

    invoke-virtual {v0, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4a
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_4a} :catch_4d

    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    :catch_4d
    move-exception p1

    goto :goto_52

    :cond_4f
    iput-object v0, p0, Lh5/a;->a:Ljava/util/HashMap;

    return-void

    :goto_52
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Failed to parse ClearKey JWK response"

    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method

.method public static a([B)Ljava/lang/String;
    .registers 7

    if-nez p0, :cond_5

    const-string p0, "null"

    return-object p0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v1, :cond_2b

    aget-byte v4, p0, v3

    and-int/lit16 v4, v4, 0xff

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v4, v5, v2

    const-string v4, "%02x"

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_10

    :cond_2b
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Ljava/nio/ByteBuffer;IILjavax/crypto/spec/SecretKeySpec;Ljavax/crypto/spec/IvParameterSpec;IIZ)V
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/GeneralSecurityException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move/from16 v3, p5

    div-int/lit8 v4, p2, 0x10

    if-nez v4, :cond_e

    goto/16 :goto_87

    :cond_e
    const/4 v5, 0x0

    if-eqz p7, :cond_14

    add-int v6, v3, p6

    goto :goto_15

    :cond_14
    const/4 v6, 0x0

    :goto_15
    const-string v7, "AES/CBC/NoPadding"

    invoke-static {v7}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v8

    const/4 v7, 0x2

    if-nez p7, :cond_46

    mul-int/lit8 v4, v4, 0x10

    new-array v3, v4, [B

    invoke-virtual/range {p0 .. p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v3, v5, v4}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v7, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object v6, v3

    move-object/from16 p3, v3

    move/from16 p5, v4

    move-object/from16 p6, v6

    move-object/from16 p2, v8

    const/16 p4, 0x0

    const/16 p7, 0x0

    invoke-virtual/range {p2 .. p7}, Ljavax/crypto/Cipher;->doFinal([BII[BI)I

    move-object/from16 v1, p3

    invoke-virtual/range {p0 .. p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v1, v5, v4}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    return-void

    :cond_46
    mul-int/lit8 v9, v3, 0x10

    new-array v9, v9, [B

    const/4 v14, 0x0

    :goto_4b
    if-ge v14, v4, :cond_87

    rem-int v10, v14, v6

    if-ge v10, v3, :cond_7b

    sub-int v10, v3, v10

    sub-int v11, v4, v14

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v15

    mul-int/lit8 v11, v15, 0x10

    mul-int/lit8 v10, v14, 0x10

    add-int v10, v10, p1

    invoke-virtual {v0, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v9, v5, v11}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    invoke-virtual {v8, v7, v1, v2}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V

    move v12, v10

    const/4 v10, 0x0

    const/4 v13, 0x0

    move/from16 v16, v12

    move-object v12, v9

    move/from16 v7, v16

    invoke-virtual/range {v8 .. v13}, Ljavax/crypto/Cipher;->doFinal([BII[BI)I

    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-virtual {v0, v9, v5, v11}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    add-int/2addr v14, v15

    goto :goto_85

    :cond_7b
    sub-int v7, v6, v10

    sub-int v10, v4, v14

    invoke-static {v7, v10}, Ljava/lang/Math;->min(II)I

    move-result v7

    add-int/2addr v7, v14

    move v14, v7

    :goto_85
    const/4 v7, 0x2

    goto :goto_4b

    :cond_87
    :goto_87
    return-void
.end method

.method public static d(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/16 v0, 0x2d

    const/16 v1, 0x2b

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x5f

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    rem-int/lit8 v0, v0, 0x4

    rsub-int/lit8 v0, v0, 0x4

    rem-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_31

    const/4 v1, 0x2

    if-gt v0, v1, :cond_31

    invoke-static {p0}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "=="

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_31
    return-object p0
.end method


# virtual methods
.method public final b(Ljava/nio/ByteBuffer;Lf5/c;)V
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lh5/b;
        }
    .end annotation

    move-object/from16 v0, p2

    iget-object v1, v0, Lf5/c;->b:[B

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object/from16 v4, p0

    iget-object v5, v4, Lh5/a;->a:Ljava/util/HashMap;

    if-nez v1, :cond_d

    goto :goto_31

    :cond_d
    new-instance v6, Lh5/a$a;

    invoke-direct {v6, v1}, Lh5/a$a;-><init>([B)V

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    if-eqz v1, :cond_1c

    move-object v3, v1

    goto :goto_31

    :cond_1c
    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v1

    if-ne v1, v2, :cond_31

    invoke-virtual {v5}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [B

    :cond_31
    :goto_31
    if-nez v3, :cond_98

    new-instance v1, Lh5/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ClearKey cbcs: no key found for KID "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lf5/c;->b:[B

    invoke-static {v0}, Lh5/a;->a([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " (have "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " key(s): "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_63
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_84

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lh5/a$a;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_7a

    const-string v6, ", "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7a
    iget-object v5, v5, Lh5/a$a;->a:[B

    invoke-static {v5}, Lh5/a;->a([B)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_63

    :cond_84
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_98
    iget-object v1, v0, Lf5/c;->a:[B

    if-eqz v1, :cond_104

    array-length v5, v1

    const/16 v6, 0x10

    const/4 v7, 0x0

    if-ge v5, v6, :cond_a9

    new-array v5, v6, [B

    array-length v6, v1

    invoke-static {v1, v7, v5, v7, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v1, v5

    :cond_a9
    iget v13, v0, Lf5/c;->f:I

    iget v14, v0, Lf5/c;->g:I

    if-gtz v13, :cond_b4

    if-lez v14, :cond_b2

    goto :goto_b4

    :cond_b2
    const/4 v15, 0x0

    goto :goto_b5

    :cond_b4
    :goto_b4
    const/4 v15, 0x1

    :goto_b5
    invoke-virtual/range {p1 .. p1}, Ljava/nio/Buffer;->position()I

    move-result v2

    :try_start_b9
    new-instance v11, Ljavax/crypto/spec/SecretKeySpec;

    const-string v5, "AES"

    invoke-direct {v11, v3, v5}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    new-instance v12, Ljavax/crypto/spec/IvParameterSpec;

    invoke-direct {v12, v1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    const/4 v1, 0x0

    :goto_c6
    iget v3, v0, Lf5/c;->e:I

    if-ge v1, v3, :cond_eb

    iget-object v3, v0, Lf5/c;->c:[I

    if-eqz v3, :cond_d3

    aget v3, v3, v1

    goto :goto_d4

    :catch_d1
    move-exception v0

    goto :goto_ec

    :cond_d3
    const/4 v3, 0x0

    :goto_d4
    iget-object v5, v0, Lf5/c;->d:[I

    if-eqz v5, :cond_dc

    aget v5, v5, v1

    move v10, v5

    goto :goto_dd

    :cond_dc
    const/4 v10, 0x0

    :goto_dd
    add-int v9, v2, v3

    if-lez v10, :cond_e7

    move-object/from16 v8, p1

    invoke-static/range {v8 .. v15}, Lh5/a;->c(Ljava/nio/ByteBuffer;IILjavax/crypto/spec/SecretKeySpec;Ljavax/crypto/spec/IvParameterSpec;IIZ)V
    :try_end_e6
    .catch Ljava/security/GeneralSecurityException; {:try_start_b9 .. :try_end_e6} :catch_d1

    add-int/2addr v9, v10

    :cond_e7
    move v2, v9

    add-int/lit8 v1, v1, 0x1

    goto :goto_c6

    :cond_eb
    return-void

    :goto_ec
    new-instance v1, Lh5/b;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ClearKey cbcs decryption failed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_104
    new-instance v0, Lh5/b;

    const-string v1, "ClearKey cbcs: missing IV"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class h5.a.C0239a (h5.a$a)
.class public final Lh5/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:[B


# direct methods
.method public constructor <init>([B)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh5/a$a;->a:[B

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lh5/a$a;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    check-cast p1, Lh5/a$a;

    iget-object p1, p1, Lh5/a$a;->a:[B

    iget-object v0, p0, Lh5/a$a;->a:[B

    invoke-static {v0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lh5/a$a;->a:[B

    invoke-static {v0}, Ljava/util/Arrays;->hashCode([B)I

    move-result v0

    return v0
.end method
