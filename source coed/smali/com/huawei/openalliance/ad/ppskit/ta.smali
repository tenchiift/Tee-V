###### Class com.huawei.openalliance.ad.ppskit.ta (com.huawei.openalliance.ad.ppskit.ta)
.class public Lcom/huawei/openalliance/ad/ppskit/ta;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/va;


# static fields
.field private static final b:Ljava/lang/String; = "AwardAdProcessor"


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/jx;

.field private c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

.field private e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field private f:Lcom/huawei/openalliance/ad/ppskit/iz;

.field private g:Lcom/huawei/openalliance/ad/ppskit/vd;

.field private h:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private i:Ljava/lang/String;

.field private j:J

.field private k:Z

.field private l:Z

.field private m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;Z)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Landroid/util/Pair;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const-string v0, "AwardAdProcessor"

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->S()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_af

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->S()Ljava/lang/String;

    move-result-object v1

    :try_start_11
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "adPeriod"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_af

    const-string v3, "stime"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    const-string v5, "pd"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-ltz v7, :cond_af

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_af

    const/4 v7, 0x0

    move-wide v9, v5

    move-wide v11, v9

    const/4 v8, 0x0

    :goto_3a
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v14, 0x1

    if-ge v8, v13, :cond_64

    invoke-static {v1, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/df;->a(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v13

    cmp-long v15, v9, v5

    if-nez v15, :cond_56

    if-eqz v13, :cond_61

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-ne v13, v14, :cond_61

    add-int/lit8 v9, v8, 0x1

    int-to-long v9, v9

    move-wide v11, v9

    goto :goto_61

    :cond_56
    if-eqz v13, :cond_64

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v13

    if-ne v13, v14, :cond_64

    add-int/lit8 v11, v8, 0x1

    int-to-long v11, v11

    :cond_61
    :goto_61
    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    :cond_64
    const-wide/16 v15, 0x3e8

    mul-long v3, v3, v15

    const-wide/16 v15, 0x1

    sub-long v15, v9, v15

    const-wide/32 v17, 0x1b7740

    mul-long v15, v15, v17

    add-long/2addr v15, v3

    mul-long v17, v17, v11

    add-long v17, v17, v3

    cmp-long v1, v9, v5

    if-nez v1, :cond_86

    cmp-long v1, v11, v5

    if-nez v1, :cond_86

    const-string v1, "pd is all zero"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    move-wide/from16 v17, v3

    goto :goto_87

    :cond_86
    move-wide v3, v15

    :goto_87
    new-instance v1, Landroid/util/Pair;

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-direct {v1, v5, v6}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_94
    .catchall {:try_start_11 .. :try_end_94} :catchall_aa

    :try_start_94
    const-string v2, "dsp vaildStartTime : %s , vaildendTime : %s "

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static/range {v17 .. v18}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v3, v5, v7

    aput-object v4, v5, v14

    invoke-static {v0, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_a8
    .catchall {:try_start_94 .. :try_end_a8} :catchall_a9

    return-object v1

    :catchall_a9
    move-object v2, v1

    :catchall_aa
    const-string v1, "get DspExt error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_af
    return-object v2
.end method

.method private a(Ljava/util/ArrayList;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;[BZZ)Ljava/util/List;
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;",
            "[BZZ)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz p3, :cond_177

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto/16 :goto_177

    :cond_11
    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v2

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    const-string v9, "AwardAdProcessor"

    if-eqz v4, :cond_37

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "content is null"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_37
    new-instance v10, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v10, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x1

    const/4 v1, 0x1

    :goto_43
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_176

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-nez v6, :cond_57

    move-object/from16 v15, p1

    move-object/from16 v7, p4

    goto :goto_43

    :cond_57
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-eqz v2, :cond_63

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v6, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    :cond_63
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v13

    invoke-static {v13}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->b(Ljava/lang/String;)V

    if-eqz v13, :cond_76

    invoke-direct {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/ta;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z

    move-result v2

    if-nez v2, :cond_7c

    :cond_76
    move-object/from16 v15, p1

    move-object/from16 v7, p4

    goto/16 :goto_15f

    :cond_7c
    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->i:Ljava/lang/String;

    const/4 v7, 0x7

    move-object v5, v3

    move-object/from16 v3, p2

    invoke-static/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    move-object v3, v5

    move-object/from16 v7, p4

    if-eqz v2, :cond_11f

    invoke-virtual {v2, v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->q()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->F(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->H(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->t()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->I(Ljava/lang/String;)V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->x()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q(I)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/tf;->h(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(I)V

    if-eqz p5, :cond_103

    iget-wide v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->j:J

    invoke-virtual {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(J)V

    invoke-direct {v0, v6}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Landroid/util/Pair;

    move-result-object v4

    if-eqz v4, :cond_103

    iget-object v5, v4, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v14

    iget-object v4, v4, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m()J

    move-result-wide v16

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l()J

    move-result-wide v18

    cmp-long v20, v16, v14

    if-lez v20, :cond_f1

    move-wide/from16 v14, v16

    :cond_f1
    invoke-virtual {v2, v14, v15}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(J)V

    const-wide/16 v14, 0x0

    cmp-long v16, v4, v14

    if-lez v16, :cond_103

    cmp-long v14, v18, v4

    if-gez v14, :cond_100

    move-wide/from16 v4, v18

    :cond_100
    invoke-virtual {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(J)V

    :cond_103
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->C()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;

    move-result-object v4

    if-eqz v4, :cond_11f

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->C()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->D(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->C()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/RewardItem;->b()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m(I)V

    :cond_11f
    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v4

    const/4 v14, 0x0

    if-eqz p5, :cond_13f

    if-eqz v1, :cond_13f

    if-nez p6, :cond_13f

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v1

    new-array v4, v12, [Ljava/lang/Object;

    aput-object v1, v4, v14

    const-string v1, "retrun first rewardAd content: %s"

    invoke-static {v9, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_13c
    :goto_13c
    move-object/from16 v15, p1

    goto :goto_145

    :cond_13f
    if-nez p5, :cond_13c

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13c

    :goto_145
    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v1

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->H()Ljava/lang/Integer;

    move-result-object v4

    move/from16 v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    invoke-direct {v0, v13}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)V

    const/4 v1, 0x0

    goto/16 :goto_43

    :goto_15f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "content is invalid:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v9, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_43

    :cond_176
    return-object v10

    :cond_177
    :goto_177
    return-object v1
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/ta$a;Z)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->f:Lcom/huawei/openalliance/ad/ppskit/iz;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/te;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->g:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->l:Z

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)V
    .registers 3

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_12

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/h;->a(Landroid/content/Context;Ljava/util/List;)V

    :cond_12
    :goto_12
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V
    .registers 14

    if-eqz p5, :cond_11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ta$1;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ta$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->k(Ljava/lang/Runnable;)V

    return-void

    :cond_11
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ta$2;

    move v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, p0

    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ta$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/ta;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V
    .registers 22

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dp;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "AwardAdProcessor"

    const-string v4, "download reward video:%s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p5, :cond_19

    :cond_17
    const/4 v10, 0x0

    goto :goto_20

    :cond_19
    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result v0

    if-ne v0, v1, :cond_17

    const/4 v10, 0x1

    :goto_20
    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/ix;

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result v0

    if-nez v0, :cond_32

    const/4 v7, 0x1

    goto :goto_33

    :cond_32
    const/4 v7, 0x0

    :goto_33
    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v8

    const/4 v14, 0x7

    const/4 v15, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    invoke-direct/range {v4 .. v15}, Lcom/huawei/openalliance/ad/ppskit/ix;-><init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/Integer;ZILjava/lang/String;Ljava/lang/String;IZ)V

    move-object/from16 v0, p4

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ix;->a(Ljava/lang/Integer;)V

    const-string v0, "insre"

    invoke-virtual {v4, v0}, Lcom/huawei/openalliance/ad/ppskit/ix;->a(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->f:Lcom/huawei/openalliance/ad/ppskit/iz;

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Lcom/huawei/openalliance/ad/ppskit/ix;)Lcom/huawei/openalliance/ad/ppskit/ja;

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_7f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->j()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_18

    goto :goto_7f

    :cond_18
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-nez v1, :cond_1f

    return v0

    :cond_1f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->m()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    move-result-object v2

    if-eqz v2, :cond_7f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3a

    goto :goto_7f

    :cond_3a
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->H()Ljava/lang/String;

    move-result-object v3

    if-nez v2, :cond_68

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_68

    const-string v2, "AwardAdProcessor"

    const-string v3, "use vastInfo"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->e()I

    move-result v2

    const/4 v3, 0x7

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;II)Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;

    move-result-object v2

    invoke-static {v1, v2, v3, v0}, Lcom/huawei/openalliance/ad/ppskit/ub;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/beans/vast/VastContent;IZ)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->b(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v2

    :cond_68
    if-eqz v2, :cond_7f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->c()I

    move-result p1

    if-gtz p1, :cond_71

    goto :goto_7f

    :cond_71
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->d()I

    move-result p1

    int-to-long v1, p1

    const-wide/32 v3, 0xc800000

    cmp-long p1, v1, v3

    if-gez p1, :cond_7f

    const/4 p1, 0x1

    return p1

    :cond_7f
    :goto_7f
    return v0
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ta;->i:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v8, p2

    const-string v1, "parser"

    const-string v9, "AwardAdProcessor"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->j:J

    const/4 v7, 0x0

    if-eqz p3, :cond_24

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->J()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->J()Ljava/lang/String;

    move-result-object v1

    :goto_22
    move-object v2, v1

    goto :goto_2c

    :cond_24
    if-eqz v8, :cond_2b

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v1

    goto :goto_22

    :cond_2b
    move-object v2, v7

    :goto_2c
    if-nez v8, :cond_52

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    if-eqz v1, :cond_34

    if-nez p4, :cond_4c

    :cond_34
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    if-eqz v1, :cond_4c

    const/16 v3, 0x1f3

    invoke-interface {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/ta$a;->a(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v5, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    iget-boolean v7, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    const/4 v8, 0x0

    const/4 v4, 0x7

    const/4 v6, 0x0

    move-object v3, v2

    move-object/from16 v2, p1

    invoke-interface/range {v1 .. v8}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZZ)V

    :cond_4c
    const-string v1, "response is null"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_52
    move-object/from16 v1, p1

    move-object v10, v2

    iput-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->e:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v2

    new-instance v11, Ljava/util/HashMap;

    const/4 v3, 0x4

    invoke-direct {v11, v3}, Ljava/util/HashMap;-><init>(I)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v4

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    const/16 v12, 0xcc

    if-nez v5, :cond_150

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_78
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v5, 0x1

    if-eqz v2, :cond_ed

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v15

    const/16 p3, 0x0

    const/16 v6, 0xc8

    if-eq v6, v15, :cond_a3

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v15, 0x2

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v6, v15, p3

    aput-object v14, v15, v5

    const-string v6, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v9, v6, v15}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a3
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v6

    iget-object v15, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-static {v15}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v15

    invoke-interface {v15, v1, v6}, Lcom/huawei/openalliance/ad/ppskit/kl;->o(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v6

    invoke-interface {v6, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aH(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_c2

    iget-boolean v6, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->l:Z

    if-nez v6, :cond_c2

    const/4 v6, 0x1

    goto :goto_c3

    :cond_c2
    const/4 v6, 0x0

    :goto_c3
    iput-boolean v6, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v6, v5, p3

    const-string v6, "isNeedCacheAds: %s "

    invoke-static {v9, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v5, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    move-object v6, v2

    move-object v2, v1

    move-object v1, v3

    move-object v3, v6

    move/from16 v6, p4

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Ljava/util/ArrayList;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;[BZZ)Ljava/util/List;

    move-result-object v3

    move-object v15, v0

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_e8

    invoke-virtual {v11, v14, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_e8
    move-object v3, v1

    move-object v0, v15

    move-object/from16 v1, p1

    goto :goto_78

    :cond_ed
    move-object v15, v0

    move-object v1, v3

    const/16 p3, 0x0

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/util/List;Ljava/util/List;)V

    iget-boolean v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    if-eqz v0, :cond_103

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->g:Lcom/huawei/openalliance/ad/ppskit/vd;

    const-string v2, "insre"

    iget-wide v3, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->j:J

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/util/List;Ljava/lang/String;J)V

    :cond_103
    iget-boolean v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    if-eqz v0, :cond_10d

    if-nez p4, :cond_10a

    goto :goto_10d

    :cond_10a
    move-object/from16 v1, p1

    goto :goto_16e

    :cond_10d
    :goto_10d
    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    if-eqz v0, :cond_10a

    invoke-static {v11}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_139

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, p3

    const-string v0, "onAdFailed: %s"

    invoke-static {v9, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    invoke-interface {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/ta$a;->a(I)V

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v4, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    iget-boolean v6, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    const/4 v7, 0x0

    const/4 v3, 0x7

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object v2, v10

    :goto_135
    invoke-interface/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZZ)V

    goto :goto_16e

    :cond_139
    move-object v2, v10

    const-string v0, "onAdsLoaded"

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    invoke-interface {v0, v11}, Lcom/huawei/openalliance/ad/ppskit/ta$a;->a(Ljava/util/Map;)V

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v4, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    iget-boolean v6, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    const/4 v7, 0x0

    const/4 v3, 0x7

    const/4 v5, 0x1

    :goto_14d
    move-object/from16 v1, p1

    goto :goto_135

    :cond_150
    move-object v15, v0

    move-object v2, v10

    const-string v0, "response ads is isEmpty"

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    if-eqz v0, :cond_15d

    if-nez p4, :cond_10a

    :cond_15d
    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    if-eqz v0, :cond_10a

    invoke-interface {v0, v12}, Lcom/huawei/openalliance/ad/ppskit/ta$a;->a(I)V

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v4, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    iget-boolean v6, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    const/4 v7, 0x0

    const/4 v3, 0x7

    const/4 v5, 0x0

    goto :goto_14d

    :goto_16e
    iget-boolean v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->k:Z

    if-nez v0, :cond_17d

    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    const/4 v2, 0x7

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v3

    invoke-static {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bo;->a(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V

    return-void

    :cond_17d
    iget-object v0, v15, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const/4 v1, 0x7

    move-object/from16 v3, p1

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/utils/bo;->a(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;J)V

    return-void
.end method

.method public a(ZLjava/lang/String;Ljava/util/List;IJ)Z
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;IJ)Z"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_14

    move-object/from16 v1, p3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iput-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    goto :goto_16

    :cond_14
    move-object/from16 v1, p3

    :goto_16
    const-string v3, "AwardAdProcessor"

    if-nez p1, :cond_20

    const-string v1, "Do not Need cache ad"

    :goto_1c
    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_20
    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_29

    const-string v1, "adIds is null"

    goto :goto_1c

    :cond_29
    new-instance v4, Ljava/util/HashMap;

    const/4 v5, 0x4

    invoke-direct {v4, v5}, Ljava/util/HashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v6, 0x0

    move-object v9, v6

    :cond_35
    :goto_35
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v15, 0x1

    if-eqz v6, :cond_7f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object/from16 v19, v6

    check-cast v19, Ljava/lang/String;

    iget-object v6, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->g:Lcom/huawei/openalliance/ad/ppskit/vd;

    move-object/from16 v17, p2

    move/from16 v18, p4

    move-wide/from16 v20, p5

    move-object/from16 v16, v6

    invoke-interface/range {v16 .. v21}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/lang/String;ILjava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v6

    move-object/from16 v7, v19

    if-eqz v6, :cond_35

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v8

    new-array v9, v15, [Ljava/lang/Object;

    aput-object v8, v9, v2

    const-string v8, "return Cached Content is %s "

    invoke-static {v3, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v8, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->c:Landroid/content/Context;

    invoke-static {v8, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v6

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->X()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_35

    invoke-virtual {v4, v7, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_35

    :cond_7f
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    if-eqz v1, :cond_9e

    invoke-virtual {v4}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9e

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->d:Lcom/huawei/openalliance/ad/ppskit/ta$a;

    invoke-interface {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/ta$a;->a(Ljava/util/Map;)V

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->h:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v11, v0, Lcom/huawei/openalliance/ad/ppskit/ta;->m:Ljava/lang/String;

    const/4 v12, 0x1

    const/4 v14, 0x1

    move/from16 v13, p1

    move-object/from16 v8, p2

    move/from16 v10, p4

    invoke-interface/range {v7 .. v14}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;IZZ)V

    return v15

    :cond_9e
    return v2
.end method

###### Class com.huawei.openalliance.ad.ppskit.ta.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ta$1)
.class Lcom/huawei/openalliance/ad/ppskit/ta$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/Integer;

.field final synthetic e:Z

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/ta;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->f:Lcom/huawei/openalliance/ad/ppskit/ta;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->d:Ljava/lang/Integer;

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->e:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->f:Lcom/huawei/openalliance/ad/ppskit/ta;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->d:Ljava/lang/Integer;

    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/ta$1;->e:Z

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ta.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ta$2)
.class Lcom/huawei/openalliance/ad/ppskit/ta$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/Integer;

.field final synthetic e:Z

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/ta;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->f:Lcom/huawei/openalliance/ad/ppskit/ta;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->d:Ljava/lang/Integer;

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->e:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->f:Lcom/huawei/openalliance/ad/ppskit/ta;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->d:Ljava/lang/Integer;

    iget-boolean v5, p0, Lcom/huawei/openalliance/ad/ppskit/ta$2;->e:Z

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/ta;->a(Lcom/huawei/openalliance/ad/ppskit/ta;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Integer;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ta.a (com.huawei.openalliance.ad.ppskit.ta$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/ta$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

.method public abstract a(Ljava/util/Map;)V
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
.end method
