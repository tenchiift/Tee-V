###### Class com.huawei.openalliance.ad.ppskit.ed (com.huawei.openalliance.ad.ppskit.ed)
.class public Lcom/huawei/openalliance/ad/ppskit/ed;
.super Lcom/huawei/openalliance/ad/ppskit/bp;


# static fields
.field private static final c:Ljava/lang/String; = "CmdReqNativeAd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqNativeAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p3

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

    move-object v10, v2

    check-cast v10, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    const-class v2, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;

    new-array v4, v4, [Ljava/lang/Class;

    invoke-static {v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "doRequestAd "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v14, "CmdReqNativeAd"

    invoke-static {v14, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v2

    if-eqz v2, :cond_5f

    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v10, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-virtual {v10, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_5f
    new-instance v15, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v15, v8}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v15}, Lcom/huawei/openalliance/ad/ppskit/sx;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v2

    move-object v4, v2

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->a()J

    move-result-wide v2

    const-string v5, "sdk_kit_ipc_start_ts"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    move-object v1, v4

    move-wide v4, v5

    iget-wide v6, v0, Lcom/huawei/openalliance/ad/ppskit/bp;->b:J

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;JJJ)V

    move-object v6, v0

    move-object v7, v1

    invoke-virtual {v15, v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v4

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->f()Ljava/util/List;

    move-result-object v5

    move-object/from16 v1, p2

    move-object v2, v10

    move-object v0, v15

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v3

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "doRequestAd, ad loaded,adType is "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tq;

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/ed$a;

    iget-object v14, v6, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    move-object/from16 v15, p5

    invoke-direct {v5, v15, v14, v7}, Lcom/huawei/openalliance/ad/ppskit/ed$a;-><init>(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    invoke-direct {v2, v8, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(I)V

    invoke-virtual {v2, v9}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->c()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->c(Z)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->d()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Z)V

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->e()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Z)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->u()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->d(Z)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->v()Z

    move-result v5

    invoke-virtual {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->e(Z)V

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    invoke-virtual {v5, v14, v15}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->h(J)V

    invoke-virtual {v2, v1, v3, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V

    invoke-static/range {p1 .. p3}, Lcom/huawei/openalliance/ad/ppskit/eh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x3

    if-ne v4, v2, :cond_10e

    move-object v2, v3

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/eg$a;

    invoke-direct {v3, v9}, Lcom/huawei/openalliance/ad/ppskit/eg$a;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    move-wide v5, v12

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/vl;IJZ)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->U()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->c(Z)V

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/eg;->c:Landroid/util/LruCache;

    invoke-virtual {v2, v1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->b()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v1, v9, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/eg;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    :cond_10e
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ed.a (com.huawei.openalliance.ad.ppskit.ed$a)
.class Lcom/huawei/openalliance/ad/ppskit/ed$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/tq$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/huawei/android/hms/ppskit/d;

.field private b:Ljava/lang/String;

.field private c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;


# direct methods
.method public constructor <init>(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-void
.end method


# virtual methods
.method public a(IZ)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->b:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->b:Ljava/lang/String;

    const/16 v2, 0x25a

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Ljava/util/Map;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->a:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ed$a;->b:Ljava/lang/String;

    const/16 v2, 0xc8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, v1, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
