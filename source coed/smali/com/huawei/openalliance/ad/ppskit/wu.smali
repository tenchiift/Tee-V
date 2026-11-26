###### Class com.huawei.openalliance.ad.ppskit.wu (com.huawei.openalliance.ad.ppskit.wu)
.class public Lcom/huawei/openalliance/ad/ppskit/wu;
.super Lcom/huawei/openalliance/ad/ppskit/wq;


# instance fields
.field private b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wq;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/wu;->b:I

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/wu;->b:I

    return v0
.end method

.method public a(Ljava/lang/String;)J
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wq;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method
