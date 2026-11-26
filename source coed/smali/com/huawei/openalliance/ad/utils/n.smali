###### Class com.huawei.openalliance.ad.utils.n (com.huawei.openalliance.ad.utils.n)
.class public abstract Lcom/huawei/openalliance/ad/utils/n;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;
    .registers 4

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->V(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2f

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x16

    if-lt v0, v1, :cond_1b

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->C(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1b

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_1b
    if-lt v0, v1, :cond_26

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d2

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_26
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x103023a

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0

    :cond_2f
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static Code(Landroid/content/Context;Landroid/app/AlertDialog$Builder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;
    .registers 6

    if-eqz p2, :cond_5

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_5
    new-instance p2, Lcom/huawei/openalliance/ad/utils/n$1;

    invoke-direct {p2, p5}, Lcom/huawei/openalliance/ad/utils/n$1;-><init>(Lcom/huawei/openalliance/ad/utils/n$a;)V

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance p2, Lcom/huawei/openalliance/ad/utils/n$2;

    invoke-direct {p2, p5}, Lcom/huawei/openalliance/ad/utils/n$2;-><init>(Lcom/huawei/openalliance/ad/utils/n$a;)V

    invoke-virtual {p1, p4, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    new-instance p2, Lcom/huawei/openalliance/ad/utils/n$3;

    invoke-direct {p2, p5}, Lcom/huawei/openalliance/ad/utils/n$3;-><init>(Lcom/huawei/openalliance/ad/utils/n$a;)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    instance-of p0, p0, Landroid/app/Activity;

    if-nez p0, :cond_3a

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p0, :cond_3a

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1a

    if-lt p2, p3, :cond_37

    const/16 p2, 0x7f6

    :goto_33
    invoke-virtual {p0, p2}, Landroid/view/Window;->setType(I)V

    return-object p1

    :cond_37
    const/16 p2, 0x7d3

    goto :goto_33

    :cond_3a
    return-object p1
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;
    .registers 7

    move-object v0, p2

    move-object p2, p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    if-eqz v0, :cond_b

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    :cond_b
    invoke-static/range {p0 .. p5}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;Landroid/app/AlertDialog$Builder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-object p0
.end method

###### Class com.huawei.openalliance.ad.utils.n.AnonymousClass1 (com.huawei.openalliance.ad.utils.n$1)
.class final Lcom/huawei/openalliance/ad/utils/n$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/n$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$1;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$1;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/utils/n$a;->Code()V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.n.AnonymousClass2 (com.huawei.openalliance.ad.utils.n$2)
.class final Lcom/huawei/openalliance/ad/utils/n$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/n$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$2;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$2;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/utils/n$a;->V()V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.n.AnonymousClass3 (com.huawei.openalliance.ad.utils.n$3)
.class final Lcom/huawei/openalliance/ad/utils/n$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/n$a;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$3;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/n$3;->Code:Lcom/huawei/openalliance/ad/utils/n$a;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/utils/n$a;->V()V

    :cond_7
    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.n.a (com.huawei.openalliance.ad.utils.n$a)
.class public interface abstract Lcom/huawei/openalliance/ad/utils/n$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract Code()V
.end method

.method public abstract V()V
.end method
