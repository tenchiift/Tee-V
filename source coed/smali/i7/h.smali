###### Class i7.h (i7.h)
.class public final Li7/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li7/h;->a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Li7/h;->a:Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;

    iget-boolean v1, v0, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->a:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x3b

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v3, "onCreate after delay. The local service been started: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->a(Ljava/lang/String;)V

    iget-boolean v1, v0, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->a:Z

    if-nez v1, :cond_39

    sget-object v1, Lcom/google/android/gms/cast/CastRemoteDisplayLocalService;->d:Lo7/b;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v3, "The local service has not been been started, stopping it"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    iget-object v3, v1, Lo7/b;->a:Ljava/lang/String;

    const-string v4, "[Instance: %s] %s"

    invoke-virtual {v1, v4, v2}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V

    :cond_39
    return-void
.end method
