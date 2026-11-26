###### Class com.huawei.openalliance.ad.ppskit.zj (com.huawei.openalliance.ad.ppskit.zj)
.class public Lcom/huawei/openalliance/ad/ppskit/zj;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ya;


# static fields
.field private static final a:Ljava/lang/String; = "RewardViewADCL"


# instance fields
.field private final b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zj;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/xz;)V
    .registers 8

    const-string v0, "RewardViewADCL"

    if-eqz p1, :cond_3c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_3c

    :cond_b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xz;->e()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const-string v1, "click action: %d"

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v2, :cond_36

    if-eq v2, v3, :cond_23

    goto :goto_35

    :cond_23
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zj;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->o()Z

    move-result p1

    if-eqz p1, :cond_35

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zj;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->setDialogHasShown(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/zj;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->r()V

    :cond_35
    :goto_35
    return-void

    :cond_36
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/zj;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->a(Lcom/huawei/openalliance/ad/ppskit/xz;)V

    return-void

    :cond_3c
    :goto_3c
    const-string p1, "invalid click"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
