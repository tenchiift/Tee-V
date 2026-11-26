###### Class com.huawei.openalliance.ad.ppskit.beans.metadata.Permission (com.huawei.openalliance.ad.ppskit.beans.metadata.Permission)
.class public Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;
.super Ljava/lang/Object;


# instance fields
.field private groupDesc:Ljava/lang/String;

.field private permissionLabel:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;->permissionLabel:Ljava/lang/String;

    return-object v0
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;->permissionLabel:Ljava/lang/String;

    return-void
.end method

.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;->groupDesc:Ljava/lang/String;

    return-object v0
.end method

.method public b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/beans/metadata/Permission;->groupDesc:Ljava/lang/String;

    return-void
.end method
