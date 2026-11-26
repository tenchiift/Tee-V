###### Class o7.d0 (o7.d0)
.class public final Lo7/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/work/impl/workers/ConstraintTrackingWorker;Lt9/a;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lo7/d0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/d0;->c:Ljava/lang/Object;

    iput-object p2, p0, Lo7/d0;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lo7/g0;Lcom/google/android/gms/cast/internal/zza;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lo7/d0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/d0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lo7/d0;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget v0, p0, Lo7/d0;->a:I

    packed-switch v0, :pswitch_data_78

    iget-object v0, p0, Lo7/d0;->c:Ljava/lang/Object;

    check-cast v0, Landroidx/work/impl/workers/ConstraintTrackingWorker;

    iget-object v0, v0, Landroidx/work/impl/workers/ConstraintTrackingWorker;->b:Ljava/lang/Object;

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lo7/d0;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;

    iget-boolean v1, v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;->c:Z

    if-eqz v1, :cond_23

    iget-object v1, p0, Lo7/d0;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;

    iget-object v1, v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;->d:Lv2/c;

    new-instance v2, Landroidx/work/ListenableWorker$a$b;

    invoke-direct {v2}, Landroidx/work/ListenableWorker$a$b;-><init>()V

    invoke-virtual {v1, v2}, Lv2/c;->i(Ljava/lang/Object;)Z

    goto :goto_30

    :cond_23
    iget-object v1, p0, Lo7/d0;->c:Ljava/lang/Object;

    check-cast v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;

    iget-object v1, v1, Landroidx/work/impl/workers/ConstraintTrackingWorker;->d:Lv2/c;

    iget-object v2, p0, Lo7/d0;->b:Ljava/lang/Object;

    check-cast v2, Lt9/a;

    invoke-virtual {v1, v2}, Lv2/c;->k(Lt9/a;)Z

    :goto_30
    monitor-exit v0

    return-void

    :catchall_32
    move-exception v1

    monitor-exit v0
    :try_end_34
    .catchall {:try_start_c .. :try_end_34} :catchall_32

    throw v1

    :pswitch_35
    iget-object v0, p0, Lo7/d0;->b:Ljava/lang/Object;

    check-cast v0, Lo7/g0;

    iget-object v1, p0, Lo7/d0;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/cast/internal/zza;

    sget-object v2, Lo7/g0;->T:Lo7/b;

    iget-object v1, v1, Lcom/google/android/gms/cast/internal/zza;->a:Ljava/lang/String;

    iget-object v2, v0, Lo7/g0;->H:Ljava/lang/String;

    invoke-static {v1, v2}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_4f

    iput-object v1, v0, Lo7/g0;->H:Ljava/lang/String;

    const/4 v1, 0x1

    goto :goto_50

    :cond_4f
    const/4 v1, 0x0

    :goto_50
    sget-object v2, Lo7/g0;->T:Lo7/b;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-boolean v6, v0, Lo7/g0;->J:Z

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v4

    aput-object v6, v7, v3

    const-string v3, "hasChanged=%b, mFirstApplicationStatusUpdate=%b"

    invoke-virtual {v2, v3, v7}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v2, v0, Lo7/g0;->C:Lj7/e0;

    if-eqz v2, :cond_75

    if-nez v1, :cond_72

    iget-boolean v1, v0, Lo7/g0;->J:Z

    if-eqz v1, :cond_75

    :cond_72
    invoke-virtual {v2}, Lj7/e0;->d()V

    :cond_75
    iput-boolean v4, v0, Lo7/g0;->J:Z

    return-void

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method
