###### Class com.huawei.openalliance.ad.ppskit.ap (com.huawei.openalliance.ad.ppskit.ap)
.class public Lcom/huawei/openalliance/ad/ppskit/ap;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)I
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/ap;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)I

    move-result p0

    return p0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;IJLjava/util/List;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/lang/String;",
            "IJ",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;)I"
        }
    .end annotation

    if-nez p0, :cond_4

    const/4 p0, -0x1

    return p0

    :cond_4
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    if-nez p1, :cond_17

    invoke-static {p2, p3, p4, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Ljava/lang/String;IJLjava/util/List;)I

    move-result p0

    add-int/lit16 p0, p0, 0x7530

    return p0

    :cond_17
    const/16 p0, 0xc8

    return p0

    :cond_1a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentRsp;->b()I

    move-result p0

    add-int/lit16 p0, p0, 0x4e20

    return p0
.end method

.method private static a(Ljava/lang/String;IJLjava/util/List;)I
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IJ",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;)I"
        }
    .end annotation

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x4

    return p0

    :cond_8
    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :cond_12
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2b

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-eqz v0, :cond_6b

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->q()I

    move-result p0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p()I

    move-result p4

    const/16 v1, 0xc

    if-nez p1, :cond_44

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    if-eq v2, v1, :cond_42

    if-gt p4, p0, :cond_44

    :cond_42
    const/4 p0, 0x2

    return p0

    :cond_44
    const/4 v2, 0x1

    if-ne p1, v2, :cond_51

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result p1

    if-eq p1, v1, :cond_51

    if-le p4, p0, :cond_51

    const/4 p0, 0x3

    return p0

    :cond_51
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->m()J

    move-result-wide p0

    cmp-long p4, p2, p0

    if-ltz p4, :cond_6a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l()J

    move-result-wide p0

    cmp-long p4, p2, p0

    if-lez p4, :cond_62

    goto :goto_6a

    :cond_62
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e()I

    move-result p0

    if-nez p0, :cond_6b

    const/4 p0, 0x5

    return p0

    :cond_6a
    :goto_6a
    return v2

    :cond_6b
    const/4 p0, 0x6

    return p0
.end method

.method private static a(Ljava/lang/String;Ljava/lang/String;II)Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->c(I)V

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(I)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;ILcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;Ljava/lang/String;Ljava/lang/String;)V
    .registers 18

    if-eqz p3, :cond_1d

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->a()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_d

    goto :goto_1d

    :cond_d
    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/ap$3;

    move-object v6, p0

    move v9, p1

    move-object v7, p2

    move-object v8, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    invoke-direct/range {v5 .. v11}, Lcom/huawei/openalliance/ad/ppskit/ap$3;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ap$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ap$4;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ap$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ap$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V
    .registers 14

    if-nez p0, :cond_3

    goto :goto_19

    :cond_3
    const/4 v0, 0x1

    if-eq p4, v0, :cond_19

    const/16 v0, 0x12

    if-ne p4, v0, :cond_b

    goto :goto_19

    :cond_b
    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ap$2;

    move-object v2, p0

    move-object v6, p1

    move-object v7, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ap$2;-><init>(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    :cond_19
    :goto_19
    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)V
    .registers 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, p6, v2

    if-eqz v4, :cond_1d

    cmp-long v2, p6, v0

    if-gez v2, :cond_1d

    if-nez p0, :cond_11

    goto :goto_1d

    :cond_11
    sub-long/2addr v0, p6

    const/4 p6, 0x0

    invoke-static {p3, p4, p5, p6}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Ljava/lang/String;Ljava/lang/String;II)Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    move-result-object p3

    invoke-virtual {p3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(J)V

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    :cond_1d
    :goto_1d
    return-void
.end method

.method private static a(I)Z
    .registers 2

    const/16 v0, 0xc8

    if-lt p0, v0, :cond_e

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_e

    const/16 v0, 0xcc

    if-eq p0, v0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)I
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->s()I

    move-result v0

    const/16 v1, 0x1ee

    if-ne v0, v1, :cond_1a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->x()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_5f

    :cond_13
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->u()I

    move-result v0

    add-int/lit16 v0, v0, 0x4e20

    goto :goto_5f

    :cond_1a
    const/4 v1, -0x2

    if-ne v0, v1, :cond_5f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->m()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    const/16 v0, 0x2711

    goto :goto_5a

    :cond_2c
    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_37

    const/16 v0, 0x2712

    goto :goto_5a

    :cond_37
    const-string v1, "3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_42

    const/16 v0, 0x2713

    goto :goto_5a

    :cond_42
    const-string v1, "4"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    const/16 v0, 0x2714

    goto :goto_5a

    :cond_4d
    const-string v1, "5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_58

    const/16 v0, 0x2715

    goto :goto_5a

    :cond_58
    const/16 v0, 0x2710

    :goto_5a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->r()I

    move-result v1

    add-int/2addr v0, v1

    :cond_5f
    :goto_5f
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->c(I)V

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ap.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ap$1)
.class final Lcom/huawei/openalliance/ad/ppskit/ap$1;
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

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->d:Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ap$1;->d:Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ap.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ap$2)
.class final Lcom/huawei/openalliance/ad/ppskit/ap$2;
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

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:I

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->b:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->c:I

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;-><init>()V

    const-string v2, "reqAndParseAd"

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->b(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->g(Ljava/lang/String;)V

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->c:I

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->c(I)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->d:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->e:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ap$2;->f:Ljava/lang/String;

    invoke-virtual {v0, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/client/ApiStatisticsReq;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ap.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.ap$3)
.class final Lcom/huawei/openalliance/ad/ppskit/ap$3;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

.field final synthetic d:I

.field final synthetic e:Ljava/lang/String;

.field final synthetic f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;ILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->d:I

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->e:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->f:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v1, :cond_3d

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->R()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(Ljava/util/List;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ay()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->a(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->a(Ljava/lang/Integer;)V

    :cond_3d
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;)I

    move-result v7

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->d:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4b

    goto :goto_4c

    :cond_4b
    const/4 v3, 0x0

    :goto_4c
    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;->b(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->e:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->f:Ljava/lang/String;

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;

    iget v6, p0, Lcom/huawei/openalliance/ad/ppskit/ap$3;->d:I

    const-string v2, "13.4.29.300"

    const-string v3, "loadAd"

    invoke-virtual/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/ao;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/DelayInfo;II)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ap.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.ap$4)
.class final Lcom/huawei/openalliance/ad/ppskit/ap$4;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$4;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ap$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$4;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ap$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ao;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method
