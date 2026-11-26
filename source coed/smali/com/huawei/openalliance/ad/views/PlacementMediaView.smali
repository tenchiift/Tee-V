###### Class com.huawei.openalliance.ad.views.PlacementMediaView (com.huawei.openalliance.ad.views.PlacementMediaView)
.class public abstract Lcom/huawei/openalliance/ad/views/PlacementMediaView;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;

# interfaces
.implements Lcom/huawei/hms/ads/gk;
.implements Lcom/huawei/hms/ads/kg;
.implements Lcom/huawei/hms/ads/km;


# instance fields
.field protected B:Z

.field protected C:Z

.field protected Code:Lcom/huawei/openalliance/ad/inter/data/o;

.field protected I:Ljava/lang/String;

.field protected S:Z

.field protected V:Ljava/lang/String;

.field private b:Lcom/huawei/openalliance/ad/inter/data/q;

.field private final c:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/huawei/hms/ads/fn;",
            ">;"
        }
    .end annotation
.end field

.field private d:I

.field private e:J

.field private f:J

.field private g:J

.field private h:J

.field private i:Z

.field private j:Z

.field private k:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    const-wide/16 p2, 0x0

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    iput-wide p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    return-void
.end method

.method public static synthetic B(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->b()V

    return-void
.end method

.method public static synthetic C(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    return p1
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    return-wide v0
.end method

.method public static synthetic Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    return-wide p1
.end method

.method public static synthetic F(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    return-wide v0
.end method

.method public static synthetic I(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e()Z

    move-result p0

    return p0
.end method

.method private L()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->e:J

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    iput-wide v1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->h:J

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    return-void
.end method

.method public static synthetic S(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->a()V

    return-void
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J
    .registers 3

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->h:J

    return-wide v0
.end method

.method public static synthetic V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;J)J
    .registers 3

    iput-wide p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->h:J

    return-wide p1
.end method

.method public static synthetic Z(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d()V

    return-void
.end method

.method private a()V
    .registers 6

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    if-nez v0, :cond_23

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_d

    :cond_23
    return-void
.end method

.method private b()V
    .registers 10

    iget-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2d

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    int-to-long v5, v4

    iget-wide v7, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    div-long/2addr v5, v7

    long-to-int v6, v5

    invoke-interface {v1, v2, v3, v6, v4}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;II)V

    goto :goto_12

    :cond_2d
    return-void
.end method

.method private c()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/fn;->V(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_6

    :cond_1c
    return-void
.end method

.method private d()V
    .registers 6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/fn;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    iget v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    invoke-interface {v1, v2, v3, v4}, Lcom/huawei/hms/ads/fn;->Z(Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_9

    :cond_1f
    return-void
.end method

.method private e()Z
    .registers 6

    iget v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->d:I

    int-to-long v0, v0

    iget-wide v2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    cmp-long v4, v0, v2

    if-ltz v4, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public B()V
    .registers 1

    return-void
.end method

.method public C()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->g:J

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c()V

    return-void
.end method

.method public abstract Code()V
.end method

.method public abstract Code(I)V
.end method

.method public Code(J)V
    .registers 3

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fg;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fh;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fl;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fm;)V
    .registers 2

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/fn;)V
    .registers 3

    if-eqz p1, :cond_7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public Code(ZZ)V
    .registers 5

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iget-boolean p2, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 p1, 0x1

    aput-object p2, v0, p1

    const-string p1, "PlacementMediaView"

    const-string p2, "play, mediaCached: %s, mediaAvalible: %s"

    invoke-static {p1, p2, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p1, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;-><init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    const-wide/16 v0, 0x1

    invoke-static {p1, v0, v1}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;J)V

    return-void
.end method

.method public D()V
    .registers 9

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->i:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->j:Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/hms/ads/fn;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    const/4 v6, -0x1

    const/4 v7, -0x1

    const/4 v5, 0x0

    invoke-interface/range {v2 .. v7}, Lcom/huawei/hms/ads/fn;->Code(Ljava/lang/String;Ljava/lang/String;III)V

    goto :goto_c

    :cond_24
    return-void
.end method

.method public F()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public I()V
    .registers 1

    return-void
.end method

.method public I(Lcom/huawei/hms/ads/fn;)V
    .registers 2

    return-void
.end method

.method public S()V
    .registers 1

    return-void
.end method

.method public abstract V()V
.end method

.method public V(Lcom/huawei/hms/ads/fl;)V
    .registers 2

    return-void
.end method

.method public destroyView()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code()V

    return-void
.end method

.method public getDuration()J
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v0

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public abstract getLastFrame()Landroid/widget/ImageView;
.end method

.method public abstract getMediaState()Lcom/huawei/openalliance/ad/media/c;
.end method

.method public getOpenMeasureView()Landroid/view/View;
    .registers 1

    return-object p0
.end method

.method public getPlacementAd()Lcom/huawei/openalliance/ad/inter/data/h;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    return-object v0
.end method

.method public pauseView()V
    .registers 1

    return-void
.end method

.method public resumeView()V
    .registers 1

    return-void
.end method

.method public setAudioFocusType(I)V
    .registers 2

    return-void
.end method

.method public abstract setMediaPlayerReleaseListener(Lcom/huawei/hms/ads/fj;)V
.end method

.method public setPlacementAd(Lcom/huawei/openalliance/ad/inter/data/h;)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->L()V

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/o;

    if-eqz v0, :cond_27

    move-object v0, p1

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/o;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/o;->S()Lcom/huawei/openalliance/ad/inter/data/q;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->d()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->f:J

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/q;->Z()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->L()Ljava/lang/String;

    move-result-object p1

    :goto_24
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I:Ljava/lang/String;

    return-void

    :cond_27
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code:Lcom/huawei/openalliance/ad/inter/data/o;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->b:Lcom/huawei/openalliance/ad/inter/data/q;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->k:Landroid/os/Handler;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    const-string p1, ""

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V:Ljava/lang/String;

    goto :goto_24
.end method

.method public setSoundVolume(F)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementMediaView.AnonymousClass1 (com.huawei.openalliance.ad.views.PlacementMediaView$1)
.class Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 8

    const-string v0, "PlacementMediaView"

    :try_start_2
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v1, p1, :cond_54

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    iget-object v4, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    long-to-int v3, v2

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;I)I

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->I(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Z

    move-result p1

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Z(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    return-void

    :catchall_2d
    move-exception p1

    goto :goto_49

    :cond_2f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v2, 0x64

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z
    :try_end_48
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_48} :catch_4f
    .catchall {:try_start_2 .. :try_end_48} :catchall_2d

    return-void

    :goto_49
    const-string v1, "handleMessage "

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_54

    :catch_4f
    const-string p1, "handleMessage IllegalStateException"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_54
    :goto_54
    return-void
.end method

###### Class com.huawei.openalliance.ad.views.PlacementMediaView.AnonymousClass2 (com.huawei.openalliance.ad.views.PlacementMediaView$2)
.class Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->B:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_59

    iget-boolean v1, v0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C:Z

    if-eqz v1, :cond_55

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->C(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v2, v0

    if-nez v4, :cond_35

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v4

    invoke-static {v0, v4, v5}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->Code(Lcom/huawei/openalliance/ad/views/PlacementMediaView;J)J

    :cond_35
    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->F(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_54

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v1

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/w;->Code()J

    move-result-wide v3

    iget-object v5, p0, Lcom/huawei/openalliance/ad/views/PlacementMediaView$2;->Code:Lcom/huawei/openalliance/ad/views/PlacementMediaView;

    invoke-static {v5}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->F(Lcom/huawei/openalliance/ad/views/PlacementMediaView;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    add-long/2addr v3, v1

    invoke-static {v0, v3, v4}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->V(Lcom/huawei/openalliance/ad/views/PlacementMediaView;J)J

    :cond_54
    return-void

    :cond_55
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->D()V

    return-void

    :cond_59
    iput-boolean v2, v0, Lcom/huawei/openalliance/ad/views/PlacementMediaView;->S:Z

    return-void
.end method
