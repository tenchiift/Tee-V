###### Class com.huawei.openalliance.ad.ppskit.xe (com.huawei.openalliance.ad.ppskit.xe)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/xe;
.super Ljava/lang/Object;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Lcom/huawei/openalliance/ad/ppskit/xe;

.field protected c:Landroid/content/Context;

.field protected d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field protected e:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->a:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/xe;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->b:Lcom/huawei/openalliance/ad/ppskit/xe;

    return-void
.end method

.method public abstract a()Z
.end method

.method public b()Lcom/huawei/openalliance/ad/ppskit/xe;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->b:Lcom/huawei/openalliance/ad/ppskit/xe;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->a:Ljava/lang/String;

    return-void
.end method

.method public b(Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->e:Z

    return-void
.end method

.method public c()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->b:Lcom/huawei/openalliance/ad/ppskit/xe;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public d()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->a:Ljava/lang/String;

    if-nez v0, :cond_c

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/xe;->b:Lcom/huawei/openalliance/ad/ppskit/xe;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/xe;->d()Ljava/lang/String;

    move-result-object v0

    :cond_c
    return-object v0
.end method
