###### Class com.huawei.openalliance.ad.ppskit.linked.view.d (com.huawei.openalliance.ad.ppskit.linked.view.d)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/d;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedDetailViewControlBridge"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

.field private c:Lcom/huawei/openalliance/ad/ppskit/ll;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/ll;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->setAdLandingData(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1f
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ll;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    return-void
.end method

.method public b()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->c:Lcom/huawei/openalliance/ad/ppskit/ll;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ll;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->P()Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    move-result-object v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    return v1
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    if-eqz v0, :cond_9

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_9
    return-void
.end method

.method public d()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/d;->b:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    return v1
.end method
