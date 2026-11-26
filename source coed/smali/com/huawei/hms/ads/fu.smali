###### Class com.huawei.hms.ads.fu (com.huawei.hms.ads.fu)
.class public Lcom/huawei/hms/ads/fu;
.super Lcom/huawei/hms/ads/fx;


# static fields
.field private static final Code:Ljava/lang/String; = "NativeViewMonitor"


# instance fields
.field private B:Z

.field private C:J

.field private I:J

.field private S:I

.field private V:Lcom/huawei/hms/ads/ft;

.field private Z:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/huawei/hms/ads/ft;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fx;-><init>(Landroid/view/View;)V

    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lcom/huawei/hms/ads/fu;->I:J

    const/16 p1, 0x32

    iput p1, p0, Lcom/huawei/hms/ads/fu;->Z:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fu;->B:Z

    iput-object p2, p0, Lcom/huawei/hms/ads/fu;->V:Lcom/huawei/hms/ads/ft;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/hms/ads/fu;->C:J

    return-void
.end method

.method private B()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fu;->B:Z

    if-eqz v0, :cond_5

    goto :goto_1c

    :cond_5
    const-string v0, "NativeViewMonitor"

    const-string v1, "viewShowStartRecord"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fu;->B:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fu;->C:J

    iget-object v0, p0, Lcom/huawei/hms/ads/fu;->V:Lcom/huawei/hms/ads/ft;

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Lcom/huawei/hms/ads/ft;->a_()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private C()V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fu;->B:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "viewShowEndRecord"

    const-string v1, "NativeViewMonitor"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fu;->B:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/huawei/hms/ads/fu;->C:J

    sub-long/2addr v2, v4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v4

    if-eqz v4, :cond_33

    iget v4, p0, Lcom/huawei/hms/ads/fu;->S:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v0

    const/4 v4, 0x1

    aput-object v5, v6, v4

    const-string v4, "max visible area percentage: %d duration: %d"

    invoke-static {v1, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    iget-object v1, p0, Lcom/huawei/hms/ads/fu;->V:Lcom/huawei/hms/ads/ft;

    if-eqz v1, :cond_3c

    iget v4, p0, Lcom/huawei/hms/ads/fu;->S:I

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/ft;->Code(JI)V

    :cond_3c
    iput v0, p0, Lcom/huawei/hms/ads/fu;->S:I

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fu;->V:Lcom/huawei/hms/ads/ft;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/ft;->I()V

    :cond_7
    return-void
.end method

.method public Code(I)V
    .registers 3

    iget v0, p0, Lcom/huawei/hms/ads/fu;->S:I

    if-le p1, v0, :cond_6

    iput p1, p0, Lcom/huawei/hms/ads/fu;->S:I

    :cond_6
    iget v0, p0, Lcom/huawei/hms/ads/fu;->Z:I

    if-lt p1, v0, :cond_e

    invoke-direct {p0}, Lcom/huawei/hms/ads/fu;->B()V

    return-void

    :cond_e
    invoke-direct {p0}, Lcom/huawei/hms/ads/fu;->C()V

    return-void
.end method

.method public Code(JI)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/fu;->C()V

    iget-object v0, p0, Lcom/huawei/hms/ads/fu;->V:Lcom/huawei/hms/ads/ft;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/ft;->V(JI)V

    :cond_a
    return-void
.end method

.method public Code(J)Z
    .registers 6

    iget-wide v0, p0, Lcom/huawei/hms/ads/fu;->I:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_e

    iget p1, p0, Lcom/huawei/hms/ads/fu;->S:I

    iget p2, p0, Lcom/huawei/hms/ads/fu;->Z:I

    if-lt p1, p2, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/fu;->S:I

    return v0
.end method

.method public V()V
    .registers 3

    const/16 v0, 0x32

    iput v0, p0, Lcom/huawei/hms/ads/fu;->Z:I

    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lcom/huawei/hms/ads/fu;->I:J

    return-void
.end method

.method public V(JI)V
    .registers 4

    iput p3, p0, Lcom/huawei/hms/ads/fu;->Z:I

    iput-wide p1, p0, Lcom/huawei/hms/ads/fu;->I:J

    return-void
.end method

.method public Z()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/hms/ads/fu;->C:J

    return-wide v0
.end method
