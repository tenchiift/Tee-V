###### Class com.huawei.openalliance.ad.ppskit.xz (com.huawei.openalliance.ad.ppskit.xz)
.class public Lcom/huawei/openalliance/ad/ppskit/xz;
.super Ljava/lang/Object;


# instance fields
.field private a:Z

.field private b:Z

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/Integer;

.field private e:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(ZZLjava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->e:Ljava/lang/Integer;

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->a:Z

    iput-boolean p2, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->b:Z

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->c:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(ZZLjava/lang/String;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->d:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(ZZLjava/lang/String;II)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/xz;-><init>(ZZLjava/lang/String;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->d:Ljava/lang/Integer;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->e:Ljava/lang/Integer;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Integer;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->e:Ljava/lang/Integer;

    return-void
.end method

.method public a()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->a:Z

    return v0
.end method

.method public b()Z
    .registers 2

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->b:Z

    return v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->c:Ljava/lang/String;

    return-object v0
.end method

.method public d()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->d:Ljava/lang/Integer;

    return-object v0
.end method

.method public e()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xz;->e:Ljava/lang/Integer;

    return-object v0
.end method
