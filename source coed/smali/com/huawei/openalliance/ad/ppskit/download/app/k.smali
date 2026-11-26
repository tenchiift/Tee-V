###### Class com.huawei.openalliance.ad.ppskit.download.app.k (com.huawei.openalliance.ad.ppskit.download.app.k)
.class public Lcom/huawei/openalliance/ad/ppskit/download/app/k;
.super Ljava/lang/Object;


# static fields
.field static final a:Ljava/lang/String; = "AppPermissionsDialog"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Landroid/app/AlertDialog;)V
    .registers 4

    instance-of p0, p0, Landroid/app/Activity;

    if-nez p0, :cond_19

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_19

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_16

    const/16 v0, 0x7f6

    :goto_12
    invoke-virtual {p0, v0}, Landroid/view/Window;->setType(I)V

    goto :goto_19

    :cond_16
    const/16 v0, 0x7d3

    goto :goto_12

    :cond_19
    :goto_19
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "show, context:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppPermissionsDialog"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPermissions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_26

    const-string v0, "permissions is empty"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void

    :cond_26
    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void
.end method

.method public static synthetic b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 3

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void
.end method

.method private static c(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d00d9

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Landroid/app/AlertDialog;)V

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;-><init>(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/tt;

    invoke-direct {p2, p0, v1}, Lcom/huawei/openalliance/ad/ppskit/tt;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/tt$a;)V

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/tt;->a(Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;)V

    return-void
.end method

.method private static d(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ai;->a(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x0

    if-eqz p2, :cond_1e

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/download/app/k$2;

    invoke-direct {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/k$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    const p2, 0x7f130248

    invoke-virtual {v0, p2, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p2, 0x7f13024b

    :goto_1a
    invoke-virtual {v0, p2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_22

    :cond_1e
    const p2, 0x7f13024c

    goto :goto_1a

    :goto_22
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v2, 0x7f0d00a2

    invoke-virtual {p2, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    const v1, 0x7f0a0a01

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getAppName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    const/4 v6, 0x0

    aput-object v3, v5, v6

    const v3, 0x7f13028e

    invoke-virtual {v2, v3, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0a0a00

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ListView;

    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/download/app/j;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;->getPermissions()Ljava/util/List;

    move-result-object p1

    invoke-direct {v2, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/j;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    new-array v0, v4, [Ljava/lang/Object;

    aput-object p2, v0, v6

    const-string p2, "AppPermissionsDialog"

    const-string v1, "show, time:%s"

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->a(Landroid/content/Context;Landroid/app/AlertDialog;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.k.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.download.app.k$1)
.class final Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/tt$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/app/AlertDialog;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;


# direct methods
.method public constructor <init>(Landroid/app/AlertDialog;Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->a:Landroid/app/AlertDialog;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->c:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->d:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/inter/data/PermissionEntity;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;Ljava/util/List;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.k.AnonymousClass1.RunnableC01521 (com.huawei.openalliance.ad.ppskit.download.app.k$1$1)
.class Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;Ljava/util/List;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->a:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->a:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->a:Ljava/util/List;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->b:Landroid/content/Context;

    const v1, 0x7f13027f

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    :cond_1f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1$1;->b:Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;

    iget-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->b:Landroid/content/Context;

    iget-object v2, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->c:Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;

    iget-object v0, v0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$1;->d:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;

    invoke-static {v1, v2, v0}, Lcom/huawei/openalliance/ad/ppskit/download/app/k;->b(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/inter/data/AppInfo;Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.k.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.download.app.k$2)
.class final Lcom/huawei/openalliance/ad/ppskit/download/app/k$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/download/app/k$2;->a:Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;->a()V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.download.app.k.a (com.huawei.openalliance.ad.ppskit.download.app.k$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/download/app/k$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method
