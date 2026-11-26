###### Class com.huawei.openalliance.ad.ppskit.rz (com.huawei.openalliance.ad.ppskit.rz)
.class public Lcom/huawei/openalliance/ad/ppskit/rz;
.super Lcom/huawei/openalliance/ad/ppskit/nx;


# static fields
.field private static final b:Ljava/lang/String; = "InterstitialAdPresenter"


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

.field private f:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;-><init>()V

    invoke-virtual {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    return-object v0
.end method

.method public a(JI)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;)V

    return-void
.end method

.method public a(JILjava/lang/Integer;)V
    .registers 12

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->g()Ljava/lang/String;

    move-result-object v6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->t()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/b;->d()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v0, 0x2

    aput-object v6, v2, v0

    const-string v0, "InterstitialAdPresenter"

    const-string v1, "slotId: %s, contentId: %s, slot pos: %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v5, ""

    move-object v4, p4

    invoke-static/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Landroid/view/ViewGroup;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->f:Landroid/view/ViewGroup;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/b;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->e:Lcom/huawei/openalliance/ad/ppskit/inter/data/b;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

.method public bridge synthetic a(Lcom/huawei/openalliance/ad/ppskit/nz;)V
    .registers 2

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/rz;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V

    return-void
.end method

.method public final a(Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->c:Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/xe;Ljava/lang/Integer;Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)V
    .registers 5

    if-nez p2, :cond_7

    const/4 p2, 0x7

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    :cond_7
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ul$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;-><init>()V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/xe;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Ljava/lang/Integer;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/MaterialClickInfo;)Lcom/huawei/openalliance/ad/ppskit/ul$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->f:Landroid/view/ViewGroup;

    if-eqz p3, :cond_24

    goto :goto_28

    :cond_24
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/rz;->a()Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    move-result-object p3

    :goto_28
    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Landroid/view/View;)[I

    move-result-object p3

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ul$a;->a()Lcom/huawei/openalliance/ad/ppskit/ul;

    move-result-object v0

    invoke-static {p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;[ILcom/huawei/openalliance/ad/ppskit/ul;)V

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

    return-void
.end method

.method public a(Z)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IILjava/util/List;Ljava/lang/Boolean;)V

    return-void
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public b(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1, p1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Z)V

    return-void
.end method

.method public c()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/rz;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V

    return-void
.end method

.method public synthetic f()Lcom/huawei/openalliance/ad/ppskit/nz;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/rz;->a()Lcom/huawei/openalliance/ad/ppskit/views/PPSInterstitialView;

    move-result-object v0

    return-object v0
.end method
