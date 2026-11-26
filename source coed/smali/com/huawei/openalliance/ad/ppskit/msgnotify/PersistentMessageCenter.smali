###### Class com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter (com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter)
.class public Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "PersistentMessageCenter"

.field private static b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

.field private static final c:[B


# instance fields
.field private final d:[B

.field private final e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->c:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    return-void
.end method

.method public static getInstance()Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->c:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PersistentMessageCenter"

    const-string v1, "clearAll"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v0

    return-void

    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw v1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V
    .registers 7

    const-string v0, "register notify: "

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_57

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_57

    if-nez p3, :cond_11

    goto :goto_57

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    monitor-enter v1

    :try_start_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PersistentMessageCenter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    if-nez p2, :cond_50

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_50

    :catchall_4e
    move-exception p1

    goto :goto_55

    :cond_50
    :goto_50
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    return-void

    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_14 .. :try_end_56} :catchall_4e

    throw p1

    :cond_57
    :goto_57
    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V
    .registers 7

    const-string v0, "unregister notify: "

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_58

    if-nez p3, :cond_11

    goto :goto_58

    :cond_11
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    monitor-enter v1

    :try_start_14
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PersistentMessageCenter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Set;

    if-eqz p2, :cond_54

    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_54

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_54

    :catchall_52
    move-exception p1

    goto :goto_56

    :cond_54
    :goto_54
    monitor-exit v1

    return-void

    :goto_56
    monitor-exit v1
    :try_end_57
    .catchall {:try_start_14 .. :try_end_57} :catchall_52

    throw p1

    :cond_58
    :goto_58
    return-void
.end method

.method public notifyMessage(Ljava/lang/String;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 8
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const-string v0, "notifyMessage "

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_62

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_62

    :cond_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    monitor-enter v1

    :try_start_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "PersistentMessageCenter"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_5e

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_45
    :goto_45
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    if-eqz v0, :cond_45

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;

    invoke-direct {v2, p0, v0, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    goto :goto_45

    :catchall_5c
    move-exception p1

    goto :goto_60

    :cond_5e
    monitor-exit v1

    return-void

    :goto_60
    monitor-exit v1
    :try_end_61
    .catchall {:try_start_12 .. :try_end_61} :catchall_5c

    throw p1

    :cond_62
    :goto_62
    return-void
.end method

.method public registerNotifyCallbackFromSdk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 5
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    if-nez p3, :cond_f

    goto :goto_17

    :cond_f
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;

    invoke-direct {v0, p0, p3}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;Ljava/lang/Object;)V

    invoke-virtual {p0, p1, p2, v0}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->a(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;)V

    :cond_17
    :goto_17
    return-void
.end method

.method public unregisterAll(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    const-string v0, "unregister all notify: "

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_41

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_41

    :cond_f
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->d:[B

    monitor-enter v1

    :try_start_12
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "PersistentMessageCenter"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;->e:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v1

    return-void

    :catchall_3e
    move-exception p1

    monitor-exit v1
    :try_end_40
    .catchall {:try_start_12 .. :try_end_40} :catchall_3e

    throw p1

    :cond_41
    :goto_41
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter$1)
.class Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;Ljava/lang/Object;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;->b:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$1;->a:Ljava/lang/Object;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/Class;

    const/4 v3, 0x0

    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-class v5, Landroid/content/Intent;

    aput-object v5, v2, v4

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v3

    aput-object p2, v1, v4

    const-string p1, "onMessageNotify"

    invoke-static {v0, p1, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.msgnotify.PersistentMessageCenter$2)
.class Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Landroid/content/Intent;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->d:Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->c:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->a:Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/msgnotify/PersistentMessageCenter$2;->c:Landroid/content/Intent;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/msgnotify/b;->a(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
