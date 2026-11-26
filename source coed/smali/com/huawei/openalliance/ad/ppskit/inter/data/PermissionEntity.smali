###### Class com.huawei.openalliance.ad.ppskit.inter.data.PermissionEntity (com.huawei.openalliance.ad.ppskit.inter.data.PermissionEntity)
.class public Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = -0x19557bbc4ff0023dL


# instance fields
.field private name:Ljava/lang/String;

.field private type:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->name:Ljava/lang/String;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->type:I

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->type:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->name:Ljava/lang/String;

    return-void
.end method

.method public getName()Ljava/lang/String;
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getType()I
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/ppskit/annotations/OuterVisible;
    .end annotation

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;->type:I

    return v0
.end method
