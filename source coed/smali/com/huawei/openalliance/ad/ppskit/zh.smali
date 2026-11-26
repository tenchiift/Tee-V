###### Class com.huawei.openalliance.ad.ppskit.zh (com.huawei.openalliance.ad.ppskit.zh)
.class public Lcom/huawei/openalliance/ad/ppskit/zh;
.super Ljava/lang/Object;


# static fields
.field private static final a:Lcom/huawei/openalliance/ad/ppskit/qe;

.field private static final b:Ljava/lang/String; = "RewardOmProxy"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ps;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ps;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()V
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/ra;->a:Lcom/huawei/openalliance/ad/ppskit/ra;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/qz;->a(Lcom/huawei/openalliance/ad/ppskit/ra;)V

    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Landroid/content/Context;)V
    .registers 5

    const-string v0, "RewardOmProxy"

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ah()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_21

    :cond_b
    const-string v1, "init om"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    const/4 v1, 0x1

    invoke-interface {v0, p2, p1, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/qe;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/pp;Z)V

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->b()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardVideoView()Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/zh;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V

    return-void

    :cond_21
    :goto_21
    const-string p0, "there is no reward ad or om is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;)V
    .registers 2

    if-eqz p0, :cond_7

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardVideoView;->a(Lcom/huawei/openalliance/ad/ppskit/qe;)V

    :cond_7
    return-void
.end method

.method public static b()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qu;->g()V

    return-void
.end method

.method public static c()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qe;->a()V

    return-void
.end method

.method public static d()V
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/zh;->a:Lcom/huawei/openalliance/ad/ppskit/qe;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qz;->l()V

    return-void
.end method
