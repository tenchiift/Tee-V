###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource (com.huawei.openalliance.ad.ppskit.beans.metadata.AdSource)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x1d0bdd4L


# instance fields
.field private displayPosition:I

.field private dspLogo:Ljava/lang/String;

.field private dspName:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)Z

    move-result v2

    if-eqz v2, :cond_c

    return-object v0

    :cond_1f
    return-object v1
.end method

.method private static a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)Z
    .registers 2

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->c()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_a

    return v0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Ljava/util/List;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;",
            ">;)",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;"
        }
    .end annotation

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return-object v1

    :cond_8
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)Z

    move-result v2

    if-eqz v2, :cond_c

    return-object v0

    :cond_1f
    return-object v1
.end method

.method private static b(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;)Z
    .registers 2

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->c()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->dspName:Ljava/lang/String;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->displayPosition:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->dspName:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->dspLogo:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->dspLogo:Ljava/lang/String;

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/AdSource;->displayPosition:I

    return v0
.end method
