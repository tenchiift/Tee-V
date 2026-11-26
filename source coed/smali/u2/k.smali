###### Class u2.k (u2.k)
.class public final Lu2/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Ll2/j;

.field public final b:Ljava/lang/String;

.field public final c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "StopWorkRunnable"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ll2/j;Ljava/lang/String;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/k;->a:Ll2/j;

    iput-object p2, p0, Lu2/k;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lu2/k;->c:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Lu2/k;->a:Ll2/j;

    iget-object v1, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    invoke-virtual {v1}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v2

    invoke-virtual {v1}, Lv1/g;->c()V

    :try_start_d
    iget-object v3, p0, Lu2/k;->b:Ljava/lang/String;

    iget-object v4, v0, Ll2/c;->k:Ljava/lang/Object;

    monitor-enter v4
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_27

    :try_start_12
    iget-object v0, v0, Ll2/c;->f:Ljava/util/HashMap;

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    monitor-exit v4
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_5c

    :try_start_19
    iget-boolean v3, p0, Lu2/k;->c:Z

    if-eqz v3, :cond_29

    iget-object v0, p0, Lu2/k;->a:Ll2/j;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    iget-object v2, p0, Lu2/k;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ll2/c;->j(Ljava/lang/String;)Z

    goto :goto_4b

    :catchall_27
    move-exception v0

    goto :goto_5f

    :cond_29
    if-nez v0, :cond_42

    iget-object v0, p0, Lu2/k;->b:Ljava/lang/String;

    check-cast v2, Lt2/z;

    invoke-virtual {v2, v0}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v0

    sget-object v3, Lk2/p;->b:Lk2/p;

    if-ne v0, v3, :cond_42

    sget-object v0, Lk2/p;->a:Lk2/p;

    iget-object v3, p0, Lu2/k;->b:Ljava/lang/String;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    :cond_42
    iget-object v0, p0, Lu2/k;->a:Ll2/j;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    iget-object v2, p0, Lu2/k;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ll2/c;->k(Ljava/lang/String;)Z

    :goto_4b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_58
    .catchall {:try_start_19 .. :try_end_58} :catchall_27

    invoke-virtual {v1}, Lv1/g;->f()V

    return-void

    :catchall_5c
    move-exception v0

    :try_start_5d
    monitor-exit v4
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    :try_start_5e
    throw v0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_27

    :goto_5f
    invoke-virtual {v1}, Lv1/g;->f()V

    throw v0
.end method
