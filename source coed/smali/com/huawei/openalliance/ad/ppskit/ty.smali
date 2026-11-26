###### Class com.huawei.openalliance.ad.ppskit.ty (com.huawei.openalliance.ad.ppskit.ty)
.class public Lcom/huawei/openalliance/ad/ppskit/ty;
.super Ljava/lang/Object;


# static fields
.field private static final b:Ljava/lang/String; = "SystemActionProcessor"


# instance fields
.field a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

.field private c:Lcom/huawei/openalliance/ad/ppskit/ty$a;

.field private d:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->d:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ty;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->c:Lcom/huawei/openalliance/ad/ppskit/ty$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/ty$a;->a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V

    :cond_7
    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

    if-eqz v0, :cond_e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->d:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->c:Lcom/huawei/openalliance/ad/ppskit/ty$a;

    :cond_e
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/ty$a;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->c:Lcom/huawei/openalliance/ad/ppskit/ty$a;

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

    if-nez p1, :cond_23

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ty$b;

    invoke-direct {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/ty$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/ty;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

    new-instance p1, Landroid/content/IntentFilter;

    const-string v0, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {p1, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v0, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->d:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ty;->a:Lcom/huawei/openalliance/ad/ppskit/ty$b;

    const-string v2, "android.permission.WRITE_SECURE_SETTINGS"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p1, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    :cond_23
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.ty.a (com.huawei.openalliance.ad.ppskit.ty$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/ty$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V
.end method

###### Class com.huawei.openalliance.ad.ppskit.ty.b (com.huawei.openalliance.ad.ppskit.ty$b)
.class public Lcom/huawei/openalliance/ad/ppskit/ty$b;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# static fields
.field private static final b:Ljava/lang/String; = "reason"

.field private static final c:Ljava/lang/String; = "homekey"

.field private static final d:Ljava/lang/String; = "recentapps"

.field private static final e:Ljava/lang/String; = "screenoff"


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/ty;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/ty;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty$b;->a:Lcom/huawei/openalliance/ad/ppskit/ty;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const-string v0, "SystemActionProcessor"

    :try_start_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_c} :catch_3a
    .catchall {:try_start_2 .. :try_end_c} :catchall_38

    const-string v3, "homekey"

    if-eqz v2, :cond_4a

    :try_start_10
    const-string p1, "reason"

    invoke-virtual {p2, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "systemReason:%s"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_76

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3c

    const-string p2, "closedialog SYSTEM_HOME_KEY"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :goto_32
    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/ty$b;->a:Lcom/huawei/openalliance/ad/ppskit/ty;

    invoke-static {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/ty;->a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V

    return-void

    :catchall_38
    move-exception p1

    goto :goto_6b

    :catch_3a
    move-exception p1

    goto :goto_71

    :cond_3c
    const-string p2, "recentapps"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_76

    const-string p2, "closedialog SYSTEM_RECENT_APPS"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_32

    :cond_4a
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_76

    const-string p2, "receive screen off"

    invoke-static {v0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->z(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_65

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty$b;->a:Lcom/huawei/openalliance/ad/ppskit/ty;

    const-string p2, "screenoff"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ty;->a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V

    return-void

    :cond_65
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ty$b;->a:Lcom/huawei/openalliance/ad/ppskit/ty;

    invoke-static {p1, v3}, Lcom/huawei/openalliance/ad/ppskit/ty;->a(Lcom/huawei/openalliance/ad/ppskit/ty;Ljava/lang/String;)V
    :try_end_6a
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_6a} :catch_3a
    .catchall {:try_start_10 .. :try_end_6a} :catchall_38

    return-void

    :goto_6b
    const-string p2, "onReceive ex: "

    invoke-static {p2, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_76

    :goto_71
    const-string p2, "onReceive "

    invoke-static {p1, p2, v0}, Landroidx/appcompat/view/menu/r;->h(Ljava/lang/RuntimeException;Ljava/lang/String;Ljava/lang/String;)V

    :cond_76
    :goto_76
    return-void
.end method
