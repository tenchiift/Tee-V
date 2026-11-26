###### Class ge.a (ge.a)
.class public final Lge/a;
.super Ljava/lang/Object;


# static fields
.field public static final e:Lge/a;


# instance fields
.field public final a:Ljava/util/logging/Logger;

.field public final b:Ljava/util/HashMap;

.field public final c:Ljava/util/HashMap;

.field public final d:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lge/a;

    invoke-direct {v0}, Lge/a;-><init>()V

    sput-object v0, Lge/a;->e:Lge/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 7

    const-string v0, "SHA-1"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-class v1, Lge/a;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v1

    iput-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lge/a;->b:Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lge/a;->c:Ljava/util/HashMap;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lge/a;->d:Ljava/util/HashMap;

    :try_start_26
    sget-object v3, Lae/b$a;->b:Lae/b$a;

    new-instance v4, Lge/e;

    invoke-direct {v4, v0}, Lge/e;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lle/m$a;->a:Lle/m$a;

    new-instance v4, Lge/e;

    invoke-direct {v4, v0}, Lge/e;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3a
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_26 .. :try_end_3a} :catch_147

    :try_start_3a
    sget-object v0, Lae/b$a;->c:Lae/b$a;

    new-instance v2, Lge/e;

    const-string v3, "SHA-256"

    invoke-direct {v2, v3}, Lge/e;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_46
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_3a .. :try_end_46} :catch_13e

    :try_start_46
    sget-object v0, Lae/b$a;->d:Lae/b$a;

    new-instance v2, Lge/e;

    const-string v3, "SHA-384"

    invoke-direct {v2, v3}, Lge/e;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_52
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_46 .. :try_end_52} :catch_53

    goto :goto_5d

    :catch_53
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v3, "Platform does not support SHA-384"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_5d
    :try_start_5d
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->a:Lae/b$b;

    new-instance v2, Lge/g;

    const-string v3, "MD5withRSA"

    invoke-direct {v2, v3}, Lge/g;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6b
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_5d .. :try_end_6b} :catch_6c

    goto :goto_76

    :catch_6c
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    const-string v3, "Platform does not support RSA/MD5"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_76
    :try_start_76
    new-instance v0, Lge/b;

    const-string v1, "SHA1withDSA"

    const-string v2, "DSA"

    invoke-direct {v0, v2, v1}, Lge/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v2, Lae/b$b;->b:Lae/b$b;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v2, Lae/b$b;->d:Lae/b$b;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_8d
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_76 .. :try_end_8d} :catch_8e

    goto :goto_98

    :catch_8e
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v3, "Platform does not support DSA/SHA-1"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_98
    :try_start_98
    new-instance v0, Lge/g;

    const-string v1, "SHA1withRSA"

    invoke-direct {v0, v1}, Lge/g;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v2, Lae/b$b;->c:Lae/b$b;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v2, Lae/b$b;->e:Lae/b$b;

    invoke-virtual {v1, v2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ad
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_98 .. :try_end_ad} :catch_135

    :try_start_ad
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->f:Lae/b$b;

    new-instance v2, Lge/g;

    const-string v3, "SHA256withRSA"

    invoke-direct {v2, v3}, Lge/g;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_bb
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_ad .. :try_end_bb} :catch_bc

    goto :goto_c6

    :catch_bc
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    const-string v3, "Platform does not support RSA/SHA-256"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_c6
    :try_start_c6
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->g:Lae/b$b;

    new-instance v2, Lge/g;

    const-string v3, "SHA512withRSA"

    invoke-direct {v2, v3}, Lge/g;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_d4
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_c6 .. :try_end_d4} :catch_d5

    goto :goto_df

    :catch_d5
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    const-string v3, "Platform does not support RSA/SHA-512"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_df
    :try_start_df
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->h:Lae/b$b;

    new-instance v2, Lge/d;

    const-string v3, "ECGOST3410"

    const-string v4, "GOST3411withECGOST3410"

    invoke-direct {v2, v3, v4}, Lge/f;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_ef
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_df .. :try_end_ef} :catch_f0

    goto :goto_fa

    :catch_f0
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->FINE:Ljava/util/logging/Level;

    const-string v3, "Platform does not support GOST R 34.10-2001"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_fa
    :try_start_fa
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->i:Lae/b$b;

    new-instance v2, Lge/c$a;

    sget-object v3, Lge/c$a;->e:[Ljava/math/BigInteger;

    const-string v4, "SHA256withECDSA"

    const/16 v5, 0x20

    invoke-direct {v2, v3, v5, v4}, Lge/c;-><init>([Ljava/math/BigInteger;ILjava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10c
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_fa .. :try_end_10c} :catch_10d

    goto :goto_117

    :catch_10d
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    const-string v3, "Platform does not support ECDSA/SHA-256"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_117
    :try_start_117
    iget-object v0, p0, Lge/a;->c:Ljava/util/HashMap;

    sget-object v1, Lae/b$b;->j:Lae/b$b;

    new-instance v2, Lge/c$b;

    sget-object v3, Lge/c$b;->e:[Ljava/math/BigInteger;

    const-string v4, "SHA384withECDSA"

    const/16 v5, 0x30

    invoke-direct {v2, v3, v5, v4}, Lge/c;-><init>([Ljava/math/BigInteger;ILjava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_129
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_117 .. :try_end_129} :catch_12a

    goto :goto_134

    :catch_12a
    move-exception v0

    iget-object v1, p0, Lge/a;->a:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->INFO:Ljava/util/logging/Level;

    const-string v3, "Platform does not support ECDSA/SHA-384"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_134
    return-void

    :catch_135
    move-exception v0

    new-instance v1, Lfe/f;

    const-string v2, "Platform does not support RSA/SHA-1"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_13e
    move-exception v0

    new-instance v1, Lfe/f;

    const-string v2, "SHA-256 is mandatory"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :catch_147
    move-exception v0

    new-instance v1, Lfe/f;

    const-string v2, "SHA-1 is mandatory"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
