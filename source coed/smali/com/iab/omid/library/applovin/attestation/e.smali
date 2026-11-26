###### Class com.iab.omid.library.applovin.attestation.e (com.iab.omid.library.applovin.attestation.e)
.class public final Lcom/iab/omid/library/applovin/attestation/e;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/iab/omid/library/applovin/attestation/d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/iab/omid/library/applovin/attestation/d;

    invoke-direct {v0}, Lcom/iab/omid/library/applovin/attestation/d;-><init>()V

    sput-object v0, Lcom/iab/omid/library/applovin/attestation/e;->a:Lcom/iab/omid/library/applovin/attestation/d;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lcom/iab/omid/library/applovin/attestation/a;)V
    .registers 6

    const-string v0, "Failed to create mechanism: "

    const-string v1, "Mechanism not supported on this device: "

    if-nez p0, :cond_e

    :try_start_6
    const-string p0, "Attestation failed: Application Context cannot be null"

    :goto_8
    invoke-static {p0}, Lcom/iab/omid/library/applovin/utils/d;->b(Ljava/lang/String;)V

    return-void

    :catch_c
    move-exception p0

    goto :goto_46

    :cond_e
    if-eqz p1, :cond_43

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1b

    goto :goto_43

    :cond_1b
    if-nez p2, :cond_20

    const-string p0, "Attestation failed: Attestation arguments cannot be null"

    goto :goto_8

    :cond_20
    invoke-static {p0}, Lcom/iab/omid/library/applovin/attestation/c;->a(Landroid/content/Context;)Lcom/iab/omid/library/applovin/attestation/c;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/iab/omid/library/applovin/attestation/c;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2f

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3f

    :cond_2f
    sget-object v1, Lcom/iab/omid/library/applovin/attestation/e;->a:Lcom/iab/omid/library/applovin/attestation/d;

    invoke-virtual {v1, p1, p0}, Lcom/iab/omid/library/applovin/attestation/d;->a(Ljava/lang/String;Landroid/content/Context;)Lcom/iab/omid/library/applovin/attestation/b;

    move-result-object p0

    if-eqz p0, :cond_3b

    invoke-interface {p0, p2}, Lcom/iab/omid/library/applovin/attestation/b;->a(Lcom/iab/omid/library/applovin/attestation/a;)V

    return-void

    :cond_3b
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_3f
    invoke-static {p0}, Lcom/iab/omid/library/applovin/utils/d;->d(Ljava/lang/String;)V

    return-void

    :cond_43
    :goto_43
    const-string p0, "Attestation failed: Mechanism name cannot be null or empty"
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_45} :catch_c

    goto :goto_8

    :goto_46
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error during attestation with mechanism: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lcom/iab/omid/library/applovin/utils/d;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method
