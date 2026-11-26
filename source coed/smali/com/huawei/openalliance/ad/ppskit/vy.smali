###### Class com.huawei.openalliance.ad.ppskit.vy (com.huawei.openalliance.ad.ppskit.vy)
.class public Lcom/huawei/openalliance/ad/ppskit/vy;
.super Ljava/lang/Object;


# static fields
.field private static a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

.field private static b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/huawei/openalliance/ad/ppskit/constant/fy;",
            "Lcom/huawei/openalliance/ad/ppskit/vs;",
            ">;"
        }
    .end annotation
.end field

.field private static c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/huawei/openalliance/ad/ppskit/constant/fy;",
            "Lcom/huawei/openalliance/ad/ppskit/vq;",
            ">;"
        }
    .end annotation
.end field

.field private static d:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/huawei/openalliance/ad/ppskit/constant/fy;",
            "Lcom/huawei/openalliance/ad/ppskit/vr;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->b:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->b:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->c:Ljava/util/Map;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->d:Ljava/util/Map;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->b:Ljava/util/Map;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/constant/fy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vz;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/vz;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->b:Ljava/util/Map;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/wa;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/wa;-><init>()V

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->c:Ljava/util/Map;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vt;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/vt;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->c:Ljava/util/Map;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vu;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/vu;-><init>()V

    invoke-interface {v1, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->d:Ljava/util/Map;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/vv;

    invoke-direct {v3}, Lcom/huawei/openalliance/ad/ppskit/vv;-><init>()V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->d:Ljava/util/Map;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/vw;

    invoke-direct {v2}, Lcom/huawei/openalliance/ad/ppskit/vw;-><init>()V

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a()Lcom/huawei/openalliance/ad/ppskit/constant/fy;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-object v0
.end method

.method public static a(Lcom/huawei/openalliance/ad/ppskit/constant/fy;)V
    .registers 1

    sput-object p0, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    return-void
.end method

.method public static b()Lcom/huawei/openalliance/ad/ppskit/vs;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/vy;->b:Ljava/util/Map;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/vs;

    return-object v0
.end method

.method public static c()Lcom/huawei/openalliance/ad/ppskit/vr;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/vy;->d:Ljava/util/Map;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/vr;

    return-object v0
.end method

.method public static d()Lcom/huawei/openalliance/ad/ppskit/vq;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/vy;->c:Ljava/util/Map;

    sget-object v1, Lcom/huawei/openalliance/ad/ppskit/vy;->a:Lcom/huawei/openalliance/ad/ppskit/constant/fy;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/vq;

    return-object v0
.end method
