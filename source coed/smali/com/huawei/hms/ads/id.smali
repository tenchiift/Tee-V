###### Class com.huawei.hms.ads.id (com.huawei.hms.ads.id)
.class public Lcom/huawei/hms/ads/id;
.super Lcom/huawei/hms/ads/io;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/hms/ads/io;-><init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V

    return-void
.end method


# virtual methods
.method public V()V
    .registers 5

    new-instance v0, Lcom/huawei/hms/ads/id$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/id$1;-><init>(Lcom/huawei/hms/ads/id;)V

    const-wide/16 v1, 0x12c

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    new-instance v2, Lcom/huawei/hms/ads/id$2;

    invoke-direct {v2, p0}, Lcom/huawei/hms/ads/id$2;-><init>(Lcom/huawei/hms/ads/id;)V

    const/16 v3, 0x7d0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/huawei/openalliance/ad/utils/az;->Code(Ljava/util/concurrent/Callable;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1}, Lcom/huawei/hms/ads/io;->V(J)V

    int-to-long v0, v2

    invoke-virtual {p0, v0, v1}, Lcom/huawei/hms/ads/io;->Code(J)V

    return-void
.end method

###### Class com.huawei.hms.ads.id.AnonymousClass1 (com.huawei.hms.ads.id$1)
.class Lcom/huawei/hms/ads/id$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/id;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/id;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/id$1;->Code:Lcom/huawei/hms/ads/id;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/Long;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/id$1;->Code:Lcom/huawei/hms/ads/id;

    iget-object v0, v0, Lcom/huawei/hms/ads/io;->Code:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->b()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/id$1;->Code()Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.hms.ads.id.AnonymousClass2 (com.huawei.hms.ads.id$2)
.class Lcom/huawei/hms/ads/id$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/id;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/id;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/id$2;->Code:Lcom/huawei/hms/ads/id;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Ljava/lang/Integer;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/id$2;->Code:Lcom/huawei/hms/ads/id;

    iget-object v0, v0, Lcom/huawei/hms/ads/io;->Code:Lcom/huawei/hms/ads/ec;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/ec;->a()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/hms/ads/id$2;->Code()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method
