###### Class com.huawei.openalliance.ad.ppskit.ei (com.huawei.openalliance.ad.ppskit.ei)
.class public Lcom/huawei/openalliance/ad/ppskit/ei;
.super Lcom/huawei/openalliance/ad/ppskit/bp;


# static fields
.field private static final c:Ljava/lang/String; = "CmdReqRewardAd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqRewardAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 21

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    new-instance v1, Lorg/json/JSONObject;

    move-object/from16 v2, p4

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "adSlotParam"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x0

    new-array v4, v11, [Ljava/lang/Class;

    const-class v5, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-static {v2, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;

    new-array v4, v11, [Ljava/lang/Class;

    invoke-static {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;

    if-eqz v2, :cond_36

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->a()J

    move-result-wide v2

    goto :goto_38

    :cond_36
    const-wide/16 v2, 0x0

    :goto_38
    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v4

    if-eqz v4, :cond_50

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v12, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v12, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_50
    new-instance v13, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v13, v8}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/sx;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v4

    const-string v5, "sdk_kit_ipc_start_ts"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    move-object v1, v4

    move-wide v4, v5

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/bp;->b:J

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;JJJ)V

    move-object v14, v1

    invoke-virtual {v13, v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, v9}, Lcom/huawei/openalliance/ad/ppskit/kl;->aH(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_82

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result v0

    if-nez v0, :cond_82

    const/4 v11, 0x1

    const/4 v1, 0x1

    goto :goto_83

    :cond_82
    const/4 v1, 0x0

    :goto_83
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "doRequestAd, isNeedCacheAds "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "CmdReqRewardAd"

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ta;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ei$a;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    move-object/from16 v4, p5

    invoke-direct {v2, v4, v3, v14}, Lcom/huawei/openalliance/ad/ppskit/ei$a;-><init>(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    invoke-direct {v0, v8, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ta;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;Z)V

    invoke-virtual {v0, v10}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const/4 v4, 0x7

    move-object v2, v9

    invoke-virtual/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(ZLjava/lang/String;Ljava/util/List;IJ)Z

    move-result v3

    invoke-virtual {v13, v2, v12, v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v1

    invoke-virtual {v14}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->h(J)V

    invoke-virtual {v0, v2, v1, v12, v3}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ei.a (com.huawei.openalliance.ad.ppskit.ei$a)
.class Lcom/huawei/openalliance/ad/ppskit/ei$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ta$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/huawei/android/hms/ppskit/d;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->b:Ljava/lang/String;

    const-string v2, ""

    invoke-static {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ei$a;->b:Ljava/lang/String;

    const/16 v2, 0xc8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
