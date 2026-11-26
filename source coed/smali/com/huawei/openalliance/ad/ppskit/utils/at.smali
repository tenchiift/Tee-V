###### Class com.huawei.openalliance.ad.ppskit.utils.at (com.huawei.openalliance.ad.ppskit.utils.at)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/at;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HagUtil"

.field private static final b:Ljava/lang/String; = "com.huawei.hag.abilitykit.api.KitSdkManager"

.field private static final c:Ljava/lang/String; = "startAbilityByAbilityInfo"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Z
    .registers 1

    const-string v0, "com.huawei.hag.abilitykit.api.KitSdkManager"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->c(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public static b()Z
    .registers 7

    const-string v0, "HagUtil"

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/at;->a()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_34

    const/4 v1, 0x1

    :try_start_a
    invoke-static {}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->getInstance()Lcom/huawei/hag/abilitykit/api/KitSdkManager;

    move-result-object v3

    const-string v4, "startAbilityByAbilityInfo"

    invoke-virtual {v3, v4}, Lcom/huawei/hag/abilitykit/api/KitSdkManager;->canIUseApi(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "can use api is %s"

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    new-array v6, v1, [Ljava/lang/Object;

    aput-object v5, v6, v2

    invoke-static {v0, v4, v6}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_21
    .catchall {:try_start_a .. :try_end_21} :catchall_22

    return v3

    :catchall_22
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v3, v1, v2

    const-string v3, "isSupportFaApi exception %s"

    invoke-static {v0, v3, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_34
    return v2
.end method
