###### Class com.huawei.hms.ads.go (com.huawei.hms.ads.go)
.class public Lcom/huawei/hms/ads/go;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ha;


# static fields
.field private static final Code:Ljava/lang/String; = "OmPresent"


# instance fields
.field private B:Z

.field private C:Z

.field private D:Z

.field private F:Z

.field private I:Lcom/huawei/hms/ads/hl;

.field private S:Z

.field private V:Lcom/huawei/hms/ads/gw;

.field private Z:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->S:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->F:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->D:Z

    return-void
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->B()V

    return-void
.end method

.method public C()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->C()V

    return-void
.end method

.method public Code()Lcom/huawei/hms/ads/gw;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    return-object v0
.end method

.method public Code(F)V
    .registers 6

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_22

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-boolean v1, p0, Lcom/huawei/hms/ads/go;->C:Z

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

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_22
    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_2b

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_2b

    goto :goto_36

    :cond_2b
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_36

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->Code(F)V

    :cond_36
    :goto_36
    return-void
.end method

.method public Code(FZ)V
    .registers 5

    const-string v0, "start"

    const-string v1, "OmPresent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_15

    const-string p1, "start: Video completed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_20

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/gz;->Code(FZ)V

    :cond_20
    return-void
.end method

.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)V
    .registers 7

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->ai()Ljava/util/List;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    const-string v1, "OmPresent"

    if-nez v0, :cond_12

    const-string p1, "om is null, no initialization is required"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_12
    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->F:Z

    if-nez v0, :cond_36

    const-string v0, "init omPresent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1, p2, p3, p4}, Lcom/huawei/hms/ads/gq;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/hms/ads/gk;Z)Lcom/huawei/hms/ads/hl;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    invoke-static {p2}, Lcom/huawei/hms/ads/gv;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Lcom/huawei/hms/ads/gw;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    iget-object p2, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/gw;->Code(Lcom/huawei/hms/ads/hl;)V

    iput-boolean p4, p0, Lcom/huawei/hms/ads/go;->Z:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/go;->F:Z

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/go;->D:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/go;->S:Z

    :cond_36
    return-void
.end method

.method public Code(Landroid/view/View;)V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->Z:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_11

    const-string p1, "OmPresent"

    const-string v0, "AdSessionAgent is null"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_11
    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;)V

    return-void
.end method

.method public Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/hl;->Code(Landroid/view/View;Lcom/huawei/hms/ads/hk;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hj;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/hl;->Code(Lcom/huawei/hms/ads/hj;Ljava/lang/String;)V

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hu;)V
    .registers 4

    const-string v0, "OmPresent"

    const-string v1, "load vastPropertiesWrapper"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->S:Z

    if-eqz v0, :cond_10

    goto :goto_1b

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gr;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/hms/ads/gr;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gr;->Code(Lcom/huawei/hms/ads/hu;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hw;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->Code(Lcom/huawei/hms/ads/hw;)V

    :cond_b
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hx;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->Code(Lcom/huawei/hms/ads/hx;)V

    :cond_b
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hz;)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    const-string v1, "OmPresent"

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_10

    const-string p1, "loaded: Video completed"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->D:Z

    if-eqz v0, :cond_20

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result p1

    if-eqz p1, :cond_1f

    const-string p1, "Already loaded"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    return-void

    :cond_20
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_2b

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->Code(Lcom/huawei/hms/ads/hz;)V

    :cond_2b
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/hms/ads/go;->D:Z

    return-void
.end method

.method public Code(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/hms/ads/go;->B:Z

    return-void
.end method

.method public D()V
    .registers 4

    const-string v0, "OmPresent"

    const-string v1, "impressionOccurred"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->S:Z

    if-eqz v0, :cond_c

    goto :goto_27

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gr;

    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    check-cast v0, Lcom/huawei/hms/ads/gr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gr;->D()V

    iput-boolean v2, p0, Lcom/huawei/hms/ads/go;->S:Z

    :cond_1a
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_27

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->B()V

    iput-boolean v2, p0, Lcom/huawei/hms/ads/go;->S:Z

    :cond_27
    :goto_27
    return-void
.end method

.method public F()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->F()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public I()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "release"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->F:Z

    if-eqz v0, :cond_23

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->S:Z

    iget-object v1, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    if-eqz v1, :cond_1a

    invoke-interface {v1}, Lcom/huawei/hms/ads/gw;->V()V

    :cond_1a
    iget-object v1, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-eqz v1, :cond_21

    invoke-interface {v1}, Lcom/huawei/hms/ads/hl;->B()V

    :cond_21
    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->F:Z

    :cond_23
    return-void
.end method

.method public I(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hl;->I(Landroid/view/View;)V

    return-void
.end method

.method public L()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "load"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->S:Z

    if-eqz v0, :cond_10

    goto :goto_1b

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gr;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/hms/ads/gr;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gr;->L()V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public S()Lcom/huawei/hms/ads/hh;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    :cond_6
    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->S()Lcom/huawei/hms/ads/hh;

    move-result-object v0

    return-object v0
.end method

.method public V()Lcom/huawei/hms/ads/hl;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    return-object v0
.end method

.method public V(F)V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_10

    const-string p1, "OmPresent"

    const-string v0, "volumeChange: Video completed"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_1b

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->V(F)V

    :cond_1b
    return-void
.end method

.method public V(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/hl;->V(Landroid/view/View;)V

    return-void
.end method

.method public V(Z)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/gz;->V(Z)V

    :cond_b
    return-void
.end method

.method public Z()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->I:Lcom/huawei/hms/ads/hl;

    if-nez v0, :cond_c

    const-string v0, "OmPresent"

    const-string v1, "AdSessionAgent is null"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-interface {v0}, Lcom/huawei/hms/ads/hl;->Z()V

    return-void
.end method

.method public a()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "complete"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_10

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_10

    goto :goto_1e

    :cond_10
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_1e

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->a()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    :cond_1e
    :goto_1e
    return-void
.end method

.method public b()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_9

    goto :goto_14

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_14

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->b()V

    :cond_14
    :goto_14
    return-void
.end method

.method public c()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_9

    goto :goto_14

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_14

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->c()V

    :cond_14
    :goto_14
    return-void
.end method

.method public d()V
    .registers 3

    const-string v0, "OmPresent"

    const-string v1, "skipped"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_12

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->d()V

    :cond_12
    return-void
.end method

.method public e()V
    .registers 3

    const-string v0, "pause"

    const-string v1, "OmPresent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_15

    const-string v0, "pause: Video completed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_20

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->e()V

    :cond_20
    return-void
.end method

.method public f()V
    .registers 3

    const-string v0, "resume"

    const-string v1, "OmPresent"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->B:Z

    if-nez v0, :cond_15

    iget-boolean v0, p0, Lcom/huawei/hms/ads/go;->C:Z

    if-eqz v0, :cond_15

    const-string v0, "resume: Video completed"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/hms/ads/go;->V:Lcom/huawei/hms/ads/gw;

    instance-of v1, v0, Lcom/huawei/hms/ads/gz;

    if-eqz v1, :cond_20

    check-cast v0, Lcom/huawei/hms/ads/gz;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/gz;->f()V

    :cond_20
    return-void
.end method
