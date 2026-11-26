###### Class com.huawei.openalliance.ad.ppskit.wx (com.huawei.openalliance.ad.ppskit.wx)
.class public Lcom/huawei/openalliance/ad/ppskit/wx;
.super Lcom/huawei/openalliance/ad/ppskit/wq;


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/wy;

.field private c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wq;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/wo;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/wo;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wx;->b:Lcom/huawei/openalliance/ad/ppskit/wy;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/wx;->c:I

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/wx;->c:I

    return v0
.end method

.method public a(Ljava/lang/String;)J
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wq;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wx;->b:Lcom/huawei/openalliance/ad/ppskit/wy;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/wy;->b(Ljava/lang/String;)V

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wx;->b:Lcom/huawei/openalliance/ad/ppskit/wy;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/wy;->a(Ljava/lang/String;)V

    return-void
.end method
