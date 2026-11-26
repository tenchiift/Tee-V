###### Class com.huawei.hms.ads.io (com.huawei.hms.ads.io)
.class public abstract Lcom/huawei/hms/ads/io;
.super Ljava/lang/Object;


# instance fields
.field private final B:Ljava/lang/String;

.field private final C:Ljava/lang/String;

.field protected Code:Lcom/huawei/hms/ads/ec;

.field private Z:Lcom/huawei/hms/ads/ko;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ec;Lcom/huawei/hms/ads/ko;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "min_show_time_task"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/io;->B:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "max_show_time_task"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/hms/ads/io;->C:Ljava/lang/String;

    iput-object p1, p0, Lcom/huawei/hms/ads/io;->Code:Lcom/huawei/hms/ads/ec;

    iput-object p2, p0, Lcom/huawei/hms/ads/io;->Z:Lcom/huawei/hms/ads/ko;

    return-void
.end method


# virtual methods
.method public B()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/io;->B:Ljava/lang/String;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/String;)V

    return-void
.end method

.method public Code()V
    .registers 1

    return-void
.end method

.method public Code(J)V
    .registers 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "start max show time task duration: %d"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/hms/ads/io$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/io$1;-><init>(Lcom/huawei/hms/ads/io;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/io;->C:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public I()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/io;->Z:Lcom/huawei/hms/ads/ko;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/ko;->Code()V

    :cond_7
    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

.method public V(J)V
    .registers 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "start min show time task duration: %d"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance v0, Lcom/huawei/hms/ads/io$2;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/io$2;-><init>(Lcom/huawei/hms/ads/io;)V

    iget-object v1, p0, Lcom/huawei/hms/ads/io;->B:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/huawei/openalliance/ad/utils/bd;->Code(Ljava/lang/Runnable;Ljava/lang/String;J)V

    return-void
.end method

.method public Z()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/io;->Z:Lcom/huawei/hms/ads/ko;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/huawei/hms/ads/ko;->V()V

    :cond_7
    return-void
.end method

###### Class com.huawei.hms.ads.io.AnonymousClass1 (com.huawei.hms.ads.io$1)
.class Lcom/huawei/hms/ads/io$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/io;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/io;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/io$1;->Code:Lcom/huawei/hms/ads/io;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/io$1;->Code:Lcom/huawei/hms/ads/io;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/io;->B()V

    iget-object v0, p0, Lcom/huawei/hms/ads/io$1;->Code:Lcom/huawei/hms/ads/io;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/io;->Z()V

    return-void
.end method

###### Class com.huawei.hms.ads.io.AnonymousClass2 (com.huawei.hms.ads.io$2)
.class Lcom/huawei/hms/ads/io$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/io;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/io;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/io$2;->Code:Lcom/huawei/hms/ads/io;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/io$2;->Code:Lcom/huawei/hms/ads/io;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/io;->I()V

    return-void
.end method
