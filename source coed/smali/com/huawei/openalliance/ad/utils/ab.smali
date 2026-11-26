###### Class com.huawei.openalliance.ad.utils.ab (com.huawei.openalliance.ad.utils.ab)
.class public Lcom/huawei/openalliance/ad/utils/ab;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "KitDataUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/utils/ab$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/utils/ab$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.ab.AnonymousClass1 (com.huawei.openalliance.ad.utils.ab$1)
.class final Lcom/huawei/openalliance/ad/utils/ab$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/ab$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ab$1;->Code:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/utils/d;->S(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    const-string v0, "KitDataUtil"

    const-string v1, "prepare cached contentId"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ab$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    const-string v1, "triggerQueryCachedContent"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/ab$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ac;->Code(Landroid/content/Context;)V

    return-void
.end method
