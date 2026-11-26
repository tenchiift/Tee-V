###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.ExSplashCacheBlockList (com.huawei.openalliance.ad.ppskit.beans.metadata.ExSplashCacheBlockList)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final TAG:Ljava/lang/String; = "ExSplashCacheBlockList"

.field private static final serialVersionUID:J = -0x16635900a4782267L


# instance fields
.field private packageList:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)V
    .registers 6

    :try_start_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_38

    :cond_7
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    if-nez v0, :cond_15

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    goto :goto_15

    :catchall_13
    move-exception p1

    goto :goto_39

    :cond_15
    :goto_15
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    if-lez v0, :cond_38

    const/4 v1, 0x0

    :goto_24
    if-ge v1, v0, :cond_38

    aget-object v2, p1, v1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_35

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    aget-object v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_35
    .catchall {:try_start_0 .. :try_end_35} :catchall_13

    :cond_35
    add-int/lit8 v1, v1, 0x1

    goto :goto_24

    :cond_38
    :goto_38
    return-void

    :goto_39
    const-string v0, "ExSplashCacheBlockList"

    const-string v1, "updateConfig:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .registers 6

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3c

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/ExSplashCacheBlockList;->packageList:Ljava/util/Set;

    if-nez v0, :cond_c

    goto :goto_3c

    :cond_c
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_10

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    const/4 v1, 0x1

    :cond_29
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "check result:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ExSplashCacheBlockList"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    :goto_3c
    return v1
.end method
