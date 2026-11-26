###### Class com.huawei.openalliance.ad.ppskit.sx (com.huawei.openalliance.ad.ppskit.sx)
.class public Lcom/huawei/openalliance/ad/ppskit/sx;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uy;


# static fields
.field private static final a:Ljava/lang/String; = "sx"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/sx$a;


# instance fields
.field private c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/jx;

.field private e:Lcom/huawei/openalliance/ad/ppskit/kn;

.field private f:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private g:Lcom/huawei/openalliance/ad/ppskit/jw;

.field private h:Ljava/lang/String;

.field private i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

.field private j:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->j:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/aj;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/aj;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->e:Lcom/huawei/openalliance/ad/ppskit/kn;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->g:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/aj;->c()Z

    move-result p1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->j:Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    return-object p0
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/n;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->z()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/constant/ga;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_28

    :cond_13
    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "can not set app info:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1

    :cond_28
    :goto_28
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object p1

    if-nez p1, :cond_38

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object p2

    if-eqz p2, :cond_38

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;->o()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object p1

    :cond_38
    return-object p1
.end method

.method private a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;Z)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;"
        }
    .end annotation

    const/4 v9, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZI)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object p1

    return-object p1
.end method

.method private a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZI)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;ZI)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v6, p2

    move-object/from16 v5, p3

    invoke-virtual {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->e(I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v1, v2, v5}, Lcom/huawei/openalliance/ad/ppskit/uw;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Z

    move-result v1

    const/16 v16, 0x0

    if-nez v1, :cond_1d

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v2, "request discard"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v16

    :cond_1d
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->J()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_30

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_30

    :cond_2e
    :goto_2e
    move-object v9, v1

    goto :goto_35

    :cond_30
    :goto_30
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a()Ljava/lang/String;

    move-result-object v1

    goto :goto_2e

    :goto_35
    invoke-direct {v0, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v10

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->h:Ljava/lang/String;

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v13

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v12, p7

    move/from16 v14, p8

    move/from16 v15, p9

    move v4, v6

    move-object/from16 v6, p4

    invoke-interface/range {v1 .. v15}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;JLjava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;ZI)Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    move-result-object v8

    move-wide/from16 v17, v10

    move v10, v4

    move-wide/from16 v3, v17

    move-object v11, v5

    move-object v12, v9

    move-object v9, v2

    if-eqz v8, :cond_69

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->b()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v16, v1

    check-cast v16, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    :cond_69
    move-object/from16 v1, v16

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    sub-long v13, v5, v3

    invoke-direct {v0, v1, v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;)V

    invoke-direct {v0, v11, v8, v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->h:Ljava/lang/String;

    iget-object v7, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v9, v2, v7, v1, v10}, Lcom/huawei/openalliance/ad/ppskit/uc;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v7

    move-wide v1, v13

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(JJJLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    move-object v15, v7

    if-eqz v8, :cond_9b

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->s()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_9b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->s()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->i(J)V

    :cond_9b
    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->j()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v1

    invoke-direct {v0, v1, v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v15, :cond_b6

    invoke-virtual {v15, v12}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->c(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d(Ljava/lang/String;)V

    invoke-virtual {v15, v11}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V

    invoke-direct {v0, v9, v15, v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)V

    move-object v7, v8

    move-object v2, v9

    move v6, v10

    move-object v9, v1

    goto :goto_c8

    :cond_b6
    move-object v2, v1

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->h:Ljava/lang/String;

    invoke-virtual {v11}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v5

    move-object v4, v9

    move-object v9, v2

    move-object v2, v4

    move-object v7, v8

    move v6, v10

    move-object v4, v12

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    :goto_c8
    invoke-direct {v0, v2, v12, v6, v11}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V

    move/from16 v8, p8

    move-object v1, v2

    move v3, v6

    move-object v6, v11

    move-object v2, v12

    move-wide v4, v13

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Z)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v1

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v1, v2, v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(ZLjava/util/List;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->d(Ljava/lang/String;)V

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->d()V

    invoke-direct {v0, v15}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-object v15
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_11

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_11
    return-object p2
.end method

.method private a(JJJLcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a()J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {p1, v0, v1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->a(JJ)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {p1, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    if-nez p7, :cond_22

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->d(I)V

    return-void

    :cond_22
    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->w()J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->c(J)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->d(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->u()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->c(Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$2;

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sx$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Lcom/huawei/openalliance/ad/ppskit/net/http/Response<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->L()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_18

    if-eqz p2, :cond_f

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(I)V

    :cond_f
    if-eqz p3, :cond_18

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->f(I)V

    :cond_18
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;)V
    .registers 6

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->i()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result v0

    if-nez v0, :cond_7e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->l()Z

    move-result v0

    if-eqz v0, :cond_7e

    :cond_24
    if-eqz v1, :cond_30

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_30

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->j:Z

    if-eqz v0, :cond_7e

    :cond_30
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->g()Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;

    move-result-object p2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->f(Ljava/lang/Integer;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/LocationSwitches;->b()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->h(Ljava/lang/Integer;)V

    return-void

    :cond_54
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->q()Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;

    move-result-object v2

    invoke-static {v1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bs;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/RequestOptions;)Z

    move-result p2

    if-eqz p2, :cond_7e

    if-eqz v0, :cond_71

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result p2

    if-eqz p2, :cond_71

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/sx$11;

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/sx$11;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void

    :cond_71
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p2

    invoke-interface {p2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aB()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    :cond_7e
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$12;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx$12;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_19

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_19

    :cond_9
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result p1

    const/16 v0, 0xc8

    if-lt p1, v0, :cond_19

    const/16 v0, 0x12c

    if-lt p1, v0, :cond_16

    goto :goto_19

    :cond_16
    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->e(Ljava/lang/String;)V

    :cond_19
    :goto_19
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_20

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/h;->a(Landroid/content/Context;Ljava/util/List;)V

    :cond_20
    :goto_20
    return-void
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/sx$a;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/sx;->b:Lcom/huawei/openalliance/ad/ppskit/sx$a;

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sx$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;JILjava/lang/String;I)V
    .registers 16

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$18;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v5, p3

    move v4, p5

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx$18;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;IJLjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;JILjava/lang/String;Ljava/lang/String;ZI)V
    .registers 10

    move-object p3, p1

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/sx$17;

    move p4, p9

    move p9, p5

    move-object p5, p6

    move-object p6, p7

    move p7, p4

    move-object p4, p2

    move-object p2, p0

    invoke-direct/range {p1 .. p9}, Lcom/huawei/openalliance/ad/ppskit/sx$17;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;Ljava/lang/String;Ljava/lang/String;IZI)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 17

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$4;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sx$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Z)V
    .registers 19

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$5;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Z)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)V
    .registers 11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$3;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/sx$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(ZLjava/util/List;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$1;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/sx$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/util/List;ZLjava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic b()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/sx;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-object p0
.end method

.method public static synthetic c()Lcom/huawei/openalliance/ad/ppskit/sx$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sx;->b:Lcom/huawei/openalliance/ad/ppskit/sx$a;

    return-object v0
.end method

.method private c(Ljava/lang/String;)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_6b

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kl;->c()Z

    move-result v1

    if-eqz v1, :cond_6b

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/e;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/js;

    move-result-object v1

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/js;->a()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aJ(Ljava/lang/String;)I

    move-result v5

    int-to-long v5, v5

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aK(Ljava/lang/String;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_50

    sub-long/2addr v3, v1

    const-wide/32 v1, 0xea60

    mul-long v1, v1, v5

    cmp-long v7, v3, v1

    if-lez v7, :cond_50

    invoke-interface {v0, p1, v8}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aL(Ljava/lang/String;)I

    move-result v0

    int-to-long v0, v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sx$13;

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx$13;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V

    const-wide/16 v3, 0x3e8

    mul-long v0, v0, v3

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    return-void

    :cond_50
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aK(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    aput-object v0, v2, v8

    const-string p1, "is ClctSdkInstAppList Enable: %s , clct SdkApplistIntval: %s min"

    invoke-static {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_6b
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/jw;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->g:Lcom/huawei/openalliance/ad/ppskit/jw;

    return-object p0
.end method

.method private d()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$14;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sx$14;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method private d(Ljava/lang/String;)V
    .registers 14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_68

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    move-result v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->a(I)Z

    move-result v1

    if-eqz v1, :cond_26

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v0, "currently is rest, not reportInsApp"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_26
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v2, "report insApp in sdk"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->be(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->aZ(Ljava/lang/String;)I

    move-result v6

    int-to-long v6, v6

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    cmp-long v11, v6, v8

    if-eqz v11, :cond_5a

    sub-long/2addr v4, v2

    const-wide/32 v2, 0x36ee80

    mul-long v2, v2, v6

    cmp-long v8, v4, v2

    if-lez v8, :cond_5a

    invoke-interface {v0, p1, v10}, Lcom/huawei/openalliance/ad/ppskit/kl;->h(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_5a

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sx$15;

    invoke-direct {v1, p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/sx$15;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/kl;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->b(Ljava/lang/Runnable;)V

    return-void

    :cond_5a
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v10

    const-string p1, "clct app install list to adserver: %s H"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_68
    return-void
.end method

.method private e(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$7;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private f(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$9;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx$9;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Set;)Landroid/util/Pair;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            ">;>;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/hs;

    move-object/from16 v2, p3

    invoke-direct {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/hs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/hs;->a()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->e(Ljava/lang/String;)V

    move-object v4, v2

    goto :goto_17

    :cond_14
    const-string v1, ""

    move-object v4, v1

    :goto_17
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-wide/from16 v5, p4

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)Ljava/util/Map;

    move-result-object v8

    move-object v9, v7

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    sub-long v4, v1, p4

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {v7}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;-><init>()V

    const/4 v10, 0x1

    invoke-virtual {v7, v10}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->c(I)V

    invoke-interface {v8}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_4d

    const/4 v3, -0x1

    const/4 v6, 0x0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v2, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1

    :cond_4d
    move-object/from16 v1, p1

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_57
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v6, 0x0

    if-eqz v3, :cond_a3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v12

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-object v13, v2

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v2

    move-object/from16 v14, p6

    invoke-interface {v14, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_8e

    sget-object v13, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    new-array v15, v10, [Ljava/lang/Object;

    aput-object v3, v15, v6

    const-string v3, "adContentRsp is discard, adType: %s "

    invoke-static {v13, v3, v15}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v3, 0x0

    move-object v13, v3

    :cond_8e
    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    move-object/from16 v15, p2

    invoke-static {v1, v15, v3, v13, v12}, Lcom/huawei/openalliance/ad/ppskit/uc;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-eqz v13, :cond_9a

    invoke-direct {v0, v1, v13, v12}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)V

    :cond_9a
    invoke-virtual {v7, v13}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Ljava/lang/Object;)V

    const/4 v6, 0x0

    move v3, v12

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    goto :goto_57

    :cond_a3
    invoke-direct {v0, v6, v9, v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(ZLjava/util/List;Ljava/lang/String;)V

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, v2, v8}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method public a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-object v0
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;II)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;II)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 17

    const/4 v11, 0x0

    if-nez p2, :cond_4

    return-object v11

    :cond_4
    :try_start_4
    invoke-virtual/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v5, p1, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;ILjava/util/List;)Ljava/util/List;

    move-result-object v5

    const/16 v6, 0x10

    if-ne v6, p3, :cond_1f

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v6, p1, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/lang/String;ILjava/util/List;)Ljava/util/List;

    move-result-object v0

    move-object v8, v0

    goto :goto_20

    :catchall_1d
    move-exception v0

    goto :goto_35

    :cond_1f
    move-object v8, v11

    :goto_20
    invoke-direct/range {p0 .. p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move v3, p3

    move/from16 v10, p4

    invoke-direct/range {v1 .. v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;ZI)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v0
    :try_end_34
    .catchall {:try_start_4 .. :try_end_34} :catchall_1d

    return-object v0

    :goto_35
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "request splash ad error: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v11
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 16

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;)V

    if-eqz p2, :cond_a

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v0

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    const/16 v2, 0x3c

    invoke-interface {v1, p1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;ILjava/util/List;)Ljava/util/List;

    move-result-object v7

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    if-nez v0, :cond_20

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :cond_20
    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v5, 0x3c

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    invoke-direct/range {v3 .. v11}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;ILjava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->e:Lcom/huawei/openalliance/ad/ppskit/kn;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/kn;->d()Ljava/util/List;

    move-result-object v7

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    if-nez v0, :cond_16

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :cond_16
    if-eqz p2, :cond_1d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v1

    goto :goto_1e

    :cond_1d
    const/4 v1, 0x0

    :goto_1e
    const/4 v2, 0x3

    if-ne p4, v2, :cond_27

    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p5, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;ILjava/util/List;)Ljava/util/List;

    move-result-object p5

    :cond_27
    move-object v5, p5

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->d(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move v3, p4

    invoke-direct/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 14

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_35

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v4

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    if-eqz p3, :cond_27

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    const/4 v3, 0x7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move-object v2, p1

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;ILjava/util/List;J)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_28

    move-object v5, p1

    goto :goto_29

    :cond_27
    move-object v2, p1

    :cond_28
    move-object v5, v0

    :goto_29
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v3, 0x7

    const/4 v6, 0x0

    move-object v1, p0

    move-object v4, p2

    move v9, p3

    invoke-direct/range {v1 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object p1

    return-object p1

    :cond_35
    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 2

    if-eqz p1, :cond_5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-void

    :cond_5
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->h:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZ)V
    .registers 20

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v10, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move-wide/from16 v7, p6

    move/from16 v9, p8

    invoke-virtual/range {v1 .. v10}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZI)V

    return-void

    :cond_16
    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-wide/from16 v6, p6

    move/from16 v8, p8

    invoke-virtual/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZI)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/vl;Lcom/huawei/openalliance/ad/ppskit/ux;JZI)V
    .registers 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p5

    const/4 v12, -0x1

    const/4 v13, 0x0

    if-nez v10, :cond_22

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v2, "dealResponse adContentRsp is null"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(Ljava/lang/Integer;)V

    if-eqz v11, :cond_21

    invoke-interface {v11, v13}, Lcom/huawei/openalliance/ad/ppskit/ux;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_21
    return-void

    :cond_22
    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    invoke-static/range {p9 .. p9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v3, v4, v5

    const-string v3, "dealResponse, preload source: %s"

    invoke-static {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->h(J)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v2

    move-object/from16 v14, p4

    invoke-interface {v14, v1, v10, v2}, Lcom/huawei/openalliance/ad/ppskit/vl;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v15

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->i(J)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->g()V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->b()I

    move-result v3

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_74

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_74

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object v7, v2

    goto :goto_75

    :cond_74
    move-object v7, v13

    :goto_75
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tx;

    iget-object v4, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v6

    invoke-direct {v2, v4, v15, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/tx;-><init>(Landroid/content/Context;Ljava/util/List;ZI)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/util/List;)V

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->g()Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/huawei/openalliance/ad/ppskit/vj;->b(Ljava/util/List;)V

    move/from16 v8, p8

    invoke-interface {v2, v8}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Z)V

    const/16 v4, 0x10

    if-eqz v11, :cond_af

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v5

    if-eq v5, v4, :cond_af

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v6

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v9

    move v5, v3

    const/16 v13, 0x10

    move-wide/from16 v3, p6

    invoke-direct/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;JILjava/lang/String;Ljava/lang/String;ZI)V

    move v3, v5

    goto :goto_b1

    :cond_af
    const/16 v13, 0x10

    :goto_b1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-wide/from16 v6, p6

    move/from16 v9, p9

    invoke-interface {v2, v6, v7, v3, v9}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(JII)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v8

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v1, v4, v5, v12, v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->c(JJ)V

    if-eqz v11, :cond_e0

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v1

    const/16 v13, 0x10

    if-eq v1, v13, :cond_e0

    invoke-virtual {v10}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v1, p1

    move v5, v3

    move v7, v9

    move-wide/from16 v3, p6

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;JILjava/lang/String;I)V

    move-object v7, v0

    move v3, v5

    goto :goto_e1

    :cond_e0
    move-object v7, v0

    :goto_e1
    if-eqz v8, :cond_11f

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v4

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v6

    move-object/from16 v1, p1

    move-object v0, v2

    move-object v2, v8

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    move-object v10, v0

    move-object v8, v1

    if-eqz v2, :cond_11b

    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->q()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->F(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_117

    const/4 v0, 0x2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    if-ne v0, v1, :cond_11c

    :cond_117
    invoke-virtual {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    goto :goto_11c

    :cond_11b
    const/4 v13, 0x0

    :cond_11c
    :goto_11c
    move-object v1, v2

    move-object v2, v13

    goto :goto_126

    :cond_11f
    move-object/from16 v8, p1

    move-object v10, v2

    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_126
    iget-object v9, v7, Lcom/huawei/openalliance/ad/ppskit/sx;->i:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-object/from16 v0, p2

    move-object v6, v15

    invoke-static/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;IJLjava/util/List;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(Ljava/lang/Integer;)V

    if-eqz v11, :cond_13b

    invoke-interface {v11, v1}, Lcom/huawei/openalliance/ad/ppskit/ux;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_13b
    invoke-interface {v10, v8}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/lang/String;)V

    invoke-direct {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;

    move-object v1, v8

    move v8, v3

    move-object v3, v1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v9, p9

    move-object v1, v7

    move-object v2, v14

    move-wide/from16 v6, p6

    invoke-direct/range {v0 .. v11}, Lcom/huawei/openalliance/ad/ppskit/sx$16;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/vl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;JIILcom/huawei/openalliance/ad/ppskit/vj;Lcom/huawei/openalliance/ad/ppskit/ux;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/tj;J)V
    .registers 10

    if-nez p2, :cond_a

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string p2, "dealExsplashCacheResponse adContentRsp is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v1, "dealExsplashCacheResponse"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tx;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-virtual {p3, p1, p2, v2}, Lcom/huawei/openalliance/ad/ppskit/tj;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object p2

    const/4 v3, 0x0

    invoke-direct {v0, v1, p2, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/tx;-><init>(Landroid/content/Context;Ljava/util/List;ZI)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/tj;->a()Ljava/util/List;

    move-result-object p2

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/util/List;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/tj;->b()Ljava/util/List;

    move-result-object p2

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/vj;->b(Ljava/util/List;)V

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Z)V

    invoke-interface {v0, p4, p5, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(JII)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vj;->a()V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result p2

    int-to-long p2, p2

    invoke-interface {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(J)V

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/vl;IJZ)V
    .registers 19

    if-nez p2, :cond_a

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string p2, "null == adContentRsp"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sx;->a:Ljava/lang/String;

    const-string v1, "dealArResponse"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sx$10;

    move-object v3, p0

    move-object v6, p1

    move-object v7, p2

    move-object v5, p3

    move v8, p4

    move-wide/from16 v9, p5

    move/from16 v4, p7

    invoke-direct/range {v2 .. v10}, Lcom/huawei/openalliance/ad/ppskit/sx$10;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;ZLcom/huawei/openalliance/ad/ppskit/vl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;IJ)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    if-nez v0, :cond_d

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :cond_d
    invoke-virtual {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->f:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {v0, p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    move-result-object p1

    return-object p1
.end method

.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 14

    invoke-virtual/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Ljava/lang/String;)V

    if-eqz p2, :cond_4d

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v7

    invoke-direct/range {p0 .. p2}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v1

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    const/16 v2, 0xc

    invoke-interface {v1, p1, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;ILjava/util/List;)Ljava/util/List;

    move-result-object v1

    if-eqz p3, :cond_3e

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    const/16 v6, 0xc

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    move-object v5, p1

    invoke-interface/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;ILjava/util/List;J)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_37

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_37

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_3d

    :cond_37
    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_3e

    :goto_3d
    move-object v1, v2

    :cond_3e
    move-object v4, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v2, 0xc

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v8, p3

    invoke-direct/range {v0 .. v8}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Z)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    move-result-object v1

    return-object v1

    :cond_4d
    const/4 v0, 0x0

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3a

    :cond_9
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/sx;->b:Lcom/huawei/openalliance/ad/ppskit/sx$a;

    if-eqz v0, :cond_15

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$8;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx$8;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sx;->f(Ljava/lang/String;)V

    :cond_26
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ku;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kt;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kt;->a(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kt;->b(Ljava/lang/String;)V

    :cond_3a
    :goto_3a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sx$1)
.class Lcom/huawei/openalliance/ad/ppskit/sx$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Z

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/util/List;ZLjava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->a:Ljava/util/List;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->b:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->a:Ljava/util/List;

    if-eqz v0, :cond_3c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_b

    goto :goto_3c

    :cond_b
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->b:Z

    if-eqz v0, :cond_16

    const/4 v0, 0x2

    :goto_10
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    goto :goto_18

    :cond_16
    const/4 v0, 0x1

    goto :goto_10

    :goto_18
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$1;->c:Ljava/lang/String;

    const-string v3, "$RequestAd"

    const-string v6, ""

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/utils/m;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1e

    :cond_3b
    return-void

    :cond_3c
    :goto_3c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "slotIds is empty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass10 (com.huawei.openalliance.ad.ppskit.sx$10)
.class Lcom/huawei/openalliance/ad/ppskit/sx$10;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/vl;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field final synthetic e:I

.field final synthetic f:J

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;ZLcom/huawei/openalliance/ad/ppskit/vl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;IJ)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->a:Z

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->b:Lcom/huawei/openalliance/ad/ppskit/vl;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->e:I

    iput-wide p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->f:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->a:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->b:Lcom/huawei/openalliance/ad/ppskit/vl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->e:I

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vl;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    goto :goto_1f

    :cond_12
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->b:Lcom/huawei/openalliance/ad/ppskit/vl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->d:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->e:I

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vl;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1f
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sw;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v3

    iget-boolean v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->a:Z

    iget v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->e:I

    invoke-direct {v2, v3, v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/sw;-><init>(Landroid/content/Context;Ljava/util/List;ZI)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->e:I

    invoke-interface {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(I)V

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$10;->f:J

    invoke-interface {v2, v3, v4, v1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(JI)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass11 (com.huawei.openalliance.ad.ppskit.sx$11)
.class Lcom/huawei/openalliance/ad/ppskit/sx$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$11;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$11;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$11;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$11;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass12 (com.huawei.openalliance.ad.ppskit.sx$12)
.class Lcom/huawei/openalliance/ad/ppskit/sx$12;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$12;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$12;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$12;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$12;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cr;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass13 (com.huawei.openalliance.ad.ppskit.sx$13)
.class Lcom/huawei/openalliance/ad/ppskit/sx$13;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$13;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$13;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$13;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$13;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "appInstallList"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/q;->a(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass14 (com.huawei.openalliance.ad.ppskit.sx$14)
.class Lcom/huawei/openalliance/ad/ppskit/sx$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$14;->a:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ik;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$14;->a:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ik;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ik;->a()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass15 (com.huawei.openalliance.ad.ppskit.sx$15)
.class Lcom/huawei/openalliance/ad/ppskit/sx$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/kl;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/kl;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->c:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->c:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "insAppsList"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/q;->a(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->b:Lcom/huawei/openalliance/ad/ppskit/kl;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$15;->a:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->e(Ljava/lang/String;J)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass16 (com.huawei.openalliance.ad.ppskit.sx$16)
.class Lcom/huawei/openalliance/ad/ppskit/sx$16;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/vl;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

.field final synthetic e:J

.field final synthetic f:I

.field final synthetic g:I

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/vj;

.field final synthetic i:Lcom/huawei/openalliance/ad/ppskit/ux;

.field final synthetic j:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/vl;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;JIILcom/huawei/openalliance/ad/ppskit/vj;Lcom/huawei/openalliance/ad/ppskit/ux;)V
    .registers 12

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->j:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->a:Lcom/huawei/openalliance/ad/ppskit/vl;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->c:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->d:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iput-wide p6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->e:J

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->f:I

    iput p9, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->g:I

    iput-object p10, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    iput-object p11, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->i:Lcom/huawei/openalliance/ad/ppskit/ux;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tx;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->j:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->a:Lcom/huawei/openalliance/ad/ppskit/vl;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->b:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->c:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->d:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v5

    invoke-interface {v2, v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/vl;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->d:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v3

    const/4 v4, 0x1

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/tx;-><init>(Landroid/content/Context;Ljava/util/List;ZI)V

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->e:J

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->f:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->g:I

    invoke-interface {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(JII)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->e:J

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->g:I

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(JI)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    iget-wide v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->e:J

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->g:I

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(JI)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx$16;)V

    const/16 v1, 0xa

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;IZ)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass16.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sx$16$1)
.class Lcom/huawei/openalliance/ad/ppskit/sx$16$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sx$16;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx$16;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->j:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/sx$16;->b:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bW(Ljava/lang/String;)J

    move-result-wide v0

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/sx$16$1$1;

    invoke-direct {v2, p0}, Lcom/huawei/openalliance/ad/ppskit/sx$16$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sx$16$1;)V

    invoke-static {v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/by;->a(Ljava/lang/Runnable;J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->d:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->n()I

    move-result v0

    const/16 v1, 0x10

    if-ne v0, v1, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(J)V

    goto :goto_4c

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->j:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/sx$16;->b:Ljava/lang/String;

    invoke-interface {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/kl;->k(Ljava/lang/String;)I

    move-result v0

    int-to-long v2, v0

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(J)V

    :goto_4c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->i:Lcom/huawei/openalliance/ad/ppskit/ux;

    if-nez v1, :cond_57

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vj;->b()V

    :cond_57
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass16.AnonymousClass1.RunnableC01631 (com.huawei.openalliance.ad.ppskit.sx$16$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/sx$16$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sx$16$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx$16$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    :try_start_0
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->b()Ljava/lang/String;

    move-result-object v0

    const-string v1, "deleteInvalidContents"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16$1;->a:Lcom/huawei/openalliance/ad/ppskit/sx$16;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sx$16;->h:Lcom/huawei/openalliance/ad/ppskit/vj;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vj;->a()V
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return-void

    :catchall_13
    move-exception v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "deleteInvalidContents err: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass17 (com.huawei.openalliance.ad.ppskit.sx$17)
.class Lcom/huawei/openalliance/ad/ppskit/sx$17;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/vj;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:I

.field final synthetic f:Z

.field final synthetic g:I

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;Ljava/lang/String;Ljava/lang/String;IZI)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->d:Ljava/lang/String;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->e:I

    iput-boolean p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->f:Z

    iput p8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    if-eqz v3, :cond_c4

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    invoke-interface {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    move-result-object v4

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/ax;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->d:Ljava/lang/String;

    iget v8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->e:I

    invoke-direct {v7, v5, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    invoke-virtual {v7, v5}, Lcom/huawei/openalliance/ad/ppskit/ax;->a(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/ax;->b(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Lcom/huawei/openalliance/ad/ppskit/ax;->c(Ljava/lang/String;)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->e:I

    invoke-virtual {v7, v1}, Lcom/huawei/openalliance/ad/ppskit/ax;->a(I)V

    const/4 v8, 0x0

    if-eqz v4, :cond_45

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;->a()Z

    move-result v1

    if-nez v1, :cond_4a

    :cond_45
    move-object v6, v4

    move-object v4, v0

    move-object v0, v6

    move-object v6, v7

    goto :goto_a3

    :cond_4a
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->g:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v5

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->b()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_77

    const/4 v5, 0x1

    goto :goto_78

    :cond_77
    const/4 v5, 0x0

    :goto_78
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v5, v6, v3

    const-string v3, "spare ad downloaded: %s"

    invoke-static {v2, v3, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v1, :cond_90

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(Z)V

    return-void

    :cond_90
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    invoke-static {v1, v8}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    iget-boolean v8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->f:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v6, v7

    const/16 v7, 0x67

    move-object v4, v0

    invoke-interface/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;IZLjava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_a3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    invoke-static {v1, v8}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    if-nez v0, :cond_ac

    move-object v9, v8

    goto :goto_b1

    :cond_ac
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;->b()Ljava/lang/String;

    move-result-object v1

    move-object v9, v1

    :goto_b1
    if-nez v0, :cond_b5

    :goto_b3
    move-object v10, v8

    goto :goto_ba

    :cond_b5
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;->c()Ljava/lang/String;

    move-result-object v8

    goto :goto_b3

    :goto_ba
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    const/16 v7, 0x68

    iget-boolean v8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->f:Z

    invoke-interface/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;IZLjava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c4
    move-object v4, v0

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/ax;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->d:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->e:I

    invoke-direct {v6, v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ax;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->c:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->d:Ljava/lang/String;

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->b(Ljava/lang/String;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->e:I

    invoke-virtual {v6, v0}, Lcom/huawei/openalliance/ad/ppskit/ax;->a(I)V

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->a:Ljava/lang/String;

    iget-boolean v8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$17;->f:Z

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v7, 0x65

    invoke-interface/range {v4 .. v10}, Lcom/huawei/openalliance/ad/ppskit/ay;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ax;IZLjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass18 (com.huawei.openalliance.ad.ppskit.sx$18)
.class Lcom/huawei/openalliance/ad/ppskit/sx$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/vj;

.field final synthetic c:I

.field final synthetic d:J

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/vj;IJLjava/lang/String;)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->f:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->c:I

    iput-wide p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->d:J

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 15

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    if-eqz v2, :cond_5d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->c:I

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->d:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->f:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v10

    if-eqz v10, :cond_57

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->b:Lcom/huawei/openalliance/ad/ppskit/vj;

    iget-object v9, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    iget v11, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->c:I

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v12

    invoke-interface/range {v8 .. v13}, Lcom/huawei/openalliance/ad/ppskit/vj;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->b()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    const/4 v4, 0x1

    goto :goto_3d

    :cond_3c
    const/4 v4, 0x0

    :goto_3d
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v4, v3, v2

    const-string v2, "normal ad downloaded: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v0, :cond_51

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    :cond_51
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void

    :cond_57
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$18;->a:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ic;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_5d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.sx$2)
.class Lcom/huawei/openalliance/ad/ppskit/sx$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/util/List;

.field final synthetic f:I

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->e:Ljava/util/List;

    iput p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->f:I

    iput-object p8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->g:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->c:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->d:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->e:Ljava/util/List;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->f:I

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$2;->g:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-virtual/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/huawei/openalliance/ad/ppskit/net/http/Response;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.sx$3)
.class Lcom/huawei/openalliance/ad/ppskit/sx$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->c:Ljava/lang/String;

    iput p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->d:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Lcom/huawei/openalliance/ad/ppskit/sx;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->a()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_23

    const/4 v1, 0x0

    const/4 v4, 0x0

    goto :goto_28

    :cond_23
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    move v4, v1

    :goto_28
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->r()I

    move-result v1

    if-lez v1, :cond_3c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->r()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_3a
    move-object v5, v1

    goto :goto_3e

    :cond_3c
    const/4 v1, 0x0

    goto :goto_3a

    :goto_3e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;->k()Z

    move-result v6

    new-instance v7, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    invoke-direct {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->a(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->j()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->j(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->k()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->k(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->d()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->d(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->e:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->c()J

    move-result-wide v1

    invoke-virtual {v7, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;->c(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->c:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$3;->d:I

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;IILjava/lang/Integer;ZLcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.sx$4)
.class Lcom/huawei/openalliance/ad/ppskit/sx$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:J

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

.field final synthetic g:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;)V
    .registers 9

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->b:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->c:I

    iput-wide p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->d:J

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iput-object p8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->g:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Lcom/huawei/openalliance/ad/ppskit/sx;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->c:I

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->d:J

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$4;->f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.sx$5)
.class Lcom/huawei/openalliance/ad/ppskit/sx$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:J

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

.field final synthetic g:Z

.field final synthetic h:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Z)V
    .registers 10

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->b:Ljava/lang/String;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->c:I

    iput-wide p5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->d:J

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iput-object p8, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    iput-boolean p9, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->g:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 11

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/av;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/av;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->c(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->v()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdTimeStatistics;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->h:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Lcom/huawei/openalliance/ad/ppskit/sx;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/aq;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->c:I

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->d:J

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->e:Lcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->f:Lcom/huawei/openalliance/ad/ppskit/net/http/Response;

    iget-boolean v9, p0, Lcom/huawei/openalliance/ad/ppskit/sx$5;->g:Z

    invoke-virtual/range {v0 .. v9}, Lcom/huawei/openalliance/ad/ppskit/av;->a(Ljava/lang/String;Ljava/lang/String;IJLcom/huawei/openalliance/ad/ppskit/beans/parameter/AdSlotParam;Lcom/huawei/openalliance/ad/ppskit/net/http/Response;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.sx$6)
.class Lcom/huawei/openalliance/ad/ppskit/sx$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field final synthetic c:I

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->c:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->b(Lcom/huawei/openalliance/ad/ppskit/sx;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->c:I

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ts;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v2, :cond_2d

    goto :goto_1e

    :cond_2d
    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/sx$6;->d:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v6

    invoke-static {v5, v6}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-interface {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/ve;->m()V

    goto :goto_1e

    :cond_50
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.sx$7)
.class Lcom/huawei/openalliance/ad/ppskit/sx$7;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$7;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$7;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$7;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->d(Lcom/huawei/openalliance/ad/ppskit/sx;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$7;->a:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->a(Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass8 (com.huawei.openalliance.ad.ppskit.sx$8)
.class Lcom/huawei/openalliance/ad/ppskit/sx$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$8;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$8;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/sx;->c()Lcom/huawei/openalliance/ad/ppskit/sx$a;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$8;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$8;->a:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sx$a;->a(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.AnonymousClass9 (com.huawei.openalliance.ad.ppskit.sx$9)
.class Lcom/huawei/openalliance/ad/ppskit/sx$9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sx;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.huawei.intelligent"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->a:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->X(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ld;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ld;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ld;->k()V

    return-void

    :cond_32
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sx$9;->b:Lcom/huawei/openalliance/ad/ppskit/sx;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/sx;->a(Lcom/huawei/openalliance/ad/ppskit/sx;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/le;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/le;

    move-result-object v0

    const-string v1, "reportConsent"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/le;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/lf;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sx.a (com.huawei.openalliance.ad.ppskit.sx$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/sx$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Landroid/content/Context;Ljava/lang/String;)V
.end method
