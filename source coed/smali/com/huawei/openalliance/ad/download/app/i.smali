###### Class com.huawei.openalliance.ad.download.app.i (com.huawei.openalliance.ad.download.app.i)
.class Lcom/huawei/openalliance/ad/download/app/i;
.super Landroid/widget/BaseAdapter;


# static fields
.field private static final Code:I = 0x2


# instance fields
.field private I:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;",
            ">;"
        }
    .end annotation
.end field

.field private V:Landroid/content/Context;

.field private Z:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/i;->V:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/i;->Z:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 p1, 0x0

    return-object p1

    :cond_a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_b
    int-to-long v0, p1

    return-wide v0
.end method

.method public getItemViewType(I)I
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ad;->Code(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_11

    goto :goto_1e

    :cond_11
    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;->V()I

    move-result p1

    return p1

    :cond_1e
    :goto_1e
    const/4 p1, 0x0

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    iget-object v0, p0, Lcom/huawei/openalliance/ad/download/app/i;->I:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/download/app/i;->getItemViewType(I)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const-string v4, ""

    if-eqz v1, :cond_44

    if-eq v1, v2, :cond_15

    goto :goto_6e

    :cond_15
    if-nez p2, :cond_28

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/i;->Z:Landroid/view/LayoutInflater;

    sget v1, Lcom/huawei/hms/ads/base/R$layout;->hiad_permission_dialog_child_item:I

    invoke-virtual {p2, v1, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/huawei/openalliance/ad/download/app/i$a;

    invoke-direct {p3, p2}, Lcom/huawei/openalliance/ad/download/app/i$a;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_2e

    :cond_28
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/download/app/i$a;

    :goto_2e
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;->Code()Ljava/lang/String;

    move-result-object v0

    goto :goto_36

    :cond_35
    move-object v0, v4

    :goto_36
    iget-object p3, p3, Lcom/huawei/openalliance/ad/download/app/i$a;->Code:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_40

    :cond_3f
    move-object v4, v0

    :goto_40
    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_6e

    :cond_44
    if-nez p2, :cond_57

    iget-object p2, p0, Lcom/huawei/openalliance/ad/download/app/i;->Z:Landroid/view/LayoutInflater;

    sget v1, Lcom/huawei/hms/ads/base/R$layout;->hiad_permission_dialog_parent_item:I

    invoke-virtual {p2, v1, p3, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Lcom/huawei/openalliance/ad/download/app/i$b;

    invoke-direct {p3, p2}, Lcom/huawei/openalliance/ad/download/app/i$b;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_5d

    :cond_57
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/download/app/i$b;

    :goto_5d
    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/inter/data/PermissionEntity;->Code()Ljava/lang/String;

    move-result-object v0

    goto :goto_65

    :cond_64
    move-object v0, v4

    :goto_65
    iget-object p3, p3, Lcom/huawei/openalliance/ad/download/app/i$b;->Code:Landroid/widget/TextView;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3f

    goto :goto_40

    :goto_6e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    aput-object p3, v0, v3

    aput-object p1, v0, v2

    const-string p1, "AppPermissionsDialog"

    const-string p3, "getView, time:%s, position:%s"

    invoke-static {p1, p3, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return-object p2
.end method

.method public getViewTypeCount()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public isEnabled(I)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.download.app.i.a (com.huawei.openalliance.ad.download.app.i$a)
.class Lcom/huawei/openalliance/ad/download/app/i$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field Code:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/huawei/hms/ads/base/R$id;->hiad_permissions_dialog_child_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/i$a;->Code:Landroid/widget/TextView;

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.i.b (com.huawei.openalliance.ad.download.app.i$b)
.class Lcom/huawei/openalliance/ad/download/app/i$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field Code:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lcom/huawei/hms/ads/base/R$id;->hiad_permissions_dialog_parent_tv:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/i$b;->Code:Landroid/widget/TextView;

    return-void
.end method
