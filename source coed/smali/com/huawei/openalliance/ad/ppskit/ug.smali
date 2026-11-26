###### Class com.huawei.openalliance.ad.ppskit.ug (com.huawei.openalliance.ad.ppskit.ug)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/ug;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uj;


# instance fields
.field protected a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ug;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public abstract a()Ljava/lang/String;
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z
    .registers 9

    const/4 p1, 0x1

    if-nez p6, :cond_4

    return p1

    :cond_4
    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result p2

    const/4 p3, 0x0

    if-eqz p2, :cond_2a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ug;->a()Ljava/lang/String;

    move-result-object p2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object v0

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p5

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p4, v1, p3

    aput-object v0, v1, p1

    const/4 p4, 0x2

    aput-object p5, v1, p4

    const-string p4, "filterContents adType: %d contentid: %s requestType: %d"

    invoke-static {p2, p4, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2a
    invoke-virtual {p0, p6}, Lcom/huawei/openalliance/ad/ppskit/ug;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;)Z

    move-result p2

    if-eqz p2, :cond_41

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/ug;->a()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p6}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Content;->f()Ljava/lang/String;

    move-result-object p5

    new-array p1, p1, [Ljava/lang/Object;

    aput-object p5, p1, p3

    const-string p3, "contentid %s is discarded"

    invoke-static {p4, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_41
    return p2
.end method

.method public abstract b()I
.end method
