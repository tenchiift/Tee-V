###### Class o7.q (o7.q)
.class public final Lo7/q;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lo7/b;

.field public static final g:Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:Lcom/google/android/gms/internal/cast/i0;

.field public c:J

.field public d:Lo7/o;

.field public e:Lo7/p;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "RequestTracker"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lo7/q;->f:Lo7/b;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lo7/q;->g:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lo7/q;->a:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lo7/q;->c:J

    new-instance p1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lo7/q;->b:Lcom/google/android/gms/internal/cast/i0;

    return-void
.end method


# virtual methods
.method public final a(JLo7/o;)V
    .registers 8

    sget-object v0, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lo7/q;->d:Lo7/o;

    iget-wide v2, p0, Lo7/q;->c:J

    iput-wide p1, p0, Lo7/q;->c:J

    iput-object p3, p0, Lo7/q;->d:Lo7/o;

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_30

    if-eqz v1, :cond_11

    invoke-interface {v1, v2, v3}, Lo7/o;->a(J)V

    :cond_11
    monitor-enter v0

    :try_start_12
    iget-object p1, p0, Lo7/q;->e:Lo7/p;

    if-eqz p1, :cond_1e

    iget-object p2, p0, Lo7/q;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_1e

    :catchall_1c
    move-exception p1

    goto :goto_2e

    :cond_1e
    :goto_1e
    new-instance p1, Lo7/p;

    invoke-direct {p1, p0}, Lo7/p;-><init>(Lo7/q;)V

    iput-object p1, p0, Lo7/q;->e:Lo7/p;

    iget-object p2, p0, Lo7/q;->b:Lcom/google/android/gms/internal/cast/i0;

    iget-wide v1, p0, Lo7/q;->a:J

    invoke-virtual {p2, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    monitor-exit v0

    return-void

    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_12 .. :try_end_2f} :catchall_1c

    throw p1

    :catchall_30
    move-exception p1

    :try_start_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p1
.end method

.method public final b(JILo7/m;)V
    .registers 12

    const-string v0, "request "

    sget-object v1, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-wide v2, p0, Lo7/q;->c:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_2b

    cmp-long v4, v2, p1

    if-nez v4, :cond_2b

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " completed"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p3, p1, p4}, Lo7/q;->e(ILjava/lang/String;Ljava/lang/Object;)V

    monitor-exit v1

    return-void

    :catchall_29
    move-exception p1

    goto :goto_2d

    :cond_2b
    monitor-exit v1

    return-void

    :goto_2d
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_5 .. :try_end_2e} :catchall_29

    throw p1
.end method

.method public final c()Z
    .registers 7

    sget-object v0, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-wide v1, p0, Lo7/q;->c:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    monitor-exit v0

    return v1

    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public final d(J)Z
    .registers 10

    sget-object v0, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-wide v1, p0, Lo7/q;->c:J

    const-wide/16 v3, -0x1

    const/4 v5, 0x0

    cmp-long v6, v1, v3

    if-eqz v6, :cond_11

    cmp-long v3, v1, p1

    if-nez v3, :cond_11

    const/4 v5, 0x1

    :cond_11
    monitor-exit v0

    return v5

    :catchall_13
    move-exception p1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public final e(ILjava/lang/String;Ljava/lang/Object;)V
    .registers 7

    sget-object v0, Lo7/q;->f:Lo7/b;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p2, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p2, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter p2

    :try_start_b
    iget-object v0, p0, Lo7/q;->d:Lo7/o;

    if-eqz v0, :cond_17

    iget-wide v1, p0, Lo7/q;->c:J

    invoke-interface {v0, p3, v1, v2, p1}, Lo7/o;->e(Ljava/lang/Object;JI)V

    goto :goto_17

    :catchall_15
    move-exception p1

    goto :goto_33

    :cond_17
    :goto_17
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lo7/q;->c:J

    const/4 p1, 0x0

    iput-object p1, p0, Lo7/q;->d:Lo7/o;

    monitor-enter p2
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_15

    :try_start_1f
    iget-object p3, p0, Lo7/q;->e:Lo7/p;

    if-nez p3, :cond_27

    monitor-exit p2

    goto :goto_2f

    :catchall_25
    move-exception p1

    goto :goto_31

    :cond_27
    iget-object v0, p0, Lo7/q;->b:Lcom/google/android/gms/internal/cast/i0;

    invoke-virtual {v0, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lo7/q;->e:Lo7/p;

    monitor-exit p2
    :try_end_2f
    .catchall {:try_start_1f .. :try_end_2f} :catchall_25

    :goto_2f
    :try_start_2f
    monitor-exit p2
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_15

    return-void

    :goto_31
    :try_start_31
    monitor-exit p2
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_25

    :try_start_32
    throw p1

    :goto_33
    monitor-exit p2
    :try_end_34
    .catchall {:try_start_32 .. :try_end_34} :catchall_15

    throw p1
.end method

.method public final f(I)Z
    .registers 9

    const-string v0, "clearing request "

    sget-object v1, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-wide v2, p0, Lo7/q;->c:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-eqz v6, :cond_24

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v0, v2}, Lo7/q;->e(ILjava/lang/String;Ljava/lang/Object;)V

    monitor-exit v1

    const/4 p1, 0x1

    return p1

    :catchall_22
    move-exception p1

    goto :goto_27

    :cond_24
    monitor-exit v1

    const/4 p1, 0x0

    return p1

    :goto_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_5 .. :try_end_28} :catchall_22

    throw p1
.end method

###### Class o7.p (o7.p)
.class public final synthetic Lo7/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lo7/q;


# direct methods
.method public synthetic constructor <init>(Lo7/q;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/p;->a:Lo7/q;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lo7/p;->a:Lo7/q;

    sget-object v1, Lo7/q;->g:Ljava/lang/Object;

    monitor-enter v1

    :try_start_5
    iget-wide v2, v0, Lo7/q;->c:J

    const-wide/16 v4, -0x1

    cmp-long v6, v2, v4

    if-nez v6, :cond_11

    monitor-exit v1

    return-void

    :catchall_f
    move-exception v0

    goto :goto_18

    :cond_11
    const/16 v2, 0xf

    invoke-virtual {v0, v2}, Lo7/q;->f(I)Z

    monitor-exit v1

    return-void

    :goto_18
    monitor-exit v1
    :try_end_19
    .catchall {:try_start_5 .. :try_end_19} :catchall_f

    throw v0
.end method
