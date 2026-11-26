###### Class com.huawei.openalliance.ad.ppskit.dz (com.huawei.openalliance.ad.ppskit.dz)
.class public Lcom/huawei/openalliance/ad/ppskit/dz;
.super Lcom/huawei/openalliance/ad/ppskit/br;


# static fields
.field private static final f:Ljava/lang/String; = "CmdReqAdViaApi"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqAdViaApi"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/br;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/util/Map;Ljava/util/Set;Lcom/huawei/android/hms/ppskit/d;Lcom/huawei/openalliance/ad/ppskit/sy$a;)Ljava/util/Map;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/huawei/android/hms/ppskit/d;",
            "Lcom/huawei/openalliance/ad/ppskit/sy$a;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    invoke-interface {p2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_8

    :cond_27
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2b
    :goto_2b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_46

    const/16 v2, 0x1f3

    invoke-interface {p4, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sy$a;->a(II)V

    :cond_46
    const/16 v2, 0x3c

    if-ne v1, v2, :cond_2b

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {p0, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/android/hms/ppskit/d;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    goto :goto_2b

    :cond_5a
    return-object p1
.end method

.method private a(Lorg/json/JSONArray;)Ljava/util/Set;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_1d

    const/4 v1, 0x0

    :goto_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1d

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1d
    return-object v0
.end method


# virtual methods
.method public b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 20

    move-object v1, p1

    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v2, p4

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "api_request_types"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/dz;->a(Lorg/json/JSONArray;)Ljava/util/Set;

    move-result-object v9

    const-string v2, "content"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "data"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v10, 0x1

    new-array v3, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v0, v3, v11

    const-string v0, "CmdReqAdViaApi"

    const-string v4, "reqAdViaApiAd %d"

    invoke-static {v0, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;

    new-array v3, v11, [Ljava/lang/Class;

    invoke-static {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;

    new-array v3, v11, [Ljava/lang/Class;

    invoke-static {v2, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/br;->c()V

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-virtual/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Set;)Landroid/util/Pair;

    move-result-object v13

    if-eqz v0, :cond_62

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/PlacementAdReqParam;->c()Z

    move-result v0

    if-eqz v0, :cond_62

    const/4 v5, 0x1

    goto :goto_63

    :cond_62
    const/4 v5, 0x0

    :goto_63
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/dz$a;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/4 v6, 0x0

    move-object/from16 v2, p2

    move-object/from16 v3, p5

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/dz$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ZZ)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sy;

    move-object/from16 v4, p2

    invoke-direct {v2, p1, v4, v0}, Lcom/huawei/openalliance/ad/ppskit/sy;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sy$a;)V

    if-eqz v12, :cond_8d

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->d()Z

    move-result v1

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/tl;->a(Z)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->c()Z

    move-result v1

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/tl;->b(Z)V

    invoke-virtual {v12}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/NativeAdReqParam;->e()Z

    move-result v1

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/tl;->c(Z)V

    :cond_8d
    iget-object v1, v13, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/util/Map;

    move-object/from16 v3, p5

    invoke-direct {p0, v1, v9, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/dz;->a(Ljava/util/Map;Ljava/util/Set;Lcom/huawei/android/hms/ppskit/d;Lcom/huawei/openalliance/ad/ppskit/sy$a;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v2, v0, v7, v8}, Lcom/huawei/openalliance/ad/ppskit/tl;->a(Ljava/util/Map;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.dz.a (com.huawei.openalliance.ad.ppskit.dz$a)
.class Lcom/huawei/openalliance/ad/ppskit/dz$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/sy$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Landroid/content/Context;

.field private c:Lcom/huawei/android/hms/ppskit/d;

.field private d:Z

.field private e:Ljava/lang/String;

.field private f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ZZ)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->b:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->c:Lcom/huawei/android/hms/ppskit/d;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->e:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->f:Z

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->d:Z

    return-void
.end method


# virtual methods
.method public a(II)V
    .registers 5

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const-string v1, ""

    invoke-direct {v0, p1, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->c:Lcom/huawei/android/hms/ppskit/d;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(IIZ)V
    .registers 5

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-direct {v0, p1, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->c:Lcom/huawei/android/hms/ppskit/d;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p3, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public a(ILjava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Landroid/util/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->c:Lcom/huawei/android/hms/ppskit/d;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->e:Ljava/lang/String;

    const/16 v1, 0xc8

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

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

    const/16 v0, 0x3c

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/br;->c:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    if-eqz p1, :cond_10

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_10
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/br;->d:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    if-eqz p2, :cond_1a

    invoke-interface {v1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_1a
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->d:Z

    if-eqz v1, :cond_24

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_29

    :cond_24
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->c:Lcom/huawei/android/hms/ppskit/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->e:Ljava/lang/String;

    const/16 v3, 0xc8

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->f:Z

    if-nez v0, :cond_40

    sget-boolean v0, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    if-eqz v0, :cond_3f

    goto :goto_40

    :cond_3f
    return-void

    :cond_40
    :goto_40
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/dz$a;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/download/e;->g()I

    move-result v2

    invoke-static {v0, v1, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;ILjava/util/Map;Ljava/util/Map;)V

    const/4 p1, 0x0

    sput-boolean p1, Lcom/huawei/openalliance/ad/ppskit/br;->e:Z

    return-void
.end method
