###### Class com.huawei.hms.ads.fw (com.huawei.hms.ads.fw)
.class public Lcom/huawei/hms/ads/fw;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "VideoMonitor"


# instance fields
.field private B:J

.field private C:Ljava/lang/String;

.field private I:Z

.field private V:Z

.field private Z:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->V:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->I:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->Z:J

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->B:J

    const-string v0, "VideoMonitor_"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/fw;->C:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public B()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/fw;->B:J

    return-wide v0
.end method

.method public Code()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fw;->C:Ljava/lang/String;

    const-string v1, "onPlayStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/hms/ads/fw;->I:Z

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->I:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->B:J

    :cond_1a
    return-void
.end method

.method public I()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fw;->C:Ljava/lang/String;

    const-string v1, "onVideoEnd"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->I:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->V:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->Z:J

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->B:J

    return-void
.end method

.method public V()V
    .registers 3

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/hms/ads/fw;->C:Ljava/lang/String;

    const-string v1, "onBufferStart"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/hms/ads/fw;->V:Z

    if-nez v0, :cond_1a

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fw;->V:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fw;->Z:J

    :cond_1a
    return-void
.end method

.method public Z()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/fw;->Z:J

    return-wide v0
.end method
