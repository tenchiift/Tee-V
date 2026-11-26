###### Class com.huawei.openalliance.ad.ppskit.it (com.huawei.openalliance.ad.ppskit.it)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/it;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/huawei/openalliance/ad/ppskit/it$a;

.field private c:Lcom/huawei/openalliance/ad/ppskit/it;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/it;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/it;->a:Landroid/content/Context;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/it;->b:Lcom/huawei/openalliance/ad/ppskit/it$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/it$a;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_7
    return-void
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/it$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/it;->b:Lcom/huawei/openalliance/ad/ppskit/it$a;

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/it;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/it;->c:Lcom/huawei/openalliance/ad/ppskit/it;

    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/it;->b:Lcom/huawei/openalliance/ad/ppskit/it$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/it$a;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    :cond_7
    return-void
.end method

.method public b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/it;->c:Lcom/huawei/openalliance/ad/ppskit/it;

    if-eqz v0, :cond_f

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/it;->b:Lcom/huawei/openalliance/ad/ppskit/it$a;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/it$a;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/it;->c:Lcom/huawei/openalliance/ad/ppskit/it;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/it;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;J)V

    return-void

    :cond_f
    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/it;->b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.it.a (com.huawei.openalliance.ad.ppskit.it$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/it$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
.end method

.method public abstract b(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
.end method
