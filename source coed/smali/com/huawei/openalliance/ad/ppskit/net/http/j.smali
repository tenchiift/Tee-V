###### Class com.huawei.openalliance.ad.ppskit.net.http.j (com.huawei.openalliance.ad.ppskit.net.http.j)
.class public Lcom/huawei/openalliance/ad/ppskit/net/http/j;
.super Ljava/lang/Object;

# interfaces
.implements Lokhttp3/Dns;


# static fields
.field private static final a:Ljava/lang/String; = "OkHttpDNS"

.field private static final b:Lokhttp3/Dns;


# instance fields
.field private c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lokhttp3/Dns;->SYSTEM:Lokhttp3/Dns;

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/j;->b:Lokhttp3/Dns;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/j;->c:Z

    return-void
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "OkHttpDNS"

    const-string v2, "lookup for :%s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/j;->c:Z

    if-eqz v1, :cond_35

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/af;->b()Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/as;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    goto :goto_2f

    :cond_25
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/af;->a()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/af;->a(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    :cond_2f
    :goto_2f
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3c

    :cond_35
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/net/http/j;->b:Lokhttp3/Dns;

    invoke-interface {v0, p1}, Lokhttp3/Dns;->lookup(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_3c
    return-object v0
.end method
