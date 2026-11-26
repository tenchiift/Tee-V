###### Class u2.e (u2.e)
.class public final Lu2/e;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroidx/work/impl/WorkDatabase;


# direct methods
.method public constructor <init>(Landroidx/work/impl/WorkDatabase;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/e;->a:Landroidx/work/impl/WorkDatabase;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)I
    .registers 9

    iget-object v0, p0, Lu2/e;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_5
    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->j()Lc4/a0;

    move-result-object v1

    invoke-virtual {v1, p1}, Lc4/a0;->a(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/Long;->intValue()I

    move-result v1

    goto :goto_18

    :catchall_15
    move-exception p1

    goto :goto_34

    :cond_17
    const/4 v1, 0x0

    :goto_18
    const v3, 0x7fffffff

    if-ne v1, v3, :cond_1e

    goto :goto_20

    :cond_1e
    add-int/lit8 v2, v1, 0x1

    :goto_20
    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->j()Lc4/a0;

    move-result-object v3

    new-instance v4, Lt2/c;

    int-to-long v5, v2

    invoke-direct {v4, p1, v5, v6}, Lt2/c;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v3, v4}, Lc4/a0;->b(Lt2/c;)V

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_30
    .catchall {:try_start_5 .. :try_end_30} :catchall_15

    invoke-virtual {v0}, Lv1/g;->f()V

    return v1

    :goto_34
    invoke-virtual {v0}, Lv1/g;->f()V

    throw p1
.end method

.method public final b(I)I
    .registers 7

    const-class v0, Lu2/e;

    monitor-enter v0

    :try_start_3
    const-string v1, "next_job_scheduler_id"

    invoke-virtual {p0, v1}, Lu2/e;->a(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_d

    if-le v1, p1, :cond_20

    :cond_d
    const-string p1, "next_job_scheduler_id"

    iget-object v1, p0, Lu2/e;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v1}, Landroidx/work/impl/WorkDatabase;->j()Lc4/a0;

    move-result-object v1

    new-instance v2, Lt2/c;

    const/4 v3, 0x1

    int-to-long v3, v3

    invoke-direct {v2, p1, v3, v4}, Lt2/c;-><init>(Ljava/lang/String;J)V

    invoke-virtual {v1, v2}, Lc4/a0;->b(Lt2/c;)V

    const/4 v1, 0x0

    :cond_20
    monitor-exit v0

    return v1

    :catchall_22
    move-exception p1

    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_22

    throw p1
.end method
