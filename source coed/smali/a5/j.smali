###### Class a5.j (a5.j)
.class public final La5/j;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:La5/c;

.field public final c:La4/b;

.field public final d:Lb5/p;

.field public e:J

.field public f:J

.field public g:J

.field public h:I


# direct methods
.method public constructor <init>(Landroid/os/Handler;La5/c;)V
    .registers 4

    new-instance v0, La4/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La5/j;->a:Landroid/os/Handler;

    iput-object p2, p0, La5/j;->b:La5/c;

    iput-object v0, p0, La5/j;->c:La4/b;

    new-instance p1, Lb5/p;

    invoke-direct {p1}, Lb5/p;-><init>()V

    iput-object p1, p0, La5/j;->d:Lb5/p;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, La5/j;->g:J

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()J
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, La5/j;->g:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-wide v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public final declared-synchronized b(I)V
    .registers 6

    monitor-enter p0

    :try_start_1
    iget-wide v0, p0, La5/j;->e:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    iput-wide v0, p0, La5/j;->e:J
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public final declared-synchronized c()V
    .registers 14

    monitor-enter p0

    :try_start_1
    iget v0, p0, La5/j;->h:I

    const/4 v1, 0x1

    if-lez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, La5/j;->f:J

    sub-long v4, v2, v4

    long-to-int v8, v4

    if-lez v8, :cond_56

    iget-wide v4, p0, La5/j;->e:J

    const-wide/16 v6, 0x1f40

    mul-long v6, v6, v4

    int-to-long v9, v8

    div-long/2addr v6, v9

    long-to-float v0, v6

    iget-object v6, p0, La5/j;->d:Lb5/p;

    long-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v6, v4, v0}, Lb5/p;->a(IF)V

    iget-object v0, p0, La5/j;->d:Lb5/p;

    invoke-virtual {v0}, Lb5/p;->b()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v4

    if-eqz v4, :cond_3b

    const-wide/16 v4, -0x1

    :goto_39
    move-wide v11, v4

    goto :goto_3d

    :cond_3b
    float-to-long v4, v0

    goto :goto_39

    :goto_3d
    iput-wide v11, p0, La5/j;->g:J

    iget-wide v9, p0, La5/j;->e:J

    iget-object v0, p0, La5/j;->a:Landroid/os/Handler;

    if-eqz v0, :cond_56

    iget-object v4, p0, La5/j;->b:La5/c;

    if-eqz v4, :cond_56

    new-instance v6, La5/i;
    :try_end_4b
    .catchall {:try_start_1 .. :try_end_4b} :catchall_53

    move-object v7, p0

    :try_start_4c
    invoke-direct/range {v6 .. v12}, La5/i;-><init>(La5/j;IJJ)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_57

    :catchall_53
    move-exception v0

    move-object v7, p0

    goto :goto_69

    :cond_56
    move-object v7, p0

    :goto_57
    iget v0, v7, La5/j;->h:I

    sub-int/2addr v0, v1

    iput v0, v7, La5/j;->h:I

    if-lez v0, :cond_63

    iput-wide v2, v7, La5/j;->f:J

    goto :goto_63

    :catchall_61
    move-exception v0

    goto :goto_69

    :cond_63
    :goto_63
    const-wide/16 v0, 0x0

    iput-wide v0, v7, La5/j;->e:J
    :try_end_67
    .catchall {:try_start_4c .. :try_end_67} :catchall_61

    monitor-exit p0

    return-void

    :goto_69
    :try_start_69
    monitor-exit p0
    :try_end_6a
    .catchall {:try_start_69 .. :try_end_6a} :catchall_61

    throw v0
.end method

.method public final declared-synchronized d()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget v0, p0, La5/j;->h:I

    if-nez v0, :cond_13

    iget-object v0, p0, La5/j;->c:La4/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, La5/j;->f:J

    goto :goto_13

    :catchall_11
    move-exception v0

    goto :goto_1b

    :cond_13
    :goto_13
    iget v0, p0, La5/j;->h:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, La5/j;->h:I
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_11

    monitor-exit p0

    return-void

    :goto_1b
    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_11

    throw v0
.end method
