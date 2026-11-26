###### Class com.huawei.openalliance.ad.inter.f (com.huawei.openalliance.ad.inter.f)
.class public Lcom/huawei/openalliance/ad/inter/f;
.super Ljava/lang/Object;


# static fields
.field private static Code:Lcom/huawei/openalliance/ad/inter/f;

.field private static final V:[B


# instance fields
.field private I:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/inter/f;->V:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/inter/f;->I:Landroid/content/Context;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/f;
    .registers 1
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/inter/f;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/f;

    move-result-object p0

    return-object p0
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Z)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->I(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/inter/f;->I:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-static {v0, p1, v1, p2, p3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;)V

    return-void
.end method

.method private Code(Lcom/huawei/openalliance/ad/inter/data/d;Ljava/lang/Long;Z)V
    .registers 13

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/huawei/openalliance/ad/inter/f;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Z)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->f()J

    move-result-wide v0

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->e()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->s()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/inter/f;->I:Landroid/content/Context;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v3

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->t()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 p1, 0x7

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    move-object v7, p2

    invoke-static/range {v2 .. v8}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Boolean;)V

    return-void
.end method

.method private static V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/inter/f;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/inter/f;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/inter/f;->Code:Lcom/huawei/openalliance/ad/inter/f;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/inter/f;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/inter/f;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/inter/f;->Code:Lcom/huawei/openalliance/ad/inter/f;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/inter/f;->Code:Lcom/huawei/openalliance/ad/inter/f;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public Code(Ljava/util/List;)V
    .registers 23
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-static/range {p1 .. p1}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto/16 :goto_b2

    :cond_a
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_10
    if-ge v3, v1, :cond_b2

    move-object/from16 v4, p1

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;

    if-nez v5, :cond_1e

    goto/16 :goto_ae

    :cond_1e
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;->Code()Lcom/huawei/openalliance/ad/inter/data/d;

    move-result-object v6

    if-eqz v6, :cond_ae

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/inter/data/d;->y()Z

    move-result v7

    if-nez v7, :cond_2c

    goto/16 :goto_ae

    :cond_2c
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;->Z()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;->B()Ljava/lang/Long;

    move-result-object v8

    if-nez v8, :cond_3b

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v8

    goto :goto_43

    :cond_3b
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/inter/data/AdEventRecord;->B()Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    :goto_43
    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    add-int/lit8 v5, v1, -0x1

    const/4 v8, 0x1

    if-lt v3, v5, :cond_4e

    const/4 v5, 0x1

    goto :goto_4f

    :cond_4e
    const/4 v5, 0x0

    :goto_4f
    const-string v9, "imp"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5b

    invoke-direct {v0, v6, v15, v5}, Lcom/huawei/openalliance/ad/inter/f;->Code(Lcom/huawei/openalliance/ad/inter/data/d;Ljava/lang/Long;Z)V

    goto :goto_ae

    :cond_5b
    const-string v9, "showStart"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6b

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v6

    invoke-direct {v0, v6, v15, v5}, Lcom/huawei/openalliance/ad/inter/f;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Z)V

    goto :goto_ae

    :cond_6b
    const-string v9, "click"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8e

    iget-object v10, v0, Lcom/huawei/openalliance/ad/inter/f;->I:Landroid/content/Context;

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v11

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v19

    const/16 v20, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object/from16 v18, v15

    const-string v15, "adcontentinterface"

    const/16 v16, 0xc

    const/16 v17, 0x0

    invoke-static/range {v10 .. v20}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Ljava/lang/Long;Ljava/lang/Boolean;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    goto :goto_ae

    :cond_8e
    move-object/from16 v18, v15

    const-string v9, "intentSuccess"

    invoke-virtual {v9, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ae

    iget-object v10, v0, Lcom/huawei/openalliance/ad/inter/f;->I:Landroid/content/Context;

    invoke-interface {v6}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object v11

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const/4 v14, 0x0

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    const-string v12, "intentSuccess"

    move-object/from16 v15, v18

    invoke-static/range {v10 .. v16}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Long;Ljava/lang/Boolean;)V

    :cond_ae
    :goto_ae
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_10

    :cond_b2
    :goto_b2
    return-void
.end method
