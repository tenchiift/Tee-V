###### Class androidx.work.Worker (androidx.work.Worker)
.class public abstract Landroidx/work/Worker;
.super Landroidx/work/ListenableWorker;


# instance fields
.field public a:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V
    .registers 3
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "BanKeepAnnotation"
        }
    .end annotation

    .annotation build Landroidx/annotation/Keep;
    .end annotation

    invoke-direct {p0, p1, p2}, Landroidx/work/ListenableWorker;-><init>(Landroid/content/Context;Landroidx/work/WorkerParameters;)V

    return-void
.end method


# virtual methods
.method public abstract a()Landroidx/work/ListenableWorker$a;
.end method

.method public final startWork()Lt9/a;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lt9/a<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation

    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    iput-object v0, p0, Landroidx/work/Worker;->a:Lv2/c;

    invoke-virtual {p0}, Landroidx/work/ListenableWorker;->getBackgroundExecutor()Ljava/util/concurrent/Executor;

    move-result-object v0

    new-instance v1, Landroidx/work/Worker$a;

    invoke-direct {v1, p0}, Landroidx/work/Worker$a;-><init>(Landroidx/work/Worker;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    iget-object v0, p0, Landroidx/work/Worker;->a:Lv2/c;

    return-object v0
.end method

###### Class androidx.work.Worker.a (androidx.work.Worker$a)
.class public final Landroidx/work/Worker$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/work/Worker;


# direct methods
.method public constructor <init>(Landroidx/work/Worker;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/work/Worker$a;->a:Landroidx/work/Worker;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Landroidx/work/Worker$a;->a:Landroidx/work/Worker;

    :try_start_2
    invoke-virtual {v0}, Landroidx/work/Worker;->a()Landroidx/work/ListenableWorker$a;

    move-result-object v1

    iget-object v2, v0, Landroidx/work/Worker;->a:Lv2/c;

    invoke-virtual {v2, v1}, Lv2/c;->i(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_c

    return-void

    :catchall_c
    move-exception v1

    iget-object v0, v0, Landroidx/work/Worker;->a:Lv2/c;

    invoke-virtual {v0, v1}, Lv2/c;->j(Ljava/lang/Throwable;)Z

    return-void
.end method
