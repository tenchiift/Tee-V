###### Class com.huawei.openalliance.ad.ppskit.pa (com.huawei.openalliance.ad.ppskit.pa)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/pa;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<P:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a()Ljava/lang/String;
.end method

.method public abstract a(Ljava/lang/Object;Lcom/huawei/openalliance/ad/ppskit/ow;)Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TP;",
            "Lcom/huawei/openalliance/ad/ppskit/ow;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation
.end method

###### Class com.huawei.openalliance.ad.ppskit.pa.a (com.huawei.openalliance.ad.ppskit.pa$a)
.class public Lcom/huawei/openalliance/ad/ppskit/pa$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/reflect/Type;",
            "Lcom/huawei/openalliance/ad/ppskit/pa;",
            ">;"
        }
    .end annotation
.end field

.field private static b:Lcom/huawei/openalliance/ad/ppskit/oy;

.field private static c:Lcom/huawei/openalliance/ad/ppskit/oz;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/oy;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/oz;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/oz;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->c:Lcom/huawei/openalliance/ad/ppskit/oz;

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a()V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/pa;
    .registers 2

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/pa;

    if-nez p0, :cond_c

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->c:Lcom/huawei/openalliance/ad/ppskit/oz;

    :cond_c
    return-object p0
.end method

.method private static a()V
    .registers 3

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/pb;

    invoke-direct {v1}, Lcom/huawei/openalliance/ad/ppskit/pb;-><init>()V

    const-class v2, Ljava/lang/String;

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Integer;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Float;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Long;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Double;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Short;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Byte;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Character;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/pa$a;->a:Ljava/util/Map;

    const-class v1, Ljava/lang/Boolean;

    sget-object v2, Lcom/huawei/openalliance/ad/ppskit/pa$a;->b:Lcom/huawei/openalliance/ad/ppskit/oy;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
