###### Class com.huawei.openalliance.ad.ppskit.ln (com.huawei.openalliance.ad.ppskit.ln)
.class public Lcom/huawei/openalliance/ad/ppskit/ln;
.super Lcom/huawei/openalliance/ad/ppskit/nx;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/lo;


# static fields
.field private static final b:Ljava/lang/String; = "NativeVideoP"


# instance fields
.field private final c:Landroid/content/Context;

.field private d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/linked/view/b;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ln;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    return-object p0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V
    .registers 7

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Ljava/lang/String;)V

    const-wide/32 v1, 0x3200000

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->a(J)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getSha256()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->isCheckSha256()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->b(Z)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;->c(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v1, :cond_36

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->h()Ljava/lang/String;

    move-result-object v2

    goto :goto_38

    :cond_36
    const/4 v1, 0x0

    move-object v2, v1

    :goto_38
    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    new-instance v4, Lcom/huawei/openalliance/ad/ppskit/ln$2;

    invoke-direct {v4, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ln$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/ln;Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V

    invoke-static {v3, v0, v1, v2, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/sourcefetch/SourceParam;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/utils/ch;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->e(J)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(J)V

    :cond_e
    return-void
.end method

.method public a(JJJ)V
    .registers 10

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-eqz v2, :cond_20

    cmp-long v2, p1, p5

    if-ltz v2, :cond_b

    goto :goto_20

    :cond_b
    sub-long p1, p5, p1

    cmp-long v2, p3, v0

    if-eqz v2, :cond_17

    cmp-long v2, p3, p5

    if-gez v2, :cond_17

    sub-long v0, p5, p3

    :cond_17
    move-wide p3, p1

    move-wide p5, v0

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static/range {p1 .. p6}, Lcom/huawei/openalliance/ad/ppskit/an;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJ)V

    :cond_20
    :goto_20
    return-void
.end method

.method public a(JJJJ)V
    .registers 11

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkPreviewImageHashAndLoad "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NativeVideoP"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_16

    return-void

    :cond_16
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ln;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b(Landroid/content/Context;)Z

    move-result v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NativeVideoP"

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "diskcache://"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_2e

    new-array v3, v5, [Ljava/lang/Object;

    aput-object v1, v3, v4

    const-string v4, "videoUrl: %s, check if video cached."

    invoke-static {v2, v4, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/ln$1;

    invoke-direct {v2, p0, v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/ln$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ln;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void

    :cond_2e
    new-array v3, v5, [Ljava/lang/Object;

    aput-object v1, v3, v4

    const-string v1, "video has cached: %s"

    invoke-static {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-interface {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ll;)V
    .registers 3

    if-eqz p1, :cond_f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ll;->o()Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/ll;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void

    :cond_f
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->d:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->d(Ljava/lang/String;)V

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_e

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    :cond_e
    return-void
.end method

.method public a(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b(JJJJ)V
    .registers 11

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public c(JJJJ)V
    .registers 11

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public d()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->e(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public e()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->f(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ln.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ln$1)
.class Lcom/huawei/openalliance/ad/ppskit/ln$1;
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

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field final synthetic c:Z

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/ln;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ln;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->c:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->a:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ln;->a(Lcom/huawei/openalliance/ad/ppskit/ln;)Landroid/content/Context;

    move-result-object v1

    const-string v2, "normal"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/im;->a(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ip;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ln;->a(Lcom/huawei/openalliance/ad/ppskit/ln;)Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/ip;->c(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/ln;->a(Lcom/huawei/openalliance/ad/ppskit/ln;)Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ao;->b(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    const-string v2, "NativeVideoP"

    if-eqz v1, :cond_55

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v1

    if-eqz v1, :cond_3b

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v1, v3

    const-string v3, "video has cached: %s"

    invoke-static {v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3b
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/ln;->a(Lcom/huawei/openalliance/ad/ppskit/ln;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b(Landroid/content/Context;)Z

    move-result v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ln$1;Z)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_55
    const-string v0, "video not cached, play from net."

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ln$1$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ln$1$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/ln$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ln.AnonymousClass1.RunnableC01581 (com.huawei.openalliance.ad.ppskit.ln$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/ln$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ln$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ln$1;Z)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/ln$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$1;->a:Z

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ln.AnonymousClass1.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ln$1$2)
.class Lcom/huawei/openalliance/ad/ppskit/ln$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ln$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ln$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/ln$1;->d:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$1$2;->a:Lcom/huawei/openalliance/ad/ppskit/ln$1;

    iget-object v2, v1, Lcom/huawei/openalliance/ad/ppskit/ln$1;->b:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-boolean v1, v1, Lcom/huawei/openalliance/ad/ppskit/ln$1;->c:Z

    invoke-interface {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ln.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.ln$2)
.class Lcom/huawei/openalliance/ad/ppskit/ln$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ln;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ln;Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2;->b:Lcom/huawei/openalliance/ad/ppskit/ln;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "NativeVideoP"

    const-string v1, "cover image load fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;->getUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_16

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/ln$2;Landroid/graphics/drawable/Drawable;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_16
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ln.AnonymousClass2.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.ln$2$1)
.class Lcom/huawei/openalliance/ad/ppskit/ln$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/graphics/drawable/Drawable;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/ln$2;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ln$2;Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$2;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$2;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/ln$2;->b:Lcom/huawei/openalliance/ad/ppskit/ln;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;->b:Lcom/huawei/openalliance/ad/ppskit/ln$2;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/ln$2;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/ln$2$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/ImageInfo;Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
