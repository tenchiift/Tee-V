###### Class com.huawei.openalliance.ad.ppskit.ee (com.huawei.openalliance.ad.ppskit.ee)
.class public Lcom/huawei/openalliance/ad/ppskit/ee;
.super Lcom/huawei/openalliance/ad/ppskit/br;


# static fields
.field private static final f:Ljava/lang/String; = "CmdReqPlacementAd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqPlaceAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/br;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 20

    move-object v8, p1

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

    const/4 v4, 0x0

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-static {v2, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;

    new-array v4, v4, [Ljava/lang/Class;

    invoke-static {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_47

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v11, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v11, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_47
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/br;->c()V

    new-instance v13, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v13, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/sx;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v7

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->a()J

    move-result-wide v2

    const-string v4, "sdk_kit_ipc_start_ts"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    move-object v1, v7

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/bp;->b:J

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;JJJ)V

    invoke-virtual {v13, v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13, v9, v11, v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v13

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ee$a;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->c()Z

    move-result v6

    move-object/from16 v4, p5

    move-object v7, v1

    move-object v1, v8

    move-object v2, v9

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ee$a;-><init>(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ZLcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v3

    invoke-static {p1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;Z)Lcom/huawei/openalliance/ad/ppskit/tb;

    move-result-object v0

    invoke-virtual {v0, v10}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->h(J)V

    invoke-virtual {v0, v2, v13}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    move-object/from16 v4, p5

    invoke-virtual {p0, v4, v13}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/android/hms/ppskit/d;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ee.a (com.huawei.openalliance.ad.ppskit.ee$a)
.class Lcom/huawei/openalliance/ad/ppskit/ee$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vm;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:Lcom/huawei/android/hms/ppskit/d;

.field private c:Ljava/lang/String;

.field private d:Z

.field private e:Ljava/lang/String;

.field private f:Landroid/content/Context;

.field private g:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ZLcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->f:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->e:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->a:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->c:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->d:Z

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->g:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->c:Ljava/lang/String;

    const-string v2, ""

    invoke-static {v0, v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/Map;Ljava/util/Map;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-eqz p1, :cond_a

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/br;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    if-eqz p2, :cond_14

    invoke-interface {v0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_14
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->a:Z

    if-eqz v0, :cond_1d

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_1d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_21
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->b:Lcom/huawei/android/hms/ppskit/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->c:Ljava/lang/String;

    const/16 v3, 0xc8

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->d:Z

    if-nez v0, :cond_34

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    if-eqz v0, :cond_33

    goto :goto_34

    :cond_33
    return-void

    :cond_34
    :goto_34
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->f:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ee$a;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->g()I

    move-result v2

    invoke-static {v0, v1, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;Ljava/util/Map;)V

    const/4 p1, 0x0

    sput-boolean p1, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    return-void
.end method
