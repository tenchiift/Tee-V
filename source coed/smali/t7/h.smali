###### Class t7.h (t7.h)
.class public final Lt7/h;
.super Ljava/lang/Object;


# static fields
.field public static b:Lt7/h;

.field public static final c:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;


# instance fields
.field public a:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;-><init>(IZZII)V

    sput-object v0, Lt7/h;->c:Lcom/google/android/gms/common/internal/RootTelemetryConfiguration;

    return-void
.end method

.method public static declared-synchronized a()Lt7/h;
    .registers 2

    const-class v0, Lt7/h;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lt7/h;->b:Lt7/h;

    if-nez v1, :cond_11

    new-instance v1, Lt7/h;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    sput-object v1, Lt7/h;->b:Lt7/h;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lt7/h;->b:Lt7/h;
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_f

    monitor-exit v0

    return-object v1

    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw v1
.end method
