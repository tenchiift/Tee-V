###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.ReduceDisturbRule (com.huawei.openalliance.ad.ppskit.beans.metadata.ReduceDisturbRule)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;
.super Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;


# static fields
.field private static final TAG:Ljava/lang/String; = "ReduceDisturbRule"


# instance fields
.field private ruleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;",
            ">;"
        }
    .end annotation
.end field

.field private timeStamp:J


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/base/RspBean;-><init>()V

    return-void
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;->timeStamp:J

    return-wide v0
.end method

.method public a(J)V
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;->timeStamp:J

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;->ruleList:Ljava/util/List;

    return-void
.end method

.method public b()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Rule;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ReduceDisturbRule;->ruleList:Ljava/util/List;

    return-object v0
.end method
