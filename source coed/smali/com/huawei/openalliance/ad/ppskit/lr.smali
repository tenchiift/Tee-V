###### Class com.huawei.openalliance.ad.ppskit.lr (com.huawei.openalliance.ad.ppskit.lr)
.class public Lcom/huawei/openalliance/ad/ppskit/lr;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String; = "true"

.field public static final b:Ljava/lang/String; = "false"

.field private static final c:Ljava/lang/String; = "LinkedAdConfiguration"


# instance fields
.field private d:I

.field private e:Ljava/lang/String;

.field private f:I

.field private g:Ljava/lang/String;

.field private h:Z

.field private i:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->d:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->e:Ljava/lang/String;

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->f:I

    const-string v1, "n"

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->g:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->h:Z

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->f:I

    return v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->f:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->g:Ljava/lang/String;

    return-void
.end method

.method public a(Z)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LinkedAdConfiguration"

    const-string v2, "set enableDirectReturnVideoAd is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->h:Z

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->g:Ljava/lang/String;

    return-object v0
.end method

.method public b(I)V
    .registers 5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LinkedAdConfiguration"

    const-string v2, "setLinkedVideoMode %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->d:I

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->e:Ljava/lang/String;

    return-void
.end method

.method public c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->i:Ljava/lang/String;

    return-void
.end method

.method public c()Z
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->h:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "LinkedAdConfiguration"

    const-string v2, "get enableDirectReturnVideoAd is %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->h:Z

    return v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->d:I

    return v0
.end method

.method public e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->e:Ljava/lang/String;

    return-object v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/lr;->i:Ljava/lang/String;

    return-object v0
.end method
