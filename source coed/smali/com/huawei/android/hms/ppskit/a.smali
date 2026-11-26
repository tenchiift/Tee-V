###### Class com.huawei.android.hms.ppskit.a (com.huawei.android.hms.ppskit.a)
.class public final Lcom/huawei/android/hms/ppskit/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/huawei/android/hms/ppskit/PpsCoreService;


# direct methods
.method public constructor <init>(Lcom/huawei/android/hms/ppskit/PpsCoreService;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/android/hms/ppskit/a;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/android/hms/ppskit/a;->a:Lcom/huawei/android/hms/ppskit/PpsCoreService;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/og;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/og;->a(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dc;->a(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/utils/cp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cp;->a()V

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_28

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/xo;->c(Landroid/content/Context;)V

    :cond_28
    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/mu;->a(Landroid/content/Context;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/at;->a()Z

    move-result v0

    if-eqz v0, :cond_4a

    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->initSync(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PpsCoreService"

    const-string v2, "init abilitySDK retCode is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_4a
    return-void
.end method
