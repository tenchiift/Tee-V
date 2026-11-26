###### Class w2.b (w2.b)
.class public final Lw2/b;
.super Ljava/lang/Object;

# interfaces
.implements Lw2/a;


# instance fields
.field public final a:Lu2/i;

.field public final b:Landroid/os/Handler;

.field public final c:Lw2/b$a;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/ExecutorService;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lw2/b;->b:Landroid/os/Handler;

    new-instance v0, Lw2/b$a;

    invoke-direct {v0, p0}, Lw2/b$a;-><init>(Lw2/b;)V

    iput-object v0, p0, Lw2/b;->c:Lw2/b$a;

    new-instance v0, Lu2/i;

    invoke-direct {v0, p1}, Lu2/i;-><init>(Ljava/util/concurrent/Executor;)V

    iput-object v0, p0, Lw2/b;->a:Lu2/i;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Lw2/b;->a:Lu2/i;

    invoke-virtual {v0, p1}, Lu2/i;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class w2.b.a (w2.b$a)
.class public final Lw2/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lw2/b;


# direct methods
.method public constructor <init>(Lw2/b;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lw2/b$a;->a:Lw2/b;

    return-void
.end method


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Lw2/b$a;->a:Lw2/b;

    iget-object v0, v0, Lw2/b;->b:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
