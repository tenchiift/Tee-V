###### Class com.huawei.openalliance.ad.ppskit.ps (com.huawei.openalliance.ad.ppskit.ps)
.class public Lcom/huawei/openalliance/ad/ppskit/ps;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/qe;


# static fields
.field private static final a:Ljava/lang/String; = "OmPresent"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/qa;

.field private c:Lcom/huawei/openalliance/ad/ppskit/qp;

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->h:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->i:Z

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->h:Z

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    if-eqz v1, :cond_13

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/qa;->b()V

    :cond_13
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-eqz v1, :cond_1a

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/qp;->c()V

    :cond_1a
    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->h:Z

    :cond_1c
    return-void
.end method

.method public a(F)V
    .registers 6

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "OmPresent"

    const-string v1, "onProgress, isAllowRepeat= %s, isVideoComplete= %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_2b

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_2b

    goto :goto_36

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_36

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(F)V

    :cond_36
    :goto_36
    return-void
.end method

.method public a(FZ)V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_10

    const-string p1, "OmPresent"

    const-string p2, "start: Video completed"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(FZ)V

    :cond_1b
    return-void
.end method

.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/pp;Z)V
    .registers 7

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->ah()Ljava/util/List;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "OmPresent"

    if-nez v0, :cond_12

    const-string p1, "om is null, no initialization is required"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->h:Z

    if-nez v0, :cond_36

    const-string v0, "init omPresent"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/pu;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Lcom/huawei/openalliance/ad/ppskit/pp;Z)Lcom/huawei/openalliance/ad/ppskit/qp;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/pz;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)Lcom/huawei/openalliance/ad/ppskit/qa;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/qa;->a(Lcom/huawei/openalliance/ad/ppskit/qp;)V

    iput-boolean p4, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->d:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->h:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->i:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    :cond_36
    return-void
.end method

.method public a(Landroid/view/View;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->d:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_11

    const-string p1, "OmPresent"

    const-string v0, "AdSessionAgent is null"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qp;->a(Landroid/view/View;)V

    return-void
.end method

.method public a(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/qo;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/qp;->a(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/qo;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qn;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/qp;->a(Lcom/huawei/openalliance/ad/ppskit/qn;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qy;)V
    .registers 4

    const-string v0, "OmPresent"

    const-string v1, "load VastPropertiesWrapper"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    if-eqz v0, :cond_10

    goto :goto_1b

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/pv;->a(Lcom/huawei/openalliance/ad/ppskit/qy;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ra;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/huawei/openalliance/ad/ppskit/ra;)V

    :cond_b
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/rb;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/huawei/openalliance/ad/ppskit/rb;)V

    :cond_b
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/rd;)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    const-string v1, "OmPresent"

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_10

    const-string p1, "loaded: Video completed"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->i:Z

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p1

    if-eqz p1, :cond_1f

    const-string p1, "Already loaded"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    return-void

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_2b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->a(Lcom/huawei/openalliance/ad/ppskit/rd;)V

    :cond_2b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->i:Z

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_c

    const-string v0, "OmPresent"

    const-string v1, "AdSessionAgent is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->b()V

    return-void
.end method

.method public b(F)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_10

    const-string p1, "OmPresent"

    const-string v0, "volumeChange: Video completed"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qd;->b(F)V

    :cond_1b
    return-void
.end method

.method public b(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qp;->b(Landroid/view/View;)V

    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->c()V

    return-void
.end method

.method public c(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qp;->c(Landroid/view/View;)V

    return-void
.end method

.method public d()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->d()V

    return-void
.end method

.method public e()Lcom/huawei/openalliance/ad/ppskit/ql;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->e()Lcom/huawei/openalliance/ad/ppskit/ql;

    move-result-object v0

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->c:Lcom/huawei/openalliance/ad/ppskit/qp;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/qp;->f()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public g()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    if-eqz v0, :cond_5

    goto :goto_20

    :cond_5
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    const/4 v2, 0x1

    if-eqz v1, :cond_13

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/pv;->g()V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    :cond_13
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_20

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->e()V

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    :cond_20
    :goto_20
    return-void
.end method

.method public h()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "load"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->g:Z

    if-eqz v0, :cond_10

    goto :goto_1b

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/pv;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/pv;->h()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public i()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "complete"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_10

    goto :goto_1e

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_1e

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->i()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    :cond_1e
    :goto_1e
    return-void
.end method

.method public j()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_9

    goto :goto_14

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_14

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->j()V

    :cond_14
    :goto_14
    return-void
.end method

.method public k()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_9

    goto :goto_14

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_14

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->k()V

    :cond_14
    :goto_14
    return-void
.end method

.method public l()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->l()V

    :cond_b
    return-void
.end method

.method public m()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    const-string v1, "OmPresent"

    if-eqz v0, :cond_d

    const-string v0, "pause"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_1b

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_1b

    const-string v0, "pause: Video completed"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_26

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->m()V

    :cond_26
    return-void
.end method

.method public n()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->e:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->f:Z

    if-eqz v0, :cond_10

    const-string v0, "OmPresent"

    const-string v1, "resume: Video completed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ps;->b:Lcom/huawei/openalliance/ad/ppskit/qa;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/qd;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/qd;->n()V

    :cond_1b
    return-void
.end method
