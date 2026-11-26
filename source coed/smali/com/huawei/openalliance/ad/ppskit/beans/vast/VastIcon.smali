###### Class com.huawei.openalliance.ad.ppskit.beans.vast.VastIcon (com.huawei.openalliance.ad.ppskit.beans.vast.VastIcon)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;
.super Ljava/lang/Object;


# instance fields
.field private height:I

.field private htmlResource:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private iconIframRes:Ljava/lang/String;
    .annotation runtime Lcom/huawei/openalliance/ad/ppskit/annotations/a;
    .end annotation
.end field

.field private program:Ljava/lang/String;

.field private staticResource:Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

.field private width:I

.field private xPos:Ljava/lang/String;

.field private yPos:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->program:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->height:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->staticResource:Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->program:Ljava/lang/String;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->height:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->width:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->xPos:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->width:I

    return v0
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->yPos:Ljava/lang/String;

    return-void
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->xPos:Ljava/lang/String;

    return-object v0
.end method

.method public d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->iconIframRes:Ljava/lang/String;

    return-void
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->yPos:Ljava/lang/String;

    return-object v0
.end method

.method public e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->htmlResource:Ljava/lang/String;

    return-void
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->staticResource:Lcom/huawei/openalliance/ad/ppskit/beans/vast/StaticResource;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->iconIframRes:Ljava/lang/String;

    return-object v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastIcon;->htmlResource:Ljava/lang/String;

    return-object v0
.end method
