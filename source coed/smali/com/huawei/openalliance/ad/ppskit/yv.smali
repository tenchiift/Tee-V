###### Class com.huawei.openalliance.ad.ppskit.yv (com.huawei.openalliance.ad.ppskit.yv)
.class public Lcom/huawei/openalliance/ad/ppskit/yv;
.super Ljava/lang/Object;


# static fields
.field private static final b:Ljava/lang/String; = "RewardTimer"

.field private static g:Lcom/huawei/openalliance/ad/ppskit/yv;

.field private static final h:[B


# instance fields
.field public a:Z

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/ym;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/yv;->h:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->a:Z

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/yv;
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->h()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    return-object v0
.end method

.method private static h()Lcom/huawei/openalliance/ad/ppskit/yv;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/yv;->h:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/yv;->g:Lcom/huawei/openalliance/ad/ppskit/yv;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/yv;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/yv;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/yv;->g:Lcom/huawei/openalliance/ad/ppskit/yv;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/yv;->g:Lcom/huawei/openalliance/ad/ppskit/yv;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method

.method private i()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ym;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ym;->s()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    return-void
.end method

.method private j()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ym;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ym;->t()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    return-void
.end method

.method private k()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/ym;

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/ym;->u()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->c:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->e:I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ym;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->a:Z

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->c:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->d:I

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->f:I

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/ym;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->e:I

    return v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->d:I

    return v0
.end method

.method public e()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->f:I

    return v0
.end method

.method public f()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->i:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public g()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->a:Z

    const-string v1, "RewardTimer"

    if-eqz v0, :cond_c

    const-string v0, "oneMississippi stop."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->e:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->e:I

    if-gtz v0, :cond_1c

    const-string v0, "reward time reached."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/yv;->j()V

    :cond_1c
    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->f:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/yv;->f:I

    if-gtz v0, :cond_2c

    const-string v0, "close btn show time reached."

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/yv;->k()V

    :cond_2c
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/yv;->i()V

    return-void
.end method
