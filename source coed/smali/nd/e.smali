###### Class nd.e (nd.e)
.class public final Lnd/e;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/q;


# instance fields
.field public final a:Lkd/k;

.field public final b:Lnd/d;


# direct methods
.method public constructor <init>(Lkd/k;Lnd/d;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnd/e;->a:Lkd/k;

    iput-object p2, p0, Lnd/e;->b:Lnd/d;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 1

    return-void
.end method

.method public final b()J
    .registers 3

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-wide v0, v0, Lnd/d;->a:J

    return-wide v0
.end method

.method public final c()I
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    invoke-virtual {v0}, Lnd/d;->c()I

    move-result v0

    return v0
.end method

.method public final d()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->e:Lkd/j;

    const-string v1, "X-TelepathyAddress.sony.com"

    invoke-interface {v0, v1}, Lkd/j;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final f(Ljava/io/ByteArrayOutputStream;)V
    .registers 3

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    invoke-virtual {v0, p1}, Lnd/d;->f(Ljava/io/ByteArrayOutputStream;)V

    return-void
.end method

.method public final g()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final getLocalAddress()Ljava/net/InetAddress;
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->f:Ljava/net/InetAddress;

    return-object v0
.end method

.method public final getLocation()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lnd/e;->b:Lnd/d;

    iget-object v0, v0, Lnd/d;->e:Lkd/j;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
