###### Class com.huawei.openalliance.ad.ppskit.te (com.huawei.openalliance.ad.ppskit.te)
.class public Lcom/huawei/openalliance/ad/ppskit/te;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vd;


# static fields
.field private static final i:Ljava/lang/String; = "ContentProcessor"


# instance fields
.field protected a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected c:I

.field protected d:Z

.field protected e:Lcom/huawei/openalliance/ad/ppskit/jx;

.field protected f:Landroid/content/Context;

.field protected g:Lcom/huawei/openalliance/ad/ppskit/ay;

.field protected h:Lcom/huawei/openalliance/ad/ppskit/ip;

.field private j:Lcom/huawei/openalliance/ad/ppskit/kg;

.field private k:Lcom/huawei/openalliance/ad/ppskit/kl;

.field private l:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;ZI)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;ZI)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    if-eqz p2, :cond_10

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    goto :goto_11

    :cond_10
    const/4 v2, 0x0

    :goto_11
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v2, v4, v1

    aput-object v3, v4, v0

    const-string v0, "ContentProcessor"

    const-string v1, "ContentProcessor - content records size: %d isPreContent: %s"

    invoke-static {v0, v1, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->a:Ljava/util/List;

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->j:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->k:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    const-string p2, "ar"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZI)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v1

    const-string v1, "ContentProcessor"

    const-string v2, "ContentProcessor - isPreContent: %s"

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/z;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kg;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->j:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->k:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/ao;

    invoke-direct {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    const-string p2, "ar"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 8

    const-string v0, "downloadAndSaveContent"

    const-string v1, "ContentProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    const/4 v2, 0x0

    if-nez v0, :cond_1a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v0

    if-nez v0, :cond_1a

    const-string p1, "no material"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_1a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v0

    const/16 v3, 0x9

    if-eq v0, v3, :cond_30

    const/16 v3, 0xc

    if-ne v0, v3, :cond_27

    goto :goto_30

    :cond_27
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->N()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p2

    goto :goto_4e

    :cond_30
    :goto_30
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->O()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p2

    goto :goto_4e

    :cond_43
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ap;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string p2, "video content can only download in wifi"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    move-object p2, v2

    :goto_4e
    if-eqz p2, :cond_6e

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result p3

    const/16 v0, 0x10

    if-ne p3, v0, :cond_5d

    const/4 p3, 0x0

    goto :goto_5e

    :cond_5d
    const/4 p3, 0x1

    :goto_5e
    invoke-virtual {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->j:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p2

    if-eqz p2, :cond_6e

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p2

    goto :goto_6f

    :cond_6e
    move-object p2, v2

    :goto_6f
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_8f

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->d(Ljava/lang/String;Ljava/lang/String;)J

    move-result-wide p2

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a(J)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object p1

    :cond_8f
    return-object v2
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 13

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, v1, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x4

    new-array v5, v5, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v0, v5, v7

    const/4 v7, 0x1

    aput-object v2, v5, v7

    const/4 v2, 0x2

    aput-object v3, v5, v2

    const/4 v2, 0x3

    aput-object v4, v5, v2

    const-string v2, "ContentProcessor"

    const-string v3, "downContent: %s isExist: %s isPreContent: %s preload source: %s"

    invoke-static {v2, v3, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz p1, :cond_49

    iget-boolean v2, v1, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-nez v2, :cond_49

    invoke-virtual {p0, v6, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-direct {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/te;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object v6

    :cond_49
    if-eqz p1, :cond_80

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string p2, "updateTime"

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_65

    iget-object p2, v1, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p2, v6, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_6a

    :cond_65
    iget-object p2, v1, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p2, v6, p1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    :goto_6a
    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object p1

    const-string p2, "normal"

    invoke-virtual {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ar"

    invoke-virtual {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v6}, Lcom/huawei/openalliance/ad/ppskit/te;->c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object v6

    :cond_80
    iget p1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    if-eq v7, p1, :cond_93

    const/16 v0, 0x12

    if-eq p1, v0, :cond_93

    const/16 v0, 0x10

    if-ne v0, p1, :cond_8d

    goto :goto_93

    :cond_8d
    iget-object p1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p1, v6}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-object v6

    :cond_93
    :goto_93
    invoke-direct {p0, v6, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p(Ljava/lang/String;)V

    invoke-direct {p0, v6, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 8

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->h()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_23

    const/4 v1, 0x1

    goto :goto_24

    :cond_23
    const/4 v1, 0x0

    :goto_24
    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {v0, p3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    const-string p3, "gif"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->b()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_48

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->k:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->b(Ljava/lang/String;)I

    move-result p1

    goto :goto_52

    :cond_48
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->k:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->c(Ljava/lang/String;)I

    move-result p1

    :goto_52
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(I)V

    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;
    .registers 6

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->a()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->h()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->j()I

    move-result p1

    const/4 p2, 0x1

    if-nez p1, :cond_23

    const/4 p1, 0x1

    goto :goto_24

    :cond_23
    const/4 p1, 0x0

    :goto_24
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Ljava/lang/Long;)V

    const-wide/32 p1, 0xc800000

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(J)V

    return-object v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_11
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    const-string v1, "normal"

    invoke-virtual {v0, p1, v1}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_49

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_49

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentResource;->l()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    aput-object p1, p2, v0

    const-string v0, "ContentProcessor"

    const-string v1, "resource record exists: %s"

    invoke-static {v0, v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    :cond_49
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 10

    const-string v0, "IOException unZipArFile:"

    const-string v1, "ContentProcessor"

    :try_start_4
    invoke-static {p3, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_32

    const-string v2, "unzip ar success"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-virtual {p4, v2, p5, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Landroid/content/Context;Ljava/lang/String;I)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p4

    if-nez p4, :cond_22

    return-object p2

    :cond_22
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p4

    const-string p5, "2"

    invoke-interface {p2, p4, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/ay;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_56

    :catch_2e
    move-exception p1

    goto :goto_43

    :catch_30
    move-exception p1

    goto :goto_47

    :cond_32
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p4

    const-string p5, "1"

    invoke-interface {p2, p4, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/ay;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    const-string p1, "unzip has failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_42} :catch_30
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_42} :catch_2e

    goto :goto_56

    :goto_43
    invoke-static {p1, v0, v1}, Lcom/applovin/impl/mediation/ads/d;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_56

    :goto_47
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_56
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/ip;->j(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;J)V
    .registers 8

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3d

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p2

    if-eqz p2, :cond_14

    goto :goto_3d

    :cond_14
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_18
    :goto_18
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p2, :cond_18

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "invalidtime"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d(J)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p2, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_18

    :cond_3d
    :goto_3d
    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p3, p1, p2, p4}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 11

    const-string v0, "ContentProcessor"

    const/4 v1, 0x0

    if-eqz p3, :cond_81

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    goto/16 :goto_81

    :cond_d
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/te$3;

    invoke-direct {v3, p0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p2

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/te$4;

    invoke-direct {v3, p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/te$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->a(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object p1

    const/4 v3, 0x1

    :try_start_24
    invoke-interface {p2}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4
    :try_end_2e
    .catchall {:try_start_24 .. :try_end_2e} :catchall_3a

    :try_start_2e
    const-string v5, "sdk res: %s"

    new-array v6, v3, [Ljava/lang/Object;

    aput-object p2, v6, v1

    invoke-static {v0, v5, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_37
    .catchall {:try_start_2e .. :try_end_37} :catchall_38

    goto :goto_4d

    :catchall_38
    move-exception p2

    goto :goto_3c

    :catchall_3a
    move-exception p2

    const/4 v4, 0x0

    :goto_3c
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    new-array v5, v3, [Ljava/lang/Object;

    aput-object p2, v5, v1

    const-string p2, "sdk res err: %s"

    invoke-static {v0, p2, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_4d
    if-nez v4, :cond_80

    if-nez v2, :cond_80

    :try_start_51
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    if-eqz v4, :cond_65

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    goto :goto_65

    :catchall_63
    move-exception p1

    goto :goto_6f

    :cond_65
    :goto_65
    const-string p2, "kit res: %s"

    new-array p3, v3, [Ljava/lang/Object;

    aput-object p1, p3, v1

    invoke-static {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_6e
    .catchall {:try_start_51 .. :try_end_6e} :catchall_63

    goto :goto_80

    :goto_6f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    new-array p2, v3, [Ljava/lang/Object;

    aput-object p1, p2, v1

    const-string p1, "kit res err: %s"

    invoke-static {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_80
    :goto_80
    return v4

    :cond_81
    :goto_81
    return v1
.end method

.method private a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 7

    invoke-virtual {p0, p1, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    return p1

    :cond_b
    invoke-direct {p0, p1, p2, p5}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    return p1
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z
    .registers 6

    const/4 v0, 0x0

    const-string v1, "ContentProcessor"

    if-nez p1, :cond_b

    const-string p1, "xrFile Path not exist"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const-string v3, "ar"

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    :try_start_13
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "arzip"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_60

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_4a

    goto :goto_60

    :cond_4a
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5e

    const-string p1, "unzip file dir is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :catch_5a
    move-exception p1

    goto :goto_66

    :catch_5c
    move-exception p1

    goto :goto_78

    :cond_5e
    const/4 p1, 0x1

    return p1

    :cond_60
    :goto_60
    const-string p1, "unzip file not exist or is not directory"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_65
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_65} :catch_5c
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_65} :catch_5a

    return v0

    :goto_66
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "Exception ar content is not prepared:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :goto_78
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "IOException ar content is not prepared:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;Ljava/lang/String;)Z
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/VideoInfo;->m()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z
    .registers 8

    const/4 v0, 0x0

    if-nez p4, :cond_4

    return v0

    :cond_4
    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    const-string p4, "isExist - filepath is empty"

    :goto_10
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_14
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const-string v2, "normal"

    invoke-static {v1, p4, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_26

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v1, p4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;)V

    const-string p4, "isExist - file not exist"

    goto :goto_10

    :cond_26
    const/4 p1, 0x1

    return p1
.end method

.method private b(I)Z
    .registers 7

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/16 v1, 0x9

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v3, v0, :cond_15

    const/16 v4, 0x12

    if-ne v0, v4, :cond_d

    goto :goto_15

    :cond_d
    const/16 v4, 0x10

    if-ne v4, v0, :cond_14

    if-ne v1, p1, :cond_14

    return v3

    :cond_14
    return v2

    :cond_15
    :goto_15
    const/4 v0, 0x2

    if-eq v0, p1, :cond_23

    const/4 v0, 0x4

    if-eq v0, p1, :cond_23

    if-eq v1, p1, :cond_23

    const/16 v0, 0xc

    if-ne v0, p1, :cond_22

    goto :goto_23

    :cond_22
    return v2

    :cond_23
    :goto_23
    return v3
.end method

.method private c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {p3, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method private c(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/te$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;
    .registers 10

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v2, v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_1f

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v0, "cachedContentRecord is null"

    const-string v1, ""

    invoke-direct {p1, v3, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_1f
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x1

    const-string v6, "ContentProcessor"

    if-eqz v4, :cond_44

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v3

    const-string v5, "delete content %s because of media not exist."

    invoke-static {v6, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    const-string v5, "isExist - filepath is empty"

    invoke-interface {v4, v0, v1, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    const-string v0, "filePath is blank"

    invoke-direct {p1, v3, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_44
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const-string v7, "normal"

    invoke-static {v4, v2, v7}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7d

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v1, v4, v3

    const-string v5, "delete content %s because of media not valid."

    invoke-static {v6, v5, v4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    const-string v5, "isExist - file not exist"

    invoke-interface {v4, v0, v1, p1, v5}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_76

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {p1, v7}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_77

    :cond_76
    move-object p1, v2

    :goto_77
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    invoke-direct {v0, v3, v2, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_7d
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    invoke-direct {p1, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;-><init>(ZLjava/lang/String;)V

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 11

    const-string p2, "downloadOneContent start"

    const-string v0, "ContentProcessor"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, 0x0

    if-nez p1, :cond_10

    const-string p1, "downloadOneContent, contentRecord in null"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_10
    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p(I)V

    const/16 v1, 0x9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    if-eq v1, v2, :cond_41

    const/16 v1, 0xc

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v2

    if-eq v1, v2, :cond_41

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-eqz v1, :cond_41

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->T()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/tf;->a(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_41

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_41

    const-string p1, "downloadOneContent, pre content only download in wifi"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object p2

    :cond_41
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result v1

    invoke-direct {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;->b(I)Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_65

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->e()I

    move-result v1

    if-ne v1, v3, :cond_65

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->z()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array p3, v3, [Ljava/lang/Object;

    aput-object p1, p3, v2

    const-string p1, "downloadOneContent - content creativeType %d not supported"

    invoke-static {v0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p2

    :cond_65
    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-direct {p0, p1, p3, p4, p6}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    if-nez p1, :cond_6f

    goto :goto_73

    :cond_6f
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object p2

    :goto_73
    new-array p3, v3, [Ljava/lang/Object;

    aput-object p2, p3, v2

    const-string p2, "downloadOneContent, showContentId:%s"

    invoke-static {v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public a(Ljava/lang/String;ILjava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 12

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-wide v4, p4

    invoke-interface/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;ILjava/lang/String;J)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JZ)Ljava/lang/String;
    .registers 8

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2c

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    move-result-object p1

    const-string p2, "ar"

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->d(Z)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->j:Lcom/huawei/openalliance/ad/ppskit/kg;

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/kg;->a(Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object p1

    if-nez p1, :cond_27

    const-string p1, "ContentProcessor"

    const-string p2, "download image failed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_27
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2c
    return-object v1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2f

    array-length p1, p2

    :goto_19
    if-ge v1, p1, :cond_46

    aget-object v0, p2, v1

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_19

    :cond_2f
    array-length v0, p2

    :goto_30
    if-ge v1, v0, :cond_46

    aget-object v2, p2, v1

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_43
    add-int/lit8 v1, v1, 0x1

    goto :goto_30

    :cond_46
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Ljava/lang/String;
    .registers 16

    const-string v0, "try download ar"

    const-string v1, "ContentProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->h()I

    move-result v4

    if-nez v4, :cond_1f

    const/4 v4, 0x1

    goto :goto_20

    :cond_1f
    const/4 v4, 0x0

    :goto_20
    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const-wide/32 v4, 0xc800000

    invoke-virtual {v0, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(J)V

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    const-string v3, "arzip"

    invoke-virtual {v0, v3}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->d(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    const-string v4, "ar"

    invoke-virtual {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->e(Ljava/lang/String;)V

    new-instance v5, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;

    iget-object v6, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-direct {v5, v6, v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;)V

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/b;->a()Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;

    move-result-object v0

    const/4 v5, 0x0

    if-nez v0, :cond_51

    const-string p1, "download ar failed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5

    :cond_51
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/d;->a()Ljava/lang/String;

    move-result-object v11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0, v11, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->d(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_138

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/ip;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :try_start_63
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->g(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_9b

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_9b

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Ljava/io/File;)V

    goto :goto_9b

    :catchall_97
    move-exception v0

    :goto_98
    move-object p1, v0

    goto/16 :goto_133

    :cond_9b
    :goto_9b
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_9f
    .catchall {:try_start_63 .. :try_end_9f} :catchall_97

    if-nez v0, :cond_c3

    :try_start_a1
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    const-string p1, "unzip ar file"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1, v0, v11}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9
    :try_end_b6
    .catchall {:try_start_a1 .. :try_end_b6} :catchall_c0

    move-object v6, p0

    move-object v7, p2

    move-object v8, p3

    :try_start_b9
    invoke-direct/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_138

    return-object p1

    :catchall_c0
    move-exception v0

    move-object v6, p0

    goto :goto_98

    :cond_c3
    move-object v6, p0

    move-object v7, p2

    move-object v8, p3

    const-string p2, "unzipFilePath is exist"

    invoke-static {v1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p2

    if-eqz p2, :cond_138

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ef

    const-string p1, "unzipFilePath is exist, but no files, unzip ar file again"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v6, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object p2, v6, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1, p2, v11}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_138

    return-object p1

    :cond_ef
    iget-object p2, v6, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object p3, v6, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p2, p3, v11}, Lcom/huawei/openalliance/ad/ppskit/ip;->i(Landroid/content/Context;Ljava/lang/String;)I

    move-result p2

    if-ne p2, v2, :cond_110

    invoke-virtual {p0, v8, v10}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_104

    return-object p1

    :cond_104
    iget-object p1, v6, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object p2

    const-string p3, "2"

    invoke-interface {p1, p2, v7, p3}, Lcom/huawei/openalliance/ad/ppskit/ay;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_138

    :cond_110
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->h(Ljava/io/File;)V

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v10}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->f(Ljava/io/File;)Z

    const-string p1, "unzipFilePath is exist, but unavailable, unzip ar file again"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v6, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object p2, v6, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1, p2, v11}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct/range {v6 .. v11}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p2
    :try_end_130
    .catchall {:try_start_b9 .. :try_end_130} :catchall_97

    if-nez p2, :cond_138

    return-object p1

    :goto_133
    const-string p2, "Exception unzip ar zip:"

    invoke-static {p2, v1, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_138
    :goto_138
    const-string p1, "download ar fail"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v5
.end method

.method public a()V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    if-nez v1, :cond_35

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v7, :cond_22

    goto :goto_12

    :cond_22
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v6

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    goto :goto_12

    :cond_35
    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(J)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v0, "deleteExpireContents"

    invoke-virtual {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public a(JI)V
    .registers 11

    const-string v0, "download Ar contents start"

    const-string v1, "ContentProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->a:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p1, "download Ar contents, content records is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-object v1, p0

    move-wide v3, p1

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V

    goto :goto_21

    :cond_35
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V
    .registers 14

    const-string v0, "downloadOneArContent start"

    const-string v1, "ContentProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_f

    const-string p1, "downloadOneArContent, contentRecord in null"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_f
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1a

    const-string p1, "downloadOneArContent, pre content should be supported for splash mode"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1a
    move-object v2, p0

    move-object v3, p1

    move-wide v4, p2

    move-object v6, p4

    move v7, p5

    invoke-virtual/range {v2 .. v7}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)Z

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 6

    if-nez p1, :cond_a

    const-string p1, "ContentProcessor"

    const-string p2, "fail to delete content, content is null"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->c:I

    const/4 v2, 0x1

    if-eq v2, v1, :cond_17

    const/16 v2, 0x12

    if-ne v1, v2, :cond_22

    :cond_17
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_22

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_22
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, v2, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;J)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->b:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "ContentProcessor"

    const-string p2, "invalidContentIds is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_16

    invoke-direct {p0, p1, v1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_16

    :cond_28
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_2f

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string p1, "ContentProcessor"

    const-string p2, "delete content records is empty"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {p0, v0, p2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_1f

    :cond_2f
    :goto_2f
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1b

    :cond_d
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_1b

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te$2;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->b:Ljava/util/List;

    return-void
.end method

.method public a(Ljava/util/List;Ljava/lang/String;J)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Ljava/lang/String;",
            "J)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "ContentProcessor"

    const-string p2, " contentRecords is null, update Priority And UpdateTime fail"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te$6;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-wide v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/te$6;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/util/List;Ljava/lang/String;J)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/util/List;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string p1, "ContentProcessor"

    const-string p2, " contentRecords is null,insertOrUpdateContents fail"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_e
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te$7;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/te$7;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/util/List;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->l:Z

    return-void
.end method

.method public a(ILjava/lang/String;)Z
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->k:Lcom/huawei/openalliance/ad/ppskit/kl;

    invoke-interface {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->Y(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_31

    :try_start_d
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    if-ne v1, p2, :cond_14

    return v1

    :cond_14
    if-nez p2, :cond_31

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result p1
    :try_end_1c
    .catch Ljava/lang/NumberFormatException; {:try_start_d .. :try_end_1c} :catch_1d

    return p1

    :catch_1d
    move-exception p2

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "exception happen: "

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "ContentProcessor"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_31
    if-ne p1, v1, :cond_34

    return v1

    :cond_34
    if-nez p1, :cond_3f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->c(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3f

    goto :goto_40

    :cond_3f
    const/4 v1, 0x0

    :goto_40
    return v1
.end method

.method public a(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    const/4 p1, 0x1

    return p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Z)Z
    .registers 9

    const/4 v0, 0x1

    const-string v1, "ContentProcessor"

    if-nez p1, :cond_b

    const-string p1, "Image file Path not exist"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_b
    const/4 v2, 0x0

    if-eqz p2, :cond_21

    :try_start_e
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_48

    :catch_1f
    move-exception p1

    goto :goto_55

    :cond_21
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te;->h:Lcom/huawei/openalliance/ad/ppskit/ip;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_48
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_54

    const-string p1, "check Image file not exist"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_53} :catch_1f

    return v2

    :cond_54
    return v0

    :goto_55
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Exception ar content is not prepared:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v2
.end method

.method public b()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->b:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "ContentProcessor"

    const-string v1, "invalidContentIds is empty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_16

    const-string v2, "deleteInvalidContents"

    invoke-virtual {p0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16

    :cond_2a
    return-void
.end method

.method public b(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(J)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v0, "deleteExpireContents"

    invoke-virtual {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    if-nez p1, :cond_a

    const-string p1, "ContentProcessor"

    const-string v0, " contentRecords is null, update DisPlayCount fail"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/te$5;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/te$5;-><init>(Lcom/huawei/openalliance/ad/ppskit/te;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "_id"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "displayCount"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "displayDate"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "splashMediaPath"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "lastShowTime"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "fcCtrlDate"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "contentDownMethod"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v0

    const-string v1, "normal"

    invoke-virtual {p0, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ar"

    invoke-virtual {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Z
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->h()I

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(ILjava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)Z
    .registers 16

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "ContentProcessor"

    const-string v4, "downloadOneArContent, isPreLoad: %s"

    invoke-static {v0, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a([B)V

    invoke-static {p5}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->a(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->p(Ljava/lang/String;)V

    iget-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-eqz p4, :cond_26

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object p4

    goto :goto_36

    :cond_26
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p4

    if-eqz p4, :cond_35

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;

    move-result-object p4

    invoke-virtual {p4}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/MetaData;->C()Ljava/util/List;

    move-result-object p4

    goto :goto_36

    :cond_35
    const/4 p4, 0x0

    :goto_36
    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result p5

    if-eqz p5, :cond_42

    const-string p1, "xRInfos is empty"

    :goto_3e
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_42
    invoke-interface {p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_46
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_125

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, p5, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_5f

    const-string p1, "downloadOneArContent, content should be downloaded in wifi"

    goto :goto_3e

    :cond_5f
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    if-eqz v2, :cond_b8

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->b()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_85

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/constant/z;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_85

    iget-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/te;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    const-string v4, "3"

    invoke-interface {p5, v2, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/ay;->c(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_46

    :cond_85
    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-nez v2, :cond_9a

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;)Z

    move-result v2

    if-nez v2, :cond_94

    goto :goto_9a

    :cond_94
    const-string v2, "ar model file not need download"

    :goto_96
    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b8

    :cond_9a
    :goto_9a
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->a()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b8

    invoke-virtual {p0, v2, p1, p5}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b5

    const-string v2, "ar model file is ready"

    goto :goto_96

    :cond_b5
    const-string p1, "ar not ready"

    goto :goto_3e

    :cond_b8
    :goto_b8
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    if-eqz v2, :cond_d2

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-nez v2, :cond_d6

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v2

    invoke-virtual {p0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Z)Z

    move-result v2

    if-nez v2, :cond_cd

    goto :goto_d6

    :cond_cd
    const-string v2, "thumbnail not need download"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d2
    move-object v4, p0

    move-object v6, p1

    move-wide v7, p2

    goto :goto_f1

    :cond_d6
    :goto_d6
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->e()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v5

    const/4 v9, 0x0

    move-object v4, p0

    move-object v6, p1

    move-wide v7, p2

    invoke-virtual/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JZ)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_ee

    const-string p1, "thumbnail not ready"

    :goto_ea
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_f1

    :cond_ee
    const-string p1, "thumbnail is ready"

    goto :goto_ea

    :goto_f1
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p1

    if-eqz p1, :cond_121

    iget-boolean p1, v4, Lcom/huawei/openalliance/ad/ppskit/te;->d:Z

    if-nez p1, :cond_10c

    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Z)Z

    move-result p1

    if-nez p1, :cond_106

    goto :goto_10c

    :cond_106
    const-string p1, "bg not need download"

    :goto_108
    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_121

    :cond_10c
    :goto_10c
    invoke-virtual {p5}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/XRInfo;->d()Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;

    move-result-object v5

    const/4 v9, 0x1

    invoke-virtual/range {v4 .. v9}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ImageInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JZ)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_11e

    const-string p1, "bg not ready"

    goto :goto_108

    :cond_11e
    const-string p1, "bg is ready"

    goto :goto_108

    :cond_121
    :goto_121
    move-object p1, v6

    move-wide p2, v7

    goto/16 :goto_46

    :cond_125
    return v1
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/te;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Z

    move-result p1

    return p1
.end method

.method public c(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(J)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v0, "deleteExpireAndInvalidInsreContents"

    invoke-virtual {p0, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/te;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.te$1)
.class Lcom/huawei/openalliance/ad/ppskit/te$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    const-string v1, "normal"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->c(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_31

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$1;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v2, v2, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-virtual {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/ip;->h(Landroid/content/Context;Ljava/lang/String;)V

    :cond_31
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.te$2)
.class Lcom/huawei/openalliance/ad/ppskit/te$2;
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

.field final synthetic b:Ljava/lang/Integer;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->d:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->b:Ljava/lang/Integer;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->d:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->b:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te$2;->c:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/jy;->a(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.te$3)
.class Lcom/huawei/openalliance/ad/ppskit/te$3;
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
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->c:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->c:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/te$3;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/te;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/te$3;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.te$4)
.class Lcom/huawei/openalliance/ad/ppskit/te$4;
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
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$4;->c:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$4;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Boolean;
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$4;->a:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$4;->b:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/e;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/te$4;->a()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass5 (com.huawei.openalliance.ad.ppskit.te$5)
.class Lcom/huawei/openalliance/ad/ppskit/te$5;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->t()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    aput-object v1, v3, v2

    const-string v0, "ContentProcessor"

    const-string v1, "content : %s update DisplayCount to %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "displayCount"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->b:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$5;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-interface {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass6 (com.huawei.openalliance.ad.ppskit.te$6)
.class Lcom/huawei/openalliance/ad/ppskit/te$6;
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

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:J

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/util/List;Ljava/lang/String;J)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->d:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->b:Ljava/lang/String;

    iput-wide p4, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->c:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->d:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/te;->f:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2f

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->a()I

    move-result v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/io;->a(I)I

    move-result v2

    goto :goto_3b

    :cond_2f
    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_3b
    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->b:Ljava/lang/String;

    invoke-interface {v0, v3, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/jy;->a(Ljava/lang/String;ILjava/lang/String;)V

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->c:J

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$6;->b:Ljava/lang/String;

    invoke-interface {v0, v3, v4, v5, v2}, Lcom/huawei/openalliance/ad/ppskit/jy;->a(Ljava/lang/String;JLjava/lang/String;)V

    goto :goto_e

    :cond_48
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.te.AnonymousClass7 (com.huawei.openalliance.ad.ppskit.te$7)
.class Lcom/huawei/openalliance/ad/ppskit/te$7;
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

.field final synthetic b:Ljava/util/List;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/te;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/te;Ljava/util/List;Ljava/util/List;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->c:Lcom/huawei/openalliance/ad/ppskit/te;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->b:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->c:Lcom/huawei/openalliance/ad/ppskit/te;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/te;->e:Lcom/huawei/openalliance/ad/ppskit/jx;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->a:Ljava/util/List;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/te$7;->b:Ljava/util/List;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method
