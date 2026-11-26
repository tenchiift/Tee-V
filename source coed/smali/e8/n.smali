###### Class e8.n (e8.n)
.class public final Le8/n;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/appset/AppSetIdClient;


# instance fields
.field public final a:Le8/l;

.field public final b:Le8/i;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    sget-object v0, Lq7/d;->b:Lq7/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v1, Le8/l;

    invoke-direct {v1, p1, v0}, Le8/l;-><init>(Landroid/content/Context;Lq7/d;)V

    iput-object v1, p0, Le8/n;->a:Le8/l;

    const-class v0, Le8/i;

    monitor-enter v0

    :try_start_f
    sget-object v1, Le8/i;->d:Le8/i;

    if-nez v1, :cond_21

    new-instance v1, Le8/i;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v1, p1}, Le8/i;-><init>(Landroid/content/Context;)V

    sput-object v1, Le8/i;->d:Le8/i;

    goto :goto_21

    :catchall_1f
    move-exception p1

    goto :goto_27

    :cond_21
    :goto_21
    sget-object p1, Le8/i;->d:Le8/i;
    :try_end_23
    .catchall {:try_start_f .. :try_end_23} :catchall_1f

    monitor-exit v0

    iput-object p1, p0, Le8/n;->b:Le8/i;

    return-void

    :goto_27
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_1f

    throw p1
.end method


# virtual methods
.method public final getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/google/android/gms/tasks/Task<",
            "Lcom/google/android/gms/appset/AppSetIdInfo;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Le8/n;->a:Le8/l;

    invoke-virtual {v0}, Le8/l;->getAppSetIdInfo()Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    new-instance v1, Le8/m;

    invoke-direct {v1, p0}, Le8/m;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/tasks/Task;->continueWithTask(Lcom/google/android/gms/tasks/Continuation;)Lcom/google/android/gms/tasks/Task;

    move-result-object v0

    return-object v0
.end method
