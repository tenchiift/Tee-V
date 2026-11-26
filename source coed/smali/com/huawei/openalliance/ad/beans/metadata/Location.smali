###### Class com.huawei.openalliance.ad.beans.metadata.Location (com.huawei.openalliance.ad.beans.metadata.Location)
.class public Lcom/huawei/openalliance/ad/beans/metadata/Location;
.super Ljava/lang/Object;


# annotations
.annotation build Lcom/huawei/openalliance/ad/annotations/b;
.end annotation


# instance fields
.field private clctSource:I

.field private clctTime:Ljava/lang/Long;

.field private lastfix:Ljava/lang/Integer;

.field private latitude:Ljava/lang/Double;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/annotations/c;
        Code = "lat"
    .end annotation
.end field

.field private locationSwitches:Lcom/huawei/openalliance/ad/beans/inner/b;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/d;
    .end annotation
.end field

.field private longitude:Ljava/lang/Double;
    .annotation runtime Lcom/huawei/openalliance/ad/annotations/a;
    .end annotation

    .annotation runtime Lcom/huawei/openalliance/ad/annotations/c;
        Code = "lon"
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
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->Code(Ljava/lang/Double;)V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/beans/metadata/Location;->V(Ljava/lang/Double;)V

    return-void
.end method


# virtual methods
.method public B()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    return-object v0
.end method

.method public C()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctSource:I

    return v0
.end method

.method public Code()Lcom/huawei/openalliance/ad/beans/metadata/Location;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/beans/metadata/Location;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->longitude:Ljava/lang/Double;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->longitude:Ljava/lang/Double;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->latitude:Ljava/lang/Double;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->latitude:Ljava/lang/Double;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    iput-object v1, v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    iget v1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctSource:I

    iput v1, v0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctSource:I

    return-object v0
.end method

.method public Code(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctSource:I

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/beans/inner/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->locationSwitches:Lcom/huawei/openalliance/ad/beans/inner/b;

    return-void
.end method

.method public Code(Ljava/lang/Double;)V
    .registers 3

    const/4 v0, 0x4

    invoke-static {p1, v0, v0}, Lcom/huawei/openalliance/ad/utils/aj;->Code(Ljava/lang/Double;II)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->longitude:Ljava/lang/Double;

    return-void
.end method

.method public Code(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->lastfix:Ljava/lang/Integer;

    return-void
.end method

.method public Code(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    return-void
.end method

.method public I()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->latitude:Ljava/lang/Double;

    return-object v0
.end method

.method public S()Lcom/huawei/openalliance/ad/beans/inner/b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->locationSwitches:Lcom/huawei/openalliance/ad/beans/inner/b;

    return-object v0
.end method

.method public V()Ljava/lang/Double;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->longitude:Ljava/lang/Double;

    return-object v0
.end method

.method public V(Ljava/lang/Double;)V
    .registers 3

    const/4 v0, 0x4

    invoke-static {p1, v0, v0}, Lcom/huawei/openalliance/ad/utils/aj;->Code(Ljava/lang/Double;II)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->latitude:Ljava/lang/Double;

    return-void
.end method

.method public Z()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Location;->clctTime:Ljava/lang/Long;

    return-object v0
.end method
