###### Class com.google.android.gms.internal.cast.z1 (com.google.android.gms.internal.cast.z1)
.class public final Lcom/google/android/gms/internal/cast/z1;
.super Ljava/lang/Object;


# static fields
.field public static final g:Lo7/b;


# instance fields
.field public final a:Lcom/google/android/gms/internal/cast/j0;

.field public final b:Lcom/google/android/gms/internal/cast/b2;

.field public final c:Lcom/google/android/gms/internal/cast/x0;

.field public final d:Lcom/google/android/gms/internal/cast/i0;

.field public final e:Landroid/content/SharedPreferences;

.field public f:Lcom/google/android/gms/internal/cast/a2;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "ApplicationAnalytics"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    return-void
.end method

.method public constructor <init>(Landroid/content/SharedPreferences;Lcom/google/android/gms/internal/cast/j0;Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->e:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    new-instance p1, Lcom/google/android/gms/internal/cast/b2;

    invoke-direct {p1, p3, p4}, Lcom/google/android/gms/internal/cast/b2;-><init>(Landroid/os/Bundle;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    new-instance p1, Lcom/google/android/gms/internal/cast/i0;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->d:Lcom/google/android/gms/internal/cast/i0;

    new-instance p1, Lcom/google/android/gms/internal/cast/x0;

    invoke-direct {p1, p0}, Lcom/google/android/gms/internal/cast/x0;-><init>(Lcom/google/android/gms/internal/cast/z1;)V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->c:Lcom/google/android/gms/internal/cast/x0;

    return-void
.end method

.method public static a(Lcom/google/android/gms/internal/cast/z1;Lj7/c;I)V
    .registers 4

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/z1;->d(Lj7/c;)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-virtual {p1, v0, p2}, Lcom/google/android/gms/internal/cast/b2;->a(Lcom/google/android/gms/internal/cast/a2;I)Lcom/google/android/gms/internal/cast/x2;

    move-result-object p1

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v0, 0xe4

    invoke-virtual {p2, p1, v0}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->d:Lcom/google/android/gms/internal/cast/i0;

    iget-object p2, p0, Lcom/google/android/gms/internal/cast/z1;->c:Lcom/google/android/gms/internal/cast/x0;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    return-void
.end method

.method public static b(Lcom/google/android/gms/internal/cast/z1;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iget-object p0, p0, Lcom/google/android/gms/internal/cast/z1;->e:Landroid/content/SharedPreferences;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/google/android/gms/internal/cast/a2;->i:Lo7/b;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const-string v3, "Save the ApplicationAnalyticsSession to SharedPreferences %s"

    invoke-virtual {v1, v3, v2}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v1, "application_id"

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "receiver_metrics_id"

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "analytics_session_id"

    iget-wide v2, v0, Lcom/google/android/gms/internal/cast/a2;->c:J

    invoke-interface {p0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v1, "event_sequence_number"

    iget v2, v0, Lcom/google/android/gms/internal/cast/a2;->d:I

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "receiver_session_id"

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "device_capabilities"

    iget v2, v0, Lcom/google/android/gms/internal/cast/a2;->f:I

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "device_model_name"

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/a2;->g:Ljava/lang/String;

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "analytics_session_start_type"

    iget v0, v0, Lcom/google/android/gms/internal/cast/a2;->h:I

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static c()Ljava/lang/String;
    .registers 2
    .annotation runtime Lorg/checkerframework/dataflow/qual/Pure;
    .end annotation

    sget-object v0, Lj7/b;->h:Lo7/b;

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    sget-object v1, Lj7/b;->j:Lj7/b;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v1, Lj7/b;->e:Lcom/google/android/gms/cast/framework/CastOptions;

    iget-object v0, v0, Lcom/google/android/gms/cast/framework/CastOptions;->a:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public final d(Lj7/c;)V
    .registers 6
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "analyticsSession"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z1;->g()Z

    move-result v0

    if-eqz v0, :cond_34

    if-eqz p1, :cond_10

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p1, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    goto :goto_11

    :cond_10
    const/4 p1, 0x0

    :goto_11
    if-eqz p1, :cond_2e

    iget-object v0, p1, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iget-object v1, v1, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2e

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    if-nez v1, :cond_24

    goto :goto_2e

    :cond_24
    iput-object v0, v1, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    iget v0, p1, Lcom/google/android/gms/cast/CastDevice;->i:I

    iput v0, v1, Lcom/google/android/gms/internal/cast/a2;->f:I

    iget-object p1, p1, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    iput-object p1, v1, Lcom/google/android/gms/internal/cast/a2;->g:Ljava/lang/String;

    :cond_2e
    :goto_2e
    iget-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    return-void

    :cond_34
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v1, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    iget-object v2, v1, Lo7/b;->a:Ljava/lang/String;

    const-string v3, "The analyticsSession should not be null for logging. Create a dummy one."

    invoke-virtual {v1, v3, v0}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, p1}, Lcom/google/android/gms/internal/cast/z1;->e(Lj7/c;)V

    return-void
.end method

.method public final e(Lj7/c;)V
    .registers 8
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "analyticsSession"
        }
    .end annotation

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    sget-object v2, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    const-string v3, "Create a new ApplicationAnalyticsSession based on CastSession"

    invoke-virtual {v2, v3, v1}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v1, Lcom/google/android/gms/internal/cast/a2;

    invoke-direct {v1}, Lcom/google/android/gms/internal/cast/a2;-><init>()V

    sget-wide v2, Lcom/google/android/gms/internal/cast/a2;->j:J

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    sput-wide v2, Lcom/google/android/gms/internal/cast/a2;->j:J

    iput-object v1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {}, Lcom/google/android/gms/internal/cast/z1;->c()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    const-string v1, "Must be called from the main thread."

    if-nez p1, :cond_24

    const/4 v2, 0x0

    goto :goto_29

    :cond_24
    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v2, p1, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    :goto_29
    if-eqz v2, :cond_3c

    iget-object v3, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    if-nez v3, :cond_30

    goto :goto_3c

    :cond_30
    iget-object v4, v2, Lcom/google/android/gms/cast/CastDevice;->l:Ljava/lang/String;

    iput-object v4, v3, Lcom/google/android/gms/internal/cast/a2;->b:Ljava/lang/String;

    iget v4, v2, Lcom/google/android/gms/cast/CastDevice;->i:I

    iput v4, v3, Lcom/google/android/gms/internal/cast/a2;->f:I

    iget-object v2, v2, Lcom/google/android/gms/cast/CastDevice;->e:Ljava/lang/String;

    iput-object v2, v3, Lcom/google/android/gms/internal/cast/a2;->g:Ljava/lang/String;

    :cond_3c
    :goto_3c
    iget-object v2, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    if-nez p1, :cond_46

    goto :goto_72

    :cond_46
    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object p1, p1, Lj7/f;->a:Lj7/s;

    if-eqz p1, :cond_72

    :try_start_4d
    invoke-interface {p1}, Lj7/s;->h()I

    move-result v1

    const v3, 0xc952160

    if-lt v1, v3, :cond_72

    invoke-interface {p1}, Lj7/s;->i()I

    move-result v0
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_4d .. :try_end_5a} :catch_5b

    goto :goto_72

    :catch_5b
    sget-object p1, Lj7/f;->b:Lo7/b;

    const-class v1, Lj7/s;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "getSessionStartType"

    aput-object v4, v3, v0

    const/4 v4, 0x1

    aput-object v1, v3, v4

    const-string v1, "Unable to call %s on %s."

    invoke-virtual {p1, v1, v3}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_72
    :goto_72
    iput v0, v2, Lcom/google/android/gms/internal/cast/a2;->h:I

    iget-object p1, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {p1}, Lt7/g;->f(Ljava/lang/Object;)V

    return-void
.end method

.method public final f()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->d:Lcom/google/android/gms/internal/cast/i0;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/google/android/gms/internal/cast/z1;->c:Lcom/google/android/gms/internal/cast/x0;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    const-wide/32 v2, 0x493e0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final g()Z
    .registers 6
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "analyticsSession"
        }
        result = true
    .end annotation

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    sget-object v1, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    const/4 v2, 0x0

    if-nez v0, :cond_f

    const-string v0, "The analytics session is null when matching with application ID."

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2

    :cond_f
    invoke-static {}, Lcom/google/android/gms/internal/cast/z1;->c()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    if-eqz v0, :cond_29

    iget-object v4, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iget-object v4, v4, Lcom/google/android/gms/internal/cast/a2;->a:Ljava/lang/String;

    if-eqz v4, :cond_29

    invoke-static {v4, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_23

    goto :goto_29

    :cond_23
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    return v3

    :cond_29
    :goto_29
    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "The analytics session doesn\'t match the application ID %s"

    invoke-virtual {v1, v0, v3}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method

.method public final h(Ljava/lang/String;)Z
    .registers 5

    invoke-virtual {p0}, Lcom/google/android/gms/internal/cast/z1;->g()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget-object v0, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    const/4 v0, 0x1

    if-eqz p1, :cond_1e

    iget-object v2, p0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    iget-object v2, v2, Lcom/google/android/gms/internal/cast/a2;->e:Ljava/lang/String;

    if-eqz v2, :cond_1e

    invoke-static {v2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto :goto_1e

    :cond_1d
    return v0

    :cond_1e
    :goto_1e
    new-array v0, v0, [Ljava/lang/Object;

    aput-object p1, v0, v1

    const-string p1, "The analytics session doesn\'t match the receiver session ID %s."

    sget-object v2, Lcom/google/android/gms/internal/cast/z1;->g:Lo7/b;

    invoke-virtual {v2, p1, v0}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

###### Class com.google.android.gms.internal.cast.x0 (com.google.android.gms.internal.cast.x0)
.class public final synthetic Lcom/google/android/gms/internal/cast/x0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/google/android/gms/internal/cast/z1;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/gms/internal/cast/z1;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/internal/cast/x0;->a:Lcom/google/android/gms/internal/cast/z1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/internal/cast/x0;->a:Lcom/google/android/gms/internal/cast/z1;

    iget-object v1, v0, Lcom/google/android/gms/internal/cast/z1;->f:Lcom/google/android/gms/internal/cast/a2;

    if-eqz v1, :cond_19

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/z1;->b:Lcom/google/android/gms/internal/cast/b2;

    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/b2;->b(Lcom/google/android/gms/internal/cast/a2;)Lcom/google/android/gms/internal/cast/w2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/android/gms/internal/cast/g6;->d()Lcom/google/android/gms/internal/cast/i6;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/internal/cast/x2;

    iget-object v2, v0, Lcom/google/android/gms/internal/cast/z1;->a:Lcom/google/android/gms/internal/cast/j0;

    const/16 v3, 0xdf

    invoke-virtual {v2, v1, v3}, Lcom/google/android/gms/internal/cast/j0;->a(Lcom/google/android/gms/internal/cast/x2;I)V

    :cond_19
    invoke-virtual {v0}, Lcom/google/android/gms/internal/cast/z1;->f()V

    return-void
.end method
