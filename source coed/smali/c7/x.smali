###### Class c7.x (c7.x)
.class public final Lc7/x;
.super Ljava/lang/Object;

# interfaces
.implements Lc7/y;


# static fields
.field public static final d:Lc7/x$b;

.field public static final e:Lc7/x$b;

.field public static final f:Lc7/x$b;


# instance fields
.field public final a:Ljava/util/concurrent/ExecutorService;

.field public b:Lc7/x$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/x$c<",
            "+",
            "Lc7/x$d;",
            ">;"
        }
    .end annotation
.end field

.field public c:Ljava/io/IOException;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lc7/x$b;

    const/4 v1, 0x0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {v0, v1, v2, v3}, Lc7/x$b;-><init>(IJ)V

    sput-object v0, Lc7/x;->d:Lc7/x$b;

    new-instance v0, Lc7/x$b;

    const/4 v1, 0x2

    invoke-direct {v0, v1, v2, v3}, Lc7/x$b;-><init>(IJ)V

    sput-object v0, Lc7/x;->e:Lc7/x$b;

    new-instance v0, Lc7/x$b;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v2, v3}, Lc7/x$b;-><init>(IJ)V

    sput-object v0, Lc7/x;->f:Lc7/x$b;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "ExoPlayer:Loader:"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget v0, Ld7/j0;->a:I

    new-instance v0, Ld7/i0;

    invoke-direct {v0, p1}, Ld7/i0;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lc7/x;->a:Ljava/util/concurrent/ExecutorService;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lc7/x;->c:Ljava/io/IOException;

    if-nez v0, :cond_15

    iget-object v0, p0, Lc7/x;->b:Lc7/x$c;

    if-eqz v0, :cond_14

    iget v1, v0, Lc7/x$c;->a:I

    iget-object v2, v0, Lc7/x$c;->e:Ljava/io/IOException;

    if-eqz v2, :cond_14

    iget v0, v0, Lc7/x$c;->f:I

    if-gt v0, v1, :cond_13

    goto :goto_14

    :cond_13
    throw v2

    :cond_14
    :goto_14
    return-void

    :cond_15
    throw v0
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lc7/x;->b:Lc7/x$c;

    invoke-static {v0}, Ld7/a;->e(Ljava/lang/Object;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lc7/x$c;->a(Z)V

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-object v0, p0, Lc7/x;->c:Ljava/io/IOException;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final d()Z
    .registers 2

    iget-object v0, p0, Lc7/x;->b:Lc7/x$c;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final e(Lc7/x$e;)V
    .registers 4

    iget-object v0, p0, Lc7/x;->b:Lc7/x$c;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc7/x$c;->a(Z)V

    :cond_8
    iget-object v0, p0, Lc7/x;->a:Ljava/util/concurrent/ExecutorService;

    if-eqz p1, :cond_14

    new-instance v1, Lc7/x$f;

    invoke-direct {v1, p1}, Lc7/x$f;-><init>(Lc7/x$e;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_14
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public final f(Lc7/x$d;Lc7/x$a;I)J
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Lc7/x$d;",
            ">(TT;",
            "Lc7/x$a<",
            "TT;>;I)J"
        }
    .end annotation

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    const/4 v8, 0x0

    iput-object v8, p0, Lc7/x;->c:Ljava/io/IOException;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    new-instance v0, Lc7/x$c;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v7}, Lc7/x$c;-><init>(Lc7/x;Landroid/os/Looper;Lc7/x$d;Lc7/x$a;IJ)V

    iget-object p1, v1, Lc7/x;->b:Lc7/x$c;

    if-nez p1, :cond_1d

    const/4 p1, 0x1

    goto :goto_1e

    :cond_1d
    const/4 p1, 0x0

    :goto_1e
    invoke-static {p1}, Ld7/a;->d(Z)V

    iput-object v0, v1, Lc7/x;->b:Lc7/x$c;

    iput-object v8, v0, Lc7/x$c;->e:Ljava/io/IOException;

    iget-object p1, v1, Lc7/x;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-wide v6
.end method

###### Class c7.x.a (c7.x$a)
.class public interface abstract Lc7/x$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lc7/x$d;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJ",
            "Ljava/io/IOException;",
            "I)",
            "Lc7/x$b;"
        }
    .end annotation
.end method

.method public abstract m(Lc7/x$d;JJZ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJZ)V"
        }
    .end annotation
.end method

.method public abstract p(Lc7/x$d;JJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;JJ)V"
        }
    .end annotation
.end method

###### Class c7.x.b (c7.x$b)
.class public final Lc7/x$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:J


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lc7/x$b;->a:I

    iput-wide p2, p0, Lc7/x$b;->b:J

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    const/4 v0, 0x1

    iget v1, p0, Lc7/x$b;->a:I

    if-eqz v1, :cond_9

    if-ne v1, v0, :cond_8

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :cond_9
    :goto_9
    return v0
.end method

###### Class c7.x.c (c7.x$c)
.class public final Lc7/x$c;
.super Landroid/os/Handler;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc7/x;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T::",
        "Lc7/x$d;",
        ">",
        "Landroid/os/Handler;",
        "Ljava/lang/Runnable;"
    }
.end annotation


# instance fields
.field public final a:I

.field public final b:Lc7/x$d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final c:J

.field public d:Lc7/x$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lc7/x$a<",
            "TT;>;"
        }
    .end annotation
.end field

.field public e:Ljava/io/IOException;

.field public f:I

.field public g:Ljava/lang/Thread;

.field public h:Z

.field public volatile i:Z

.field public final synthetic j:Lc7/x;


# direct methods
.method public constructor <init>(Lc7/x;Landroid/os/Looper;Lc7/x$d;Lc7/x$a;IJ)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Looper;",
            "TT;",
            "Lc7/x$a<",
            "TT;>;IJ)V"
        }
    .end annotation

    iput-object p1, p0, Lc7/x$c;->j:Lc7/x;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, Lc7/x$c;->b:Lc7/x$d;

    iput-object p4, p0, Lc7/x$c;->d:Lc7/x$a;

    iput p5, p0, Lc7/x$c;->a:I

    iput-wide p6, p0, Lc7/x$c;->c:J

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 10

    iput-boolean p1, p0, Lc7/x$c;->i:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lc7/x$c;->e:Ljava/io/IOException;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_18

    iput-boolean v3, p0, Lc7/x$c;->h:Z

    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    if-nez p1, :cond_2c

    invoke-virtual {p0, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_2c

    :cond_18
    monitor-enter p0

    :try_start_19
    iput-boolean v3, p0, Lc7/x$c;->h:Z

    iget-object v1, p0, Lc7/x$c;->b:Lc7/x$d;

    invoke-interface {v1}, Lc7/x$d;->b()V

    iget-object v1, p0, Lc7/x$c;->g:Ljava/lang/Thread;

    if-eqz v1, :cond_2b

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_2b

    :catchall_28
    move-exception v0

    move-object p1, v0

    goto :goto_48

    :cond_2b
    :goto_2b
    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_19 .. :try_end_2c} :catchall_28

    :cond_2c
    :goto_2c
    if-eqz p1, :cond_47

    iget-object p1, p0, Lc7/x$c;->j:Lc7/x;

    iput-object v0, p1, Lc7/x;->b:Lc7/x$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iget-object v1, p0, Lc7/x$c;->d:Lc7/x$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Lc7/x$c;->b:Lc7/x$d;

    iget-wide v5, p0, Lc7/x$c;->c:J

    sub-long v5, v3, v5

    const/4 v7, 0x1

    invoke-interface/range {v1 .. v7}, Lc7/x$a;->m(Lc7/x$d;JJZ)V

    iput-object v0, p0, Lc7/x$c;->d:Lc7/x$a;

    :cond_47
    return-void

    :goto_48
    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_28

    throw p1
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .registers 15

    iget-boolean v0, p0, Lc7/x$c;->i:Z

    if-eqz v0, :cond_6

    goto/16 :goto_9d

    :cond_6
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    if-nez v0, :cond_1a

    iput-object v1, p0, Lc7/x$c;->e:Ljava/io/IOException;

    iget-object p1, p0, Lc7/x$c;->j:Lc7/x;

    iget-object v0, p1, Lc7/x;->a:Ljava/util/concurrent/ExecutorService;

    iget-object p1, p1, Lc7/x;->b:Lc7/x$c;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_1a
    const/4 v2, 0x3

    if-eq v0, v2, :cond_b7

    iget-object v0, p0, Lc7/x$c;->j:Lc7/x;

    iput-object v1, v0, Lc7/x;->b:Lc7/x$c;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iget-wide v3, p0, Lc7/x$c;->c:J

    sub-long v7, v5, v3

    iget-object v3, p0, Lc7/x$c;->d:Lc7/x$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-boolean v0, p0, Lc7/x$c;->h:Z

    if-eqz v0, :cond_39

    iget-object v4, p0, Lc7/x$c;->b:Lc7/x$d;

    const/4 v9, 0x0

    invoke-interface/range {v3 .. v9}, Lc7/x$a;->m(Lc7/x$d;JJZ)V

    return-void

    :cond_39
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v11, 0x1

    if-eq v0, v11, :cond_9e

    const/4 v12, 0x2

    if-eq v0, v12, :cond_42

    goto :goto_9d

    :cond_42
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v9, p1

    check-cast v9, Ljava/io/IOException;

    iput-object v9, p0, Lc7/x$c;->e:Ljava/io/IOException;

    iget p1, p0, Lc7/x$c;->f:I

    add-int/lit8 v10, p1, 0x1

    iput v10, p0, Lc7/x$c;->f:I

    iget-object v4, p0, Lc7/x$c;->b:Lc7/x$d;

    invoke-interface/range {v3 .. v10}, Lc7/x$a;->d(Lc7/x$d;JJLjava/io/IOException;I)Lc7/x$b;

    move-result-object p1

    iget v0, p1, Lc7/x$b;->a:I

    if-ne v0, v2, :cond_60

    iget-object p1, p0, Lc7/x$c;->j:Lc7/x;

    iget-object v0, p0, Lc7/x$c;->e:Ljava/io/IOException;

    iput-object v0, p1, Lc7/x;->c:Ljava/io/IOException;

    return-void

    :cond_60
    if-eq v0, v12, :cond_9d

    if-ne v0, v11, :cond_66

    iput v11, p0, Lc7/x$c;->f:I

    :cond_66
    iget-wide v2, p1, Lc7/x$b;->b:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v2, v4

    if-eqz p1, :cond_72

    goto :goto_7e

    :cond_72
    iget p1, p0, Lc7/x$c;->f:I

    sub-int/2addr p1, v11

    mul-int/lit16 p1, p1, 0x3e8

    const/16 v0, 0x1388

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-long v2, p1

    :goto_7e
    iget-object p1, p0, Lc7/x$c;->j:Lc7/x;

    iget-object v0, p1, Lc7/x;->b:Lc7/x$c;

    const/4 v4, 0x0

    if-nez v0, :cond_86

    goto :goto_87

    :cond_86
    const/4 v11, 0x0

    :goto_87
    invoke-static {v11}, Ld7/a;->d(Z)V

    iput-object p0, p1, Lc7/x;->b:Lc7/x$c;

    const-wide/16 v5, 0x0

    cmp-long v0, v2, v5

    if-lez v0, :cond_96

    invoke-virtual {p0, v4, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    :cond_96
    iput-object v1, p0, Lc7/x$c;->e:Ljava/io/IOException;

    iget-object p1, p1, Lc7/x;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_9d
    :goto_9d
    return-void

    :cond_9e
    :try_start_9e
    iget-object v4, p0, Lc7/x$c;->b:Lc7/x$d;

    invoke-interface/range {v3 .. v8}, Lc7/x$a;->p(Lc7/x$d;JJ)V
    :try_end_a3
    .catch Ljava/lang/RuntimeException; {:try_start_9e .. :try_end_a3} :catch_a4

    return-void

    :catch_a4
    move-exception v0

    move-object p1, v0

    const-string v0, "LoadTask"

    const-string v1, "Unexpected exception handling load completed"

    invoke-static {v0, v1, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lc7/x$c;->j:Lc7/x;

    new-instance v1, Lc7/x$g;

    invoke-direct {v1, p1}, Lc7/x$g;-><init>(Ljava/lang/Throwable;)V

    iput-object v1, v0, Lc7/x;->c:Ljava/io/IOException;

    return-void

    :cond_b7
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Error;

    throw p1
.end method

.method public final run()V
    .registers 5

    const-string v0, "load:"

    const/4 v1, 0x2

    :try_start_3
    monitor-enter p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_4} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_4} :catch_2b
    .catch Ljava/lang/Error; {:try_start_3 .. :try_end_4} :catch_29

    :try_start_4
    iget-boolean v2, p0, Lc7/x$c;->h:Z

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    iput-object v3, p0, Lc7/x$c;->g:Ljava/lang/Thread;

    monitor-exit p0
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_4a

    if-nez v2, :cond_36

    :try_start_f
    iget-object v2, p0, Lc7/x$c;->b:Lc7/x$d;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La4/c;->c(Ljava/lang/String;)V
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_20} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_20} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_f .. :try_end_20} :catch_2b
    .catch Ljava/lang/Error; {:try_start_f .. :try_end_20} :catch_29

    :try_start_20
    iget-object v0, p0, Lc7/x$c;->b:Lc7/x$d;

    invoke-interface {v0}, Lc7/x$d;->a()V
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_31

    :try_start_25
    invoke-static {}, La4/c;->h()V

    goto :goto_36

    :catch_29
    move-exception v0

    goto :goto_4d

    :catch_2b
    move-exception v0

    goto :goto_61

    :catch_2d
    move-exception v0

    goto :goto_79

    :catch_2f
    move-exception v0

    goto :goto_91

    :catchall_31
    move-exception v0

    invoke-static {}, La4/c;->h()V

    throw v0

    :cond_36
    :goto_36
    monitor-enter p0
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_37} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_37} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_25 .. :try_end_37} :catch_2b
    .catch Ljava/lang/Error; {:try_start_25 .. :try_end_37} :catch_29

    const/4 v0, 0x0

    :try_start_38
    iput-object v0, p0, Lc7/x$c;->g:Ljava/lang/Thread;

    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_47

    :try_start_3e
    iget-boolean v0, p0, Lc7/x$c;->i:Z

    if-nez v0, :cond_9c

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_3e .. :try_end_46} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_3e .. :try_end_46} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3e .. :try_end_46} :catch_2b
    .catch Ljava/lang/Error; {:try_start_3e .. :try_end_46} :catch_29

    return-void

    :catchall_47
    move-exception v0

    :try_start_48
    monitor-exit p0
    :try_end_49
    .catchall {:try_start_48 .. :try_end_49} :catchall_47

    :try_start_49
    throw v0
    :try_end_4a
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4a} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_4a} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_49 .. :try_end_4a} :catch_2b
    .catch Ljava/lang/Error; {:try_start_49 .. :try_end_4a} :catch_29

    :catchall_4a
    move-exception v0

    :try_start_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_4a

    :try_start_4c
    throw v0
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_4d} :catch_2f
    .catch Ljava/lang/Exception; {:try_start_4c .. :try_end_4d} :catch_2d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_4c .. :try_end_4d} :catch_2b
    .catch Ljava/lang/Error; {:try_start_4c .. :try_end_4d} :catch_29

    :goto_4d
    iget-boolean v1, p0, Lc7/x$c;->i:Z

    if-nez v1, :cond_60

    const-string v1, "LoadTask"

    const-string v2, "Unexpected error loading stream"

    invoke-static {v1, v2, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v1, 0x3

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    :cond_60
    throw v0

    :goto_61
    iget-boolean v2, p0, Lc7/x$c;->i:Z

    if-nez v2, :cond_9c

    const-string v2, "LoadTask"

    const-string v3, "OutOfMemory error loading stream"

    invoke-static {v2, v3, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v2, Lc7/x$g;

    invoke-direct {v2, v0}, Lc7/x$g;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_9c

    :goto_79
    iget-boolean v2, p0, Lc7/x$c;->i:Z

    if-nez v2, :cond_9c

    const-string v2, "LoadTask"

    const-string v3, "Unexpected exception loading stream"

    invoke-static {v2, v3, v0}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    new-instance v2, Lc7/x$g;

    invoke-direct {v2, v0}, Lc7/x$g;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_9c

    :goto_91
    iget-boolean v2, p0, Lc7/x$c;->i:Z

    if-nez v2, :cond_9c

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_9c
    :goto_9c
    return-void
.end method

###### Class c7.x.d (c7.x$d)
.class public interface abstract Lc7/x$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract b()V
.end method

###### Class c7.x.e (c7.x$e)
.class public interface abstract Lc7/x$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "e"
.end annotation


# virtual methods
.method public abstract j()V
.end method

###### Class c7.x.f (c7.x$f)
.class public final Lc7/x$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:Lc7/x$e;


# direct methods
.method public constructor <init>(Lc7/x$e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc7/x$f;->a:Lc7/x$e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Lc7/x$f;->a:Lc7/x$e;

    invoke-interface {v0}, Lc7/x$e;->j()V

    return-void
.end method

###### Class c7.x.g (c7.x$g)
.class public final Lc7/x$g;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Throwable;)V
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class d7.i0 (d7.i0)
.class public final synthetic Ld7/i0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld7/i0;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4

    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ld7/i0;->a:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    return-object v0
.end method
