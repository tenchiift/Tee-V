###### Class com.huawei.openalliance.ad.ppskit.handlers.am (com.huawei.openalliance.ad.ppskit.handlers.am)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/am;
.super Lcom/huawei/openalliance/ad/ppskit/handlers/d;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/kq;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/d;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/am;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/am;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/am;-><init>(Landroid/content/Context;)V

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;JJ)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "JJ)",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;",
            ">;"
        }
    .end annotation

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->C:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-static {p4, p5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;[Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public a(J)V
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->D:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-class p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    invoke-virtual {p0, p2, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object p1

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Landroid/content/ContentValues;)J

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b(Ljava/lang/String;)V

    const-class p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/UserCloseRecord;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method
