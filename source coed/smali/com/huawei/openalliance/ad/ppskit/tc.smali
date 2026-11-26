###### Class com.huawei.openalliance.ad.ppskit.tc (com.huawei.openalliance.ad.ppskit.tc)
.class public Lcom/huawei/openalliance/ad/ppskit/tc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vb;


# static fields
.field private static final a:Ljava/lang/String; = "BfeProcessor"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private c:Lcom/huawei/openalliance/ad/ppskit/jr;

.field private d:Lcom/huawei/openalliance/ad/ppskit/jw;

.field private e:Landroid/content/Context;

.field private f:Lcom/huawei/openalliance/ad/ppskit/jv;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/c;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/c;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->c:Lcom/huawei/openalliance/ad/ppskit/jr;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ConfigSpHandler;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jw;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->d:Lcom/huawei/openalliance/ad/ppskit/jw;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/l;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/jv;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->f:Lcom/huawei/openalliance/ad/ppskit/jv;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;
    .registers 10

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->d:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/jw;->aL()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->a(I)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;-><init>()V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;)V

    if-eqz p1, :cond_8c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ak()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->j(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->b(I)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p1

    if-eqz p1, :cond_8c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->d(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->e(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->b()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_6f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->c()I

    move-result v2

    int-to-long v5, v2

    goto :goto_70

    :cond_6f
    move-wide v5, v3

    :goto_70
    cmp-long v2, v5, v3

    if-gtz v2, :cond_78

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->w()J

    move-result-wide v5

    :cond_78
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(Ljava/lang/Long;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->p()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;

    move-result-object p1

    if-eqz p1, :cond_8c

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ApkInfo;->a()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->m(Ljava/lang/String;)V

    :cond_8c
    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, p1, v1

    const-string p2, "BfeProcessor"

    const-string v1, "create sample, type is : %s"

    invoke-static {p2, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/vb;
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tc;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_3e

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3e

    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/aq;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_3e

    const-string p2, "poi"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object p2

    if-eqz p2, :cond_3e

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->l(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_28

    return-void

    :catchall_28
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v0, 0x0

    aput-object p1, p2, v0

    const-string p1, "BfeProcessor"

    const-string v0, "set encryptL ex:%s"

    invoke-static {p1, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3e
    :goto_3e
    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "BfeProcessor"

    const-string v0, "sample record is empty"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tc$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->o(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tc;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    return-void
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 13

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kl;->bT(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long v1, v3, v1

    const-wide/32 v5, 0x5265c00

    const-string v7, "BfeProcessor"

    cmp-long v8, v1, v5

    if-gez v8, :cond_1f

    const-string p1, "cache ad req - still in interval"

    invoke-static {v7, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1f
    invoke-interface {v0, p1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/kl;->l(Ljava/lang/String;J)V

    const-string v0, "request"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v0

    if-nez v0, :cond_2b

    return-void

    :cond_2b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object v1

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->s()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->c(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->u()Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_42

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->h(Ljava/lang/Integer;)V

    :cond_42
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->d()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->f(Ljava/lang/Integer;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->i()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;

    move-result-object p1

    if-eqz p1, :cond_79

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->y()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->i(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/aw;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->h(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->r()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v2, :cond_72

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->g(Ljava/lang/Integer;)V

    :cond_72
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Device;->b()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->c(I)V

    :cond_79
    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->k()Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p3

    const/4 v2, 0x0

    if-nez p3, :cond_93

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;

    if-eqz p1, :cond_93

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSlot30;->d()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(I)V

    :cond_93
    if-eqz p2, :cond_bc

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;->h()Z

    move-result p1

    if-eqz p1, :cond_bc

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :try_start_9f
    const-string p2, "BFE_KS_ALIAS"

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/k;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->g(Ljava/lang/String;)V
    :try_end_a8
    .catchall {:try_start_9f .. :try_end_a8} :catchall_a9

    goto :goto_bc

    :catchall_a9
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v2

    const-string p1, "set encryptL ex:%s"

    invoke-static {v7, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_bc
    :goto_bc
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_10

    const/4 p1, 0x1

    new-array v1, p1, [Ljava/lang/Object;

    aput-object p2, v1, v0

    const-string p2, "BfeProcessor"

    const-string v0, "fail to create %s sample record"

    invoke-static {p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return p1

    :cond_10
    return v0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/tc;->c()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->c:Lcom/huawei/openalliance/ad/ppskit/jr;

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-interface {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/jr;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)J

    return-void
.end method

.method private b(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    return-void

    :cond_b
    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Z
    .registers 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    const/4 v2, 0x0

    const-string v3, "BfeProcessor"

    if-ge v0, v1, :cond_f

    const-string p1, "android version is too low"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_22

    new-array p1, v1, [Ljava/lang/Object;

    aput-object p2, p1, v2

    const-string p2, "fail to create %s sample record, not hms."

    invoke-static {v3, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->j(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_30

    const-string p1, "sample record is not from pad or phone"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_30
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3c

    const-string p1, "sample type is null"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_3c
    const-string v0, "request"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_54

    const-string v0, "poi"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_54

    if-nez p1, :cond_54

    const-string p1, "content empty"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_54
    return v1
.end method

.method private c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object p1

    return-object p1
.end method

.method private c()V
    .registers 21

    move-object/from16 v1, p0

    const-string v0, "hiadkit_bfe_ad.db"

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->f:Lcom/huawei/openalliance/ad/ppskit/jv;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jv;->a()J

    move-result-wide v2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->c()J

    move-result-wide v4

    sub-long v2, v4, v2

    const-wide/32 v6, 0x5265c00

    cmp-long v8, v2, v6

    if-gez v8, :cond_19

    goto/16 :goto_97

    :cond_19
    const-string v2, "deleteExpireSample"

    const-string v3, "BfeProcessor"

    invoke-static {v3, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->d:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jw;->aK()J

    move-result-wide v8

    sub-long v8, v4, v8

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->c:Lcom/huawei/openalliance/ad/ppskit/jr;

    const-class v10, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-interface {v2, v10, v8, v9}, Lcom/huawei/openalliance/ad/ppskit/jr;->a(Ljava/lang/Class;J)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->f:Lcom/huawei/openalliance/ad/ppskit/jv;

    invoke-interface {v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/jv;->a(J)V

    const/4 v8, 0x1

    :try_start_35
    iget-object v9, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    invoke-static {v9}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->g(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v11

    iget-object v13, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->d:Lcom/huawei/openalliance/ad/ppskit/jw;

    invoke-interface {v13}, Lcom/huawei/openalliance/ad/ppskit/jw;->aQ()J

    move-result-wide v13

    const-string v15, "deleteOverLimit limitDbSize:%s"

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16
    :try_end_4b
    .catchall {:try_start_35 .. :try_end_4b} :catchall_98

    const/16 v17, 0x0

    :try_start_4d
    new-array v2, v8, [Ljava/lang/Object;

    aput-object v16, v2, v17

    invoke-static {v3, v15, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v2, 0x7

    :goto_55
    cmp-long v15, v11, v13

    if-lez v15, :cond_97

    add-int/lit8 v11, v2, -0x1

    if-lez v2, :cond_97

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->c:Lcom/huawei/openalliance/ad/ppskit/jr;

    invoke-interface {v2}, Lcom/huawei/openalliance/ad/ppskit/jr;->g_()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v2

    if-eqz v2, :cond_97

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->b()J

    move-result-wide v15

    cmp-long v12, v15, v4

    if-lez v12, :cond_6e

    goto :goto_97

    :cond_6e
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/SampleRecord;->b()J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Lcom/huawei/openalliance/ad/ppskit/utils/dm;->b(J)J

    move-result-wide v15

    move-wide/from16 v18, v6

    add-long v6, v15, v18

    const-string v2, "deleteOverLimit expireTime:%s"

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    new-array v15, v8, [Ljava/lang/Object;

    aput-object v12, v15, v17

    invoke-static {v3, v2, v15}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/tc;->c:Lcom/huawei/openalliance/ad/ppskit/jr;

    invoke-interface {v2, v10, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/jr;->a(Ljava/lang/Class;J)V

    invoke-static {v9, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->g(Landroid/content/Context;Ljava/lang/String;)J

    move-result-wide v6
    :try_end_90
    .catchall {:try_start_4d .. :try_end_90} :catchall_95

    move v2, v11

    move-wide v11, v6

    move-wide/from16 v6, v18

    goto :goto_55

    :catchall_95
    move-exception v0

    goto :goto_9b

    :cond_97
    :goto_97
    return-void

    :catchall_98
    move-exception v0

    const/16 v17, 0x0

    :goto_9b
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v2, v8, [Ljava/lang/Object;

    aput-object v0, v2, v17

    const-string v0, "deleteOverLimit err: %s"

    invoke-static {v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    const-string v0, "install"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Ljava/lang/String;)V

    return-void
.end method

.method public a(IIILjava/lang/String;Ljava/lang/Integer;)V
    .registers 7

    const-string p5, "click"

    invoke-direct {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v0

    invoke-direct {p0, v0, p5}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_d

    return-void

    :cond_d
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p5, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->b(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->c(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->f(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method public a(IILjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string p1, "userclose"

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    return-void

    :cond_d
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p1

    if-nez p1, :cond_30

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_1c
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_30
    const/4 p1, 0x0

    :cond_31
    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->a(Ljava/util/List;)V

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc;->e:Landroid/content/Context;

    if-eqz v0, :cond_10

    if-nez p1, :cond_7

    goto :goto_10

    :cond_7
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tc$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->o(Ljava/lang/Runnable;)V

    return-void

    :cond_10
    :goto_10
    const-string p1, "BfeProcessor"

    const-string v0, "param error or not hms"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .registers 6

    const-string v0, "imp"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    :cond_d
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->d(Ljava/lang/Long;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->i(Ljava/lang/Integer;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->k(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;JJII)V
    .registers 9

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    return-void

    :cond_b
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->b(Ljava/lang/Long;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->c(Ljava/lang/Long;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->d(Ljava/lang/Integer;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;

    move-result-object p1

    invoke-static {p7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord$MetaData;->e(Ljava/lang/Integer;)V

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

.method public b()V
    .registers 2

    const-string v0, "appOpen"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->b(Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tc.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tc$1)
.class Lcom/huawei/openalliance/ad/ppskit/tc$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tc;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc$1;->b:Lcom/huawei/openalliance/ad/ppskit/tc;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tc$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc$1;->b:Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tc$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/db/bean/AdSampleRecord;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tc.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.tc$2)
.class Lcom/huawei/openalliance/ad/ppskit/tc$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/tc;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->b:Lcom/huawei/openalliance/ad/ppskit/tc;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->h()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;

    move-result-object v0

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/App;->c()Ljava/lang/String;

    move-result-object v0

    goto :goto_f

    :cond_d
    const-string v0, ""

    :goto_f
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_16

    return-void

    :cond_16
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;->y()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->b:Lcom/huawei/openalliance/ad/ppskit/tc;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;

    invoke-static {v2, v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/tc;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Lcom/huawei/openalliance/ad/ppskit/beans/server/AdContentReq;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tc$2;->b:Lcom/huawei/openalliance/ad/ppskit/tc;

    invoke-static {v2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/tc;->a(Lcom/huawei/openalliance/ad/ppskit/tc;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Location;Ljava/lang/String;)V

    return-void
.end method
