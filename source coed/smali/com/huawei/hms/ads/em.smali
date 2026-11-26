###### Class com.huawei.hms.ads.em (com.huawei.hms.ads.em)
.class public Lcom/huawei/hms/ads/em;
.super Ljava/lang/Object;


# static fields
.field private static final I:[B

.field private static V:Lcom/huawei/hms/ads/em;


# instance fields
.field private final B:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Lcom/huawei/hms/ads/ad;",
            ">;>;"
        }
    .end annotation
.end field

.field private final Z:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/hms/ads/ad;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/hms/ads/em;->I:[B

    return-void
.end method

.method private constructor <init>()V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/em;->Z:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/hms/ads/em;->B:Ljava/util/Map;

    const-string v1, "pps.reward.request"

    const-class v2, Lcom/huawei/hms/ads/el;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "pps.activity.reward"

    const-class v2, Lcom/huawei/hms/ads/eo;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static Code()Lcom/huawei/hms/ads/em;
    .registers 2

    sget-object v0, Lcom/huawei/hms/ads/em;->I:[B

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/huawei/hms/ads/em;->V:Lcom/huawei/hms/ads/em;

    if-nez v1, :cond_11

    new-instance v1, Lcom/huawei/hms/ads/em;

    invoke-direct {v1}, Lcom/huawei/hms/ads/em;-><init>()V

    sput-object v1, Lcom/huawei/hms/ads/em;->V:Lcom/huawei/hms/ads/em;

    goto :goto_11

    :catchall_f
    move-exception v1

    goto :goto_15

    :cond_11
    :goto_11
    sget-object v1, Lcom/huawei/hms/ads/em;->V:Lcom/huawei/hms/ads/em;

    monitor-exit v0

    return-object v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_f

    throw v1
.end method


# virtual methods
.method public Code(Ljava/lang/String;)Lcom/huawei/hms/ads/ad;
    .registers 9

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "JsbRewardManger"

    if-eqz v0, :cond_f

    const-string p1, "get cmd, method is empty"

    :goto_b
    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :cond_f
    iget-object v0, p0, Lcom/huawei/hms/ads/em;->Z:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/hms/ads/ad;

    if-nez v0, :cond_7b

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "create command "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/hms/ads/em;->B:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    if-nez v3, :cond_43

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "no class found for cmd: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_3b
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    :cond_43
    const/4 v4, 0x1

    const/4 v5, 0x0

    :try_start_45
    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/huawei/hms/ads/ad;
    :try_end_4b
    .catch Ljava/lang/InstantiationException; {:try_start_45 .. :try_end_4b} :catch_63
    .catchall {:try_start_45 .. :try_end_4b} :catchall_4d

    move-object v0, v3

    goto :goto_6c

    :catchall_4d
    move-exception v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    aput-object p1, v6, v5

    aput-object v3, v6, v4

    const-string v3, "get cmd %s: %s"

    invoke-static {v2, v3, v6}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_6c

    :catch_63
    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, v5

    const-string v4, "get cmd %s Instantiation Exception"

    invoke-static {v2, v4, v3}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :goto_6c
    if-nez v0, :cond_76

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "no instance created for cmd: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_3b

    :cond_76
    iget-object v1, p0, Lcom/huawei/hms/ads/em;->Z:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7b
    return-object v0
.end method
