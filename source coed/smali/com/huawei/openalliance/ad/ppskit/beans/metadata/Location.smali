###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Location (com.huawei.openalliance.ad.ppskit.beans.metadata.Location)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
.super Ljava/lang/Object;


# instance fields
.field private clctSource:I

.field private clctTime:Ljava/lang/Long;

.field private lastfix:Ljava/lang/Integer;

.field private latitude:Ljava/lang/Double;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "lat"
    .end annotation
.end field

.field private locationSwitches:Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/f;
    .end annotation
.end field

.field private longitude:Ljava/lang/Double;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/d;
        a = "lon"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/Double;Ljava/lang/Double;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->a(Ljava/lang/Double;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->b(Ljava/lang/Double;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->longitude:Ljava/lang/Double;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->longitude:Ljava/lang/Double;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->latitude:Ljava/lang/Double;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->latitude:Ljava/lang/Double;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctSource:I

    iput v1, v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctSource:I

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctSource:I

    return-void
.end method

.method public a(J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v2, v0, p1

    if-ltz v2, :cond_d

    goto :goto_22

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    sub-long/2addr p1, v0

    long-to-float p1, p1

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    :cond_22
    :goto_22
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->locationSwitches:Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    return-void
.end method

.method public a(Ljava/lang/Double;)V
    .registers 3

    const/4 v0, 0x4

    invoke-static {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bw;->a(Ljava/lang/Double;II)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->longitude:Ljava/lang/Double;

    return-void
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    return-void
.end method

.method public b()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->longitude:Ljava/lang/Double;

    return-object v0
.end method

.method public b(Ljava/lang/Double;)V
    .registers 3

    const/4 v0, 0x4

    invoke-static {p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bw;->a(Ljava/lang/Double;II)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->latitude:Ljava/lang/Double;

    return-void
.end method

.method public c()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->latitude:Ljava/lang/Double;

    return-object v0
.end method

.method public d()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    return-object v0
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->clctSource:I

    return v0
.end method

.method public f()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    return-object v0
.end method

.method public g()Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->locationSwitches:Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    return-object v0
.end method

.method public h()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->longitude:Ljava/lang/Double;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->latitude:Ljava/lang/Double;

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method
