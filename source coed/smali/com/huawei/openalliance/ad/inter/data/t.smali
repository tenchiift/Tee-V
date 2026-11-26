###### Class com.huawei.openalliance.ad.inter.data.t (com.huawei.openalliance.ad.inter.data.t)
.class public Lcom/huawei/openalliance/ad/inter/data/t;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/data/j;


# static fields
.field private static final Code:Ljava/lang/String; = "UnifyAd"


# instance fields
.field private I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

.field private V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

.field private Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->S()Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    return-void
.end method


# virtual methods
.method public Code()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Z()I

    move-result v0

    return v0
.end method

.method public Code(Landroid/content/Context;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/inter/data/t;->V(Landroid/content/Context;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/reward/RewardVerifyConfig;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_16

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getData()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->q(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig;->getUserId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->r(Ljava/lang/String;)V

    :cond_16
    return-void
.end method

.method public D()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public J()Lcom/huawei/hms/ads/reward/RewardVerifyConfig;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_20

    new-instance v0, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;

    invoke-direct {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->as()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->setData(Ljava/lang/String;)Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->at()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->setUserId(Ljava/lang/String;)Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/reward/RewardVerifyConfig$Builder;->build()Lcom/huawei/hms/ads/reward/RewardVerifyConfig;

    move-result-object v0

    return-object v0

    :cond_20
    const/4 v0, 0x0

    return-object v0
.end method

.method public L()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public M()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->k()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/metadata/AdSource;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18
    return-object v1
.end method

.method public N()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->k()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->Code(Ljava/util/List;)Lcom/huawei/openalliance/ad/beans/metadata/AdSource;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/AdSource;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_18
    return-object v1
.end method

.method public P()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aF()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aG()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public R()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aM()I

    move-result v0

    return v0
.end method

.method public T()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->n()Z

    move-result v0

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public V(Landroid/content/Context;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "UnifyAd"

    const-string v0, "context is null not call gotoWhyThisAdPage method"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    return-void
.end method

.method public W()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const-string v0, ""

    return-object v0
.end method

.method public X()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aP()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aO()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    const/4 v0, 0x1

    return v0

    :cond_19
    return v1
.end method

.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public b()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->k()I

    move-result v0

    return v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->a()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->D()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ax;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public e()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->d()J

    move-result-wide v0

    return-wide v0
.end method

.method public f()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_7
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public g()Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->c()J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gez v0, :cond_13

    return v1

    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public h()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ab()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ac()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ad()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    return-object v0
.end method

.method public n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->D()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public s()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->S()J

    move-result-wide v0

    return-wide v0

    :cond_9
    const-wide/16 v0, 0x1f4

    return-wide v0
.end method

.method public t()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->I:Lcom/huawei/openalliance/ad/beans/metadata/MetaData;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/metadata/MetaData;->F()I

    move-result v0

    return v0

    :cond_9
    const/16 v0, 0x32

    return v0
.end method

.method public w()Lcom/huawei/openalliance/ad/inter/data/AppInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->V:Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    if-nez v0, :cond_b

    const/4 v0, 0x0

    return-object v0

    :cond_b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/inter/data/t;->Z:Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    return-object v0
.end method

.method public y()Z
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/t;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->Z(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    const-string v1, "UnifyAd"

    const-string v2, "native ad is not in whiteList, api call event report is not allowed."

    invoke-static {v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_11
    return v0
.end method

.method public z()I
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/t;->V()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/jf;->a(Ljava/lang/String;)I

    move-result v0

    return v0
.end method
