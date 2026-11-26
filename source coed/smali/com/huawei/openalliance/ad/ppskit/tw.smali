###### Class com.huawei.openalliance.ad.ppskit.tw (com.huawei.openalliance.ad.ppskit.tw)
.class public Lcom/huawei/openalliance/ad/ppskit/tw;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "PreloadWebViewProcessor"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/tw;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    return-object p0
.end method

.method private a(Ljava/util/List;Ljava/lang/String;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/kl;->bO(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2f

    const/4 p1, 0x1

    return p1

    :cond_2f
    const-string p2, ","

    invoke-virtual {p1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/util/Collections;->disjoint(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result p1

    return p1
.end method


# virtual methods
.method public a()V
    .registers 8

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v1, "PreloadWebViewProcessor"

    if-nez v0, :cond_c

    const-string v0, "contentRecord is null"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->w()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->aQ()I

    move-result v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v4

    invoke-interface {v4, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->bM(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-nez v2, :cond_38

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const-string v0, "not preload url. enablePreload: %s"

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void

    :cond_38
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->J()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v6

    if-nez v6, :cond_71

    invoke-direct {p0, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/tw;->a(Ljava/util/List;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4b

    goto :goto_71

    :cond_4b
    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/handlers/af;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/kl;

    move-result-object v2

    invoke-interface {v2, v3}, Lcom/huawei/openalliance/ad/ppskit/kl;->bN(Ljava/lang/String;)I

    move-result v2

    if-eq v2, v5, :cond_63

    if-nez v2, :cond_62

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/cf;->a(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_62

    goto :goto_63

    :cond_62
    return-void

    :cond_63
    :goto_63
    const-string v2, "preLoad"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/tw$1;

    invoke-direct {v1, p0, v0, v4}, Lcom/huawei/openalliance/ad/ppskit/tw$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/tw;Ljava/lang/String;I)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void

    :cond_71
    :goto_71
    const-string v0, "not preload url. ClickActionList not support"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tw;->c:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.tw.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.tw$1)
.class Lcom/huawei/openalliance/ad/ppskit/tw$1;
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

.field final synthetic b:I

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/tw;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/tw;Ljava/lang/String;I)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->c:Lcom/huawei/openalliance/ad/ppskit/tw;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->a:Ljava/lang/String;

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->c:Lcom/huawei/openalliance/ad/ppskit/tw;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/tw;->a(Lcom/huawei/openalliance/ad/ppskit/tw;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/views/web/c;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->a:Ljava/lang/String;

    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/tw$1;->b:I

    invoke-virtual {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/views/web/c;->a(Ljava/lang/String;I)V
    :try_end_11
    .catchall {:try_start_0 .. :try_end_11} :catchall_12

    return-void

    :catchall_12
    const-string v0, "PreloadWebViewProcessor"

    const-string v1, "preLoad fail"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
