###### Class com.huawei.openalliance.ad.ppskit.i (com.huawei.openalliance.ad.ppskit.i)
.class public Lcom/huawei/openalliance/ad/ppskit/i;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/huawei/openalliance/ad/ppskit/i;

.field private static final b:[B


# instance fields
.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/content/BroadcastReceiver;",
            "Landroid/content/IntentFilter;",
            ">;"
        }
    .end annotation
.end field

.field private d:Landroid/content/BroadcastReceiver;

.field private e:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/i;->b:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i;->c:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i;->e:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/BroadcastReceiver;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/i;->d:Landroid/content/BroadcastReceiver;

    return-object p0
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i;->d:Landroid/content/BroadcastReceiver;

    return-object p1
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/i;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/i;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/i;
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/i;->b:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/i;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/i;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/i;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/i;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    monitor-exit v0

    return-object p0

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/i;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/i;->d()V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/i;->e:Landroid/content/Context;

    return-object p0
.end method

.method private c()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/i$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/i$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/i;->c:Ljava/util/Map;

    return-object p0
.end method

.method private d()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/i$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/i$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/i;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/i;->c()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/BroadcastReceiver;)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/i$4;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/i$4;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public a(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/i$3;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/i$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public b()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i;->e:Landroid/content/Context;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.i$1)
.class Lcom/huawei/openalliance/ad/ppskit/i$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/i;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->b(Lcom/huawei/openalliance/ad/ppskit/i;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/i$a;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/i$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;Lcom/huawei/openalliance/ad/ppskit/i$1;)V

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->c(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_4a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->c(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/i$1;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/BroadcastReceiver;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    :cond_4a
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.i$2)
.class Lcom/huawei/openalliance/ad/ppskit/i$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/i;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/BroadcastReceiver;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->c(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->c(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;)Landroid/content/BroadcastReceiver;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_20
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$2;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/i;->a(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;)Landroid/content/BroadcastReceiver;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.i$3)
.class Lcom/huawei/openalliance/ad/ppskit/i$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/BroadcastReceiver;

.field final synthetic b:Landroid/content/IntentFilter;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/i;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->c:Lcom/huawei/openalliance/ad/ppskit/i;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->a:Landroid/content/BroadcastReceiver;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->b:Landroid/content/IntentFilter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->c:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->c:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->e(Lcom/huawei/openalliance/ad/ppskit/i;)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->c:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->a:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/i$3;->b:Landroid/content/IntentFilter;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.AnonymousClass4 (com.huawei.openalliance.ad.ppskit.i$4)
.class Lcom/huawei/openalliance/ad/ppskit/i$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/BroadcastReceiver;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/i;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;Landroid/content/BroadcastReceiver;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->b:Lcom/huawei/openalliance/ad/ppskit/i;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->a:Landroid/content/BroadcastReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->b:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->a:Landroid/content/BroadcastReceiver;

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->b:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$4;->b:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/i;->b(Lcom/huawei/openalliance/ad/ppskit/i;)V

    :cond_1c
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.a (com.huawei.openalliance.ad.ppskit.i$a)
.class Lcom/huawei/openalliance/ad/ppskit/i$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/i;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$a;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i;Lcom/huawei/openalliance/ad/ppskit/i$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/i$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/i;)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    if-nez p2, :cond_3

    return-void

    :cond_3
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/i$a$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/i$a;Landroid/content/Intent;Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.i.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.i$a$1)
.class Lcom/huawei/openalliance/ad/ppskit/i$a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Intent;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/i$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/i$a;Landroid/content/Intent;Landroid/content/Context;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->c:Lcom/huawei/openalliance/ad/ppskit/i$a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->a:Landroid/content/Intent;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->b:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->a:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->c:Lcom/huawei/openalliance/ad/ppskit/i$a;

    iget-object v1, v1, Lcom/huawei/openalliance/ad/ppskit/i$a;->a:Lcom/huawei/openalliance/ad/ppskit/i;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/i;->d(Lcom/huawei/openalliance/ad/ppskit/i;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/BroadcastReceiver;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/IntentFilter;

    if-eqz v2, :cond_16

    invoke-virtual {v2, v0}, Landroid/content/IntentFilter;->matchAction(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->b:Landroid/content/Context;

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/i$a$1;->a:Landroid/content/Intent;

    invoke-virtual {v3, v2, v4}, Landroid/content/BroadcastReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_16

    :cond_3e
    return-void
.end method
