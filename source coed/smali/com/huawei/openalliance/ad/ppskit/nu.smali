###### Class com.huawei.openalliance.ad.ppskit.nu (com.huawei.openalliance.ad.ppskit.nu)
.class public Lcom/huawei/openalliance/ad/ppskit/nu;
.super Lcom/huawei/openalliance/ad/ppskit/nw;


# static fields
.field private static final a:Ljava/lang/String; = "PPSNativeViewMonitor"


# instance fields
.field private c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

.field private d:J

.field private e:I

.field private f:Z

.field private g:J

.field private h:I


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/nu$a;)V
    .registers 5

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/nw;-><init>(Landroid/view/View;)V

    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->d:J

    const/16 p1, 0x32

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->e:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->f:Z

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->g:J

    return-void
.end method

.method private h()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->f:Z

    if-eqz v0, :cond_5

    goto :goto_1c

    :cond_5
    const-string v0, "PPSNativeViewMonitor"

    const-string v1, "viewShowStartRecord"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->f:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->g:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

    if-eqz v0, :cond_1c

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nu$a;->c()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private i()V
    .registers 8

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->f:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const-string v0, "viewShowEndRecord"

    const-string v1, "PPSNativeViewMonitor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->f:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->g:J

    sub-long/2addr v2, v4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v4

    if-eqz v4, :cond_33

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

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

    invoke-static {v1, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_33
    iget-wide v4, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->d:J

    cmp-long v1, v2, v4

    if-ltz v1, :cond_46

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->e:I

    if-lt v1, v4, :cond_46

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

    if-eqz v4, :cond_46

    invoke-interface {v4, v2, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/nu$a;->a(JI)V

    :cond_46
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/nu$a;->d()V

    :cond_7
    return-void
.end method

.method public a(I)V
    .registers 3

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

    if-le p1, v0, :cond_6

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

    :cond_6
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->e:I

    if-lt p1, v0, :cond_e

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nu;->h()V

    return-void

    :cond_e
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nu;->i()V

    return-void
.end method

.method public a(JI)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/nu;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->c:Lcom/huawei/openalliance/ad/ppskit/nu$a;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/nu$a;->b(JI)V

    :cond_a
    return-void
.end method

.method public b()V
    .registers 3

    const/16 v0, 0x32

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->e:I

    const-wide/16 v0, 0x1f4

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->d:J

    return-void
.end method

.method public b(JI)V
    .registers 4

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->e:I

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->d:J

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->h:I

    return v0
.end method

.method public d()J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/nu;->g:J

    return-wide v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.nu.a (com.huawei.openalliance.ad.ppskit.nu$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/nu$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(JI)V
.end method

.method public abstract b(JI)V
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method
