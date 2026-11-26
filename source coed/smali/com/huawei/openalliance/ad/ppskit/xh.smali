###### Class com.huawei.openalliance.ad.ppskit.xh (com.huawei.openalliance.ad.ppskit.xh)
.class public Lcom/huawei/openalliance/ad/ppskit/xh;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "xh"

.field private static final b:[B

.field private static c:Lcom/huawei/openalliance/ad/ppskit/xh;


# instance fields
.field private d:I

.field private e:I

.field private f:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/xh;->b:[B

    return-void
.end method

.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->d:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->f:Z

    return-void
.end method

.method public static a(I)Lcom/huawei/openalliance/ad/ppskit/xh;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/xh;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xh;->c:Lcom/huawei/openalliance/ad/ppskit/xh;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/xh;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/xh;-><init>(I)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/xh;->c:Lcom/huawei/openalliance/ad/ppskit/xh;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/xh;->c:Lcom/huawei/openalliance/ad/ppskit/xh;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method


# virtual methods
.method public declared-synchronized a()V
    .registers 4

    const-string v0, "failure count: "

    monitor-enter p0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->d:I

    if-le v1, v2, :cond_13

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->f:Z

    goto :goto_13

    :catchall_11
    move-exception v0

    goto :goto_28

    :cond_13
    :goto_13
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xh;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_11

    monitor-exit p0

    return-void

    :goto_28
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_11

    throw v0
.end method

.method public declared-synchronized a(Ljava/lang/String;)V
    .registers 2

    monitor-enter p0

    :try_start_1
    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/xi;->b(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_d

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xh;->a()V

    goto :goto_10

    :catchall_b
    move-exception p1

    goto :goto_12

    :cond_d
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/xh;->b()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_b

    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_b

    throw p1
.end method

.method public declared-synchronized b()V
    .registers 4

    const-string v0, "failure count: "

    monitor-enter p0

    :try_start_3
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    if-gez v1, :cond_11

    const/4 v1, 0x0

    iput v1, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    goto :goto_11

    :catchall_f
    move-exception v0

    goto :goto_26

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/xh;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->e:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_f

    monitor-exit p0

    return-void

    :goto_26
    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_f

    throw v0
.end method

.method public declared-synchronized c()Z
    .registers 2

    monitor-enter p0

    :try_start_1
    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xh;->f:Z
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method
