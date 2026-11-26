###### Class com.huawei.openalliance.ad.ppskit.uv (com.huawei.openalliance.ad.ppskit.uv)
.class public Lcom/huawei/openalliance/ad/ppskit/uv;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/inter/listeners/e;


# static fields
.field private static final a:Ljava/lang/String; = "WebEventReporter"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private c:Lcom/huawei/openalliance/ad/ppskit/ti;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p2

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "WebEventReporter"

    const-string v1, "onWebOpen"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->j()V

    return-void
.end method

.method public a(I)V
    .registers 2

    return-void
.end method

.method public a(IJ)V
    .registers 6

    const-string v0, "WebEventReporter"

    const-string v1, "onWebClose"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ti;->a(IJ)V

    return-void
.end method

.method public b()V
    .registers 3

    const-string v0, "WebEventReporter"

    const-string v1, "onWebloadFinish"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/uv;->c:Lcom/huawei/openalliance/ad/ppskit/ti;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ti;->k()V

    return-void
.end method
