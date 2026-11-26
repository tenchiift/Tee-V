###### Class com.huawei.openalliance.ad.ppskit.zi (com.huawei.openalliance.ad.ppskit.zi)
.class public Lcom/huawei/openalliance/ad/ppskit/zi;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/VideoView$f;


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-void
.end method


# virtual methods
.method public b(Z)V
    .registers 2

    if-nez p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->w()Z

    move-result p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->W()Z

    move-result p1

    if-eqz p1, :cond_28

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->p()V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zi;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->e()V

    :cond_28
    return-void
.end method

.method public l()V
    .registers 1

    return-void
.end method
