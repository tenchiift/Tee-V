###### Class com.huawei.openalliance.ad.ppskit.tz (com.huawei.openalliance.ad.ppskit.tz)
.class public Lcom/huawei/openalliance/ad/ppskit/tz;
.super Lcom/huawei/openalliance/ad/ppskit/te;


# static fields
.field private static final i:Ljava/lang/String; = "TemplateContentProcessor"

.field private static final j:Ljava/lang/String; = "videoDwnNetwork"

.field private static final k:I = -0x1


# instance fields
.field private l:Landroid/content/Context;

.field private m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

.field private n:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private o:Z

.field private p:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 4

    const/4 v0, -0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;ZI)V

    const-string v0, "3"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->p:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->n:Lcom/huawei/openalliance/ad/ppskit/kg;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->o:Z

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tz;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    return-object p0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 6

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_40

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

    return-object v0

    :cond_40
    :goto_40
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;JLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 7

    const/4 v0, 0x0

    if-eqz p1, :cond_77

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_77

    :cond_a
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->o:Z

    if-eqz v1, :cond_24

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/tf;->a(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_24

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result p4

    if-nez p4, :cond_24

    const-string p1, "TemplateContentProcessor"

    const-string p2, "pre content only download in wifi"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_24
    new-instance p4, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {p4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v1

    if-eqz v1, :cond_4a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->b()Ljava/lang/String;

    move-result-object v0

    :cond_4a
    invoke-virtual {p4, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_66

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/ImageExt;->d()I

    move-result p1

    if-nez p1, :cond_68

    :cond_66
    const/4 p1, 0x1

    goto :goto_69

    :cond_68
    const/4 p1, 0x0

    :goto_69
    invoke-virtual {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {p4, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    return-object p4

    :cond_77
    :goto_77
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

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p0

    return-object p0
.end method

.method private a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 9

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    invoke-virtual {v0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    if-eqz p2, :cond_21

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p(Ljava/lang/String;)V

    if-eqz p5, :cond_2e

    invoke-virtual {p5, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_2e

    :cond_21
    if-eqz p5, :cond_2e

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p5, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Integer;)V

    :cond_2e
    :goto_2e
    invoke-static {p1, v1, v0, p5, p4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/c;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/ip;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;)V

    return-object v1

    :cond_32
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Z)Ljava/lang/String;
    .registers 4

    if-eqz p2, :cond_25

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p1

    const/16 p3, 0x10

    if-ne p1, p3, :cond_f

    const/4 p1, 0x0

    goto :goto_10

    :cond_f
    const/4 p1, 0x1

    :goto_10
    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    const-string p1, "tplate"

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->n:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_25
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;",
            "Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x1

    invoke-direct {p0, p1, p5, v0}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_17

    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    const-string v0, "tplate"

    invoke-static {p5, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->b(Ljava/lang/String;)V

    goto :goto_22

    :cond_17
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->h()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/tz;->c(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_22

    const/4 p2, 0x0

    :cond_22
    :goto_22
    invoke-interface {p3, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Z)Ljava/lang/String;
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private a(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->p:Ljava/lang/String;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v1

    const-string v2, "tplate"

    invoke-virtual {v1, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_2e

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2e

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->l()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2e
    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;JII)V
    .registers 15

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tz$3;

    move-object v1, p0

    move-object v5, p1

    move-object v2, p2

    move-wide v3, p3

    move v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tz$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;II)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->c(Ljava/lang/Runnable;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 13

    const-string v1, "TemplateContentProcessor"

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/tz$1;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/tz$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tz$2;

    invoke-direct {p2, p0, v4, v6, v5}, Lcom/huawei/openalliance/ad/ppskit/tz$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p2

    const/4 p3, 0x1

    const/4 p4, 0x0

    :try_start_1b
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2
    :try_end_25
    .catchall {:try_start_1b .. :try_end_25} :catchall_32

    :try_start_25
    const-string v0, "sdk res: %s"

    new-array v4, p3, [Ljava/lang/Object;

    aput-object p1, v4, p4

    invoke-static {v1, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2e
    .catchall {:try_start_25 .. :try_end_2e} :catchall_2f

    goto :goto_46

    :catchall_2f
    move-exception v0

    move-object p1, v0

    goto :goto_35

    :catchall_32
    move-exception v0

    move-object p1, v0

    const/4 v2, 0x0

    :goto_35
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array v0, p3, [Ljava/lang/Object;

    aput-object p1, v0, p4

    const-string p1, "sdk res err: %s"

    invoke-static {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_46
    if-nez v2, :cond_77

    iget-object p1, v3, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_77

    :try_start_50
    invoke-interface {p2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const-string p2, "kit res: %s"

    new-array v0, p3, [Ljava/lang/Object;

    aput-object p1, v0, p4

    invoke-static {v1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_63
    .catchall {:try_start_50 .. :try_end_63} :catchall_64

    goto :goto_77

    :catchall_64
    move-exception v0

    move-object p1, v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, p3, [Ljava/lang/Object;

    aput-object p1, p2, p4

    const-string p1, "kit res err: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_77
    :goto_77
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array p2, p3, [Ljava/lang/Object;

    aput-object p1, p2, p4

    const-string p1, "isExistBoth: %s"

    invoke-static {v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/tz;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tz;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 6

    invoke-direct/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p0

    return p0
.end method

.method private a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/tz;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p1

    return p1

    :cond_d
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result p1

    return p1
.end method

.method private b(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    const-string v1, "tplate"

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_17
    const/4 p1, 0x0

    return-object p1
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z
    .registers 11

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    const-string v4, "tplate"

    move-object v0, p0

    move-object v2, p1

    move-object v3, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_21

    if-eqz p2, :cond_1f

    iget-object p3, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    const-string p4, "tplate"

    invoke-static {p3, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->b(Ljava/lang/String;)V

    :cond_1f
    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I
    .registers 7

    const-string v0, "videoDwnNetwork"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_50

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->a()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_14

    goto :goto_50

    :cond_14
    :try_start_14
    new-instance v1, Lorg/json/JSONArray;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->a()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    :goto_22
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge p1, v3, :cond_50

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_39

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1
    :try_end_36
    .catchall {:try_start_14 .. :try_end_36} :catchall_37

    return p1

    :catchall_37
    move-exception p1

    goto :goto_3c

    :cond_39
    add-int/lit8 p1, p1, 0x1

    goto :goto_22

    :goto_3c
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v2

    const-string p1, "TemplateContentProcessor"

    const-string v1, "getDownNetwork err: %s"

    invoke-static {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_50
    :goto_50
    return v2
.end method

.method private c(Ljava/lang/String;)Z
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

    const-string p1, "TemplateContentProcessor"

    const-string v2, "isOptional err: %s"

    invoke-static {p1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    move-result-object p1

    const-string v0, ""

    const/4 v1, 0x0

    if-eqz p1, :cond_86

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->d()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_86

    :cond_16
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->d()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "TemplateContentProcessor"

    if-eqz v2, :cond_76

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v4

    if-eqz v4, :cond_51

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/tz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_51

    const-string p1, "image not exists"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v2, "image path is null"

    invoke-direct {p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_51
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v4

    if-eqz v4, :cond_1e

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/tz;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1e

    const-string p1, "video not exists"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v2, "video path is null"

    invoke-direct {p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_76
    const-string p1, "spare exists"

    invoke-static {v3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v0, "assets exists"

    const-string v1, "null"

    const/4 v2, 0x1

    invoke-direct {p1, v2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_86
    :goto_86
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v2, "assets is null"

    invoke-direct {p1, v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v6, p3

    const-string v2, "downloadElements start"

    const-string v8, "TemplateContentProcessor"

    invoke-static {v8, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    if-eqz v1, :cond_164

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_164

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_26

    goto/16 :goto_164

    :cond_26
    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-direct/range {p0 .. p1}, Lcom/huawei/openalliance/ad/ppskit/tz;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)I

    move-result v10

    invoke-static/range {p6 .. p6}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->p:Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p(Ljava/lang/String;)V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_44
    move-object v13, v2

    :goto_45
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-eqz v2, :cond_10a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    if-nez v3, :cond_58

    goto/16 :goto_db

    :cond_58
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v2

    if-eqz v2, :cond_a7

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v3, v6, v7, v2}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;JLjava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v1

    if-eqz v1, :cond_91

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_db

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->g()Ljava/lang/String;

    move-result-object v1

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v1, v2, v14

    const-string v1, "asset img path: %s"

    invoke-static {v8, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_db

    :cond_91
    invoke-virtual {v5, v15}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Z)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->p:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Integer;)V

    :goto_9d
    move-object/from16 v1, p1

    move-object v4, v3

    move-object v3, v11

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Ljava/lang/String;

    move-result-object v2

    goto :goto_44

    :cond_a7
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v1

    if-eqz v1, :cond_103

    invoke-direct {v0, v3, v6, v7}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v1

    if-eqz v1, :cond_df

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_db

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->g()Ljava/lang/String;

    move-result-object v1

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v1, v2, v14

    const-string v1, "asset video path: %s"

    invoke-static {v8, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_db
    :goto_db
    move-object/from16 v1, p1

    goto/16 :goto_45

    :cond_df
    invoke-virtual {v5, v15}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Z)V

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->p:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v5, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Integer;)V

    invoke-virtual/range {p1 .. p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v10, v1}, Lcom/huawei/openalliance/ad/ppskit/te;->a(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f6

    goto :goto_9d

    :cond_f6
    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->l:Landroid/content/Context;

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string v1, "video content can only download in wifi"

    invoke-static {v8, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v9

    :cond_103
    move-object/from16 v1, p1

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_45

    :cond_10a
    invoke-virtual {v1, v11}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->l(Ljava/util/List;)V

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aX()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    move-result-object v2

    move-wide v3, v6

    move v5, v10

    move/from16 v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;JII)V

    if-eqz v13, :cond_15b

    move-object/from16 v3, p5

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t(Ljava/lang/String;)V

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->Q(Ljava/lang/String;)V

    const/16 v3, 0x438

    const/16 v4, 0x2d0

    move/from16 v5, p2

    if-ne v15, v5, :cond_14a

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(I)V

    goto :goto_150

    :cond_14a
    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e(I)V

    invoke-virtual {v1, v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->f(I)V

    :goto_150
    const/16 v3, 0xc7

    invoke-virtual {v1, v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->j(I)V

    iget-object v3, v0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v3, v1, v11, v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;)V

    move-object v9, v1

    :cond_15b
    new-array v1, v15, [Ljava/lang/Object;

    aput-object v13, v1, v14

    const-string v2, "downloadElements end, showContentId = %s"

    invoke-static {v8, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_164
    :goto_164
    return-object v9
.end method

.method public a()V
    .registers 14

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const-string v2, "TemplateContentProcessor"

    if-nez v1, :cond_10e

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v5, :cond_109

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-eqz v1, :cond_2c

    goto :goto_12

    :cond_2c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v1, :cond_48

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aU()Ljava/lang/String;

    move-result-object v3

    new-array v4, v9, [Ljava/lang/Object;

    aput-object v1, v4, v11

    aput-object v3, v4, v10

    const-string v1, "begin check %s, %s"

    invoke-static {v2, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_48
    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aW()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_50
    :goto_50
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_109

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v6, v3

    check-cast v6, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    if-eqz v6, :cond_106

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v3

    if-nez v3, :cond_6c

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v3

    if-nez v3, :cond_6c

    goto :goto_50

    :cond_6c
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v3

    if-eqz v3, :cond_85

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->h()Ljava/lang/String;

    move-result-object v4

    new-array v7, v9, [Ljava/lang/Object;

    aput-object v3, v7, v11

    aput-object v4, v7, v10

    const-string v3, "check asset, %s %s"

    invoke-static {v2, v3, v7}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_85
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->h()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/huawei/openalliance/ad/ppskit/tz;->c(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_95

    const-string v3, "is optional"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_50

    :cond_95
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v3

    const-string v12, "media not valid"

    if-eqz v3, :cond_ce

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v4

    if-nez v4, :cond_50

    iget-object v4, v3, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v4, v5, v12}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->d()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Image;->a()Ljava/lang/String;

    move-result-object v4

    new-array v6, v10, [Ljava/lang/Object;

    aput-object v4, v6, v11

    const-string v4, "img is valid: %s"

    invoke-static {v2, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_50

    :cond_ce
    move-object v3, p0

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v4

    if-eqz v4, :cond_50

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v7

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v4

    if-nez v4, :cond_50

    iget-object v4, v3, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v4, v5, v12}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_50

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;->e()Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;

    move-result-object v4

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/beans/openrtb/Video;->a()Ljava/lang/String;

    move-result-object v4

    new-array v6, v10, [Ljava/lang/Object;

    aput-object v4, v6, v11

    const-string v4, "video is valid: %s"

    invoke-static {v2, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto/16 :goto_50

    :cond_106
    move-object v3, p0

    goto/16 :goto_50

    :cond_109
    move-object v3, p0

    goto/16 :goto_12

    :cond_10c
    move-object v3, p0

    return-void

    :cond_10e
    move-object v3, p0

    const-string v0, "trimAllContents, cacheContents is empty."

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(J)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_23

    :cond_d
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_11
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v0, "deleteExpireContents"

    invoke-virtual {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_11

    :cond_23
    :goto_23
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 4

    if-nez p1, :cond_a

    const-string p1, "TemplateContentProcessor"

    const-string p2, "fail to delete content, content is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz;->m:Lcom/huawei/openalliance/ad/ppskit/handlers/ai;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/ai;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string p1, "TemplateContentProcessor"

    const-string p2, "delete content records is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_18

    :cond_28
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tz.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tz$1)
.class Lcom/huawei/openalliance/ad/ppskit/tz$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

.field final synthetic e:Lcom/huawei/openalliance/ad/ppskit/tz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->e:Lcom/huawei/openalliance/ad/ppskit/tz;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->d:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->e:Lcom/huawei/openalliance/ad/ppskit/tz;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->b:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tz$1;->d:Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/tz$1;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.tz.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.tz$2)
.class Lcom/huawei/openalliance/ad/ppskit/tz$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->d:Lcom/huawei/openalliance/ad/ppskit/tz;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->d:Lcom/huawei/openalliance/ad/ppskit/tz;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->d:Lcom/huawei/openalliance/ad/ppskit/tz;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$2;->c:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;)Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/tz$2;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.tz.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.tz$3)
.class Lcom/huawei/openalliance/ad/ppskit/tz$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

.field final synthetic b:J

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic d:I

.field final synthetic e:I

.field final synthetic f:Lcom/huawei/openalliance/ad/ppskit/tz;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;JLcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;II)V
    .registers 8

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->f:Lcom/huawei/openalliance/ad/ppskit/tz;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    iput-wide p3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->b:J

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput p6, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->d:I

    iput p7, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    if-eqz v0, :cond_72

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_72

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->a:Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/TemplateData;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_72

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->f:Lcom/huawei/openalliance/ad/ppskit/tz;

    iget-wide v3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->b:J

    invoke-static {v2, v1, v3, v4}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object v10

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v10, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    if-eqz v1, :cond_48

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->f:Lcom/huawei/openalliance/ad/ppskit/tz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/MotionData;->g()Ljava/lang/String;

    move-result-object v9

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/v3/Asset;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Z

    move-result v1

    if-eqz v1, :cond_48

    goto :goto_72

    :cond_48
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->f:Lcom/huawei/openalliance/ad/ppskit/tz;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->d:I

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    invoke-virtual {v10, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Z)V

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->e:I

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Integer;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->f:Lcom/huawei/openalliance/ad/ppskit/tz;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tz$3;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v3, 0x0

    invoke-static {v1, v2, v10, v3}, Lcom/huawei/openalliance/ad/ppskit/tz;->a(Lcom/huawei/openalliance/ad/ppskit/tz;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Z)Ljava/lang/String;

    goto :goto_18

    :cond_72
    :goto_72
    return-void
.end method
