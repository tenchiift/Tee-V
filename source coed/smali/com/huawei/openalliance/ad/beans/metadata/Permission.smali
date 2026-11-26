###### Class com.huawei.openalliance.ad.beans.metadata.Permission (com.huawei.openalliance.ad.beans.metadata.Permission)
.class public Lcom/huawei/openalliance/ad/beans/metadata/Permission;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x51a9aa817b74273dL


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
.method public Code()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Permission;->permissionLabel:Ljava/lang/String;

    return-object v0
.end method

.method public V()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/beans/metadata/Permission;->groupDesc:Ljava/lang/String;

    return-object v0
.end method
