###### Class com.huawei.openalliance.ad.ppskit.nv (com.huawei.openalliance.ad.ppskit.nv)
.class public Lcom/huawei/openalliance/ad/ppskit/nv;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "VideoMonitor"


# instance fields
.field private b:Z

.field private c:Z

.field private d:J

.field private e:J

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->b:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->c:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->d:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->e:J

    const-string v0, "VideoMonitor_"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->f:Ljava/lang/String;

    const-string v1, "onPlayStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->c:Z

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->c:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->e:J

    :cond_1a
    return-void
.end method

.method public b()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->f:Ljava/lang/String;

    const-string v1, "onBufferStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->b:Z

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->b:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->d:J

    :cond_1a
    return-void
.end method

.method public c()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->f:Ljava/lang/String;

    const-string v1, "onVideoEnd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->c:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->b:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->d:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->e:J

    return-void
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->d:J

    return-wide v0
.end method

.method public e()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nv;->e:J

    return-wide v0
.end method
