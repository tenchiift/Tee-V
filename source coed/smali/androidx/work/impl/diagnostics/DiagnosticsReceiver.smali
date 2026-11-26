###### Class androidx.work.impl.diagnostics.DiagnosticsReceiver (androidx.work.impl.diagnostics.DiagnosticsReceiver)
.class public Landroidx/work/impl/diagnostics/DiagnosticsReceiver;
.super Landroid/content/BroadcastReceiver;


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "DiagnosticsRcvr"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/diagnostics/DiagnosticsReceiver;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Throwable;

    invoke-virtual {p2, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :try_start_d
    invoke-static {p1}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object p1

    const-class p2, Landroidx/work/impl/workers/DiagnosticsWorker;

    new-instance v1, Lk2/m$a;

    invoke-direct {v1, p2}, Lk2/m$a;-><init>(Ljava/lang/Class;)V

    invoke-virtual {v1}, Lk2/r$a;->a()Lk2/m;

    move-result-object p2

    invoke-virtual {p1, p2}, Lk2/q;->a(Lk2/r;)V
    :try_end_1f
    .catch Ljava/lang/IllegalStateException; {:try_start_d .. :try_end_1f} :catch_20

    return-void

    :catch_20
    move-exception p1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Throwable;

    aput-object p1, v1, v0

    sget-object p1, Landroidx/work/impl/diagnostics/DiagnosticsReceiver;->a:Ljava/lang/String;

    const-string v0, "WorkManager is not initialized"

    invoke-virtual {p2, p1, v0, v1}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void
.end method
