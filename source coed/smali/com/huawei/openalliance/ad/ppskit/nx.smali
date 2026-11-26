###### Class com.huawei.openalliance.ad.ppskit.nx (com.huawei.openalliance.ad.ppskit.nx)
.class public Lcom/huawei/openalliance/ad/ppskit/nx;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ny;


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private b:Lcom/huawei/openalliance/ad/ppskit/nz;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field

.field private c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->c:Ljava/util/Map;

    return-void
.end method

.method private a(Ljava/lang/String;)Z
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(J)V

    :cond_7
    return-void
.end method

.method public a(Landroid/content/Context;JJ)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aT()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_66

    :cond_b
    cmp-long v0, p2, p4

    if-ltz v0, :cond_25

    const-string p2, "complete"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_18

    goto :goto_66

    :cond_18
    :goto_18
    iget-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->a:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-static {p1, p3, p2}, Lcom/huawei/openalliance/ad/ppskit/th;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->c:Ljava/util/Map;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_25
    const-wide/16 v0, 0x4

    div-long v0, p4, v0

    const-wide/16 v2, 0x3

    mul-long v2, v2, v0

    cmp-long v4, p2, v2

    if-lez v4, :cond_3a

    const-string p2, "thirdQuartile"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_18

    goto :goto_66

    :cond_3a
    const-wide/16 v2, 0x2

    div-long/2addr p4, v2

    cmp-long v2, p2, p4

    if-lez v2, :cond_4a

    const-string p2, "midpoint"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_18

    goto :goto_66

    :cond_4a
    cmp-long p4, p2, v0

    if-lez p4, :cond_57

    const-string p2, "firstQuartile"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_18

    goto :goto_66

    :cond_57
    const-wide/16 p4, 0x0

    cmp-long v0, p2, p4

    if-lez v0, :cond_66

    const-string p2, "start"

    invoke-direct {p0, p2}, Lcom/huawei/openalliance/ad/ppskit/nx;->a(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_66

    goto :goto_18

    :cond_66
    :goto_66
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/nz;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->b:Lcom/huawei/openalliance/ad/ppskit/nz;

    return-void
.end method

.method public f()Lcom/huawei/openalliance/ad/ppskit/nz;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/nx;->b:Lcom/huawei/openalliance/ad/ppskit/nz;

    return-object v0
.end method

.method public g()Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/nx;->f()Lcom/huawei/openalliance/ad/ppskit/nz;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dh;->a(Lcom/huawei/openalliance/ad/ppskit/nz;)[I

    move-result-object v0

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v0, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
