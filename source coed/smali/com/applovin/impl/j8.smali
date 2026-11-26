###### Class com.applovin.impl.j8 (com.applovin.impl.j8)
.class public Lcom/applovin/impl/j8;
.super Ljava/lang/Object;


# static fields
.field private static final f:Ljava/util/Set;


# instance fields
.field private final a:Z

.field private final b:Lcom/applovin/impl/sdk/l;

.field private c:Ljava/lang/Runnable;

.field private final d:Ljava/lang/Object;

.field private final e:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/applovin/impl/j8;->f:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/j8;->d:Ljava/lang/Object;

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/j8;->e:Ljava/util/Timer;

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-ltz v3, :cond_3e

    if-eqz p4, :cond_36

    if-eqz p5, :cond_2e

    iput-boolean p3, p0, Lcom/applovin/impl/j8;->a:Z

    iput-object p4, p0, Lcom/applovin/impl/j8;->b:Lcom/applovin/impl/sdk/l;

    iput-object p5, p0, Lcom/applovin/impl/j8;->c:Ljava/lang/Runnable;

    sget-object p3, Lcom/applovin/impl/j8;->f:Ljava/util/Set;

    invoke-interface {p3, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/applovin/impl/j8;->b()Ljava/util/TimerTask;

    move-result-object p3

    invoke-virtual {v0, p3, p1, p2}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void

    :cond_2e
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cannot create wall clock timer. Runnable is null."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_36
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Cannot create wall clock timer. Sdk is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3e
    new-instance p3, Ljava/lang/IllegalArgumentException;

    const-string p4, "Cannot create wall clock timer. Invalid timer length: "

    invoke-static {p1, p2, p4}, Landroidx/appcompat/view/menu/r;->g(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public static a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/j8;
    .registers 11

    new-instance v0, Lcom/applovin/impl/j8;

    move-wide v1, p0

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/applovin/impl/j8;-><init>(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static synthetic a(Lcom/applovin/impl/j8;)Lcom/applovin/impl/sdk/l;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/j8;->b:Lcom/applovin/impl/sdk/l;

    return-object p0
.end method

.method private b()Ljava/util/TimerTask;
    .registers 2

    new-instance v0, Lcom/applovin/impl/j8$a;

    invoke-direct {v0, p0}, Lcom/applovin/impl/j8$a;-><init>(Lcom/applovin/impl/j8;)V

    return-object v0
.end method

.method public static synthetic b(Lcom/applovin/impl/j8;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/applovin/impl/j8;->a:Z

    return p0
.end method

.method private c()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/j8;->c:Ljava/lang/Runnable;

    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    invoke-virtual {p0}, Lcom/applovin/impl/j8;->a()V

    :cond_a
    return-void
.end method

.method public static synthetic c(Lcom/applovin/impl/j8;)V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/j8;->c()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/j8;->d:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/applovin/impl/j8;->e:Ljava/util/Timer;

    invoke-virtual {v1}, Ljava/util/Timer;->cancel()V

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/applovin/impl/j8;->c:Ljava/lang/Runnable;

    sget-object v1, Lcom/applovin/impl/j8;->f:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

###### Class com.applovin.impl.j8.a (com.applovin.impl.j8$a)
.class Lcom/applovin/impl/j8$a;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/j8;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/j8;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/j8$a;->a:Lcom/applovin/impl/j8;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/j8$a;->a:Lcom/applovin/impl/j8;

    invoke-static {v0}, Lcom/applovin/impl/j8;->a(Lcom/applovin/impl/j8;)Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->o0()Lcom/applovin/impl/sdk/SessionTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/SessionTracker;->isApplicationPaused()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, p0, Lcom/applovin/impl/j8$a;->a:Lcom/applovin/impl/j8;

    invoke-static {v0}, Lcom/applovin/impl/j8;->b(Lcom/applovin/impl/j8;)Z

    move-result v0

    if-nez v0, :cond_28

    new-instance v0, Lcom/applovin/impl/j8$a$a;

    invoke-direct {v0, p0}, Lcom/applovin/impl/j8$a$a;-><init>(Lcom/applovin/impl/j8$a;)V

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "com.applovin.application_resumed"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/applovin/impl/sdk/AppLovinBroadcastManager;->registerReceiver(Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;Landroid/content/IntentFilter;)V

    return-void

    :cond_28
    iget-object v0, p0, Lcom/applovin/impl/j8$a;->a:Lcom/applovin/impl/j8;

    invoke-static {v0}, Lcom/applovin/impl/j8;->c(Lcom/applovin/impl/j8;)V

    return-void
.end method

###### Class com.applovin.impl.j8.a.C0068a (com.applovin.impl.j8$a$a)
.class Lcom/applovin/impl/j8$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/j8$a;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/j8$a;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/j8$a$a;->a:Lcom/applovin/impl/j8$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Intent;Ljava/util/Map;)V
    .registers 3

    invoke-static {p0}, Lcom/applovin/impl/sdk/AppLovinBroadcastManager;->unregisterReceiver(Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;)V

    iget-object p1, p0, Lcom/applovin/impl/j8$a$a;->a:Lcom/applovin/impl/j8$a;

    iget-object p1, p1, Lcom/applovin/impl/j8$a;->a:Lcom/applovin/impl/j8;

    invoke-static {p1}, Lcom/applovin/impl/j8;->c(Lcom/applovin/impl/j8;)V

    return-void
.end method
