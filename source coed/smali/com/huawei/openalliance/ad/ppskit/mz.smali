###### Class com.huawei.openalliance.ad.ppskit.mz (com.huawei.openalliance.ad.ppskit.mz)
.class public Lcom/huawei/openalliance/ad/ppskit/mz;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "mz"


# instance fields
.field private b:Ljava/lang/String;

.field private c:Lcom/huawei/openalliance/ad/ppskit/ml;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ml;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/mz;->b:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mz;->c:Lcom/huawei/openalliance/ad/ppskit/ml;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/mz;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-static {}, Lcom/huawei/hms/app/CoreApplication;->getCoreBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/mz;->b:Ljava/lang/String;

    invoke-static {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dr;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2e

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/mz;->a:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "check sha256 failed! file path is : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/mz;->c:Lcom/huawei/openalliance/ad/ppskit/ml;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ml;->c(Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_2e
    const/4 p1, 0x1

    return p1
.end method
