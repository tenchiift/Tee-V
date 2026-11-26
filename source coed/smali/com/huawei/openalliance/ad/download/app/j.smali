###### Class com.huawei.openalliance.ad.download.app.j (com.huawei.openalliance.ad.download.app.j)
.class public Lcom/huawei/openalliance/ad/download/app/j;
.super Ljava/lang/Object;


# static fields
.field static final Code:Ljava/lang/String; = "AppPermissionsDialog"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/download/app/j;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/j$a;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/download/app/j$a;)V
    .registers 12

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "show, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppPermissionsDialog"

    invoke-static {v1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x0

    if-eqz p2, :cond_2f

    sget v3, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_accept:I

    new-instance v4, Lcom/huawei/openalliance/ad/download/app/j$1;

    invoke-direct {v4, p2}, Lcom/huawei/openalliance/ad/download/app/j$1;-><init>(Lcom/huawei/openalliance/ad/download/app/j$a;)V

    invoke-virtual {v0, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    sget p2, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_cancel:I

    :goto_2b
    invoke-virtual {v0, p2, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_32

    :cond_2f
    sget p2, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_close:I

    goto :goto_2b

    :goto_32
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v3, Lcom/huawei/hms/ads/base/R$layout;->hiad_permission_dialog_cotent:I

    invoke-virtual {p2, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    sget v2, Lcom/huawei/hms/ads/base/R$id;->hiad_permissions_dialog_content_title_tv:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/huawei/hms/ads/base/R$string;->hiad_permission_dialog_title:I

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    const/4 v8, 0x0

    aput-object v5, v7, v8

    invoke-virtual {v3, v4, v7}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget v2, Lcom/huawei/hms/ads/base/R$id;->hiad_permissions_dialog_content_lv:I

    invoke-virtual {p2, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ListView;

    new-instance v3, Lcom/huawei/openalliance/ad/download/app/i;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->b()Ljava/util/List;

    move-result-object p1

    invoke-direct {v3, p0, p1}, Lcom/huawei/openalliance/ad/download/app/i;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    instance-of p0, p0, Landroid/app/Activity;

    if-nez p0, :cond_8f

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_8f

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_8c

    const/16 p2, 0x7f6

    :goto_88
    invoke-virtual {p0, p2}, Landroid/view/Window;->setType(I)V

    goto :goto_8f

    :cond_8c
    const/16 p2, 0x7d3

    goto :goto_88

    :cond_8f
    :goto_8f
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    new-array p2, v6, [Ljava/lang/Object;

    aput-object p0, p2, v8

    const-string p0, "show, time:%s"

    invoke-static {v1, p0, p2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.j.AnonymousClass1 (com.huawei.openalliance.ad.download.app.j$1)
.class final Lcom/huawei/openalliance/ad/download/app/j$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/download/app/j$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/download/app/j$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/download/app/j$1;->Code:Lcom/huawei/openalliance/ad/download/app/j$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/download/app/j$1;->Code:Lcom/huawei/openalliance/ad/download/app/j$a;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/download/app/j$a;->Code()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.download.app.j.a (com.huawei.openalliance.ad.download.app.j$a)
.class public interface abstract Lcom/huawei/openalliance/ad/download/app/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method
