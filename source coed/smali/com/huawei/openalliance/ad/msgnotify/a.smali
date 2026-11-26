###### Class com.huawei.openalliance.ad.msgnotify.a (com.huawei.openalliance.ad.msgnotify.a)
.class public Lcom/huawei/openalliance/ad/msgnotify/a;
.super Ljava/lang/Object;


# static fields
.field private static Code:Lcom/huawei/openalliance/ad/msgnotify/a;

.field private static final V:[B


# instance fields
.field private final I:[B

.field private final Z:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/msgnotify/a;->V:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->I:[B

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    return-void
.end method

.method public static Code()Lcom/huawei/openalliance/ad/msgnotify/a;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/msgnotify/a;->V:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/openalliance/ad/msgnotify/a;->Code:Lcom/huawei/openalliance/ad/msgnotify/a;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/openalliance/ad/msgnotify/a;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/msgnotify/a;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/msgnotify/a;->Code:Lcom/huawei/openalliance/ad/msgnotify/a;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/openalliance/ad/msgnotify/a;->Code:Lcom/huawei/openalliance/ad/msgnotify/a;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public Code(Ljava/lang/String;)V
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->I:[B

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v0

    return-void

    :catchall_11
    move-exception p1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw p1
.end method

.method public Code(Ljava/lang/String;Landroid/content/Intent;)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->I:[B

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-eqz v1, :cond_2a

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    if-eqz v2, :cond_11

    new-instance v3, Lcom/huawei/openalliance/ad/msgnotify/a$1;

    invoke-direct {v3, p0, v2, p1, p2}, Lcom/huawei/openalliance/ad/msgnotify/a$1;-><init>(Lcom/huawei/openalliance/ad/msgnotify/a;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;Ljava/lang/String;Landroid/content/Intent;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/g;->Code(Ljava/lang/Runnable;)V

    goto :goto_11

    :catchall_28
    move-exception p1

    goto :goto_2c

    :cond_2a
    monitor-exit v0

    return-void

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_28

    throw p1
.end method

.method public Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2a

    if-nez p2, :cond_9

    goto :goto_2a

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->I:[B

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-nez v1, :cond_23

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_23

    :catchall_21
    move-exception p1

    goto :goto_28

    :cond_23
    :goto_23
    invoke-interface {v1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    monitor-exit v0

    return-void

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_21

    throw p1

    :cond_2a
    :goto_2a
    return-void
.end method

.method public V(Ljava/lang/String;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;)V
    .registers 5

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2b

    if-nez p2, :cond_9

    goto :goto_2b

    :cond_9
    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->I:[B

    monitor-enter v0

    :try_start_c
    iget-object v1, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-eqz v1, :cond_27

    invoke-interface {v1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_27

    iget-object p2, p0, Lcom/huawei/openalliance/ad/msgnotify/a;->Z:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_27

    :catchall_25
    move-exception p1

    goto :goto_29

    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_c .. :try_end_2a} :catchall_25

    throw p1

    :cond_2b
    :goto_2b
    return-void
.end method

###### Class com.huawei.openalliance.ad.msgnotify.a.AnonymousClass1 (com.huawei.openalliance.ad.msgnotify.a$1)
.class Lcom/huawei/openalliance/ad/msgnotify/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

.field final synthetic I:Landroid/content/Intent;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/openalliance/ad/msgnotify/a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/msgnotify/a;Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;Ljava/lang/String;Landroid/content/Intent;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->Z:Lcom/huawei/openalliance/ad/msgnotify/a;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->I:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->Code:Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->V:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/msgnotify/a$1;->I:Landroid/content/Intent;

    invoke-interface {v0, v1, v2}, Lcom/huawei/openalliance/ad/msgnotify/NotifyCallback;->onMessageNotify(Ljava/lang/String;Landroid/content/Intent;)V

    return-void
.end method
