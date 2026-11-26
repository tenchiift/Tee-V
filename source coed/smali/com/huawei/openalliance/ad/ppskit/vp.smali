###### Class com.huawei.openalliance.ad.ppskit.vp (com.huawei.openalliance.ad.ppskit.vp)
.class public Lcom/huawei/openalliance/ad/ppskit/vp;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vo;


# static fields
.field public static final a:Ljava/lang/String; = "_VIDEO_"

.field private static final b:Ljava/lang/String; = "NativeAdParser3"

.field private static final c:Ljava/lang/String; = "videoDwnNetwork"

.field private static final d:Ljava/lang/String; = "videoPlayMode"


# instance fields
.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/openalliance/ad/ppskit/jw;

.field private g:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private h:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

.field private i:Ljava/lang/String;

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:I

.field private n:I

.field private o:I

.field private p:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZZZLjava/util/concurrent/atomic/AtomicInteger;I)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->m:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->n:I

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->o:I

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->e:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->j:Z

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->l:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->f:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->g:Lcom/huawei/openalliance/ad/ppskit/kg;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p3, Ljava/io/File;->separator:Ljava/lang/String;

    const-string p4, "pps"

    const-string v0, "tmaterial"

    invoke-static {p2, p3, p4, p3, v0}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->i:Ljava/lang/String;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->h:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->o:I

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;)Lcom/huawei/openalliance/ad/ppskit/handlers/ai;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->h:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_62

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_62

    :cond_a
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v2

    if-eqz v2, :cond_30

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->b()Ljava/lang/String;

    move-result-object v0

    :cond_30
    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->d()I

    move-result p1

    if-nez p1, :cond_4e

    :cond_4c
    const/4 p1, 0x1

    goto :goto_4f

    :cond_4e
    const/4 p1, 0x0

    :goto_4f
    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    const-string p1, "tmaterial"

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    return-object v1

    :cond_62
    :goto_62
    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 6

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->h()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string p1, "tplate"

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    return-object v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->e:Landroid/content/Context;

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vp;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "tplate"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_13

    return-object p1

    :cond_13
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vp;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->b()I

    move-result v0

    if-lez v0, :cond_14

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->c()I

    move-result v0

    if-gtz v0, :cond_32

    :cond_14
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Ljava/lang/String;)Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    if-lez v0, :cond_32

    if-lez p2, :cond_32

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->b(I)V

    :cond_32
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 8

    const-string v0, "videoPlayMode"

    const-string v1, "videoDwnNetwork"

    const/4 v2, 0x0

    :try_start_5
    new-instance v3, Lorg/json/JSONArray;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->a()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_13
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge p1, v4, :cond_3b

    invoke-virtual {v3, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2c

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->n:I

    goto :goto_38

    :catchall_2a
    move-exception p1

    goto :goto_3c

    :cond_2c
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_38

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    iput v4, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->m:I
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_2a

    :cond_38
    :goto_38
    add-int/lit8 p1, p1, 0x1

    goto :goto_13

    :cond_3b
    return-void

    :goto_3c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "NativeAdParser3"

    const-string v1, "getTemplateContext err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vp$3;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/vp$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->h:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->o:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_28

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :goto_29
    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->d(Z)V

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Ljava/util/Map;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(Ljava/util/Map;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->o:I

    if-ne v0, v1, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    const/16 v1, -0xa

    invoke-interface {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/tq$a;->a(IZ)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 15

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 v3, 0x1

    aput-object v0, v2, v3

    const-string v0, "NativeAdParser3"

    const-string v3, "dealVideo, adId: %s, directCacheVideo: %s."

    invoke-static {v0, v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vp$2;

    move-object v1, p0

    move-object v7, p1

    move-object v3, p2

    move-wide v4, p3

    move-object v2, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/vp$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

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

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->o:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->p:Ljava/util/concurrent/atomic/AtomicInteger;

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

.method private a()Z
    .registers 5

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->m:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_1e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/vp;->b()Z

    move-result v0

    if-nez v0, :cond_1e

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->n:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "NativeAdParser3"

    const-string v3, "cache mode video is not allowed to download in network %d"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_1e
    return v1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)Z
    .registers 15

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/vp;->c()V

    const/4 v0, 0x0

    if-eqz p1, :cond_c1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_c1

    :cond_12
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v4, 0x1

    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    if-nez v5, :cond_30

    goto :goto_21

    :cond_30
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v6

    const-string v7, "NativeAdParser3"

    if-eqz v6, :cond_6c

    invoke-direct {p0, v5, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v6

    invoke-direct {p0, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_51

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v8

    invoke-virtual {v8, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->b(Ljava/lang/String;)V

    invoke-direct {p0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;)V

    goto :goto_6c

    :cond_51
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->b()Ljava/lang/String;

    move-result-object v6

    new-array v8, v3, [Ljava/lang/Object;

    aput-object v6, v8, v0

    const-string v6, "download img: %s failed"

    invoke-static {v7, v6, v8}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->h()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_6c

    invoke-direct {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    const/4 v4, 0x0

    :cond_6c
    :goto_6c
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v6

    if-eqz v6, :cond_b0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/vp;->a()Z

    move-result v6

    if-nez v6, :cond_7a

    const/4 v4, 0x0

    goto :goto_21

    :cond_7a
    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->m:I

    if-eq v3, v6, :cond_82

    iget-boolean v6, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    if-eqz v6, :cond_b0

    :cond_82
    const-string v6, "cacheVideo"

    invoke-static {v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v5, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/vp;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v6

    invoke-direct {p0, p1, v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_9d

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->d(Ljava/lang/String;)V

    goto :goto_b0

    :cond_9d
    const-string v6, "dealVideo, download video failed!"

    invoke-static {v7, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->h()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_b0

    invoke-direct {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    const/4 v4, 0x0

    :cond_b0
    :goto_b0
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_21

    :cond_b5
    if-eqz v4, :cond_bd

    invoke-virtual {p2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i(Ljava/util/List;)V

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(Ljava/util/List;)V

    :cond_bd
    invoke-direct {p0, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    return v4

    :cond_c1
    :goto_c1
    return v0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)Z
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "optional"

    invoke-virtual {v2, p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_d
    .catchall {:try_start_2 .. :try_end_d} :catchall_11

    if-ne p1, v0, :cond_10

    return v0

    :cond_10
    return v1

    :catchall_11
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "NativeAdParser3"

    const-string v2, "isOptional err: %s"

    invoke-static {p1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 6

    if-eqz p1, :cond_48

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_48

    :cond_9
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->h()I

    move-result p1

    const/4 v1, 0x1

    if-nez p1, :cond_31

    const/4 p1, 0x1

    goto :goto_32

    :cond_31
    const/4 p1, 0x0

    :goto_32
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    const-string p1, "tmaterial"

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Z)V

    return-object v0

    :cond_48
    :goto_48
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 3

    if-eqz p2, :cond_1b

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string p1, "tplate"

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->g:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1b
    const/4 p1, 0x0

    return-object p1
.end method

.method private b()Z
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->l:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1c

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    if-eqz v0, :cond_a

    goto :goto_1c

    :cond_a
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->n:I

    if-ne v0, v1, :cond_f

    return v1

    :cond_f
    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1a

    return v1

    :cond_1a
    const/4 v0, 0x0

    return v0

    :cond_1c
    :goto_1c
    return v1
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/vp;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/vp;->a()Z

    move-result p0

    return p0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/vp;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->m:I

    return p0
.end method

.method private c()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->f:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/jw;->y()J

    move-result-wide v0

    const-wide/32 v2, 0x5265c00

    add-long/2addr v0, v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-gez v4, :cond_23

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->f:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->d(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->i:Ljava/lang/String;

    const-wide/32 v1, 0x240c8400

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;J)V

    :cond_23
    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/vp;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    return p0
.end method


# virtual methods
.method public a(Ljava/lang/String;JLjava/util/ArrayList;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/tq$a;)Z
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/ArrayList<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Lcom/huawei/openalliance/ad/ppskit/tq$a;",
            ")Z"
        }
    .end annotation

    const/16 v1, 0x63

    invoke-virtual {p5, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i(I)V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->j:Z

    const/4 v7, 0x1

    if-eqz v1, :cond_d

    invoke-virtual {p5, v7}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->c(Z)V

    :cond_d
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->j:Z

    if-nez v1, :cond_1b

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p2

    move-object v2, p5

    move-object v5, p6

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    return v7

    :cond_1b
    const-string v1, "parser, add nativeAd"

    const-string v2, "NativeAdParser3"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual/range {p4 .. p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->h:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v3

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v4

    invoke-virtual {v1, p6, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ap()Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bp;->a(Ljava/lang/Integer;)Z

    move-result v1

    const/4 v7, 0x0

    if-eqz v1, :cond_47

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp;->k:Z

    if-nez v1, :cond_47

    const-string v1, "no cache"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v7

    :cond_47
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/vp$1;

    move-object v1, p0

    move-wide v4, p2

    move-object v3, p5

    move-object v2, p6

    move-object v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/vp$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return v7
.end method

###### Class com.huawei.openalliance.ad.ppskit.vp.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.vp$1)
.class Lcom/huawei/openalliance/ad/ppskit/vp$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic c:J

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/vp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->e:Lcom/huawei/openalliance/ad/ppskit/vp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->c:J

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->e:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->e:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->c:J

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->e:Lcom/huawei/openalliance/ad/ppskit/vp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;)Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    const-string v0, "NativeAdParser3"

    const-string v1, "directCacheVideo success"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_33
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vp.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.vp$2)
.class Lcom/huawei/openalliance/ad/ppskit/vp$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic c:J

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/vp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;Ljava/lang/String;)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->f:Lcom/huawei/openalliance/ad/ppskit/vp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->c:J

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    iput-object p7, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->e:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->f:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->f:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iget-wide v5, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->c:J

    iget-object v7, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;JLcom/huawei/openalliance/ad/ppskit/tq$a;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->f:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->b:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/vp$2;->d:Lcom/huawei/openalliance/ad/ppskit/tq$a;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/tq$a;)V

    :cond_24
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.vp.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.vp$3)
.class Lcom/huawei/openalliance/ad/ppskit/vp$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/vp;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->b:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_63

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v0

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/vp;->b(Lcom/huawei/openalliance/ad/ppskit/vp;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_63

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/vp;->c(Lcom/huawei/openalliance/ad/ppskit/vp;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v1, v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/vp;->d(Lcom/huawei/openalliance/ad/ppskit/vp;)Z

    move-result v0

    if-eqz v0, :cond_63

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_42
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->b:J

    invoke-static {v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->c:Lcom/huawei/openalliance/ad/ppskit/vp;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/vp$3;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/vp;->a(Lcom/huawei/openalliance/ad/ppskit/vp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    goto :goto_42

    :cond_63
    :goto_63
    return-void
.end method
