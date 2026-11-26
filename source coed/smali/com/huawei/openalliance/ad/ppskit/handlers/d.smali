###### Class com.huawei.openalliance.ad.ppskit.handlers.d (com.huawei.openalliance.ad.ppskit.handlers.d)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/d;
.super Lcom/huawei/openalliance/ad/ppskit/handlers/i;


# static fields
.field private static final c:Ljava/lang/String; = "AdsDao"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    const-string v0, "AdsDao"

    return-object v0
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/ih;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ih;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ih;

    move-result-object v0

    return-object v0
.end method

.method public synthetic c()Lcom/huawei/openalliance/ad/ppskit/if;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/d;->b()Lcom/huawei/openalliance/ad/ppskit/ih;

    move-result-object v0

    return-object v0
.end method
