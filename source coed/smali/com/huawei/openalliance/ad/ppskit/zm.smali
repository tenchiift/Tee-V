###### Class com.huawei.openalliance.ad.ppskit.zm (com.huawei.openalliance.ad.ppskit.zm)
.class public Lcom/huawei/openalliance/ad/ppskit/zm;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zm;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const v0, 0x7f0a0f60

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    if-ne v0, v1, :cond_10

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zm;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Z)V

    return-void

    :cond_10
    const v0, 0x7f0a0f69

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    if-ne v0, p1, :cond_2c

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zm;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->x()Z

    move-result p1

    if-eqz p1, :cond_27

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zm;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->i()V

    return-void

    :cond_27
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zm;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->h()V

    :cond_2c
    return-void
.end method
