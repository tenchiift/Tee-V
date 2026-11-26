###### Class com.huawei.openalliance.ad.ppskit.ja (com.huawei.openalliance.ad.ppskit.ja)
.class public Lcom/huawei/openalliance/ad/ppskit/ja;
.super Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;


# instance fields
.field private a:I

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/Long;

.field private f:Ljava/lang/Long;

.field private g:Z

.field private h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->a:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->g:Z

    return-void
.end method


# virtual methods
.method public A()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->c:Ljava/lang/String;

    return-object v0
.end method

.method public Q()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->d:Ljava/lang/String;

    return-object v0
.end method

.method public R()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->g:Z

    return v0
.end method

.method public S()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->e:Ljava/lang/Long;

    return-object v0
.end method

.method public T()Ljava/lang/Long;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->f:Ljava/lang/Long;

    return-object v0
.end method

.method public U()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->a:I

    return v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->h:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->e:Ljava/lang/Long;

    return-void
.end method

.method public b(Ljava/lang/Long;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->f:Ljava/lang/Long;

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public g(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->g:Z

    return-void
.end method

.method public hashCode()I
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->hashCode()I

    move-result v0

    return v0
.end method

.method public i(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->a:I

    return-void
.end method

.method public j(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->b:Ljava/lang/String;

    return-void
.end method

.method public k(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->c:Ljava/lang/String;

    return-void
.end method

.method public l(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->d:Ljava/lang/String;

    return-void
.end method

.method public m(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->h:Ljava/lang/String;

    return-void
.end method

.method public o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja;->b:Ljava/lang/String;

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.ja.a (com.huawei.openalliance.ad.ppskit.ja$a)
.class public Lcom/huawei/openalliance/ad/ppskit/ja$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private a:Z

.field private b:Ljava/lang/String;

.field private c:I

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a:Z

    return-void
.end method


# virtual methods
.method public a(I)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->c:I

    return-object p0
.end method

.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->b:Ljava/lang/String;

    return-object p0
.end method

.method public a(Z)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a:Z

    return-object p0
.end method

.method public a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/ja;
    .registers 5

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/ja;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/ja;-><init>()V

    iget-boolean v1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->a:Z

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Z)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->b:Ljava/lang/String;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/da;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/ja;->j(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/huawei/openalliance/ad/ppskit/iz;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "diskcache://"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->d(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->b:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->d:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->c(Ljava/lang/String;)V

    iget p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->c:I

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->a(J)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/DownloadTask;->e(I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->f:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->l(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->e:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/ja;->k(Ljava/lang/String;)V

    return-object v0
.end method

.method public b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->d:Ljava/lang/String;

    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->e:Ljava/lang/String;

    return-object p0
.end method

.method public d(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/ja$a;
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ja$a;->f:Ljava/lang/String;

    return-object p0
.end method
