###### Class com.huawei.openalliance.ad.ppskit.qh (com.huawei.openalliance.ad.ppskit.qh)
.class public Lcom/huawei/openalliance/ad/ppskit/qh;
.super Ljava/lang/Object;


# static fields
.field public static final a:F = -1.0f

.field private static final b:Ljava/lang/String; = "VolumeChangeObserver"

.field private static final c:Ljava/lang/String; = "android.media.VOLUME_CHANGED_ACTION"

.field private static final d:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"


# instance fields
.field private e:Lcom/huawei/openalliance/ad/ppskit/qh$b;

.field private f:Lcom/huawei/openalliance/ad/ppskit/qh$a;

.field private g:Landroid/content/Context;

.field private h:Landroid/media/AudioManager;

.field private i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->i:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->g:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->h:Landroid/media/AudioManager;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/qh;)Lcom/huawei/openalliance/ad/ppskit/qh$b;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/qh;->c()Lcom/huawei/openalliance/ad/ppskit/qh$b;

    move-result-object p0

    return-object p0
.end method

.method private c()Lcom/huawei/openalliance/ad/ppskit/qh$b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->e:Lcom/huawei/openalliance/ad/ppskit/qh$b;

    return-object v0
.end method


# virtual methods
.method public a(Z)F
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->h:Landroid/media/AudioManager;

    if-eqz v0, :cond_9

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/qi;->a(Landroid/media/AudioManager;Z)F

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->f:Lcom/huawei/openalliance/ad/ppskit/qh$a;

    if-nez v0, :cond_34

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/qh$a;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/qh$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/qh;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->f:Lcom/huawei/openalliance/ad/ppskit/qh$a;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :try_start_15
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->g:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->f:Lcom/huawei/openalliance/ad/ppskit/qh$a;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1c} :catch_1d

    goto :goto_31

    :catch_1d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "registerReceiver, "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VolumeChangeObserver"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->i:Z

    :cond_34
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/qh$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->e:Lcom/huawei/openalliance/ad/ppskit/qh$b;

    return-void
.end method

.method public b()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->i:Z

    if-eqz v0, :cond_26

    :try_start_4
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->g:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->f:Lcom/huawei/openalliance/ad/ppskit/qh$a;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_b} :catch_c

    goto :goto_20

    :catch_c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "unregisterReceiver, "

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VolumeChangeObserver"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_20
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->e:Lcom/huawei/openalliance/ad/ppskit/qh$b;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh;->i:Z

    :cond_26
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.qh.a (com.huawei.openalliance.ad.ppskit.qh$a)
.class Lcom/huawei/openalliance/ad/ppskit/qh$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/openalliance/ad/ppskit/qh;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/qh;)V
    .registers 3

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/qh$a;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;-><init>(Landroid/content/Intent;)V

    const-string p2, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    const-string v1, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    if-eqz p2, :cond_1b

    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    const/4 v2, 0x3

    if-eq p2, v2, :cond_22

    :cond_1b
    invoke-virtual {p1, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/activity/SafeIntent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_35

    :cond_22
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/qh$a;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/qh;

    if-eqz p1, :cond_35

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/qh;->a(Lcom/huawei/openalliance/ad/ppskit/qh;)Lcom/huawei/openalliance/ad/ppskit/qh$b;

    move-result-object p1

    if-eqz p1, :cond_35

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/qh$b;->a()V

    :cond_35
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.qh.b (com.huawei.openalliance.ad.ppskit.qh$b)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/qh$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method
