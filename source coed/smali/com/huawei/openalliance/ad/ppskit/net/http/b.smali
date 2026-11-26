###### Class com.huawei.openalliance.ad.ppskit.net.http.b (com.huawei.openalliance.ad.ppskit.net.http.b)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/net/http/b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/net/http/g;


# instance fields
.field protected a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/net/http/b;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/net/http/Response;)J
    .registers 9

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->m:Lcom/huawei/openalliance/ad/ppskit/pf;

    if-eqz v0, :cond_5

    goto :goto_b

    :cond_5
    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->c:Ljava/lang/Class;

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/pj$a;->a(Ljava/lang/Class;)Lcom/huawei/openalliance/ad/ppskit/pj;

    move-result-object v0

    :goto_b
    iget-object p1, p1, Lcom/huawei/openalliance/ad/ppskit/net/http/d;->f:Lcom/huawei/openalliance/ad/ppskit/ow;

    move p2, p3

    move-object p3, p4

    move-wide p4, p5

    move-object p6, p1

    move-object p1, v0

    invoke-interface/range {p1 .. p6}, Lcom/huawei/openalliance/ad/ppskit/pj;->a(ILjava/io/InputStream;JLcom/huawei/openalliance/ad/ppskit/ow;)Landroid/util/Pair;

    move-result-object p2

    invoke-virtual {p7, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/Response;->a(Landroid/util/Pair;)V

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/pj;->a()J

    move-result-wide p1

    return-wide p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/net/http/d;Lcom/huawei/openalliance/ad/ppskit/net/http/a;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->a()Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->b()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    invoke-direct {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;-><init>()V

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object p1

    iget-object p2, p2, Lcom/huawei/openalliance/ad/ppskit/net/http/a;->j:Ljava/util/List;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e$a;->a()Lcom/huawei/openalliance/ad/ppskit/net/http/e;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/net/http/e;->c()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
