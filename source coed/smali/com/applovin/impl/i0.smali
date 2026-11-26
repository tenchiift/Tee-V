###### Class com.applovin.impl.i0 (com.applovin.impl.i0)
.class public Lcom/applovin/impl/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;


# static fields
.field private static final c:Ljava/util/Set;


# instance fields
.field private final a:Lcom/applovin/impl/j7;

.field private final b:Lcom/applovin/impl/sdk/l;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/applovin/impl/i0;->c:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/applovin/impl/v9;

    invoke-direct {v0, p0, p3, p5}, Lcom/applovin/impl/v9;-><init>(Lcom/applovin/impl/i0;ZLjava/lang/Runnable;)V

    invoke-static {p1, p2, p3, p4, v0}, Lcom/applovin/impl/j7;->a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/j7;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/i0;->a:Lcom/applovin/impl/j7;

    iput-object p4, p0, Lcom/applovin/impl/i0;->b:Lcom/applovin/impl/sdk/l;

    sget-object p1, Lcom/applovin/impl/i0;->c:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    new-instance p1, Landroid/content/IntentFilter;

    const-string p2, "com.applovin.application_paused"

    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/applovin/impl/sdk/AppLovinBroadcastManager;->registerReceiver(Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;Landroid/content/IntentFilter;)V

    new-instance p1, Landroid/content/IntentFilter;

    const-string p2, "com.applovin.application_resumed"

    invoke-direct {p1, p2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/applovin/impl/sdk/AppLovinBroadcastManager;->registerReceiver(Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;Landroid/content/IntentFilter;)V

    return-void
.end method

.method public static a(JLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/i0;
    .registers 5

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2, p3}, Lcom/applovin/impl/i0;->a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/i0;

    move-result-object p0

    return-object p0
.end method

.method public static a(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)Lcom/applovin/impl/i0;
    .registers 11

    new-instance v0, Lcom/applovin/impl/i0;

    move-wide v1, p0

    move v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/applovin/impl/i0;-><init>(JZLcom/applovin/impl/sdk/l;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static synthetic a(Lcom/applovin/impl/i0;ZLjava/lang/Runnable;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/impl/i0;->a(ZLjava/lang/Runnable;)V

    return-void
.end method

.method private synthetic a(ZLjava/lang/Runnable;)V
    .registers 3

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/applovin/impl/i0;->a()V

    :cond_5
    if-eqz p2, :cond_a

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_a
    return-void
.end method


# virtual methods
.method public a()V
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/i0;->a:Lcom/applovin/impl/j7;

    invoke-virtual {v0}, Lcom/applovin/impl/j7;->a()V

    invoke-static {p0}, Lcom/applovin/impl/sdk/AppLovinBroadcastManager;->unregisterReceiver(Lcom/applovin/impl/sdk/AppLovinBroadcastManager$Receiver;)V

    sget-object v0, Lcom/applovin/impl/i0;->c:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public b()J
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/i0;->a:Lcom/applovin/impl/j7;

    invoke-virtual {v0}, Lcom/applovin/impl/j7;->c()J

    move-result-wide v0

    return-wide v0
.end method

.method public onReceive(Landroid/content/Intent;Ljava/util/Map;)V
    .registers 3

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.applovin.application_paused"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_12

    iget-object p1, p0, Lcom/applovin/impl/i0;->a:Lcom/applovin/impl/j7;

    invoke-virtual {p1}, Lcom/applovin/impl/j7;->d()V

    return-void

    :cond_12
    const-string p2, "com.applovin.application_resumed"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/applovin/impl/i0;->a:Lcom/applovin/impl/j7;

    invoke-virtual {p1}, Lcom/applovin/impl/j7;->e()V

    :cond_1f
    return-void
.end method

###### Class com.applovin.impl.v9 (com.applovin.impl.v9)
.class public final synthetic Lcom/applovin/impl/v9;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/applovin/impl/i0;

.field public final synthetic b:Z

.field public final synthetic c:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lcom/applovin/impl/i0;ZLjava/lang/Runnable;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/v9;->a:Lcom/applovin/impl/i0;

    iput-boolean p2, p0, Lcom/applovin/impl/v9;->b:Z

    iput-object p3, p0, Lcom/applovin/impl/v9;->c:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-boolean v0, p0, Lcom/applovin/impl/v9;->b:Z

    iget-object v1, p0, Lcom/applovin/impl/v9;->c:Ljava/lang/Runnable;

    iget-object v2, p0, Lcom/applovin/impl/v9;->a:Lcom/applovin/impl/i0;

    invoke-static {v2, v0, v1}, Lcom/applovin/impl/i0;->a(Lcom/applovin/impl/i0;ZLjava/lang/Runnable;)V

    return-void
.end method
