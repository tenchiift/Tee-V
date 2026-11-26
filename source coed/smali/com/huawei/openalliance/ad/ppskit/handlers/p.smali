###### Class com.huawei.openalliance.ad.ppskit.handlers.p (com.huawei.openalliance.ad.ppskit.handlers.p)
.class public Lcom/huawei/openalliance/ad/ppskit/handlers/p;
.super Lcom/huawei/openalliance/ad/ppskit/handlers/d;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/jz;


# static fields
.field private static final c:Ljava/lang/String; = "ContentTemplateRecordDao"

.field private static final d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->d:[B

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/d;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/p;
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/handlers/p;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/handlers/p;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object p1

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    invoke-virtual {p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Landroid/content/ContentValues;)J

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;
    .registers 11

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->ae:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    const/4 v2, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;[Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1e

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    return-object p1

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;)V
    .registers 8

    if-nez p1, :cond_3

    return-void

    :cond_3
    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->d:[B

    monitor-enter v0

    :try_start_6
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    move-result-object v1

    if-eqz v1, :cond_38

    const-class v1, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->b:Landroid/content/Context;

    invoke-virtual {p1, v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/a;->a(Landroid/content/Context;)Landroid/content/ContentValues;

    move-result-object v2

    sget-object v3, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->ae:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;->c()Ljava/lang/String;

    move-result-object p1

    filled-new-array {v4, v5, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Landroid/content/ContentValues;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    goto :goto_3b

    :catchall_36
    move-exception p1

    goto :goto_3d

    :cond_38
    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/p;->b(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;)V

    :goto_3b
    monitor-exit v0

    return-void

    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_6 .. :try_end_3e} :catchall_36

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const/4 v1, 0x1

    aput-object p2, v0, v1

    const-string p2, "ContentTemplateRecordDao"

    const-string v1, "deleteContentById id: %s reason: %s"

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p2, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->af:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    invoke-virtual {p0, v0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    const/4 v1, 0x1

    aput-object p3, v0, v1

    const/4 v1, 0x2

    aput-object p4, v0, v1

    const-string p4, "ContentTemplateRecordDao"

    const-string v1, "deleteContentByIds ids: %s %s, reason: %s"

    invoke-static {p4, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p4, Lcom/huawei/openalliance/ad/ppskit/handlers/ah;->ae:Lcom/huawei/openalliance/ad/ppskit/handlers/ah;

    filled-new-array {p1, p2, p3}, [Ljava/lang/String;

    move-result-object p1

    const-class p2, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentTemplateRecord;

    invoke-virtual {p0, p2, p4, p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/i;->a(Ljava/lang/Class;Lcom/huawei/openalliance/ad/ppskit/handlers/ah;[Ljava/lang/String;)I

    return-void
.end method
