###### Class com.huawei.openalliance.ad.ppskit.tq (com.huawei.openalliance.ad.ppskit.tq)
.class public Lcom/huawei/openalliance/ad/ppskit/tq;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vi;


# static fields
.field private static final a:Ljava/lang/String; = "NativeAdProcessor"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

.field private c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

.field private d:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private e:Lcom/huawei/openalliance/ad/ppskit/jw;

.field private f:Lcom/huawei/openalliance/ad/ppskit/jx;

.field private g:Ljava/lang/String;

.field private h:Landroid/content/Context;

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:I

.field private m:Ljava/lang/String;

.field private n:I

.field private o:Z

.field private p:Z

.field private q:I

.field private r:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->l:I

    const/4 v1, 0x3

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->n:I

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->o:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->p:Z

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->f:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p1, Ljava/io/File;->separator:Ljava/lang/String;

    const-string v0, "pps"

    const-string v1, "material"

    invoke-static {p2, p1, v0, p1, v1}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->g:Ljava/lang/String;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;
    .registers 2

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p1

    return-object p1

    :cond_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 11

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->m:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->n:I

    move-object v0, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;ILjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tq;)Lcom/huawei/openalliance/ad/ppskit/jx;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->f:Lcom/huawei/openalliance/ad/ppskit/jx;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;
    .registers 8

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->h()I

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_25

    const/4 p1, 0x1

    goto :goto_26

    :cond_25
    const/4 p1, 0x0

    :goto_26
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const-string p1, "material"

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p1

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 3

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_13

    goto :goto_20

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->I()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/h;->a(Landroid/content/Context;Ljava/util/List;)V

    :cond_20
    :goto_20
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->e()I

    move-result v0

    if-lez v0, :cond_c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->f()I

    move-result v0

    if-gtz v0, :cond_22

    :cond_c
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-lez v0, :cond_22

    if-lez p2, :cond_22

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->a(I)V

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->b(I)V

    :cond_22
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V
    .registers 8

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->f:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    new-instance p2, Ljava/util/ArrayList;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v2

    if-ne v1, v2, :cond_2e

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    invoke-virtual {p3, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->d(Z)V

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;J)V
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    const-string v1, "parser"

    const-string v9, "NativeAdProcessor"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    const/4 v10, 0x1

    if-nez v1, :cond_18

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    const/16 v2, 0x1f3

    invoke-interface {v1, v2, v10}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(IZ)V

    return-void

    :cond_18
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_29

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_29

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-interface {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(Ljava/util/List;)V

    :cond_29
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    iget v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->n:I

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->e()Ljava/util/List;

    move-result-object v3

    invoke-static {v1, v2, v3, v8}, Lcom/huawei/openalliance/ad/ppskit/utils/bo;->a(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->d()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    const/16 v11, 0x2bc

    if-eqz v2, :cond_4a

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-interface {v1, v11, v10}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(IZ)V

    return-void

    :cond_4a
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->l()Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/util/List;)V

    new-instance v12, Ljava/util/HashMap;

    const/4 v13, 0x0

    invoke-direct {v12, v13}, Ljava/util/HashMap;-><init>(I)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v14

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Ljava/util/List;)I

    move-result v2

    iput v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v2, v13}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/4 v1, 0x0

    :goto_76
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b1

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->b()I

    move-result v4

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->d()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->g()Ljava/lang/String;

    move-result-object v7

    const/16 v24, 0x0

    const/16 v13, 0xc8

    if-eq v13, v4, :cond_a8

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v13, 0x2

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v4, v13, v24

    aput-object v3, v13, v10

    const-string v4, "ad failed, retcode30: %s, slotId: %s."

    invoke-static {v9, v4, v13}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_a8
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-eqz v4, :cond_b9

    const-string v2, "parser, contents is empty"

    invoke-static {v9, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_b7
    const/4 v13, 0x0

    goto :goto_76

    :cond_b9
    new-instance v4, Ljava/util/ArrayList;

    const/4 v13, 0x4

    invoke-direct {v4, v13}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move/from16 v25, v1

    :goto_c5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a0

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;

    if-nez v1, :cond_de

    const-string v1, "parser, content is null"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    goto :goto_f4

    :cond_de
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->k()Ljava/util/List;

    move-result-object v2

    iget v10, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->n:I

    invoke-virtual {v1, v2, v10}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->a(Ljava/util/List;I)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->c()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v2

    if-nez v2, :cond_f6

    const-string v1, "parser, metaData is null"

    invoke-static {v9, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_f4
    const/4 v10, 0x1

    goto :goto_c5

    :cond_f6
    invoke-direct {v0, v8, v3, v1, v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v1

    if-eqz v1, :cond_137

    invoke-virtual {v1, v14}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->n()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->C(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->F(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->s()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->H(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->t()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->I(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->x()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q(I)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t(Ljava/lang/String;)V

    :cond_137
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v2

    if-eqz v2, :cond_142

    invoke-virtual {v2, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->C(Ljava/lang/String;)V

    :cond_142
    if-eqz v2, :cond_190

    if-eqz v1, :cond_190

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v10

    const/4 v11, 0x3

    if-ne v10, v11, :cond_184

    new-instance v16, Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v10, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    iget-boolean v11, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->j:Z

    move-object/from16 v23, v1

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    move/from16 v19, v1

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->i:Z

    move/from16 v20, v1

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v21, v1

    iget v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    move/from16 v22, v1

    move-object/from16 v17, v10

    move/from16 v18, v11

    invoke-direct/range {v16 .. v22}, Lcom/huawei/openalliance/ad/ppskit/vp;-><init>(Landroid/content/Context;ZZZLjava/util/concurrent/atomic/AtomicInteger;I)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    move-wide/from16 v18, p2

    move-object/from16 v21, v2

    move-object/from16 v17, v3

    move-object/from16 v20, v4

    move-object/from16 v22, v23

    move-object/from16 v23, v1

    invoke-virtual/range {v16 .. v23}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Ljava/lang/String;JLjava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/tq$a;)Z

    move-result v1

    move-object v10, v6

    move-object v11, v7

    move v6, v1

    move-object/from16 v1, v17

    goto :goto_194

    :cond_184
    move-object v10, v6

    move-object v11, v7

    move-object v7, v1

    move-object v6, v2

    move-object v1, v3

    move-wide/from16 v2, p2

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result v6

    goto :goto_194

    :cond_190
    move-object v1, v3

    move-object v10, v6

    move-object v11, v7

    const/4 v6, 0x0

    :goto_194
    if-eqz v6, :cond_198

    const/16 v25, 0x1

    :cond_198
    move-object v3, v1

    move-object v6, v10

    move-object v7, v11

    const/4 v10, 0x1

    const/16 v11, 0x2bc

    goto/16 :goto_c5

    :cond_1a0
    move-object v1, v3

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1aa

    invoke-direct {v0, v12, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    :cond_1aa
    move/from16 v1, v25

    const/4 v10, 0x1

    const/16 v11, 0x2bc

    goto/16 :goto_b7

    :cond_1b1
    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->f:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v2, v5}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/util/List;)V

    invoke-virtual {v12}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1cc

    const-string v2, "parser, nativeAdsMap is empty"

    invoke-static {v9, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v1, :cond_1cb

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    const/16 v2, 0x2bc

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(IZ)V

    :cond_1cb
    return-void

    :cond_1cc
    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-interface {v1, v12}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(Ljava/util/Map;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 16

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 v2, 0x1

    aput-object v0, v1, v2

    const-string v0, "NativeAdProcessor"

    const-string v2, "dealVideo, adId: %s, directCacheVideo: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/tq$2;

    move-object v4, p0

    move-object v9, p1

    move-object v5, p2

    move-wide v6, p3

    move-object v8, p5

    invoke-direct/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/tq$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ")V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dealImage, adId:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "NativeAdProcessor"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->p:Z

    if-eqz v0, :cond_20

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v0

    goto :goto_3b

    :cond_20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_3b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3b
    :goto_3b
    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(Ljava/util/List;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p5, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Ljava/lang/String;)V

    invoke-virtual {p4, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ua;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ua;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vk;->a(Ljava/util/List;)V

    return-void
.end method

.method private a(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;>;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_3

    goto :goto_40

    :cond_3
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_40

    :cond_a
    if-eqz p3, :cond_40

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_40

    :cond_13
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_37

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {p3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->d(Z)V

    :cond_37
    if-eqz v0, :cond_3d

    invoke-interface {v0, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void

    :cond_3d
    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_40
    :goto_40
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z
    .registers 14

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/tq;->c()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p6, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->d(Ljava/lang/String;)V

    invoke-direct {p0, p6, p4, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v1

    const-string v2, "NativeAdProcessor"

    const/4 v3, 0x0

    if-eqz v1, :cond_b4

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b4

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p6, v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p6, v1}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->i()I

    move-result v1

    const/4 v4, 0x1

    if-eq v4, v1, :cond_40

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    if-eqz v1, :cond_a1

    :cond_40
    const-string v1, "cacheVideo."

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    const-wide/32 v5, 0xc800000

    invoke-virtual {v1, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(J)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result v5

    if-nez v5, :cond_69

    const/4 v5, 0x1

    goto :goto_6a

    :cond_69
    const/4 v5, 0x0

    :goto_6a
    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const-string v5, "material"

    invoke-virtual {v1, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Z)V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->d:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p2

    if-eqz p2, :cond_ab

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p3

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_ab

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-static {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p5, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    :cond_a1
    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)V

    invoke-interface {v0, v3, p6}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b(Ljava/util/List;)V

    return v4

    :cond_ab
    const-string p1, "dealVideo, download video failed!"

    :goto_ad
    invoke-static {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/tq;->b()V

    return v3

    :cond_b4
    const-string p1, "dealVideo, download cover failed!"

    goto :goto_ad
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)Z
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->i:Z

    const/4 v1, 0x1

    if-nez v0, :cond_22

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    if-eqz v0, :cond_a

    goto :goto_22

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result v0

    if-ne v0, v1, :cond_11

    return v1

    :cond_11
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result p1

    if-nez p1, :cond_20

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->h:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_20

    return v1

    :cond_20
    const/4 p1, 0x0

    return p1

    :cond_22
    :goto_22
    return v1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z
    .registers 5

    const/4 v0, 0x0

    if-eqz p1, :cond_2b

    if-nez p2, :cond_6

    goto :goto_2b

    :cond_6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->i()I

    move-result p2

    const/4 v1, 0x1

    if-ne v1, p2, :cond_2a

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;)Z

    move-result p2

    if-nez p2, :cond_2a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string p1, "NativeAdProcessor"

    const-string v1, "cache mode video is only allowed to download in network %d"

    invoke-static {p1, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/tq;->b()V

    return v0

    :cond_2a
    return v1

    :cond_2b
    :goto_2b
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/tq;->b()V

    return v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;JLjava/util/ArrayList;Ljava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ")Z"
        }
    .end annotation

    invoke-direct {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z

    move-result v6

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->j:Z

    const/4 v7, 0x1

    if-eqz v1, :cond_e

    if-eqz v6, :cond_e

    invoke-virtual {p6, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Z)V

    :cond_e
    invoke-direct {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    const/16 v1, 0xa

    invoke-virtual {p6, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->l(I)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->j:Z

    if-nez v1, :cond_25

    if-eqz v6, :cond_25

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-object v2, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return v7

    :cond_25
    const/4 v7, 0x0

    if-nez v6, :cond_38

    invoke-direct {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/tq;->c(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z

    move-result v1

    if-eqz v1, :cond_38

    move-object v0, p0

    move-object v1, p1

    move-object v3, p4

    move-object v4, p5

    move-object v2, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return v7

    :cond_38
    const-string v1, "NativeAdProcessor"

    const-string v3, "parser, add nativeAd"

    invoke-static {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p7, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->b(Ljava/lang/String;)V

    invoke-virtual {p7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p6, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Ljava/lang/String;)V

    invoke-virtual {p5, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p4, p6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    if-eqz v1, :cond_69

    if-eqz v6, :cond_69

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tq$1;

    move-object v1, p0

    move-wide v3, p2

    move-object v2, p6

    move-object v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tq$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    :cond_69
    return v7
.end method

.method private b(Ljava/util/List;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;",
            ">;)I"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_29

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Ad30;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-nez v2, :cond_c

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v1

    move v1, v0

    goto :goto_c

    :cond_29
    return v1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object p1

    goto :goto_9

    :cond_8
    move-object p1, v0

    :goto_9
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_17

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    return-object p1

    :cond_17
    return-object v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p0

    return-object p0
.end method

.method private b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->c:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->r:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v1

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->q:I

    if-ne v1, v2, :cond_13

    const/4 v1, 0x1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    const/16 v2, -0xa

    invoke-interface {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(IZ)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z
    .registers 3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object p1

    if-eqz p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    return v0
.end method

.method private c()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->y()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->e:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->d(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->g:Ljava/lang/String;

    const-wide/32 v1, 0x240c8400

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;J)V

    :cond_23
    return-void
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Z
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_8

    return v0

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->m()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->e()Ljava/util/List;

    move-result-object p1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_1e

    :cond_1d
    return v0

    :cond_1e
    :goto_1e
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->l:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->n:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->m:Ljava/lang/String;

    return-void
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;J)V
    .registers 5

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->b:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;

    invoke-direct {p0, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Ljava/lang/String;J)V

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->j:Z

    return-void
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->l:I

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->k:Z

    return-void
.end method

.method public c(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->i:Z

    return-void
.end method

.method public d(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->o:Z

    return-void
.end method

.method public e(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq;->p:Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tq.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tq$1)
.class Lcom/huawei/openalliance/ad/ppskit/tq$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tq;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->b:J

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_39

    :cond_1b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->b:J

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result v0

    if-eqz v0, :cond_39

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;)Lcom/huawei/openalliance/ad/ppskit/jx;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$1;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string v0, "NativeAdProcessor"

    const-string v1, "directCacheVideo success"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_39
    :goto_39
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tq.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.tq$2)
.class Lcom/huawei/openalliance/ad/ppskit/tq$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/tq;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->b:J

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object v2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/tq;->b(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    invoke-static {v0, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_32

    :cond_1b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->b:J

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->e:Lcom/huawei/openalliance/ad/ppskit/tq;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tq$2;->d:Ljava/lang/String;

    invoke-static {v0, v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/tq;->a(Lcom/huawei/openalliance/ad/ppskit/tq;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;)V

    :cond_32
    :goto_32
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tq.a (com.huawei.openalliance.ad.ppskit.tq$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/tq$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(IZ)V
.end method

.method public abstract a(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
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
