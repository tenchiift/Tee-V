###### Class com.huawei.openalliance.ad.ppskit.uc (com.huawei.openalliance.ad.ppskit.uc)
.class public Lcom/huawei/openalliance/ad/ppskit/uc;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AdFilterManager"

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;I)Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;
    .registers 21

    move-object/from16 v0, p3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    if-nez v0, :cond_11

    const/4 v0, 0x0

    return-object v0

    :cond_11
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_1d

    goto/16 :goto_d7

    :cond_1d
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_21
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_ac

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->e()Ljava/util/List;

    move-result-object v8

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v9

    if-nez v9, :cond_a7

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    invoke-static {v9, v5}, Lcom/huawei/openalliance/ad/ppskit/utils/ae;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)V

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_52
    :goto_52
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a7

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v13, v6

    check-cast v13, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-eqz v13, :cond_52

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v6

    move/from16 v14, p4

    invoke-virtual {v13, v6, v14}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->P()Ljava/util/List;

    move-result-object v6

    invoke-static {v8, v6}, Lcom/huawei/openalliance/ad/ppskit/uc;->a(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-virtual {v13, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->h(Ljava/util/List;)V

    invoke-virtual {v13}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->y()Ljava/util/List;

    move-result-object v6

    move-object/from16 v9, p2

    invoke-static {v9, v6}, Lcom/huawei/openalliance/ad/ppskit/uc;->a(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v12

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->x()I

    move-result v15

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    invoke-static/range {v9 .. v15}, Lcom/huawei/openalliance/ad/ppskit/uc;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;II)Z

    move-result v6

    if-nez v6, :cond_95

    invoke-virtual {v7, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_52

    :cond_95
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->x()I

    move-result v15

    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move/from16 v14, p4

    invoke-static/range {v9 .. v15}, Lcom/huawei/openalliance/ad/ppskit/uc;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;II)V

    goto :goto_52

    :cond_a7
    invoke-virtual {v4, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a(Ljava/util/List;)V

    goto/16 :goto_21

    :cond_ac
    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/bv;->a(Ljava/util/Map;)Z

    move-result v3

    if-nez v3, :cond_b9

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->a(Ljava/util/Map;)V

    :cond_b9
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v3

    sub-long/2addr v3, v1

    invoke-virtual {v0, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->a(J)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_d7

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v1, v2, v5

    const-string v1, "AdFilterManager"

    const-string v3, "filter ad contents, duration: %s ms"

    invoke-static {v1, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_d7
    :goto_d7
    return-object v0
.end method

.method private static a(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uj;",
            ">;"
        }
    .end annotation

    if-eqz p1, :cond_54

    if-nez p0, :cond_5

    goto :goto_54

    :cond_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_1d

    goto :goto_e

    :cond_1d
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4d

    const/4 v2, 0x2

    if-eq v1, v2, :cond_47

    const/4 v2, 0x3

    if-eq v1, v2, :cond_41

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3b

    const/16 v2, 0x63

    if-eq v1, v2, :cond_32

    goto :goto_e

    :cond_32
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ui;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ui;-><init>(Landroid/content/Context;)V

    :goto_37
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_3b
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uf;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/uf;-><init>(Landroid/content/Context;)V

    goto :goto_37

    :cond_41
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/uk;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/uk;-><init>(Landroid/content/Context;)V

    goto :goto_37

    :cond_47
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ue;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ue;-><init>(Landroid/content/Context;)V

    goto :goto_37

    :cond_4d
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ud;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/ud;-><init>(Landroid/content/Context;)V

    goto :goto_37

    :cond_53
    return-object v0

    :cond_54
    :goto_54
    const-string v0, "AdFilterManager"

    if-nez p1, :cond_5d

    const-string p1, "createFilters filterList is null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5d
    if-nez p0, :cond_64

    const-string p0, "createFilters context is null"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_64
    const/4 p0, 0x0

    return-object p0
.end method

.method private static a(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImpEX;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_e

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_e
    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_17

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_17
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const/4 p0, 0x0

    return-object p0

    :cond_1f
    return-object v0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;II)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uj;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "II)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_4

    return v0

    :cond_4
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_8
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/uj;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v8, p4

    move v6, p5

    move v7, p6

    invoke-interface/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/uj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z

    move-result p0

    or-int/2addr v0, p0

    move-object p0, v3

    goto :goto_8

    :cond_22
    return v0
.end method

.method private static b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;II)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/uj;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;",
            "II)V"
        }
    .end annotation

    if-eqz p3, :cond_62

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_6
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/uj;

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v7, p4

    move v5, p5

    move v6, p6

    invoke-interface/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/uj;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z

    move-result p0

    if-eqz p0, :cond_5b

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/uj;->b()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5b

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x1

    if-eqz p1, :cond_51

    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-interface {p1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/2addr p1, p2

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_51
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/uc;->b:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_5b
    move-object p0, v2

    move-object p1, v3

    move-object p2, v4

    move p5, v5

    move p6, v6

    move-object p4, v7

    goto :goto_6

    :cond_62
    return-void
.end method
