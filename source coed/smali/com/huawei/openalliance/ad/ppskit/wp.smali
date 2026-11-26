###### Class com.huawei.openalliance.ad.ppskit.wp (com.huawei.openalliance.ad.ppskit.wp)
.class public Lcom/huawei/openalliance/ad/ppskit/wp;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/uu$a;


# static fields
.field private static final a:Ljava/lang/String; = "appsFlyer"

.field private static final b:Ljava/lang/String; = "af_engagement_type"

.field private static final c:Ljava/lang/String; = "click_to_store"

.field private static final d:Ljava/lang/String; = "click_to_download"


# instance fields
.field private e:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/wp;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    return-void
.end method

.method private b(Ljava/lang/String;)Z
    .registers 3

    const-string v0, "app"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "harmonyApp"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    const-string v0, "download"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    goto :goto_1b

    :cond_19
    const/4 p1, 0x0

    return p1

    :cond_1b
    :goto_1b
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "appsFlyer"

    if-nez v0, :cond_65

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wp;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    if-nez v0, :cond_d

    goto :goto_65

    :cond_d
    const-string v2, "click"

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v0, :cond_2b

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wp;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->i()Ljava/lang/String;

    move-result-object v0

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "event type not match %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    :cond_2b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/wp;->e:Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/EventRecord;->b()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/wp;->b(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_41

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v0, v3, v2

    const-string v0, "click destination not match app or harmonyApp or download, is %s"

    invoke-static {v1, v0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p1

    :cond_41
    const-string v0, "af_engagement_type"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_50

    const-string v0, "af key not exist"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_50
    const-string v0, "click_to_store"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-ne v3, v2, :cond_5e

    const-string v0, "af value replacement not exist"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1

    :cond_5e
    const-string v1, "click_to_download"

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_65
    :goto_65
    const-string v0, "invalid para"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method
