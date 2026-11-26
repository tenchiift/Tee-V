###### Class com.huawei.openalliance.ad.ppskit.pj (com.huawei.openalliance.ad.ppskit.pj)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/pj;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<R:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# virtual methods
.method public abstract a()J
.end method

.method public abstract a(ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/ow;)Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/io/InputStream;",
            "J",
            "Lcom/huawei/openalliance/ad/ppskit/ow;",
            ")",
            "Landroid/util/Pair<",
            "TR;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

###### Class com.huawei.openalliance.ad.ppskit.pj.a (com.huawei.openalliance.ad.ppskit.pj$a)
.class public Lcom/huawei/openalliance/ad/ppskit/pj$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static final a:Lcom/huawei/openalliance/ad/ppskit/pk;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/pk;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/pk;-><init>()V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/pj$a;->a:Lcom/huawei/openalliance/ad/ppskit/pk;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/pj;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<RD:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TRD;>;)",
            "Lcom/huawei/openalliance/ad/ppskit/pj<",
            "TRD;>;"
        }
    .end annotation

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_62

    const-class v0, Ljava/lang/Integer;

    if-ne p0, v0, :cond_9

    goto :goto_62

    :cond_9
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_5c

    const-class v0, Ljava/lang/Float;

    if-ne p0, v0, :cond_12

    goto :goto_5c

    :cond_12
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_56

    const-class v0, Ljava/lang/Double;

    if-ne p0, v0, :cond_1b

    goto :goto_56

    :cond_1b
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-eq p0, v0, :cond_50

    const-class v0, Ljava/lang/Long;

    if-ne p0, v0, :cond_24

    goto :goto_50

    :cond_24
    const-class v0, Ljava/lang/String;

    if-ne p0, v0, :cond_2b

    sget-object p0, Lcom/huawei/openalliance/ad/ppskit/pj$a;->a:Lcom/huawei/openalliance/ad/ppskit/pk;

    return-object p0

    :cond_2b
    invoke-virtual {p0}, Ljava/lang/Class;->isPrimitive()Z

    move-result v0

    if-nez v0, :cond_37

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ph;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/ph;-><init>(Ljava/lang/Class;)V

    return-object v0

    :cond_37
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Response type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " not supported!"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_50
    :goto_50
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/pi;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pi;-><init>()V

    return-object p0

    :cond_56
    :goto_56
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/pd;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pd;-><init>()V

    return-object p0

    :cond_5c
    :goto_5c
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/pe;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pe;-><init>()V

    return-object p0

    :cond_62
    :goto_62
    new-instance p0, Lcom/huawei/openalliance/ad/ppskit/pg;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/pg;-><init>()V

    return-object p0
.end method
