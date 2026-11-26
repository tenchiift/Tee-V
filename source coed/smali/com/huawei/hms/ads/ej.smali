###### Class com.huawei.hms.ads.ej (com.huawei.hms.ads.ej)
.class public Lcom/huawei/hms/ads/ej;
.super Lcom/huawei/hms/ads/af;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.native.request"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/af;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private Code(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_21

    const/4 v1, 0x0

    :goto_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_21

    const v2, -0x1b207

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONArray;->optInt(II)I

    move-result v3

    if-eq v3, v2, :cond_1e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1e
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_21
    return-object v0
.end method

.method private F(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Class;

    const-class v2, Ljava/util/Map;

    invoke-static {p1, v2, v1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_57

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v1

    if-lez v1, :cond_57

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_25
    :goto_25
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    if-eqz v2, :cond_25

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/ax;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v2, v3}, Lcom/huawei/openalliance/ad/beans/metadata/ImpEX;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_4c
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_57

    const-string p1, "contentBundle"

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_57
    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result p1

    if-lez p1, :cond_62

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_62
    const/4 p1, 0x0

    return-object p1
.end method

.method private V(Lorg/json/JSONArray;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_1e

    const/4 v1, 0x0

    :goto_8
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1e

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1b

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1b
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_1e
    return-object v0
.end method


# virtual methods
.method public Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "slotId"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v3, "mediaContent"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "creativeTypes"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const-string v5, "sdkVer"

    const/4 v7, 0x2

    invoke-virtual {v2, v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const-string v5, "adType"

    const/4 v10, 0x3

    invoke-virtual {v2, v5, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "smart"

    const v8, -0x1b207

    invoke-virtual {v2, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    const-string v11, "phyWidth"

    invoke-virtual {v2, v11, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    const-string v12, "phyHeight"

    invoke-virtual {v2, v12, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    const-string v13, "deviceType"

    const/4 v14, 0x4

    invoke-virtual {v2, v13, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    const-string v14, "bannerRefFlag"

    invoke-virtual {v2, v14, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    const-string v15, "maxCount"

    const/16 v16, 0x3

    const/4 v10, 0x0

    invoke-virtual {v2, v15, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v15

    const-string v8, "cacheIds"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/huawei/hms/ads/ej;->V(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v8

    const-string v10, "directReturnVideoAd"

    move-object/from16 v17, v6

    const/4 v6, 0x1

    invoke-virtual {v2, v10, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    const-string v10, "directCacheVideo"

    move/from16 v18, v9

    const/4 v9, 0x0

    invoke-virtual {v2, v10, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v10

    move/from16 v19, v13

    const-string v13, "supportTemplateAd"

    invoke-virtual {v2, v13, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual/range {p0 .. p2}, Lcom/huawei/hms/ads/af;->V(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v9

    invoke-static {v9}, Lcom/huawei/hms/ads/cj;->Code(Lcom/huawei/hms/ads/RequestOptions;)Lcom/huawei/hms/ads/RequestOptions;

    move-result-object v9

    new-instance v13, Lcom/huawei/openalliance/ad/inter/m;

    move/from16 v20, v2

    filled-new-array/range {v17 .. v17}, [Ljava/lang/String;

    move-result-object v2

    move-object/from16 v1, p1

    invoke-direct {v13, v1, v2, v5, v8}, Lcom/huawei/openalliance/ad/inter/m;-><init>(Landroid/content/Context;[Ljava/lang/String;ILjava/util/List;)V

    const v2, -0x1b207

    if-eq v14, v2, :cond_99

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/huawei/openalliance/ad/inter/m;->Z(Ljava/lang/Integer;)V

    :cond_99
    if-eq v7, v2, :cond_a2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/Integer;)V

    :cond_a2
    if-eq v11, v2, :cond_ab

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v13, v5}, Lcom/huawei/openalliance/ad/inter/m;->V(Ljava/lang/Integer;)V

    :cond_ab
    if-eq v12, v2, :cond_b4

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/huawei/openalliance/ad/inter/m;->I(Ljava/lang/Integer;)V

    :cond_b4
    if-lez v15, :cond_b9

    invoke-virtual {v13, v15}, Lcom/huawei/openalliance/ad/inter/m;->V(I)V

    :cond_b9
    invoke-virtual {v13, v9}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/hms/ads/RequestOptions;)V

    invoke-direct {v0, v3}, Lcom/huawei/hms/ads/ej;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/huawei/hms/ads/af;->Z(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/huawei/openalliance/ad/inter/m;->Z(Ljava/lang/String;)V

    invoke-direct {v0, v4}, Lcom/huawei/hms/ads/ej;->Code(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v13, v2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Ljava/util/List;)V

    invoke-virtual {v13, v6}, Lcom/huawei/openalliance/ad/inter/m;->Code(Z)V

    invoke-virtual {v13, v10}, Lcom/huawei/openalliance/ad/inter/m;->V(Z)V

    new-instance v2, Lcom/huawei/hms/ads/ej$b;

    iget-object v3, v0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    move-object/from16 v7, p3

    invoke-direct {v2, v7, v3}, Lcom/huawei/hms/ads/ej$b;-><init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V

    invoke-virtual {v13, v2}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/listeners/e;)V

    new-instance v4, Lcom/huawei/hms/ads/ej$a;

    iget-object v8, v0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    move-object v5, v1

    move-object/from16 v6, v17

    move/from16 v9, v18

    invoke-direct/range {v4 .. v9}, Lcom/huawei/hms/ads/ej$a;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;I)V

    invoke-virtual {v13, v4}, Lcom/huawei/openalliance/ad/inter/m;->Code(Lcom/huawei/openalliance/ad/inter/listeners/n;)V

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v13, v1}, Lcom/huawei/openalliance/ad/inter/m;->B(Ljava/lang/Integer;)V

    move-object/from16 v1, p2

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/af;->I(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    invoke-virtual {v13, v1}, Lcom/huawei/openalliance/ad/inter/m;->Code(Landroid/location/Location;)V

    move/from16 v1, v20

    invoke-virtual {v13, v1}, Lcom/huawei/openalliance/ad/inter/m;->Z(Z)V

    move/from16 v1, v19

    const/4 v9, 0x0

    invoke-virtual {v13, v1, v9}, Lcom/huawei/openalliance/ad/inter/m;->Code(IZ)V

    return-void
.end method

###### Class com.huawei.hms.ads.ej.a (com.huawei.hms.ads.ej$a)
.class Lcom/huawei/hms/ads/ej$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private B:I

.field private Code:Ljava/lang/String;

.field private I:Ljava/lang/String;

.field private V:Landroid/content/Context;

.field private Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/hms/ads/ej$a;->Code:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/hms/ads/ej$a;->V:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/ej$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p4, p0, Lcom/huawei/hms/ads/ej$a;->I:Ljava/lang/String;

    iput p5, p0, Lcom/huawei/hms/ads/ej$a;->B:I

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/g;)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;",
            ">;"
        }
    .end annotation

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->f_()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    :cond_c
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->l()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_72

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->o()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_72

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->l()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->o()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_72

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_38
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->l()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_71

    new-instance v2, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;-><init>()V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->l()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code(Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/g;->o()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide/16 v4, -0x1

    invoke-static {v3, v4, v5}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;J)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code(J)V

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/inter/data/FeedbackInfo;->Code(I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_38

    :cond_71
    return-object v0

    :cond_72
    return-object v1
.end method

.method private Code(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/huawei/hms/ads/ej$a;->Code(Ljava/util/List;Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ej$a;->I(Ljava/util/List;)V

    return-void
.end method

.method private Code(Ljava/util/List;Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_60

    :cond_7
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b
    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_60

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/g;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    if-nez v1, :cond_20

    goto :goto_b

    :cond_20
    iget v1, p0, Lcom/huawei/hms/ads/ej$a;->B:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_50

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aB()Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L(Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ej$a;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_41

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ej$a;->Code(Lcom/huawei/openalliance/ad/inter/data/g;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L(Ljava/util/List;)V

    :cond_41
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->aP()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->a(Z)V

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_50
    const/4 v2, 0x2

    if-ne v1, v2, :cond_b

    new-instance v1, Lcom/huawei/hms/ads/jsb/inner/data/H5Ad;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/huawei/hms/ads/jsb/inner/data/H5Ad;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_60
    :goto_60
    return-void
.end method

.method private I(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_19

    const-string p1, "JsbReqNativeAd"

    const-string v0, " ads list is empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ej$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v0, p0, Lcom/huawei/hms/ads/ej$a;->I:Ljava/lang/String;

    const/16 v2, 0x3ed

    const/4 v3, 0x0

    invoke-static {p1, v0, v2, v3, v1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_19
    iget-object v0, p0, Lcom/huawei/hms/ads/ej$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/ej$a;->I:Ljava/lang/String;

    const/16 v3, 0x3e8

    invoke-static {v0, v2, v3, p1, v1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method private V(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/huawei/hms/ads/ej$a;->Code(Ljava/util/List;Ljava/util/List;)V

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ej$a;->I(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/hms/ads/ej$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ej$a;->I:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/hms/ads/bs;->Code(I)I

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method

.method public Code(Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/g;",
            ">;>;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-string p1, "JsbReqNativeAd"

    const-string v0, " ads map is empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ej$a;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v0, p0, Lcom/huawei/hms/ads/ej$a;->I:Ljava/lang/String;

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x3ed

    invoke-static {p1, v0, v3, v1, v2}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    :cond_19
    iget-object v0, p0, Lcom/huawei/hms/ads/ej$a;->Code:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    iget v0, p0, Lcom/huawei/hms/ads/ej$a;->B:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2e

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2a

    return-void

    :cond_2a
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ej$a;->V(Ljava/util/List;)V

    return-void

    :cond_2e
    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/ej$a;->Code(Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ej.b (com.huawei.hms.ads.ej$b)
.class Lcom/huawei/hms/ads/ej$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private Code:Ljava/lang/String;

.field private V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/ej$b;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iput-object p2, p0, Lcom/huawei/hms/ads/ej$b;->Code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public Code(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    const-string v2, "native.cb.invalidcontentid"

    invoke-direct {v0, p1, v1, v2}, Lcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;-><init>(Ljava/lang/Object;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ej$b;->V:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/ej$b;->Code:Ljava/lang/String;

    const/16 v2, 0xc8

    invoke-static {p1, v1, v2, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILcom/huawei/hms/ads/jsb/inner/data/JsbCallBackData;)V

    return-void
.end method
