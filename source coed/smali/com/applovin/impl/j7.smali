###### Class com.applovin.impl.j7 (com.applovin.impl.j7)
.class public Lcom/applovin/impl/j7;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private b:Ljava/util/Timer;

.field private c:J

.field private d:J

.field private e:J

.field private f:Z

.field private final g:Ljava/lang/Runnable;

.field private h:J

.field private final i:Ljava/lang/Object;


# direct methods
.method private constructor <init>(Lcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/j7;->i:Ljava/lang/Object;

    iput-object p1, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    iput-object p2, p0, Lcom/applovin/impl/j7;->g:Ljava/lang/Runnable;

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/j7;J)J
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/j7;->c:J

    return-wide p1
.end method

.method public static a(JLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/j7;
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2, p3}, Lcom/applovin/impl/j7;->a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/j7;

    move-result-object p0

    return-object p0
.end method

.method public static a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/j7;
    .registers 15

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_4b

    if-eqz p4, :cond_43

    new-instance v3, Lcom/applovin/impl/j7;

    invoke-direct {v3, p3, p4}, Lcom/applovin/impl/j7;-><init>(Lcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v3, Lcom/applovin/impl/j7;->c:J

    iput-wide p0, v3, Lcom/applovin/impl/j7;->d:J

    iput-boolean p2, v3, Lcom/applovin/impl/j7;->f:Z

    iput-wide p0, v3, Lcom/applovin/impl/j7;->e:J

    :try_start_19
    new-instance p4, Ljava/util/Timer;

    invoke-direct {p4}, Ljava/util/Timer;-><init>()V

    iput-object p4, v3, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    invoke-direct {v3}, Lcom/applovin/impl/j7;->b()Ljava/util/TimerTask;

    move-result-object v4

    iget-wide v8, v3, Lcom/applovin/impl/j7;->e:J

    move-wide v5, p0

    move v7, p2

    invoke-direct/range {v3 .. v9}, Lcom/applovin/impl/j7;->a(Ljava/util/TimerTask;JZJ)V
    :try_end_2b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_19 .. :try_end_2b} :catch_2c

    return-object v3

    :catch_2c
    move-exception v0

    move-object p0, v0

    invoke-virtual {p3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    if-eqz p1, :cond_42

    invoke-virtual {p3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    const-string p2, "Timer"

    const-string p3, "Failed to create timer due to OOM error"

    invoke-virtual {p1, p2, p3, p0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_42
    return-object v3

    :cond_43
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot create a scheduled timer. Runnable is null."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4b
    move-wide v5, p0

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Cannot create a scheduled timer. Invalid fire time passed in: "

    const-string p2, "."

    invoke-static {p1, v5, v6, p2}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic a(Lcom/applovin/impl/j7;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/j7;->g:Ljava/lang/Runnable;

    return-object p0
.end method

.method public static synthetic a(Lcom/applovin/impl/j7;Ljava/util/Timer;)Ljava/util/Timer;
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    return-object p1
.end method

.method private a(Ljava/util/TimerTask;JZJ)V
    .registers 7

    if-eqz p4, :cond_a

    move-wide p3, p2

    move-object p2, p1

    iget-object p1, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    invoke-virtual/range {p1 .. p6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void

    :cond_a
    move-wide p3, p2

    move-object p2, p1

    iget-object p1, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    invoke-virtual {p1, p2, p3, p4}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method public static synthetic b(Lcom/applovin/impl/j7;J)J
    .registers 3

    iput-wide p1, p0, Lcom/applovin/impl/j7;->d:J

    return-wide p1
.end method

.method public static synthetic b(Lcom/applovin/impl/j7;)Lcom/applovin/impl/sdk/l;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    return-object p0
.end method

.method private b()Ljava/util/TimerTask;
    .registers 2

    new-instance v0, Lcom/applovin/impl/j7$a;

    invoke-direct {v0, p0}, Lcom/applovin/impl/j7$a;-><init>(Lcom/applovin/impl/j7;)V

    return-object v0
.end method

.method public static synthetic c(Lcom/applovin/impl/j7;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/j7;->i:Ljava/lang/Object;

    return-object p0
.end method

.method public static synthetic d(Lcom/applovin/impl/j7;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/applovin/impl/j7;->f:Z

    return p0
.end method

.method public static synthetic e(Lcom/applovin/impl/j7;)J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/j7;->e:J

    return-wide v0
.end method


# virtual methods
.method public a()V
    .registers 9

    iget-object v0, p0, Lcom/applovin/impl/j7;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_10

    if-eqz v1, :cond_45

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    :try_start_a
    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_12

    :try_start_d
    iput-object v4, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;
    :try_end_f
    .catchall {:try_start_d .. :try_end_f} :catchall_10

    goto :goto_3d

    :catchall_10
    move-exception v1

    goto :goto_47

    :catchall_12
    move-exception v1

    :try_start_13
    iget-object v5, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    if-eqz v5, :cond_3b

    invoke-virtual {v5}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v5

    if-eqz v5, :cond_3b

    iget-object v5, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v5}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v5

    if-eqz v5, :cond_3b

    iget-object v5, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v5}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v5

    const-string v6, "Timer"

    const-string v7, "Encountered error while cancelling timer"

    invoke-virtual {v5, v6, v7, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_38
    .catchall {:try_start_13 .. :try_end_38} :catchall_39

    goto :goto_3b

    :catchall_39
    move-exception v1

    goto :goto_40

    :cond_3b
    :goto_3b
    :try_start_3b
    iput-object v4, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    :goto_3d
    iput-wide v2, p0, Lcom/applovin/impl/j7;->h:J

    goto :goto_45

    :goto_40
    iput-object v4, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    iput-wide v2, p0, Lcom/applovin/impl/j7;->h:J

    throw v1

    :cond_45
    :goto_45
    monitor-exit v0

    return-void

    :goto_47
    monitor-exit v0
    :try_end_48
    .catchall {:try_start_3b .. :try_end_48} :catchall_10

    throw v1
.end method

.method public c()J
    .registers 5

    iget-object v0, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    if-eqz v0, :cond_f

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/applovin/impl/j7;->c:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/applovin/impl/j7;->d:J

    sub-long/2addr v2, v0

    return-wide v2

    :cond_f
    iget-wide v0, p0, Lcom/applovin/impl/j7;->d:J

    iget-wide v2, p0, Lcom/applovin/impl/j7;->h:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method public d()V
    .registers 8

    iget-object v0, p0, Lcom/applovin/impl/j7;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1d

    if-eqz v1, :cond_4e

    const/4 v2, 0x0

    :try_start_8
    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/applovin/impl/j7;->c:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    iput-wide v3, p0, Lcom/applovin/impl/j7;->h:J
    :try_end_1a
    .catchall {:try_start_8 .. :try_end_1a} :catchall_1f

    :try_start_1a
    iput-object v2, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;
    :try_end_1c
    .catchall {:try_start_1a .. :try_end_1c} :catchall_1d

    goto :goto_4e

    :catchall_1d
    move-exception v1

    goto :goto_50

    :catchall_1f
    move-exception v1

    :try_start_20
    iget-object v3, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    if-eqz v3, :cond_48

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v3

    if-eqz v3, :cond_48

    iget-object v3, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v3

    if-eqz v3, :cond_48

    iget-object v3, p0, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v3}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v3

    const-string v4, "Timer"

    const-string v5, "Encountered error while pausing timer"

    invoke-virtual {v3, v4, v5, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_45
    .catchall {:try_start_20 .. :try_end_45} :catchall_46

    goto :goto_48

    :catchall_46
    move-exception v1

    goto :goto_4b

    :cond_48
    :goto_48
    :try_start_48
    iput-object v2, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    goto :goto_4e

    :goto_4b
    iput-object v2, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    throw v1

    :cond_4e
    :goto_4e
    monitor-exit v0

    return-void

    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_48 .. :try_end_51} :catchall_1d

    throw v1
.end method

.method public e()V
    .registers 14

    iget-object v1, p0, Lcom/applovin/impl/j7;->i:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-wide v2, p0, Lcom/applovin/impl/j7;->h:J
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_6c

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_69

    :try_start_b
    iget-wide v6, p0, Lcom/applovin/impl/j7;->d:J

    sub-long/2addr v6, v2

    iput-wide v6, p0, Lcom/applovin/impl/j7;->d:J

    cmp-long v0, v6, v4

    if-gez v0, :cond_1a

    iput-wide v4, p0, Lcom/applovin/impl/j7;->d:J

    goto :goto_1a

    :catchall_17
    move-exception v0

    move-object v6, p0

    goto :goto_3b

    :cond_1a
    :goto_1a
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/j7;->b:Ljava/util/Timer;

    invoke-direct {p0}, Lcom/applovin/impl/j7;->b()Ljava/util/TimerTask;

    move-result-object v7

    iget-wide v8, p0, Lcom/applovin/impl/j7;->d:J

    iget-boolean v10, p0, Lcom/applovin/impl/j7;->f:Z

    iget-wide v11, p0, Lcom/applovin/impl/j7;->e:J
    :try_end_2b
    .catchall {:try_start_b .. :try_end_2b} :catchall_17

    move-object v6, p0

    :try_start_2c
    invoke-direct/range {v6 .. v12}, Lcom/applovin/impl/j7;->a(Ljava/util/TimerTask;JZJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, v6, Lcom/applovin/impl/j7;->c:J
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_3a

    :try_start_35
    iput-wide v4, v6, Lcom/applovin/impl/j7;->h:J
    :try_end_37
    .catchall {:try_start_35 .. :try_end_37} :catchall_38

    goto :goto_6a

    :catchall_38
    move-exception v0

    goto :goto_6e

    :catchall_3a
    move-exception v0

    :goto_3b
    :try_start_3b
    iget-object v2, v6, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    if-eqz v2, :cond_63

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_63

    iget-object v2, v6, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_63

    iget-object v2, v6, Lcom/applovin/impl/j7;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v2

    const-string v3, "Timer"

    const-string v7, "Encountered error while resuming timer"

    invoke-virtual {v2, v3, v7, v0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_60
    .catchall {:try_start_3b .. :try_end_60} :catchall_61

    goto :goto_63

    :catchall_61
    move-exception v0

    goto :goto_66

    :cond_63
    :goto_63
    :try_start_63
    iput-wide v4, v6, Lcom/applovin/impl/j7;->h:J

    goto :goto_6a

    :goto_66
    iput-wide v4, v6, Lcom/applovin/impl/j7;->h:J

    throw v0

    :cond_69
    move-object v6, p0

    :goto_6a
    monitor-exit v1

    return-void

    :catchall_6c
    move-exception v0

    move-object v6, p0

    :goto_6e
    monitor-exit v1
    :try_end_6f
    .catchall {:try_start_63 .. :try_end_6f} :catchall_38

    throw v0
.end method

###### Class com.applovin.impl.j7.a (com.applovin.impl.j7$a)
.class Lcom/applovin/impl/j7$a;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/j7;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/j7;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v1}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;)Ljava/lang/Runnable;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Runnable;->run()V
    :try_end_a
    .catchall {:try_start_1 .. :try_end_a} :catchall_37

    iget-object v1, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v1}, Lcom/applovin/impl/j7;->c(Lcom/applovin/impl/j7;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_11
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->d(Lcom/applovin/impl/j7;)Z

    move-result v2

    if-eqz v2, :cond_2e

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;J)J

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v0}, Lcom/applovin/impl/j7;->e(Lcom/applovin/impl/j7;)J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;J)J

    goto :goto_33

    :catchall_2c
    move-exception v0

    goto :goto_35

    :cond_2e
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2, v0}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;Ljava/util/Timer;)Ljava/util/Timer;

    :goto_33
    monitor-exit v1

    return-void

    :goto_35
    monitor-exit v1
    :try_end_36
    .catchall {:try_start_11 .. :try_end_36} :catchall_2c

    throw v0

    :catchall_37
    move-exception v1

    :try_start_38
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;)Lcom/applovin/impl/sdk/l;

    move-result-object v2

    if-eqz v2, :cond_74

    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;)Lcom/applovin/impl/sdk/l;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_63

    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;)Lcom/applovin/impl/sdk/l;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v2

    const-string v3, "Timer"

    const-string v4, "Encountered error while executing timed task"

    invoke-virtual {v2, v3, v4, v1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_63

    :catchall_61
    move-exception v1

    goto :goto_a1

    :cond_63
    :goto_63
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;)Lcom/applovin/impl/sdk/l;

    move-result-object v2

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->E()Lcom/applovin/impl/s1;

    move-result-object v2

    const-string v3, "Timer"

    const-string v4, "executingTimedTask"

    invoke-virtual {v2, v3, v4, v1}, Lcom/applovin/impl/s1;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_74
    .catchall {:try_start_38 .. :try_end_74} :catchall_61

    :cond_74
    iget-object v1, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v1}, Lcom/applovin/impl/j7;->c(Lcom/applovin/impl/j7;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_7b
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->d(Lcom/applovin/impl/j7;)Z

    move-result v2

    if-eqz v2, :cond_98

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;J)J

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v0}, Lcom/applovin/impl/j7;->e(Lcom/applovin/impl/j7;)J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;J)J

    goto :goto_9d

    :catchall_96
    move-exception v0

    goto :goto_9f

    :cond_98
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2, v0}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;Ljava/util/Timer;)Ljava/util/Timer;

    :goto_9d
    monitor-exit v1

    return-void

    :goto_9f
    monitor-exit v1
    :try_end_a0
    .catchall {:try_start_7b .. :try_end_a0} :catchall_96

    throw v0

    :goto_a1
    iget-object v2, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v2}, Lcom/applovin/impl/j7;->c(Lcom/applovin/impl/j7;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_a8
    iget-object v3, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v3}, Lcom/applovin/impl/j7;->d(Lcom/applovin/impl/j7;)Z

    move-result v3

    if-eqz v3, :cond_c5

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;J)J

    iget-object v0, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v0}, Lcom/applovin/impl/j7;->e(Lcom/applovin/impl/j7;)J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/applovin/impl/j7;->b(Lcom/applovin/impl/j7;J)J

    goto :goto_ca

    :catchall_c3
    move-exception v0

    goto :goto_cc

    :cond_c5
    iget-object v3, p0, Lcom/applovin/impl/j7$a;->a:Lcom/applovin/impl/j7;

    invoke-static {v3, v0}, Lcom/applovin/impl/j7;->a(Lcom/applovin/impl/j7;Ljava/util/Timer;)Ljava/util/Timer;

    :goto_ca
    monitor-exit v2
    :try_end_cb
    .catchall {:try_start_a8 .. :try_end_cb} :catchall_c3

    throw v1

    :goto_cc
    :try_start_cc
    monitor-exit v2
    :try_end_cd
    .catchall {:try_start_cc .. :try_end_cd} :catchall_c3

    throw v0
.end method
