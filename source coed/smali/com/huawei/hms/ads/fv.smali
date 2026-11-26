###### Class com.huawei.hms.ads.fv (com.huawei.hms.ads.fv)
.class public Lcom/huawei/hms/ads/fv;
.super Lcom/huawei/hms/ads/fx;


# instance fields
.field private C:Lcom/huawei/hms/ads/fv$a;

.field private D:Z

.field private F:I

.field I:Z

.field private L:J

.field private S:J

.field V:Z

.field protected Z:Lcom/huawei/openalliance/ad/inter/data/l;

.field private a:I

.field private b:I

.field private c:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/huawei/hms/ads/fv$a;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/fx;-><init>(Landroid/view/View;)V

    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lcom/huawei/hms/ads/fv;->S:J

    const/16 p1, 0x32

    iput p1, p0, Lcom/huawei/hms/ads/fv;->F:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fv;->D:Z

    const/16 v0, 0x64

    iput v0, p0, Lcom/huawei/hms/ads/fv;->b:I

    const/16 v0, 0xa

    iput v0, p0, Lcom/huawei/hms/ads/fv;->c:I

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fv;->V:Z

    iput-boolean p1, p0, Lcom/huawei/hms/ads/fv;->I:Z

    iput-object p2, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/hms/ads/fv;->L:J

    return-void
.end method

.method private f()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fv;->D:Z

    if-eqz v0, :cond_5

    goto :goto_1c

    :cond_5
    const-string v0, "PPSLinkedViewMonitor"

    const-string v1, "viewShowStartRecord"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fv;->D:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/hms/ads/fv;->L:J

    iget-object v0, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Lcom/huawei/hms/ads/fv$a;->Code()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private g()V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/hms/ads/fv;->D:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "viewShowEndRecord"

    const-string v1, "PPSLinkedViewMonitor"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/fv;->D:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/huawei/hms/ads/fv;->L:J

    sub-long/2addr v2, v4

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v4

    if-eqz v4, :cond_33

    iget v4, p0, Lcom/huawei/hms/ads/fv;->a:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v4, v6, v0

    const/4 v4, 0x1

    aput-object v5, v6, v4

    const-string v4, "max visible area percentage: %d duration: %d"

    invoke-static {v1, v4, v6}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    iget-object v1, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz v1, :cond_3c

    iget v4, p0, Lcom/huawei/hms/ads/fv;->a:I

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/fv$a;->Code(JI)V

    :cond_3c
    iput v0, p0, Lcom/huawei/hms/ads/fv;->a:I

    return-void
.end method


# virtual methods
.method public B()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/fv;->a:I

    return v0
.end method

.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/fv$a;->V()V

    :cond_7
    return-void
.end method

.method public Code(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSLinkedViewMonitor"

    const-string v2, "onUpdateViewShowArea, percentage: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget v0, p0, Lcom/huawei/hms/ads/fv;->a:I

    if-le p1, v0, :cond_17

    iput p1, p0, Lcom/huawei/hms/ads/fv;->a:I

    :cond_17
    iget v0, p0, Lcom/huawei/hms/ads/fv;->F:I

    if-lt p1, v0, :cond_1f

    invoke-direct {p0}, Lcom/huawei/hms/ads/fv;->f()V

    goto :goto_22

    :cond_1f
    invoke-direct {p0}, Lcom/huawei/hms/ads/fv;->g()V

    :goto_22
    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fv;->V(I)V

    return-void
.end method

.method public Code(JI)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/hms/ads/fv;->g()V

    iget-object v0, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/fv$a;->V(JI)V

    :cond_a
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/fv;->V(I)V

    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/l;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/fv;->Z:Lcom/huawei/openalliance/ad/inter/data/l;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/l;->C()Lcom/huawei/openalliance/ad/inter/data/u;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->c()I

    move-result v0

    iput v0, p0, Lcom/huawei/hms/ads/fv;->b:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/u;->d()I

    move-result p1

    rsub-int/lit8 p1, p1, 0x64

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/huawei/hms/ads/fv;->c:I

    :cond_21
    return-void
.end method

.method public Code(J)Z
    .registers 6

    iget-wide v0, p0, Lcom/huawei/hms/ads/fv;->S:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_e

    iget p1, p0, Lcom/huawei/hms/ads/fv;->a:I

    iget p2, p0, Lcom/huawei/hms/ads/fv;->F:I

    if-lt p1, p2, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    const/4 p1, 0x0

    return p1
.end method

.method public F()Z
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fx;->e()I

    move-result v0

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fv;->V()I

    move-result v1

    if-lt v0, v1, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public I()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/fv;->c:I

    return v0
.end method

.method public V()I
    .registers 2

    iget v0, p0, Lcom/huawei/hms/ads/fv;->b:I

    return v0
.end method

.method public V(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fv;->V()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lt p1, v0, :cond_18

    iput-boolean v2, p0, Lcom/huawei/hms/ads/fv;->I:Z

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fv;->V:Z

    if-nez p1, :cond_2f

    iput-boolean v1, p0, Lcom/huawei/hms/ads/fv;->V:Z

    iget-object p1, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lcom/huawei/hms/ads/fv$a;->I()V

    return-void

    :cond_18
    iput-boolean v2, p0, Lcom/huawei/hms/ads/fv;->V:Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/fv;->I()I

    move-result v0

    rsub-int/lit8 v0, v0, 0x64

    if-gt p1, v0, :cond_30

    iget-boolean p1, p0, Lcom/huawei/hms/ads/fv;->I:Z

    if-nez p1, :cond_2f

    iput-boolean v1, p0, Lcom/huawei/hms/ads/fv;->I:Z

    iget-object p1, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Lcom/huawei/hms/ads/fv$a;->Z()V

    :cond_2f
    return-void

    :cond_30
    iget-boolean p1, p0, Lcom/huawei/hms/ads/fv;->I:Z

    if-eqz p1, :cond_3b

    iget-object p1, p0, Lcom/huawei/hms/ads/fv;->C:Lcom/huawei/hms/ads/fv$a;

    if-eqz p1, :cond_3b

    invoke-interface {p1}, Lcom/huawei/hms/ads/fv$a;->B()V

    :cond_3b
    iput-boolean v2, p0, Lcom/huawei/hms/ads/fv;->I:Z

    return-void
.end method

.method public V(JI)V
    .registers 4

    iput p3, p0, Lcom/huawei/hms/ads/fv;->F:I

    iput-wide p1, p0, Lcom/huawei/hms/ads/fv;->S:J

    return-void
.end method

###### Class com.huawei.hms.ads.fv.a (com.huawei.hms.ads.fv$a)
.class public interface abstract Lcom/huawei/hms/ads/fv$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract B()V
.end method

.method public abstract Code()V
.end method

.method public abstract Code(JI)V
.end method

.method public abstract I()V
.end method

.method public abstract V()V
.end method

.method public abstract V(JI)V
.end method

.method public abstract Z()V
.end method
