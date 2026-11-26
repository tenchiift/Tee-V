###### Class androidx.emoji2.text.g (androidx.emoji2.text.g)
.class public final Landroidx/emoji2/text/g;
.super Landroidx/emoji2/text/d$c;


# static fields
.field public static final d:Landroidx/emoji2/text/g$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/emoji2/text/g$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/emoji2/text/g;->d:Landroidx/emoji2/text/g$a;

    return-void
.end method

###### Class androidx.emoji2.text.g.a (androidx.emoji2.text.g$a)
.class public final Landroidx/emoji2/text/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation

###### Class androidx.emoji2.text.g.b (androidx.emoji2.text.g$b)
.class public final Landroidx/emoji2/text/g$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/emoji2/text/d$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lq0/c;

.field public final c:Landroidx/emoji2/text/g$a;

.field public final d:Ljava/lang/Object;

.field public e:Landroid/os/Handler;

.field public f:Ljava/util/concurrent/ThreadPoolExecutor;

.field public g:Ljava/util/concurrent/ThreadPoolExecutor;

.field public h:Landroidx/emoji2/text/d$i;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lq0/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    const-string v0, "Context cannot be null"

    invoke-static {p1, v0}, Lcd/f;->h(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Landroidx/emoji2/text/g$b;->a:Landroid/content/Context;

    iput-object p2, p0, Landroidx/emoji2/text/g$b;->b:Lq0/c;

    sget-object p1, Landroidx/emoji2/text/g;->d:Landroidx/emoji2/text/g$a;

    iput-object p1, p0, Landroidx/emoji2/text/g$b;->c:Landroidx/emoji2/text/g$a;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/emoji2/text/d$i;)V
    .registers 3

    iget-object v0, p0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iput-object p1, p0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_a

    invoke-virtual {p0}, Landroidx/emoji2/text/g$b;->c()V

    return-void

    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public final b()V
    .registers 5

    iget-object v0, p0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    iget-object v2, p0, Landroidx/emoji2/text/g$b;->e:Landroid/os/Handler;

    if-eqz v2, :cond_11

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_20

    :cond_11
    :goto_11
    iput-object v1, p0, Landroidx/emoji2/text/g$b;->e:Landroid/os/Handler;

    iget-object v2, p0, Landroidx/emoji2/text/g$b;->g:Ljava/util/concurrent/ThreadPoolExecutor;

    if-eqz v2, :cond_1a

    invoke-virtual {v2}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    :cond_1a
    iput-object v1, p0, Landroidx/emoji2/text/g$b;->f:Ljava/util/concurrent/ThreadPoolExecutor;

    iput-object v1, p0, Landroidx/emoji2/text/g$b;->g:Ljava/util/concurrent/ThreadPoolExecutor;

    monitor-exit v0

    return-void

    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_4 .. :try_end_21} :catchall_f

    throw v1
.end method

.method public final c()V
    .registers 11

    iget-object v1, p0, Landroidx/emoji2/text/g$b;->d:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Landroidx/emoji2/text/g$b;->h:Landroidx/emoji2/text/d$i;

    if-nez v0, :cond_b

    monitor-exit v1

    return-void

    :catchall_9
    move-exception v0

    goto :goto_3b

    :cond_b
    iget-object v0, p0, Landroidx/emoji2/text/g$b;->f:Ljava/util/concurrent/ThreadPoolExecutor;

    if-nez v0, :cond_2e

    const-string v0, "emojiCompat"

    new-instance v9, Le1/a;

    invoke-direct {v9, v0}, Le1/a;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingDeque;-><init>()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    const-wide/16 v5, 0xf

    invoke-direct/range {v2 .. v9}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    const/4 v0, 0x1

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    iput-object v2, p0, Landroidx/emoji2/text/g$b;->g:Ljava/util/concurrent/ThreadPoolExecutor;

    iput-object v2, p0, Landroidx/emoji2/text/g$b;->f:Ljava/util/concurrent/ThreadPoolExecutor;

    :cond_2e
    iget-object v0, p0, Landroidx/emoji2/text/g$b;->f:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v2, Lcom/applovin/impl/adview/p;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v3}, Lcom/applovin/impl/adview/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    monitor-exit v1

    return-void

    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_9

    throw v0
.end method

.method public final d()Lq0/j;
    .registers 6

    :try_start_0
    iget-object v0, p0, Landroidx/emoji2/text/g$b;->c:Landroidx/emoji2/text/g$a;

    iget-object v1, p0, Landroidx/emoji2/text/g$b;->a:Landroid/content/Context;

    iget-object v2, p0, Landroidx/emoji2/text/g$b;->b:Lq0/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x1

    new-array v3, v0, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(I)V

    aget-object v0, v3, v4

    invoke-static {v0}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v0}, Lq0/b;->a(Landroid/content/Context;Ljava/util/List;)Lq0/i;

    move-result-object v0
    :try_end_24
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_24} :catch_4e

    iget v1, v0, Lq0/i;->a:I

    if-nez v1, :cond_40

    iget-object v0, v0, Lq0/i;->b:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq0/j;

    if-eqz v0, :cond_38

    array-length v1, v0

    if-eqz v1, :cond_38

    aget-object v0, v0, v4

    return-object v0

    :cond_38
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "fetchFonts failed (empty result)"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_40
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v2, "fetchFonts failed ("

    const-string v3, ")"

    invoke-static {v1, v2, v3}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_4e
    move-exception v0

    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "provider not found"

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
