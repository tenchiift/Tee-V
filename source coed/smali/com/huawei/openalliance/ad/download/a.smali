###### Class com.huawei.openalliance.ad.download.a (com.huawei.openalliance.ad.download.a)
.class public Lcom/huawei/openalliance/ad/download/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;


# static fields
.field private static final Code:Ljava/lang/String; = "AppDownloadListenerRegister"

.field private static final I:Ljava/lang/String; = "outer_listener_key"

.field private static final Z:Ljava/lang/String; = "jsb_listener_key"


# instance fields
.field private V:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/download/a$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/download/a;-><init>()V

    return-void
.end method

.method public static Code()Lcom/huawei/openalliance/ad/download/a;
    .registers 1

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a$a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1, p2}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 4

    const-string v0, "outer_listener_key"

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->Code(Ljava/lang/String;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;

    if-eqz v1, :cond_a

    invoke-interface {v1, p1}, Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;->V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    goto :goto_a

    :cond_1c
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V
    .registers 4

    const-string v0, "jsb_listener_key"

    if-nez p1, :cond_a

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_a
    iget-object v1, p0, Lcom/huawei/openalliance/ad/download/a;->V:Ljava/util/Map;

    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.a.AnonymousClass1 (com.huawei.openalliance.ad.download.a$1)
.class synthetic Lcom/huawei/openalliance/ad/download/a$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.download.a.C0138a (com.huawei.openalliance.ad.download.a$a)
.class Lcom/huawei/openalliance/ad/download/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field private static Code:Lcom/huawei/openalliance/ad/download/a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/download/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/download/a;-><init>(Lcom/huawei/openalliance/ad/download/a$1;)V

    sput-object v0, Lcom/huawei/openalliance/ad/download/a$a;->Code:Lcom/huawei/openalliance/ad/download/a;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code()Lcom/huawei/openalliance/ad/download/a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/download/a$a;->Code:Lcom/huawei/openalliance/ad/download/a;

    return-object v0
.end method
