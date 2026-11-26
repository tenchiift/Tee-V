###### Class com.huawei.hms.ads.gj (com.huawei.hms.ads.gj)
.class public Lcom/huawei/hms/ads/gj;
.super Ljava/lang/Object;


# static fields
.field private static final B:Ljava/lang/String; = "NotificationActionManager"

.field private static final C:[B

.field public static final Code:Ljava/lang/String; = "com.huawei.ads.notification.action.CLICK"

.field private static final F:[B

.field public static final I:I = 0x1

.field private static S:Lcom/huawei/hms/ads/gj; = null

.field public static final V:Ljava/lang/String; = "com.huawei.ads.notification.action.DELETE"

.field public static final Z:Ljava/lang/String; = "type"


# instance fields
.field private D:Landroid/content/Context;

.field private L:Lcom/huawei/hms/ads/ec;

.field private a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/hms/ads/gi;",
            ">;>;"
        }
    .end annotation
.end field

.field private b:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x0

    new-array v1, v0, [B

    sput-object v1, Lcom/huawei/hms/ads/gj;->C:[B

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/gj;->F:[B

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/gj;->a:Ljava/util/Map;

    new-instance v0, Lcom/huawei/hms/ads/gj$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/gj$1;-><init>(Lcom/huawei/hms/ads/gj;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/gj;->b:Landroid/content/BroadcastReceiver;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/gj;->D:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/hms/ads/gj;->L:Lcom/huawei/hms/ads/ec;

    return-void
.end method

.method public static Code(Landroid/content/Context;)Lcom/huawei/hms/ads/gj;
    .registers 3

    sget-object v0, Lcom/huawei/hms/ads/gj;->C:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/gj;->S:Lcom/huawei/hms/ads/gj;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/gj;

    invoke-direct {v1, p0}, Lcom/huawei/hms/ads/gj;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/huawei/hms/ads/gj;->S:Lcom/huawei/hms/ads/gj;

    goto :goto_11

    :catchall_f
    move-exception p0

    goto :goto_15

    :cond_11
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_f

    sget-object p0, Lcom/huawei/hms/ads/gj;->S:Lcom/huawei/hms/ads/gj;

    return-object p0

    :goto_15
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_f

    throw p0
.end method

.method private V()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/gj;->a:Ljava/util/Map;

    const-string v1, "com.huawei.ads.notification.action.CLICK1"

    const-class v2, Lcom/huawei/hms/ads/gd;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/huawei/hms/ads/gj;->a:Ljava/util/Map;

    const-string v1, "com.huawei.ads.notification.action.DELETE1"

    const-class v2, Lcom/huawei/hms/ads/gf;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 5

    const-string v0, "NotificationActionManager"

    :try_start_2
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "com.huawei.ads.notification.action.DELETE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/hms/ads/gj;->D:Landroid/content/Context;

    iget-object v3, p0, Lcom/huawei/hms/ads/gj;->b:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_13
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_13} :catch_1a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_13} :catch_14

    goto :goto_1d

    :catch_14
    const-string v1, "init Exception"

    :goto_16
    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1d

    :catch_1a
    const-string v1, "init IllegalStateException"

    goto :goto_16

    :goto_1d
    invoke-direct {p0}, Lcom/huawei/hms/ads/gj;->V()V

    return-void
.end method

.method public Code(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string p1, "NotificationActionManager"

    const-string v0, "can not find action key:"

    :try_start_4
    const-string v1, "type"

    const/4 v2, 0x1

    invoke-virtual {p2, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/huawei/hms/ads/gj;->a:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;
    :try_end_26
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_26} :catch_3c
    .catchall {:try_start_4 .. :try_end_26} :catchall_3a

    if-eqz v2, :cond_41

    :try_start_28
    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/gi;

    iget-object v1, p0, Lcom/huawei/hms/ads/gj;->D:Landroid/content/Context;

    invoke-interface {v0, v1, p2}, Lcom/huawei/hms/ads/gi;->Code(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_33
    .catch Ljava/lang/InstantiationException; {:try_start_28 .. :try_end_33} :catch_3e
    .catchall {:try_start_28 .. :try_end_33} :catchall_34

    goto :goto_68

    :catchall_34
    :try_start_34
    const-string p2, "Throwable can not instantiation notification Action"

    :goto_36
    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_68

    :catchall_3a
    move-exception p2

    goto :goto_51

    :catch_3c
    move-exception p2

    goto :goto_57

    :catch_3e
    const-string p2, "InstantiationException can not instantiation notification Action"

    goto :goto_36

    :cond_41
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_50
    .catch Ljava/lang/IllegalStateException; {:try_start_34 .. :try_end_50} :catch_3c
    .catchall {:try_start_34 .. :try_end_50} :catchall_3a

    goto :goto_68

    :goto_51
    const-string v0, "actionReceiver.onReceive Exception:"

    invoke-static {v0, p1, p2}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_68

    :goto_57
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "actionReceiver.onReceive IllegalStateException:"

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_68
    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 5

    const-string v0, "addPackage"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string p1, "NotificationActionManager"

    const-string v0, "add packageName is Empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    sget-object v1, Lcom/huawei/hms/ads/gj;->F:[B

    monitor-enter v1

    :try_start_13
    iget-object v2, p0, Lcom/huawei/hms/ads/gj;->L:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->ai()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-interface {v2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/huawei/hms/ads/gj;->D:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/hms/ads/ec;->Code(Ljava/util/Set;)V
    :try_end_27
    .catchall {:try_start_13 .. :try_end_27} :catchall_28

    goto :goto_3a

    :catchall_28
    move-exception p1

    :try_start_29
    const-string v2, "NotificationActionManager"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    :goto_3a
    monitor-exit v1

    return-void

    :catchall_3c
    move-exception p1

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_29 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public I(Ljava/lang/String;)Z
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    const-string p1, "NotificationActionManager"

    const-string v0, "isPackageExist packageName is Empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v1

    :cond_f
    sget-object v0, Lcom/huawei/hms/ads/gj;->F:[B

    monitor-enter v0

    :try_start_12
    iget-object v2, p0, Lcom/huawei/hms/ads/gj;->L:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->ai()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_22

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_20
    move-exception p1

    goto :goto_24

    :cond_22
    monitor-exit v0

    return v1

    :goto_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_20

    throw p1
.end method

.method public V(Ljava/lang/String;)V
    .registers 5

    const-string v0, "removePackage"

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string p1, "NotificationActionManager"

    const-string v0, "remove packageName is Empty."

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    sget-object v1, Lcom/huawei/hms/ads/gj;->F:[B

    monitor-enter v1

    :try_start_13
    iget-object v2, p0, Lcom/huawei/hms/ads/gj;->L:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v2}, Lcom/huawei/hms/ads/ec;->ai()Ljava/util/Set;

    move-result-object v2

    if-eqz v2, :cond_3a

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/huawei/hms/ads/gj;->D:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/hms/ads/ec;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/ec;

    move-result-object p1

    invoke-virtual {p1, v2}, Lcom/huawei/hms/ads/ec;->Code(Ljava/util/Set;)V
    :try_end_27
    .catchall {:try_start_13 .. :try_end_27} :catchall_28

    goto :goto_3a

    :catchall_28
    move-exception p1

    :try_start_29
    const-string v2, "NotificationActionManager"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3a
    :goto_3a
    monitor-exit v1

    return-void

    :catchall_3c
    move-exception p1

    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_29 .. :try_end_3e} :catchall_3c

    throw p1
.end method

###### Class com.huawei.hms.ads.gj.AnonymousClass1 (com.huawei.hms.ads.gj$1)
.class Lcom/huawei/hms/ads/gj$1;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/gj;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/gj;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/gj$1;->Code:Lcom/huawei/hms/ads/gj;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string v0, "NotificationActionManager"

    if-eqz p2, :cond_24

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_24

    :cond_f
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, " action name:%s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/huawei/hms/ads/gj$1;->Code:Lcom/huawei/hms/ads/gj;

    invoke-virtual {v0, p1, p2}, Lcom/huawei/hms/ads/gj;->Code(Landroid/content/Context;Landroid/content/Intent;)V

    return-void

    :cond_24
    :goto_24
    const-string p1, "intent or action maybe empty."

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
