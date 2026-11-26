###### Class com.huawei.openalliance.ad.ppskit.sa (com.huawei.openalliance.ad.ppskit.sa)
.class public Lcom/huawei/openalliance/ad/ppskit/sa;
.super Lcom/huawei/openalliance/ad/ppskit/nx;


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    return-object v0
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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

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

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/nz;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/sa;->a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->b:Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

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

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public b(JJJJ)V
    .registers 11

    move-wide v0, p5

    move-wide p5, p3

    move-wide p3, p1

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    long-to-int v1, v0

    long-to-int p8, p7

    move p7, v1

    invoke-static/range {p1 .. p8}, Lcom/huawei/openalliance/ad/ppskit/th;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;JJII)V

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/sa;->c:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->g(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public synthetic f()Lcom/huawei/openalliance/ad/ppskit/nz;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/sa;->a()Lcom/huawei/openalliance/ad/ppskit/views/InterstitialVideoView;

    move-result-object v0

    return-object v0
.end method
