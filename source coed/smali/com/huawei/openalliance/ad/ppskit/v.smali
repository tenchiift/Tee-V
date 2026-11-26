###### Class com.huawei.openalliance.ad.ppskit.v (com.huawei.openalliance.ad.ppskit.v)
.class public Lcom/huawei/openalliance/ad/ppskit/v;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "TDownloadUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/v;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/v;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 11

    const-string v0, "checkAndDownloadContent"

    const-string v1, "TDownloadUtil"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-nez p1, :cond_10

    const-string p0, "content is null"

    :goto_c
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_10
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const-string p0, "assets is null"

    goto :goto_c

    :cond_1d
    const-string v2, "tplate"

    invoke-static {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x1

    :cond_31
    :goto_31
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_66

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    if-eqz v7, :cond_31

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v8

    if-nez v8, :cond_46

    goto :goto_31

    :cond_46
    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v8

    invoke-virtual {v8}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, p0, v8}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, p0, v8}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_31

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/v$1;

    invoke-direct {v6, v7, v3}, Lcom/huawei/openalliance/ad/ppskit/v$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Lcom/huawei/openalliance/ad/ppskit/kg;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    const/4 v6, 0x0

    goto :goto_31

    :cond_66
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v4

    if-eqz v4, :cond_b1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_b1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_86
    :goto_86
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

    if-nez v4, :cond_95

    goto :goto_86

    :cond_95
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->g()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, p0, v7}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, p0, v7}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_86

    new-instance v6, Lcom/huawei/openalliance/ad/ppskit/v$2;

    invoke-direct {v6, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/v$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;Lcom/huawei/openalliance/ad/ppskit/kg;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    const/4 v6, 0x0

    goto :goto_86

    :cond_b1
    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    new-array p1, v5, [Ljava/lang/Object;

    aput-object p0, p1, v0

    const-string p0, "result: %s"

    invoke-static {v1, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v6
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 3

    if-eqz p0, :cond_41

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_41

    :cond_9
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object p0

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->h()I

    move-result p0

    const/4 v1, 0x1

    if-nez p0, :cond_31

    const/4 p0, 0x1

    goto :goto_32

    :cond_31
    const/4 p0, 0x0

    :goto_32
    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string p0, "tmaterial"

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Z)V

    return-object v0

    :cond_41
    :goto_41
    const/4 p0, 0x0

    return-object p0
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->h()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string p0, "tplate"

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.v.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.v$1)
.class final Lcom/huawei/openalliance/ad/ppskit/v$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/kg;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Lcom/huawei/openalliance/ad/ppskit/kg;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/v$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/v$1;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/v$1;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/v;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    if-eqz v0, :cond_2a

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string v1, "tplate"

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/v$1;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2a

    :cond_23
    const-string v0, "TDownloadUtil"

    const-string v1, "down asset failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.v.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.v$2)
.class final Lcom/huawei/openalliance/ad/ppskit/v$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/kg;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;Lcom/huawei/openalliance/ad/ppskit/kg;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/v$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/v$2;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/v$2;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/v;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/v$2;->b:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_1a

    :cond_19
    return-void

    :cond_1a
    :goto_1a
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "TDownloadUtil"

    const-string v2, "down motion failed %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
