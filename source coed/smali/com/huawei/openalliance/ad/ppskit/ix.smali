###### Class com.huawei.openalliance.ad.ppskit.ix (com.huawei.openalliance.ad.ppskit.ix)
.class public Lcom/huawei/openalliance/ad/ppskit/ix;
.super Ljava/lang/Object;


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:I

.field private final c:Z

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/Integer;

.field private final f:Z

.field private final g:I

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;

.field private final j:I

.field private final k:Z

.field private l:Ljava/lang/Integer;

.field private m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IZLjava/lang/String;Ljava/lang/Integer;ZILjava/lang/String;Ljava/lang/String;IZ)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "normal"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->m:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->a:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->b:I

    iput-boolean p3, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->c:Z

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->d:Ljava/lang/String;

    iput-object p5, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->e:Ljava/lang/Integer;

    iput-boolean p6, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->f:Z

    iput p7, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->g:I

    iput-object p8, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->h:Ljava/lang/String;

    iput-object p9, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->i:Ljava/lang/String;

    iput p10, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->j:I

    iput-boolean p11, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->k:Z

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->l:Ljava/lang/Integer;

    return-object v0
.end method

.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->l:Ljava/lang/Integer;

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->m:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->m:Ljava/lang/String;

    return-object v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->a:Ljava/lang/String;

    return-object v0
.end method

.method public d()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->b:I

    return v0
.end method

.method public e()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->c:Z

    return v0
.end method

.method public f()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->d:Ljava/lang/String;

    return-object v0
.end method

.method public g()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->e:Ljava/lang/Integer;

    return-object v0
.end method

.method public h()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->f:Z

    return v0
.end method

.method public i()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->g:I

    return v0
.end method

.method public j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->h:Ljava/lang/String;

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->i:Ljava/lang/String;

    return-object v0
.end method

.method public l()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->j:I

    return v0
.end method

.method public m()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/ix;->k:Z

    return v0
.end method
