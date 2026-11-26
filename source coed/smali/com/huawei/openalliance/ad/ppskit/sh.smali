###### Class com.huawei.openalliance.ad.ppskit.sh (com.huawei.openalliance.ad.ppskit.sh)
.class public Lcom/huawei/openalliance/ad/ppskit/sh;
.super Lcom/huawei/openalliance/ad/ppskit/nx;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ss;


# static fields
.field private static final b:Ljava/lang/String; = "RewardVideoViewPresenter"


# instance fields
.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/yn;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/sh;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public a(I)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/an;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;I)V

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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public a(Landroid/content/Context;JJI)V
    .registers 14

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-object v0, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-static/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/an;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJI)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    const-string v0, "RewardVideoViewPresenter"

    const-string v1, "checkVideoHash"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sh$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sh$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sh;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->c(Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b(JJJJ)V
    .registers 11

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public c()Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/kl;->e(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.sh.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.sh$1)
.class Lcom/huawei/openalliance/ad/ppskit/sh$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/sh;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sh;Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->b:Lcom/huawei/openalliance/ad/ppskit/sh;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->b:Lcom/huawei/openalliance/ad/ppskit/sh;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/sh;->a(Lcom/huawei/openalliance/ad/ppskit/sh;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->b(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_1c

    :cond_1b
    return-void

    :cond_1c
    :goto_1c
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/sh$1$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/sh$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/sh$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.sh.AnonymousClass1.RunnableC01611 (com.huawei.openalliance.ad.ppskit.sh$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/sh$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/sh$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/sh$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/sh$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/sh$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/sh$1;->b:Lcom/huawei/openalliance/ad/ppskit/sh;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/yn;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/sh$1$1;->a:Lcom/huawei/openalliance/ad/ppskit/sh$1;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/sh$1;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/yn;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;Z)V

    return-void
.end method
