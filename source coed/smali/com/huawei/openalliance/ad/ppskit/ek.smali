###### Class com.huawei.openalliance.ad.ppskit.ek (com.huawei.openalliance.ad.ppskit.ek)
.class public Lcom/huawei/openalliance/ad/ppskit/ek;
.super Lcom/huawei/openalliance/ad/ppskit/bp;


# static fields
.field private static final c:Ljava/lang/String; = "CmdReqSplashAd"

.field private static final d:I = 0x21


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqSplashAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bp;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .registers 8

    invoke-static/range {p0 .. p7}, Lcom/huawei/openalliance/ad/ppskit/ek;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
    .registers 12

    invoke-static/range {p0 .. p11}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;Ljava/util/List;IILjava/lang/String;Z)V
    .registers 6

    invoke-static/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Landroid/content/Context;Ljava/util/List;IILjava/lang/String;Z)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Float;I)Z
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Float;I)Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 8

    invoke-static/range {p0 .. p7}, Lcom/huawei/openalliance/ad/ppskit/ek;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    return-object p0
.end method

.method private static b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
    .registers 25

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ek$2;

    move-object v1, p0

    move-object v4, p1

    move-object v9, p2

    move-object/from16 v10, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move/from16 v11, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move/from16 v12, p9

    move-object/from16 v7, p10

    move/from16 v8, p11

    invoke-direct/range {v0 .. v12}, Lcom/huawei/openalliance/ad/ppskit/ek$2;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;IZ)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Landroid/content/Context;Ljava/util/List;IILjava/lang/String;Z)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;II",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ek$3;

    move-object v2, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ek$3;-><init>(Ljava/util/List;Landroid/content/Context;IILjava/lang/String;Z)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Float;I)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_8

    if-nez p2, :cond_7

    return v1

    :cond_7
    return v0

    :cond_8
    const/high16 v2, 0x3f800000    # 1.0f

    if-nez p2, :cond_15

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result v3

    cmpg-float v3, v3, v2

    if-gez v3, :cond_15

    return v1

    :cond_15
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result p0

    const/16 v3, 0xc

    if-ne p0, v3, :cond_21

    if-nez p2, :cond_20

    return v1

    :cond_20
    return v0

    :cond_21
    if-ne p2, v1, :cond_2c

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p0

    cmpl-float p0, p0, v2

    if-lez p0, :cond_2c

    return v1

    :cond_2c
    return v0
.end method

.method private static c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static/range {p0 .. p7}, Lcom/huawei/openalliance/ad/ppskit/ek;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 9

    if-eqz p3, :cond_2e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p3, p0, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    move-object v0, p4

    move-object p4, p2

    move-object p2, v0

    move-object v0, p5

    move-object p5, p3

    move-object p3, v0

    move v0, p7

    move-object p7, p6

    move p6, v0

    invoke-static/range {p2 .. p7}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p0

    if-eqz p0, :cond_2d

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->s()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->H(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->t()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->I(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    :cond_2d
    return-object p0

    :cond_2e
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 25

    move-object/from16 v2, p1

    move-object/from16 v1, p2

    move-object/from16 v10, p3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/a;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/a;->a(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "doAdRequest "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "CmdReqSplashAd"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lorg/json/JSONObject;

    move-object/from16 v4, p4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v4, "adSlotParam"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "content"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    new-array v9, v8, [Ljava/lang/Class;

    const-class v11, Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;

    invoke-static {v5, v11, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;

    if-eqz v9, :cond_4e

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/SplashAdReqParam;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/BaseAdReqParam;->a()J

    move-result-wide v11

    :goto_4c
    move-wide v13, v11

    goto :goto_51

    :cond_4e
    const-wide/16 v11, 0x0

    goto :goto_4c

    :goto_51
    const-class v9, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    new-array v11, v8, [Ljava/lang/Class;

    invoke-static {v4, v9, v11}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->a(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->y()Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_6b

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->y()Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_6c

    :cond_6b
    const/4 v4, 0x0

    :goto_6c
    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v12

    const/4 v15, 0x1

    if-eq v12, v15, :cond_7e

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v12

    const/16 v11, 0x12

    if-eq v12, v11, :cond_7e

    invoke-virtual {v9, v15}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e(I)V

    :cond_7e
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v11

    invoke-interface {v11, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->j(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v4, Lcom/huawei/openalliance/ad/ppskit/eh;->c:Landroid/util/LruCache;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->U()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v11

    invoke-virtual {v4, v1, v11}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p1 .. p2}, Lcom/huawei/openalliance/ad/ppskit/xt;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v11

    if-eqz v11, :cond_a6

    iget-object v12, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v9, v12}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Ljava/lang/String;)V

    iget-object v11, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    invoke-virtual {v9, v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b(Z)V

    :cond_a6
    invoke-static {v10}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->c(Ljava/lang/String;)I

    move-result v11

    if-nez v11, :cond_b2

    const-string v0, "doAdRequest, callerSdkVersion is wrong, please check it!"

    invoke-static {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_b2
    const/16 v12, 0x21

    if-ge v11, v12, :cond_b9

    invoke-virtual {v9, v15}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(I)V

    :cond_b9
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v11

    if-eqz v11, :cond_d0

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-array v12, v15, [Ljava/lang/Object;

    aput-object v11, v12, v8

    const-string v11, "doAdRequest, orientation %s"

    invoke-static {v3, v11, v12}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_d0
    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->B()Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_df

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->B()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_e0

    :cond_df
    const/4 v3, 0x0

    :goto_e0
    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_f5

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ek$a;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v11

    invoke-direct {v3, v2, v10, v11, v8}, Lcom/huawei/openalliance/ad/ppskit/ek$a;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V

    move-object v8, v3

    goto :goto_fe

    :cond_f5
    new-instance v8, Lcom/huawei/openalliance/ad/ppskit/ek$b;

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v11

    invoke-direct {v8, v2, v10, v3, v11}, Lcom/huawei/openalliance/ad/ppskit/ek$b;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    :goto_fe
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/sx;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/sx;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v12

    const-string v11, "sdk_kit_ipc_start_ts"

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    const/4 v0, 0x0

    move-object/from16 v11, p0

    move-wide/from16 v15, v16

    move-wide/from16 v17, v6

    const/4 v7, 0x1

    invoke-virtual/range {v11 .. v18}, Lcom/huawei/openalliance/ad/ppskit/bp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;JJJ)V

    invoke-virtual {v3, v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;)V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {v9}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v0

    invoke-virtual {v3, v1, v9, v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ek$1;

    move-object/from16 v6, p5

    move-object v13, v3

    move-object v3, v12

    move-object v12, v4

    move-object v4, v5

    move-object v5, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ek$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ek;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V

    move-object v4, v8

    const/4 v8, 0x0

    move-object v3, v9

    const/4 v9, 0x0

    move-object/from16 v1, p2

    move-object v5, v0

    move-object v2, v11

    move-object v0, v13

    move-wide/from16 v6, v17

    const/4 v11, 0x1

    invoke-virtual/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZI)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->U()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    move-result-object v0

    invoke-virtual {v0, v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->c(Z)V

    invoke-virtual {v12, v1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static/range {p1 .. p3}, Lcom/huawei/openalliance/ad/ppskit/eh;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x7

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ek$1)
.class Lcom/huawei/openalliance/ad/ppskit/ek$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ux;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/huawei/android/hms/ppskit/d;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/ek;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ek;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->f:Lcom/huawei/openalliance/ad/ppskit/ek;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->e:Lcom/huawei/android/hms/ppskit/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDownloaded content is null ? "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_b

    const/4 v1, 0x1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CmdReqSplashAd"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    if-eqz p1, :cond_3b

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->a:Landroid/content/Context;

    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v2

    if-eqz v2, :cond_36

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->l(J)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    :cond_36
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3c

    :cond_3b
    move-object v2, v0

    :goto_3c
    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/hq;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->a:Landroid/content/Context;

    invoke-direct {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/hq;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x2

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->c:Ljava/lang/String;

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5d

    const/4 v4, 0x3

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->c:Ljava/lang/String;

    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_78

    :cond_5d
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->d:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/huawei/openalliance/ad/ppskit/hq;->a(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_78

    const-string v2, "isTriggerDisturb, ignore"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_79

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    const/16 v1, 0x1f0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(Ljava/lang/Integer;)V

    goto :goto_79

    :cond_78
    move-object v0, v2

    :cond_79
    :goto_79
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->x()Ljava/lang/Integer;

    move-result-object p1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_8e

    if-nez p1, :cond_89

    const/4 p1, -0x1

    goto :goto_90

    :cond_89
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_90

    :cond_8e
    const/16 p1, 0xc8

    :goto_90
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->e:Lcom/huawei/android/hms/ppskit/d;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$1;->f:Lcom/huawei/openalliance/ad/ppskit/ek;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    invoke-static {v1, v2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ek$2)
.class final Lcom/huawei/openalliance/ad/ppskit/ek$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/String;

.field final synthetic g:Ljava/lang/String;

.field final synthetic h:I

.field final synthetic i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

.field final synthetic j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

.field final synthetic k:I

.field final synthetic l:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;IZ)V
    .registers 13

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->f:Ljava/lang/String;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->g:Ljava/lang/String;

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->h:I

    iput-object p9, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iput-object p10, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iput p11, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->k:I

    iput-boolean p12, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->l:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->c:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->g:Ljava/lang/String;

    iget v9, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->h:I

    invoke-static/range {v2 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->c:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->g:Ljava/lang/String;

    iget v9, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->h:I

    invoke-static/range {v2 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->a:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->c:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->j:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->e:Ljava/lang/String;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->f:Ljava/lang/String;

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->g:Ljava/lang/String;

    iget v9, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->h:I

    invoke-static/range {v2 .. v9}, Lcom/huawei/openalliance/ad/ppskit/ek;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->a:Landroid/content/Context;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->k:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v4

    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$2;->l:Z

    const/4 v3, 0x2

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Ljava/util/List;IILjava/lang/String;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.ek$3)
.class final Lcom/huawei/openalliance/ad/ppskit/ek$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:I

.field final synthetic d:I

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Z


# direct methods
.method public constructor <init>(Ljava/util/List;Landroid/content/Context;IILjava/lang/String;Z)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->a:Ljava/util/List;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->b:Landroid/content/Context;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->c:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->d:I

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->e:Ljava/lang/String;

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->f:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->a:Ljava/util/List;

    if-eqz v0, :cond_75

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->b:Landroid/content/Context;

    invoke-direct {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_75

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    if-eqz v3, :cond_5e

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->c:I

    if-nez v3, :cond_3b

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result v4

    if-ge v3, v4, :cond_52

    :cond_3b
    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->c:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_11

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result v4

    if-ge v3, v4, :cond_11

    :cond_52
    :goto_52
    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->c:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->d:I

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->e:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->f:Z

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IILjava/lang/String;Z)V

    goto :goto_11

    :cond_5e
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v3

    if-eqz v3, :cond_11

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->n()Ljava/lang/Float;

    move-result-object v3

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$3;->c:I

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Float;I)Z

    move-result v3

    if-eqz v3, :cond_11

    goto :goto_52

    :cond_75
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.a (com.huawei.openalliance.ad.ppskit.ek$a)
.class public Lcom/huawei/openalliance/ad/ppskit/ek$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:Z

.field private d:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->b:I

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->c:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->a:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v2

    if-eqz p2, :cond_1a

    const/16 p1, 0x10

    if-eq p3, p1, :cond_1a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->d:Landroid/content/Context;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->b:I

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v5

    iget-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->c:Z

    const/4 v4, 0x1

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Ljava/util/List;IILjava/lang/String;Z)V

    :cond_1a
    return-object v2
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$a;->a:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.b (com.huawei.openalliance.ad.ppskit.ek$b)
.class public Lcom/huawei/openalliance/ad/ppskit/ek$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;II)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->c:I

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->d:I

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    const/4 v6, 0x0

    invoke-static {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    if-eqz p3, :cond_1d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v1

    move v7, p7

    invoke-virtual {p3, v1, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    move-object v0, p1

    move-object v3, p3

    move-object v2, p5

    move-object v5, p6

    move v4, v7

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_20

    :cond_1d
    invoke-static {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :goto_20
    if-eqz p4, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    move-object v4, p1

    move-object v1, p2

    move-object v3, p4

    move-object v2, p5

    move-object v6, p6

    move v7, p7

    invoke-static/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_31
    return-object v6
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez p2, :cond_a

    goto :goto_65

    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_18

    goto :goto_65

    :cond_18
    const-string v3, ""

    const/4 v4, 0x0

    move-object v6, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_24
    const/4 v14, 0x0

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    const/16 v16, 0x0

    const/4 v14, 0x2

    const-string v13, "CmdReqSplashAd"

    move/from16 v17, v10

    if-ge v5, v15, :cond_b8

    if-nez v7, :cond_b8

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v15

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x1

    const/16 v10, 0xc8

    if-eq v10, v15, :cond_5b

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v10, v14, v16

    aput-object v6, v14, v19

    const-string v10, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v13, v10, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5b
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v10

    if-eqz v10, :cond_66

    :goto_65
    return-object v1

    :cond_66
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move/from16 v10, v17

    :cond_6c
    :goto_6c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-eqz v11, :cond_7c

    if-nez v12, :cond_80

    :cond_7c
    if-eqz v10, :cond_82

    if-eqz v11, :cond_82

    :cond_80
    const/4 v7, 0x1

    goto :goto_b1

    :cond_82
    const/16 v14, 0xc

    if-nez v10, :cond_8f

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v15

    if-ne v15, v14, :cond_8f

    move-object v8, v13

    const/4 v10, 0x1

    goto :goto_6c

    :cond_8f
    if-nez v11, :cond_a0

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v15

    if-eq v15, v14, :cond_a0

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->I()I

    move-result v15

    if-nez v15, :cond_a0

    move-object v9, v13

    const/4 v11, 0x1

    goto :goto_6c

    :cond_a0
    if-nez v12, :cond_6c

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v15

    if-eq v15, v14, :cond_6c

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->I()I

    move-result v14

    if-eqz v14, :cond_6c

    move-object v4, v13

    const/4 v12, 0x1

    goto :goto_6c

    :cond_b1
    :goto_b1
    add-int/lit8 v5, v5, 0x1

    move-object v3, v6

    move-object/from16 v6, v18

    goto/16 :goto_24

    :cond_b8
    const/16 v19, 0x1

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->c:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v16

    aput-object v9, v2, v19

    aput-object v8, v2, v14

    const/4 v1, 0x3

    aput-object v4, v2, v1

    const-string v1, "linkedSupportMode:%s, firstNormal: %s, firstLink:%s, firstSpare: %s"

    invoke-static {v13, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a:Landroid/content/Context;

    iget v7, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->d:I

    move-object v5, v3

    move-object v3, v9

    iget-object v9, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    const/4 v10, 0x0

    move/from16 v12, p3

    move-object v11, v6

    move-object v2, v8

    const/4 v13, 0x1

    move-object/from16 v8, p1

    move-object v6, v5

    move-object/from16 v5, p2

    invoke-static/range {v1 .. v12}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V

    move-object v5, v4

    move-object v4, v3

    move-object v3, v5

    move-object v8, v2

    move-object v5, v6

    move-object v6, v11

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->c:I

    if-ne v1, v13, :cond_12e

    if-eqz v8, :cond_123

    if-eqz v4, :cond_10d

    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v1

    move/from16 v7, p3

    invoke-virtual {v4, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    move-object/from16 v1, p1

    move-object v3, v5

    move v5, v7

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    move-object v5, v3

    :goto_109
    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_111

    :cond_10d
    move-object/from16 v1, p1

    const/4 v2, 0x0

    goto :goto_109

    :goto_111
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a:Landroid/content/Context;

    move-object v7, v6

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    move-object/from16 v2, p2

    move-object v3, v5

    move-object v4, v8

    move-object/from16 v5, p1

    move/from16 v8, p3

    invoke-static/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_123
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_12e
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek$b;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$b;->b:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.ek.c (com.huawei.openalliance.ad.ppskit.ek$c)
.class public Lcom/huawei/openalliance/ad/ppskit/ek$c;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private a:Ljava/lang/String;

.field private b:Landroid/content/Context;

.field private c:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->c:I

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    const/4 v6, 0x0

    invoke-static {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    if-eqz p3, :cond_1d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v1

    move v7, p7

    invoke-virtual {p3, v1, p7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    move-object v0, p1

    move-object v3, p3

    move-object v2, p5

    move-object v5, p6

    move v4, v7

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_20

    :cond_1d
    invoke-static {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :goto_20
    if-eqz p4, :cond_31

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    move-object v4, p1

    move-object v1, p2

    move-object v3, p4

    move-object v2, p5

    move-object v6, p6

    move v7, p7

    invoke-static/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_31
    return-object v6
.end method


# virtual methods
.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-nez p2, :cond_a

    goto :goto_60

    :cond_a
    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_60

    :cond_15
    const-string v3, ""

    move-object v6, v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_20
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    const/16 v16, 0x0

    const-string v13, "CmdReqSplashAd"

    move/from16 v17, v10

    if-ge v4, v15, :cond_ba

    if-nez v5, :cond_ba

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v15

    const/16 v18, 0x1

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v10

    const/16 v14, 0xc8

    if-eq v14, v10, :cond_56

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/4 v14, 0x2

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v10, v14, v16

    aput-object v6, v14, v18

    const-string v10, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v13, v10, v14}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_56
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v10

    if-eqz v10, :cond_61

    :goto_60
    return-object v1

    :cond_61
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move/from16 v10, v17

    :goto_67
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_7c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-eqz v10, :cond_77

    if-nez v11, :cond_7b

    :cond_77
    if-eqz v11, :cond_7f

    if-eqz v12, :cond_7f

    :cond_7b
    const/4 v5, 0x1

    :cond_7c
    move-object/from16 v17, v1

    goto :goto_b2

    :cond_7f
    const/16 v14, 0xc

    move-object/from16 v17, v1

    if-nez v10, :cond_8e

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v1

    if-ne v1, v14, :cond_8e

    move-object v7, v13

    const/4 v10, 0x1

    goto :goto_af

    :cond_8e
    if-nez v11, :cond_9f

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v1

    if-eq v1, v14, :cond_9f

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->I()I

    move-result v1

    if-nez v1, :cond_9f

    move-object v8, v13

    const/4 v11, 0x1

    goto :goto_af

    :cond_9f
    if-nez v12, :cond_af

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v1

    if-eq v1, v14, :cond_af

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->I()I

    move-result v1

    if-eqz v1, :cond_af

    move-object v9, v13

    const/4 v12, 0x1

    :cond_af
    :goto_af
    move-object/from16 v1, v17

    goto :goto_67

    :goto_b2
    add-int/lit8 v4, v4, 0x1

    move-object v3, v6

    move-object v6, v15

    move-object/from16 v1, v17

    goto/16 :goto_20

    :cond_ba
    const/16 v18, 0x1

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    move-object v2, v7

    iget v7, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->c:I

    move-object v4, v9

    iget-object v9, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    const/4 v10, 0x1

    move-object/from16 v5, p2

    move/from16 v12, p3

    move-object v11, v6

    const/4 v14, 0x1

    move-object v6, v3

    move-object v3, v8

    move-object/from16 v8, p1

    invoke-static/range {v1 .. v12}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V

    move-object v7, v2

    move-object v9, v4

    move-object v1, v8

    move-object v4, v3

    move-object v3, v6

    move-object v6, v11

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->ae(Ljava/lang/String;)Z

    move-result v2

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v5

    invoke-interface {v5}, Lcom/huawei/openalliance/ad/ppskit/jw;->Q()Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v11, 0x4

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v5, v11, v16

    aput-object v10, v11, v14

    const/16 v19, 0x2

    aput-object v4, v11, v19

    const/4 v5, 0x3

    aput-object v7, v11, v5

    const-string v5, "exPloymerSupport: %s, isLinkedEnable:%s, firstNormal: %s, firstLink:%s"

    invoke-static {v13, v5, v11}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-ne v8, v14, :cond_142

    if-eqz v2, :cond_142

    if-eqz v7, :cond_137

    if-eqz v4, :cond_123

    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v2

    move/from16 v12, p3

    invoke-virtual {v4, v2, v12}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    move v5, v12

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    :goto_11f
    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_125

    :cond_123
    const/4 v2, 0x0

    goto :goto_11f

    :goto_125
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->b:Landroid/content/Context;

    move-object v11, v6

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    move-object/from16 v5, p1

    move-object/from16 v2, p2

    move/from16 v8, p3

    move-object v4, v7

    move-object v7, v11

    invoke-static/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ek;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_137
    move-object/from16 v2, p2

    move/from16 v7, p3

    move-object v5, v3

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1

    :cond_142
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v7, p3

    move-object v5, v3

    move-object v3, v9

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;Ljava/lang/String;I)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "I)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ek$c;->a:Ljava/lang/String;

    invoke-static {p1, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ts;->b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method
