###### Class fa.b (fa.b)
.class public final Lfa/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lfa/c;Lfa/f;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lfa/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfa/b;->c:Ljava/lang/Object;

    iput-object p2, p0, Lfa/b;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lo7/g0;Lcom/google/android/gms/cast/internal/zzy;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lfa/b;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lfa/b;->b:Ljava/lang/Object;

    iput-object p2, p0, Lfa/b;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget v0, p0, Lfa/b;->a:I

    packed-switch v0, :pswitch_data_f8

    iget-object v0, p0, Lfa/b;->b:Ljava/lang/Object;

    check-cast v0, Lo7/g0;

    iget-object v1, p0, Lfa/b;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/cast/internal/zzy;

    sget-object v2, Lo7/g0;->T:Lo7/b;

    iget-object v2, v1, Lcom/google/android/gms/cast/internal/zzy;->d:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object v3, v1, Lcom/google/android/gms/cast/internal/zzy;->f:Lcom/google/android/gms/cast/zzar;

    iget-object v4, v0, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    iget-object v5, v0, Lo7/g0;->C:Lj7/e0;

    invoke-static {v2, v4}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_22

    iput-object v2, v0, Lo7/g0;->A:Lcom/google/android/gms/cast/ApplicationMetadata;

    invoke-virtual {v5, v2}, Lj7/e0;->c(Lcom/google/android/gms/cast/ApplicationMetadata;)V

    :cond_22
    iget-wide v6, v1, Lcom/google/android/gms/cast/internal/zzy;->a:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    const/4 v4, 0x0

    const/4 v8, 0x1

    if-nez v2, :cond_41

    iget-wide v9, v0, Lo7/g0;->L:D

    sub-double v9, v6, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(D)D

    move-result-wide v9

    const-wide v11, 0x3e7ad7f29abcaf48L    # 1.0E-7

    cmpl-double v2, v9, v11

    if-lez v2, :cond_41

    iput-wide v6, v0, Lo7/g0;->L:D

    const/4 v2, 0x1

    goto :goto_42

    :cond_41
    const/4 v2, 0x0

    :goto_42
    iget-boolean v6, v1, Lcom/google/android/gms/cast/internal/zzy;->b:Z

    iget-boolean v7, v0, Lo7/g0;->I:Z

    if-eq v6, v7, :cond_4b

    iput-boolean v6, v0, Lo7/g0;->I:Z

    const/4 v2, 0x1

    :cond_4b
    iget-wide v6, v1, Lcom/google/android/gms/cast/internal/zzy;->g:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    sget-object v6, Lo7/g0;->T:Lo7/b;

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget-boolean v9, v0, Lo7/g0;->K:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    const/4 v10, 0x2

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v7, v11, v4

    aput-object v9, v11, v8

    const-string v7, "hasVolumeChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v7, v11}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v5, :cond_73

    if-nez v2, :cond_70

    iget-boolean v2, v0, Lo7/g0;->K:Z

    if-eqz v2, :cond_73

    :cond_70
    invoke-virtual {v5}, Lj7/e0;->f()V

    :cond_73
    iget v2, v1, Lcom/google/android/gms/cast/internal/zzy;->c:I

    iget v7, v0, Lo7/g0;->N:I

    if-eq v2, v7, :cond_7d

    iput v2, v0, Lo7/g0;->N:I

    const/4 v2, 0x1

    goto :goto_7e

    :cond_7d
    const/4 v2, 0x0

    :goto_7e
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iget-boolean v9, v0, Lo7/g0;->K:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v7, v11, v4

    aput-object v9, v11, v8

    const-string v7, "hasActiveInputChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v7, v11}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v5, :cond_a0

    if-nez v2, :cond_9b

    iget-boolean v2, v0, Lo7/g0;->K:Z

    if-eqz v2, :cond_a0

    :cond_9b
    iget v2, v0, Lo7/g0;->N:I

    invoke-virtual {v5, v2}, Lj7/e0;->a(I)V

    :cond_a0
    iget v1, v1, Lcom/google/android/gms/cast/internal/zzy;->e:I

    iget v2, v0, Lo7/g0;->O:I

    if-eq v1, v2, :cond_aa

    iput v1, v0, Lo7/g0;->O:I

    const/4 v1, 0x1

    goto :goto_ab

    :cond_aa
    const/4 v1, 0x0

    :goto_ab
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v7, v0, Lo7/g0;->K:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    new-array v9, v10, [Ljava/lang/Object;

    aput-object v2, v9, v4

    aput-object v7, v9, v8

    const-string v2, "hasStandbyStateChanged=%b, mFirstDeviceStatusUpdate=%b"

    invoke-virtual {v6, v2, v9}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v5, :cond_cd

    if-nez v1, :cond_c8

    iget-boolean v1, v0, Lo7/g0;->K:Z

    if-eqz v1, :cond_cd

    :cond_c8
    iget v1, v0, Lo7/g0;->O:I

    invoke-virtual {v5, v1}, Lj7/e0;->e(I)V

    :cond_cd
    iget-object v1, v0, Lo7/g0;->M:Lcom/google/android/gms/cast/zzar;

    invoke-static {v1, v3}, Lo7/a;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_d7

    iput-object v3, v0, Lo7/g0;->M:Lcom/google/android/gms/cast/zzar;

    :cond_d7
    iput-boolean v4, v0, Lo7/g0;->K:Z

    return-void

    :pswitch_da
    iget-object v0, p0, Lfa/b;->c:Ljava/lang/Object;

    check-cast v0, Lfa/c;

    iget-object v0, v0, Lfa/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_e1
    iget-object v1, p0, Lfa/b;->c:Ljava/lang/Object;

    check-cast v1, Lfa/c;

    iget-object v1, v1, Lfa/c;->a:Lea/b;

    iget-object v2, p0, Lfa/b;->b:Ljava/lang/Object;

    check-cast v2, Lfa/f;

    invoke-virtual {v2}, Lfa/f;->a()Ljava/lang/Exception;

    move-result-object v2

    invoke-interface {v1, v2}, Lea/b;->onFailure(Ljava/lang/Exception;)V

    monitor-exit v0

    return-void

    :catchall_f4
    move-exception v1

    monitor-exit v0
    :try_end_f6
    .catchall {:try_start_e1 .. :try_end_f6} :catchall_f4

    throw v1

    nop

    :pswitch_data_f8
    .packed-switch 0x0
        :pswitch_da
    .end packed-switch
.end method
