###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageWebBlackList (com.huawei.openalliance.ad.ppskit.beans.metadata.LandpageWebBlackList)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final ALLOW:Ljava/lang/String; = "-1"

.field private static final REJECT:Ljava/lang/String; = "-2"

.field private static final TAG:Ljava/lang/String; = "LandpageWebBlackList"

.field private static final serialVersionUID:J = -0x16650d8f59f6220cL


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

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "-1"

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public a()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    if-nez v0, :cond_a

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 6

    const-string v0, "-1"

    const-string v1, "-2"

    :try_start_4
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_58

    :cond_b
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;

    return-void

    :catchall_14
    move-exception p1

    goto :goto_59

    :cond_16
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;

    return-void

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    if-nez v0, :cond_2a

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    if-lez v0, :cond_4d

    const/4 v1, 0x0

    :goto_39
    if-ge v1, v0, :cond_4d

    aget-object v2, p1, v1

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4a

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    aget-object v3, p1, v1

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_4d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result p1

    if-lez p1, :cond_58

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;
    :try_end_58
    .catchall {:try_start_4 .. :try_end_58} :catchall_14

    :cond_58
    :goto_58
    return-void

    :goto_59
    const-string v0, "LandpageWebBlackList"

    const-string v1, "fromString:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public b(Ljava/lang/String;)Z
    .registers 7

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const-string v0, "-1"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    return v1

    :cond_13
    const-string v0, "-2"

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->type:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_1f

    return v2

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/LandpageWebBlackList;->packageList:Ljava/util/Set;

    if-nez v0, :cond_24

    return v1

    :cond_24
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_28

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_28

    return v2

    :cond_41
    return v1
.end method
