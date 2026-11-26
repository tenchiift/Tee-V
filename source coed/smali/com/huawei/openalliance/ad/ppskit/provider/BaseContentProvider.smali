###### Class com.huawei.openalliance.ad.ppskit.provider.BaseContentProvider (com.huawei.openalliance.ad.ppskit.provider.BaseContentProvider)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;
.super Landroid/content/ContentProvider;


# instance fields
.field protected volatile a:Lcom/huawei/openalliance/ad/ppskit/provider/a;

.field protected volatile b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    invoke-virtual {p0}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/provider/a$b;->b(Landroid/content/Context;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/provider/a;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->a:Lcom/huawei/openalliance/ad/ppskit/provider/a;

    return-void
.end method

.method public b()V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.provider.BaseContentProvider.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.provider.BaseContentProvider$1)
.class Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider$1;->a:Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider$1;->a:Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/provider/BaseContentProvider;->a()V

    return-void
.end method
