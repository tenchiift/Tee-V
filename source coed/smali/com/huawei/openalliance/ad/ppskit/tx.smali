###### Class com.huawei.openalliance.ad.ppskit.tx (com.huawei.openalliance.ad.ppskit.tx)
.class public Lcom/huawei/openalliance/ad/ppskit/tx;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vj;


# static fields
.field private static final f:Ljava/lang/String; = "ResponseProcessor"


# instance fields
.field protected a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;"
        }
    .end annotation
.end field

.field protected b:I

.field protected c:Lcom/huawei/openalliance/ad/ppskit/jx;

.field protected d:Lcom/huawei/openalliance/ad/ppskit/jx;

.field protected e:Landroid/content/Context;

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/huawei/openalliance/ad/ppskit/vd;

.field private j:Lcom/huawei/openalliance/ad/ppskit/vd;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;ZI)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            ">;ZI)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    if-eqz p2, :cond_b

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v0

    const/4 v0, 0x1

    aput-object v2, v3, v0

    const-string v0, "ResponseProcessor"

    const-string v1, "ResponseProcessor - content records size: %d isPreContent: %s"

    invoke-static {v0, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->a:Ljava/util/List;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->c:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object p2

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    iput p4, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->b:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/te;

    invoke-direct {p2, p1, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/te;-><init>(Landroid/content/Context;ZI)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tz;

    invoke-direct {p2, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/tz;-><init>(Landroid/content/Context;Z)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    return-void
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "_id"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "displayCount"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "displayDate"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "splashMediaPath"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "lastShowTime"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "fcCtrlDate"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "contentDownMethod"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ax()Ljava/util/List;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/f;->b(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_56

    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v2

    if-ne v1, v2, :cond_40

    goto :goto_56

    :cond_40
    const/4 v1, 0x3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v2

    if-ne v1, v2, :cond_62

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v0

    const-string v1, "tplate"

    :goto_52
    invoke-virtual {p0, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/tx;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_62

    :cond_56
    :goto_56
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->c:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v1, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/jx;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object v0

    const-string v1, "normal"

    goto :goto_52

    :cond_62
    :goto_62
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ar()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ar"

    invoke-virtual {p0, p2, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/tx;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;
    .registers 4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    :goto_9
    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/metadata/SpareCheckResult;

    move-result-object p1

    return-object p1

    :cond_e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    goto :goto_9
.end method

.method public a(JII)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 15

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "ResponseProcessor"

    const-string v2, "download contents start, preload source: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->a:Ljava/util/List;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_20

    const-string p1, "download contents, content records is empty"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    :cond_20
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v8

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v3, v2

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_65

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-nez v4, :cond_3c

    goto :goto_2d

    :cond_3c
    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_57

    const/4 v5, 0x2

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v6

    if-ne v5, v6, :cond_4b

    goto :goto_57

    :cond_4b
    const/4 v5, 0x3

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v6

    if-ne v5, v6, :cond_55

    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    goto :goto_59

    :cond_55
    move-object v5, v2

    goto :goto_59

    :cond_57
    :goto_57
    iget-object v5, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    :goto_59
    if-nez v5, :cond_5c

    goto :goto_2d

    :cond_5c
    move-wide v6, p1

    move v9, p4

    move-object v3, v5

    move v5, p3

    invoke-interface/range {v3 .. v9}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v3

    goto :goto_2d

    :cond_65
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "download contents end, showContentId:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v3, :cond_6f

    goto :goto_73

    :cond_6f
    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v2

    :goto_73
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-object v3
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 16

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    :cond_4
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_20

    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v2

    if-ne v1, v2, :cond_13

    goto :goto_20

    :cond_13
    const/4 v1, 0x3

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v2

    if-ne v1, v2, :cond_1e

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    :goto_1c
    move-object v2, v1

    goto :goto_23

    :cond_1e
    move-object v2, v0

    goto :goto_23

    :cond_20
    :goto_20
    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    goto :goto_1c

    :goto_23
    if-nez v2, :cond_26

    return-object v0

    :cond_26
    move-object v3, p1

    move v4, p2

    move-wide v5, p3

    move-object v7, p5

    move v8, p6

    invoke-interface/range {v2 .. v8}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ[BI)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    if-nez p1, :cond_32

    goto :goto_36

    :cond_32
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v0

    :goto_36
    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object v0, p2, p3

    const-string p3, "ResponseProcessor"

    const-string p4, "downloadOneContent, showContentId:%s"

    invoke-static {p3, p4, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public a(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 14

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_16

    const/4 v0, 0x2

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aV()I

    move-result v1

    if-ne v0, v1, :cond_f

    goto :goto_16

    :cond_f
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {p1, p2, p3, p4, p5}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1

    :cond_16
    :goto_16
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v1

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g()Ljava/lang/String;

    move-result-object v4

    move-object v2, p1

    move v5, p3

    move-wide v6, p4

    invoke-virtual/range {v1 .. v7}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJ)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p1

    return-object p1
.end method

.method public a()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->g:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "ResponseProcessor"

    const-string v1, "invalidContentIds is empty"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    const-string v3, "deleteInvalidContents"

    invoke-interface {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v2, v1, v3}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16

    :cond_2f
    return-void
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->b:I

    return-void
.end method

.method public a(J)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(J)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(J)V

    return-void
.end method

.method public a(JI)V
    .registers 11

    const-string v0, "download Ar contents start"

    const-string v1, "ResponseProcessor"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->a:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string p1, "download Ar contents, content records is empty"

    invoke-static {v1, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/cw;->c(Landroid/content/Context;)[B

    move-result-object v5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    move-wide v3, p1

    move v6, p3

    invoke-interface/range {v1 .. v6}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J[BI)V

    goto :goto_21

    :cond_36
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/tx;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->h:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string p1, "ResponseProcessor"

    const-string v0, "todayNoShowContentIds is empty"

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_10
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;-><init>()V

    const-string v1, "yyyy-MM-dd"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->g(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->x(Ljava/lang/String;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "fcCtrlDate"

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->h:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_31
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->c:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v3, v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->d:Lcom/huawei/openalliance/ad/ppskit/jx;

    invoke-interface {v3, v0, p1, v2}, Lcom/huawei/openalliance/ad/ppskit/jx;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_31

    :cond_48
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1b

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1b

    :cond_d
    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_1b

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/tx$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/tx$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tx;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    :cond_1b
    :goto_1b
    return-void
.end method

.method public a(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->g:Ljava/util/List;

    return-void
.end method

.method public a(Z)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/vd;->a(Z)V

    return-void
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->i:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vd;->a()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->j:Lcom/huawei/openalliance/ad/ppskit/vd;

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/vd;->a()V

    return-void
.end method

.method public b(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tx;->h:Ljava/util/List;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tx.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tx$1)
.class Lcom/huawei/openalliance/ad/ppskit/tx$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/Integer;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/tx;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tx;Ljava/lang/String;Ljava/lang/Integer;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->d:Lcom/huawei/openalliance/ad/ppskit/tx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->b:Ljava/lang/Integer;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->c:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->d:Lcom/huawei/openalliance/ad/ppskit/tx;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/tx;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/o;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/o;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->b:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tx$1;->c:Ljava/lang/String;

    invoke-interface {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/jy;->a(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
