###### Class com.huawei.openalliance.ad.ppskit.tu (com.huawei.openalliance.ad.ppskit.tu)
.class public Lcom/huawei/openalliance/ad/ppskit/tu;
.super Lcom/huawei/openalliance/ad/ppskit/tb;


# static fields
.field private static final e:Ljava/lang/String; = "PlacementAdProcessor"


# instance fields
.field private f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field private g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tb;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/vm;)V

    return-void
.end method

.method private a(Ljava/util/ArrayList;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;[BLjava/util/Map;)Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;",
            "[B",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p5

    const/4 v1, 0x0

    if-eqz p3, :cond_115

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_11

    goto/16 :goto_115

    :cond_11
    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v3

    const-string v4, "PlacementAdProcessor"

    if-eqz v3, :cond_33

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "content is null"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_33
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tb$a;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/tb$a;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p3 .. p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v5, 0x0

    :goto_53
    if-ge v5, v3, :cond_114

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v11, v5, 0x1

    move-object v8, v6

    check-cast v8, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-nez v8, :cond_62

    :cond_60
    :goto_60
    move v5, v11

    goto :goto_53

    :cond_62
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-eqz v5, :cond_6f

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v5

    const/16 v6, 0x3c

    invoke-virtual {v8, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    :cond_6f
    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v5

    if-eqz v5, :cond_87

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->w()J

    move-result-wide v5

    const-wide/16 v12, 0x0

    cmp-long v9, v5, v12

    if-lez v9, :cond_87

    move-object/from16 v5, p2

    invoke-direct {p0, v5, v8}, Lcom/huawei/openalliance/ad/ppskit/tu;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z

    move-result v6

    if-nez v6, :cond_8a

    :cond_87
    move-object/from16 v5, p4

    goto :goto_fd

    :cond_8a
    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->d:Ljava/lang/String;

    const/16 v9, 0x3c

    invoke-static/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v6

    move-object/from16 v5, p4

    if-eqz v6, :cond_bd

    invoke-virtual {v6, v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->q()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->F(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->s()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->H(Ljava/lang/String;)V

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->t()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->I(Ljava/lang/String;)V

    :cond_bd
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v8

    if-nez v8, :cond_d0

    iget-object v8, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v9

    invoke-static {v8, v9}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    :cond_d0
    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/tb;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v8

    invoke-direct {p0, v8}, Lcom/huawei/openalliance/ad/ppskit/tu;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z

    move-result v9

    if-nez v9, :cond_f2

    if-eqz v0, :cond_f2

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-nez v9, :cond_ef

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_ef
    invoke-interface {v9, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f2
    invoke-direct {p0, v8, v6}, Lcom/huawei/openalliance/ad/ppskit/tu;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v6

    if-eqz v6, :cond_60

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_60

    :goto_fd
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "content is invalid:"

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_60

    :cond_114
    return-object v2

    :cond_115
    :goto_115
    return-object v1
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tu$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tu$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tu;Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object p1

    if-eqz p1, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    const-string v1, "normal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    :cond_25
    const/4 p1, 0x0

    return p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_50

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object v2

    if-nez v2, :cond_e

    return v1

    :cond_e
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    const-string v3, "normal"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v4, v3, 0x1

    if-nez v3, :cond_46

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v3, v1}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->b(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->j(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    :cond_46
    const/4 p1, 0x2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->i()I

    move-result p2

    if-ne p1, p2, :cond_4f

    const/4 p1, 0x1

    return p1

    :cond_4f
    return v4

    :cond_50
    return v1
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 10

    const/4 v0, 0x0

    if-eqz p2, :cond_88

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_88

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->j()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_19

    goto/16 :goto_88

    :cond_19
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    if-nez v1, :cond_20

    return v0

    :cond_20
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->m()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;

    move-result-object p2

    if-eqz p2, :cond_88

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ParamFromServer;->c()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3b

    goto :goto_88

    :cond_3b
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->s()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;

    move-result-object p2

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->H()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-nez p2, :cond_54

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_54

    const-string p1, "PlacementAdProcessor"

    const-string p2, "use vastInfo"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_54
    if-eqz p2, :cond_88

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->k()Z

    move-result v1

    if-nez v1, :cond_63

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->j()Z

    move-result v1

    if-nez v1, :cond_63

    goto :goto_88

    :cond_63
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->d()J

    move-result-wide v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->k()Z

    move-result v1

    if-eqz v1, :cond_71

    const-wide/32 p1, 0xc800000

    goto :goto_83

    :cond_71
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MediaFile;->l()I

    move-result p2

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;I)J

    move-result-wide p1

    const-wide/16 v5, 0x400

    mul-long p1, p1, v5

    :goto_83
    cmp-long v1, v3, p1

    if-gez v1, :cond_88

    return v2

    :cond_88
    :goto_88
    return v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 13

    const-string v0, "parser"

    const-string v1, "PlacementAdProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    if-nez v0, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/16 v0, 0x1f3

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(I)V

    const-string p1, "response is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->h()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/tb;->b(Ljava/lang/String;Ljava/util/List;)Ljava/util/Map;

    move-result-object v7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_3f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    const/4 v0, 0x0

    invoke-interface {p1, v0, v7}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(Ljava/util/Map;Ljava/util/Map;)V

    const-string p1, "multi ad is null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_3f
    new-instance v8, Ljava/util/HashMap;

    const/4 v2, 0x4

    invoke-direct {v8, v2}, Ljava/util/HashMap;-><init>(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v6

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v2

    const/16 v4, 0xc8

    if-eq v4, v2, :cond_7a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v2, v4, v10

    const/4 v2, 0x1

    aput-object v9, v4, v2

    const-string v2, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_7a
    move-object v2, p0

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tu;->a(Ljava/util/ArrayList;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;[BLjava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_99

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v10

    if-nez v10, :cond_96

    invoke-interface {v5, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_99

    :cond_96
    invoke-virtual {v8, v9, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_99
    :goto_99
    move-object p1, v4

    goto :goto_4f

    :cond_9b
    move-object v2, p0

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/tb;->a:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/util/List;)V

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/tb;->c:Lcom/huawei/openalliance/ad/ppskit/vm;

    if-eqz p1, :cond_af

    invoke-interface {p1, v8, v7}, Lcom/huawei/openalliance/ad/ppskit/vm;->a(Ljava/util/Map;Ljava/util/Map;)V

    iget-object p1, v2, Lcom/huawei/openalliance/ad/ppskit/tb;->b:Landroid/content/Context;

    iget-object v0, v2, Lcom/huawei/openalliance/ad/ppskit/tu;->g:Ljava/lang/String;

    invoke-direct {p0, p1, v0, v8}, Lcom/huawei/openalliance/ad/ppskit/tu;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V

    :cond_af
    return-void
.end method


# virtual methods
.method public b(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;)V
    .registers 3

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->f:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tu;->g:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tu;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tu.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tu$1)
.class Lcom/huawei/openalliance/ad/ppskit/tu$1;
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

.field final synthetic c:Ljava/util/Map;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tu;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tu;Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->d:Lcom/huawei/openalliance/ad/ppskit/tu;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->c:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->c:Ljava/util/Map;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/ts;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->a:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v1

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v2, :cond_23

    goto :goto_14

    :cond_23
    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/ti;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tu$1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ws;->a(Landroid/content/Context;I)Lcom/huawei/openalliance/ad/ppskit/wz;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ti;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/wz;)V

    invoke-interface {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/ve;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-interface {v3}, Lcom/huawei/openalliance/ad/ppskit/ve;->n()V

    goto :goto_14

    :cond_3c
    return-void
.end method
