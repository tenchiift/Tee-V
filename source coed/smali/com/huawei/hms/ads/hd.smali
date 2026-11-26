###### Class com.huawei.hms.ads.hd (com.huawei.hms.ads.hd)
.class public Lcom/huawei/hms/ads/hd;
.super Ljava/lang/Object;


# static fields
.field public static final Code:F = -1.0f

.field private static final I:Ljava/lang/String; = "android.media.VOLUME_CHANGED_ACTION"

.field private static final V:Ljava/lang/String; = "VolumeChangeObserver"

.field private static final Z:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"


# instance fields
.field private B:Lcom/huawei/hms/ads/hd$b;

.field private C:Lcom/huawei/hms/ads/hd$a;

.field private D:Z

.field private F:Landroid/media/AudioManager;

.field private S:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/hd;->D:Z

    iput-object p1, p0, Lcom/huawei/hms/ads/hd;->S:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/huawei/hms/ads/hd;->F:Landroid/media/AudioManager;

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/hd;)Lcom/huawei/hms/ads/hd$b;
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/hd;->I()Lcom/huawei/hms/ads/hd$b;

    move-result-object p0

    return-object p0
.end method

.method private I()Lcom/huawei/hms/ads/hd$b;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/hd;->B:Lcom/huawei/hms/ads/hd$b;

    return-object v0
.end method


# virtual methods
.method public Code(Z)F
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/hd;->F:Landroid/media/AudioManager;

    if-eqz v0, :cond_9

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/he;->Code(Landroid/media/AudioManager;Z)F

    move-result p1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public Code()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/hd;->C:Lcom/huawei/hms/ads/hd$a;

    if-nez v0, :cond_34

    new-instance v0, Lcom/huawei/hms/ads/hd$a;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/hd$a;-><init>(Lcom/huawei/hms/ads/hd;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/hd;->C:Lcom/huawei/hms/ads/hd$a;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :try_start_15
    iget-object v1, p0, Lcom/huawei/hms/ads/hd;->S:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/hms/ads/hd;->C:Lcom/huawei/hms/ads/hd$a;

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

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_31
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/hms/ads/hd;->D:Z

    :cond_34
    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/hd$b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/hd;->B:Lcom/huawei/hms/ads/hd$b;

    return-void
.end method

.method public V()V
    .registers 3

    iget-boolean v0, p0, Lcom/huawei/hms/ads/hd;->D:Z

    if-eqz v0, :cond_26

    :try_start_4
    iget-object v0, p0, Lcom/huawei/hms/ads/hd;->S:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/hd;->C:Lcom/huawei/hms/ads/hd$a;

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

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_20
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/hd;->B:Lcom/huawei/hms/ads/hd$b;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/hms/ads/hd;->D:Z

    :cond_26
    return-void
.end method

###### Class com.huawei.hms.ads.hd.a (com.huawei.hms.ads.hd$a)
.class Lcom/huawei/hms/ads/hd$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private Code:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/huawei/hms/ads/hd;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/hd;)V
    .registers 3

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/huawei/hms/ads/hd$a;->Code:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    :try_start_0
    const-string p1, "android.media.VOLUME_CHANGED_ACTION"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_17

    const/4 v0, 0x0

    const-string v1, "android.media.EXTRA_VOLUME_STREAM_TYPE"

    if-eqz p1, :cond_19

    :try_start_f
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 v2, 0x3

    if-eq p1, v2, :cond_20

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_34

    :cond_19
    :goto_19
    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_33

    :cond_20
    iget-object p1, p0, Lcom/huawei/hms/ads/hd$a;->Code:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/hms/ads/hd;

    if-eqz p1, :cond_33

    invoke-static {p1}, Lcom/huawei/hms/ads/hd;->Code(Lcom/huawei/hms/ads/hd;)Lcom/huawei/hms/ads/hd$b;

    move-result-object p1

    if-eqz p1, :cond_33

    invoke-interface {p1}, Lcom/huawei/hms/ads/hd$b;->Code()V
    :try_end_33
    .catchall {:try_start_f .. :try_end_33} :catchall_17

    :cond_33
    return-void

    :goto_34
    const-string p2, "VolumeChangeObserver"

    const-string v0, "onReceive error:"

    invoke-static {v0, p2, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.hms.ads.hd.b (com.huawei.hms.ads.hd$b)
.class public interface abstract Lcom/huawei/hms/ads/hd$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract Code()V
.end method
