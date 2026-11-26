###### Class com.huawei.openalliance.ad.ppskit.oc (com.huawei.openalliance.ad.ppskit.oc)
.class public Lcom/huawei/openalliance/ad/ppskit/oc;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/ow;


# static fields
.field private static final a:Ljava/lang/String; = "HiAdResponseDataLogger"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    :cond_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/oc$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/huawei/openalliance/ad/ppskit/oc$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/oc;Ljava/lang/String;Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.oc.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.oc$1)
.class Lcom/huawei/openalliance/ad/ppskit/oc$1;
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

.field final synthetic b:Ljava/lang/Object;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/oc;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/oc;Ljava/lang/String;Ljava/lang/Object;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/oc$1;->c:Lcom/huawei/openalliance/ad/ppskit/oc;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/oc$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/oc$1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/oc$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/oc$1;->b:Ljava/lang/Object;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->c(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "HiAdResponseDataLogger"

    const-string v1, "upper thread name: %s response data: %s "

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method
