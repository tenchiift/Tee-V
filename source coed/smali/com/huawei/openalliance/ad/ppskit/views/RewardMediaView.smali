###### Class com.huawei.openalliance.ad.ppskit.views.RewardMediaView (com.huawei.openalliance.ad.ppskit.views.RewardMediaView)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;
.super Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/yl;
.implements Lcom/huawei/openalliance/ad/ppskit/yp;


# static fields
.field private static final e:Ljava/lang/String; = "RewardMediaView"

.field private static final f:I = 0x1

.field private static final g:I = 0x64


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

.field protected b:Ljava/lang/String;

.field protected c:Z

.field protected d:Z

.field private h:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

.field private final i:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/nn;",
            ">;"
        }
    .end annotation
.end field

.field private j:I

.field private k:J

.field private l:J

.field private m:J

.field private n:Z

.field private o:Z

.field private p:J

.field private q:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/TargetApi;
        value = 0x15
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    return-wide v0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->m:J

    return-wide v0
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->m()Z

    move-result p0

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i()V

    return-void
.end method

.method public static synthetic f(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    return-object p0
.end method

.method private g()V
    .registers 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    const/4 v2, 0x0

    iput v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->m:J

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    return-void
.end method

.method private h()V
    .registers 5

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    if-nez v0, :cond_21

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;I)V

    goto :goto_d

    :cond_21
    return-void
.end method

.method private i()V
    .registers 9

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2b

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    int-to-long v4, v3

    iget-wide v6, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    div-long/2addr v4, v6

    long-to-int v5, v4

    invoke-interface {v1, v2, v5, v3}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;II)V

    goto :goto_12

    :cond_2b
    return-void
.end method

.method private j()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nn;->b(Ljava/lang/String;I)V

    goto :goto_6

    :cond_1a
    return-void
.end method

.method private k()V
    .registers 5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    iget v3, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    invoke-interface {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/nn;->d(Ljava/lang/String;I)V

    goto :goto_9

    :cond_1d
    return-void
.end method

.method private m()Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j:I

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->j()V

    return-void
.end method

.method public a(I)V
    .registers 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->o:Z

    const-string v0, "RewardMediaView"

    const-string v1, "show error"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/nn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, -0x1

    invoke-interface {v1, v2, v3, p1, v4}, Lcom/huawei/openalliance/ad/ppskit/nn;->a(Ljava/lang/String;III)V

    goto :goto_10

    :cond_24
    return-void
.end method

.method public a(J)V
    .registers 3

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/c;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->g()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/c;->D()Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDuration()I

    move-result p1

    int-to-long p1, p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->p:J

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->h:Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/VideoInfo;->getVideoDownloadUrl()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b:Ljava/lang/String;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public a(ZZ)V
    .registers 7

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c:Z

    if-eqz p1, :cond_3a

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d:Z

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->h()V

    iget-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    const-wide/16 v0, 0x0

    cmp-long v2, v0, p1

    if-nez v2, :cond_24

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->k:J

    :cond_24
    iget-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    cmp-long v2, p1, v0

    if-eqz v2, :cond_3a

    iget-wide p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->m:J

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->l:J

    sub-long/2addr v0, v2

    add-long/2addr v0, p1

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->m:J

    return-void

    :cond_37
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->f()V

    :cond_3a
    return-void
.end method

.method public b()V
    .registers 1

    return-void
.end method

.method public abstract b(I)V
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/nn;)V
    .registers 3

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public d()V
    .registers 1

    return-void
.end method

.method public e()V
    .registers 1

    return-void
.end method

.method public f()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->n:Z

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(I)V

    return-void
.end method

.method public getRewardAd()Lcom/huawei/openalliance/ad/ppskit/inter/data/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a:Lcom/huawei/openalliance/ad/ppskit/inter/data/c;

    return-object v0
.end method

.method public l()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->q:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->i:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.RewardMediaView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.RewardMediaView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 8

    const-string v0, "RewardMediaView"

    :try_start_2
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v1, p1, :cond_54

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->d()J

    move-result-wide v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->b(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v3, v2

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->a(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->c(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)Z

    move-result p1

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->d(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)V

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_49

    :cond_2f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->e(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->f(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;->f(Lcom/huawei/openalliance/ad/ppskit/views/RewardMediaView;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v2, 0x64

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_48
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_48} :catch_4f
    .catchall {:try_start_2 .. :try_end_48} :catchall_2d

    return-void

    :goto_49
    const-string v1, "handleMessage "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_54

    :catch_4f
    const-string p1, "handleMessage IllegalStateException"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    :goto_54
    return-void
.end method
