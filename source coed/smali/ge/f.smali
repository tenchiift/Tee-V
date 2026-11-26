###### Class ge.f (ge.f)
.class public abstract Lge/f;
.super Ljava/lang/Object;

# interfaces
.implements Lfe/g;


# instance fields
.field public final a:Ljava/security/KeyFactory;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    move-result-object p1

    iput-object p1, p0, Lge/f;->a:Ljava/security/KeyFactory;

    iput-object p2, p0, Lge/f;->b:Ljava/lang/String;

    invoke-static {p2}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    return-void
.end method


# virtual methods
.method public final a([BLle/s;Lle/f;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e;
        }
    .end annotation

    :try_start_0
    invoke-virtual {p0, p3}, Lge/f;->b(Lle/f;)Ljava/security/PublicKey;

    move-result-object p3

    iget-object v0, p0, Lge/f;->b:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/Signature;->getInstance(Ljava/lang/String;)Ljava/security/Signature;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/security/Signature;->initVerify(Ljava/security/PublicKey;)V

    invoke-virtual {v0, p1}, Ljava/security/Signature;->update([B)V

    invoke-virtual {p0, p2}, Lge/f;->c(Lle/s;)[B

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/security/Signature;->verify([B)Z

    move-result p1
    :try_end_18
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_18} :catch_1f
    .catch Ljava/security/InvalidKeyException; {:try_start_0 .. :try_end_18} :catch_1d
    .catch Ljava/security/SignatureException; {:try_start_0 .. :try_end_18} :catch_1b
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_18} :catch_19

    return p1

    :catch_19
    move-exception p1

    goto :goto_21

    :catch_1b
    move-exception p1

    goto :goto_21

    :catch_1d
    move-exception p1

    goto :goto_21

    :catch_1f
    move-exception p1

    goto :goto_29

    :goto_21
    new-instance p2, Lfe/e;

    const-string p3, "Validating signature failed"

    invoke-direct {p2, p3, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :goto_29
    new-instance p2, Ljava/lang/AssertionError;

    invoke-direct {p2, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p2
.end method

.method public abstract b(Lle/f;)Ljava/security/PublicKey;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;,
            Lfe/e$d;
        }
    .end annotation
.end method

.method public abstract c(Lle/s;)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lfe/e$b;
        }
    .end annotation
.end method
