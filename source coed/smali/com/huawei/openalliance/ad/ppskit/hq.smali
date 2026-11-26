###### Class com.huawei.openalliance.ad.ppskit.hq (com.huawei.openalliance.ad.ppskit.hq)
.class public Lcom/huawei/openalliance/ad/ppskit/hq;
.super Lcom/huawei/openalliance/ad/ppskit/hp;


# static fields
.field private static final a:Ljava/lang/String; = "AppDayFcRule"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/kl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/hp;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/hq;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Z
    .registers 7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/hq;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->s(Ljava/lang/String;)J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-ltz v4, :cond_17

    const-string p1, "AppDayFcRule"

    const-string v0, "disturb is triggered"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_17
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/hp;->b(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
