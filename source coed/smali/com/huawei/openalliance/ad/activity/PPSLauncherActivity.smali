###### Class com.huawei.openalliance.ad.activity.PPSLauncherActivity (com.huawei.openalliance.ad.activity.PPSLauncherActivity)
.class public Lcom/huawei/openalliance/ad/activity/PPSLauncherActivity;
.super Lcom/huawei/openalliance/ad/activity/c;


# static fields
.field public static final Code:Ljava/lang/String; = "69"

.field private static final V:Ljava/lang/String; = "PPSLauncherActivity"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/c;-><init>()V

    return-void
.end method

.method private Code()V
    .registers 3

    const-string v0, "69"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1, v1, v1}, Lcom/huawei/openalliance/ad/download/app/c;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;)Z
    .registers 7

    const-string v0, "activity"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/app/ActivityManager;->getRunningTasks(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v1}, Landroidx/appcompat/app/t;->b(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    const-class v4, Lcom/huawei/openalliance/ad/activity/PPSLauncherActivity;

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    iget v3, v1, Landroid/app/ActivityManager$RunningTaskInfo;->numActivities:I

    const/4 v4, 0x2

    if-ge v3, v4, :cond_39

    return v2

    :cond_39
    invoke-static {v1}, Landroidx/appcompat/app/t;->b(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_4d
    return v2
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 8

    const-string v0, "finish activity error:"

    const-string v1, "PPSLauncherActivity"

    const-string v2, "intent is not supported:"

    :try_start_6
    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0, p0}, Lcom/huawei/openalliance/ad/activity/PPSLauncherActivity;->Code(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3b

    const-string p1, "app is active."

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    new-instance v3, Landroid/content/ComponentName;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-class v5, Lcom/huawei/openalliance/ad/activity/PPSBridgeActivity;

    invoke-virtual {v5}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const/high16 v3, 0x10000000

    invoke-virtual {p1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    sget-object v3, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    :goto_32
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/activity/c;->startActivity(Landroid/content/Intent;)V

    goto :goto_4f

    :catchall_39
    move-exception p1

    goto :goto_67

    :cond_3b
    const-string p1, " app is not active. start launch app"

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    sget-object v3, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    goto :goto_32

    :goto_4f
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/activity/PPSLauncherActivity;->Code()V
    :try_end_52
    .catchall {:try_start_6 .. :try_end_52} :catchall_39

    :try_start_52
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_56

    return-void

    :catchall_56
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_79

    :goto_67
    :try_start_67
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_76
    .catchall {:try_start_67 .. :try_end_76} :catchall_7a

    :try_start_76
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V
    :try_end_79
    .catchall {:try_start_76 .. :try_end_79} :catchall_56

    :goto_79
    return-void

    :catchall_7a
    move-exception p1

    :try_start_7b
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/activity/c;->finish()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_8f

    :catchall_7f
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :goto_8f
    throw p1
.end method
