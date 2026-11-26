###### Class com.huawei.hms.ads.ax (com.huawei.hms.ads.ax)
.class public abstract Lcom/huawei/hms/ads/ax;
.super Lcom/huawei/hms/ads/as;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbOnDownloadChange"


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/as;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public V()Lcom/huawei/hms/ads/ax$a;
    .registers 2

    invoke-static {}, Lcom/huawei/hms/ads/ax$b;->Code()Lcom/huawei/hms/ads/ax$a;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.ax.a (com.huawei.hms.ads.ax$a)
.class public Lcom/huawei/hms/ads/ax$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private B:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private C:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private Code:Ljava/lang/String;

.field private F:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private I:Ljava/lang/String;

.field private S:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private V:Ljava/lang/String;

.field private Z:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/hms/ads/ax$c;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ax$c;-><init>(I)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ax$a;->B:Ljava/util/Map;

    new-instance v0, Lcom/huawei/hms/ads/ax$c;

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ax$c;-><init>(I)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    new-instance v0, Lcom/huawei/hms/ads/ax$c;

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ax$c;-><init>(I)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ax$a;->S:Ljava/util/Map;

    new-instance v0, Lcom/huawei/hms/ads/ax$c;

    invoke-direct {v0, v1}, Lcom/huawei/hms/ads/ax$c;-><init>(I)V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/ax$a;->F:Ljava/util/Map;

    const-string v0, "jsb"

    const-string v1, "DownloadListener init"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 10

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->B:Ljava/util/Map;

    if-eqz v0, :cond_7e

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_7e

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->B:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    if-eqz v1, :cond_14

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    const/16 v3, 0x3e8

    const/4 v4, 0x0

    if-eqz v1, :cond_41

    iget-object v5, p0, Lcom/huawei/hms/ads/ax$a;->Code:Ljava/lang/String;

    new-instance v6, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    invoke-direct {v6, p2, p1}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/k;)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v5, v3, v6, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    :cond_41
    sget-object v1, Lcom/huawei/openalliance/ad/download/app/k;->F:Lcom/huawei/openalliance/ad/download/app/k;

    if-ne p1, v1, :cond_14

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v1

    iget-object v5, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    if-eqz v5, :cond_14

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    if-lez v5, :cond_14

    iget-object v5, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eqz v5, :cond_14

    if-eqz v1, :cond_66

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result v1

    goto :goto_67

    :cond_66
    const/4 v1, 0x0

    :goto_67
    iget-object v5, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v5, p0, Lcom/huawei/hms/ads/ax$a;->V:Ljava/lang/String;

    new-instance v6, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    invoke-direct {v6, p2, v1}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V

    invoke-static {v6}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v5, v3, v1, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    goto :goto_14

    :cond_7e
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 8

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "JsbOnDownloadChange"

    const-string v1, "onAppOpen with appInfo"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->S:Ljava/util/Map;

    if-eqz v0, :cond_43

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_43

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->S:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    if-eqz v1, :cond_21

    iget-object v2, p0, Lcom/huawei/hms/ads/ax$a;->I:Ljava/lang/String;

    new-instance v3, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    sget-object v4, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {v3, p1, v4}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/k;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    invoke-static {v1, v2, v5, v3, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    goto :goto_21

    :cond_43
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V
    .registers 9

    invoke-static {}, Lcom/huawei/openalliance/ad/download/app/g;->I()Lcom/huawei/openalliance/ad/download/app/g;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/download/app/g;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-static {v0}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/download/app/k;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/huawei/hms/ads/ax$a;->Code(Lcom/huawei/openalliance/ad/download/app/k;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_11
    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    if-eqz v0, :cond_43

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_43

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/ax$a;->V:Ljava/lang/String;

    new-instance v3, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    invoke-direct {v3, p1, p2}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    invoke-static {v1, v2, v5, v3, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    goto :goto_25

    :cond_43
    return-void
.end method

.method public Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->B:Ljava/util/Map;

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/huawei/hms/ads/ax$a;->Code:Ljava/lang/String;

    return-void
.end method

.method public Code(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public I(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->S:Ljava/util/Map;

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/huawei/hms/ads/ax$a;->I:Ljava/lang/String;

    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 8

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->F:Ljava/util/Map;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ai;->Code(Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_35

    :cond_9
    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->F:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    if-eqz v1, :cond_13

    iget-object v2, p0, Lcom/huawei/hms/ads/ax$a;->Z:Ljava/lang/String;

    new-instance v3, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;

    sget-object v4, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    invoke-direct {v3, p1, v4}, Lcom/huawei/hms/ads/jsb/inner/data/AppDownloadInfo;-><init>(Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/k;)V

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/aa;->V(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x3e8

    invoke-static {v1, v2, v5, v3, v4}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    goto :goto_13

    :cond_35
    :goto_35
    return-void
.end method

.method public V(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->C:Ljava/util/Map;

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/huawei/hms/ads/ax$a;->V:Ljava/lang/String;

    return-void
.end method

.method public Z(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/hms/ads/ax$a;->F:Ljava/util/Map;

    invoke-interface {v0, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p2, p0, Lcom/huawei/hms/ads/ax$a;->Z:Ljava/lang/String;

    return-void
.end method

###### Class com.huawei.hms.ads.ax.b (com.huawei.hms.ads.ax$b)
.class Lcom/huawei/hms/ads/ax$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# static fields
.field private static Code:Lcom/huawei/hms/ads/ax$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/huawei/hms/ads/ax$a;

    invoke-direct {v0}, Lcom/huawei/hms/ads/ax$a;-><init>()V

    sput-object v0, Lcom/huawei/hms/ads/ax$b;->Code:Lcom/huawei/hms/ads/ax$a;

    const-string v0, "JsbOnDownloadChange"

    const-string v1, "register global Jsb app download Listener."

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/download/a;->Code()Lcom/huawei/openalliance/ad/download/a;

    move-result-object v0

    sget-object v1, Lcom/huawei/hms/ads/ax$b;->Code:Lcom/huawei/hms/ads/ax$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/download/a;->V(Lcom/huawei/openalliance/ad/inter/listeners/AppDownloadListener;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic Code()Lcom/huawei/hms/ads/ax$a;
    .registers 1

    sget-object v0, Lcom/huawei/hms/ads/ax$b;->Code:Lcom/huawei/hms/ads/ax$a;

    return-object v0
.end method

###### Class com.huawei.hms.ads.ax.c (com.huawei.hms.ads.ax$c)
.class Lcom/huawei/hms/ads/ax$c;
.super Ljava/util/LinkedHashMap;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final Code:J = 0x70f55202acbc586fL


# instance fields
.field private final V:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    iput p1, p0, Lcom/huawei/hms/ads/ax$c;->V:I

    return-void
.end method


# virtual methods
.method public removeEldestEntry(Ljava/util/Map$Entry;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/AbstractMap;->size()I

    move-result p1

    iget v0, p0, Lcom/huawei/hms/ads/ax$c;->V:I

    if-le p1, v0, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method
