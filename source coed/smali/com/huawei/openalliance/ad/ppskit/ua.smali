###### Class com.huawei.openalliance.ad.ppskit.ua (com.huawei.openalliance.ad.ppskit.ua)
.class public Lcom/huawei/openalliance/ad/ppskit/ua;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/vk;


# static fields
.field private static final a:Ljava/lang/String; = "ua"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/kn;

.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ua;->c:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/aj;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/aj;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/ua;->b:Lcom/huawei/openalliance/ad/ppskit/kn;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;
    .registers 3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/ua;->b:Lcom/huawei/openalliance/ad/ppskit/kn;

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/kn;->a(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;

    move-result-object p1

    return-object p1
.end method

.method public a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_26

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_26

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tr;->a(Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Template;)Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;

    move-result-object v0

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/ua;->b:Lcom/huawei/openalliance/ad/ppskit/kn;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/kn;->a(Lcom/huawei/openalliance/ad/ppskit/db/bean/TemplateRecord;)V

    goto :goto_d

    :cond_25
    return-void

    :cond_26
    :goto_26
    sget-object p1, Lcom/huawei/openalliance/ad/ppskit/ua;->a:Ljava/lang/String;

    const-string v0, "templates is empty, don\'t need to save"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
