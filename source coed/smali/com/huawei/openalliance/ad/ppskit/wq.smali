###### Class com.huawei.openalliance.ad.ppskit.wq (com.huawei.openalliance.ad.ppskit.wq)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/wq;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/wz;


# instance fields
.field protected a:Landroid/content/Context;

.field private b:Lcom/huawei/openalliance/ad/ppskit/kb;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wq;->a:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/r;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/r;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wq;->b:Lcom/huawei/openalliance/ad/ppskit/kb;

    return-void
.end method

.method private a(J)V
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    sub-long/2addr v0, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wq;->b:Lcom/huawei/openalliance/ad/ppskit/kb;

    invoke-interface {p0}, Lcom/huawei/openalliance/ad/ppskit/wz;->a()I

    move-result p2

    invoke-interface {p1, v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/kb;->a(JI)V

    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public d(Ljava/lang/String;)V
    .registers 4

    invoke-interface {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/wz;->a(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/wq;->a(J)V

    return-void
.end method
