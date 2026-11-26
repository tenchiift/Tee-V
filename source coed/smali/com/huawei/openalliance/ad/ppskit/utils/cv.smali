###### Class com.huawei.openalliance.ad.ppskit.utils.cv (com.huawei.openalliance.ad.ppskit.utils.cv)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/cv;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "SafetyDetectUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Z
    .registers 6

    const-string v0, "%s class is available"

    const-string v1, "SafetyDetectUtil"

    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_6
    const-class v4, Lcom/huawei/hms/safetydetect/sysintegrity/innersdk/SafetyDetectInnerAPI;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v4, v5, v2

    invoke-static {v1, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    const-class v4, Lcom/huawei/hms/safetydetect/userdetect/innersdk/UserDetectInnerAPI;

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    new-array v5, v3, [Ljava/lang/Object;

    aput-object v4, v5, v2

    invoke-static {v1, v0, v5}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_20
    .catchall {:try_start_6 .. :try_end_20} :catchall_21

    return v3

    :catchall_21
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "isSafetyDetectSupported ex: %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v2
.end method
