###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedWifiAlertPlayButton (com.huawei.openalliance.ad.ppskit.linked.view.LinkedWifiAlertPlayButton)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;
.super Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;


# instance fields
.field private d:Landroid/content/Context;

.field private e:Lcom/huawei/openalliance/ad/ppskit/linked/view/c;

.field private f:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->d:Landroid/content/Context;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->e:Lcom/huawei/openalliance/ad/ppskit/linked/view/c;

    return-void
.end method


# virtual methods
.method public getStyle()Lcom/huawei/openalliance/ad/ppskit/linked/view/c;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->e:Lcom/huawei/openalliance/ad/ppskit/linked/view/c;

    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->f:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;

    if-eqz p1, :cond_7

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;->a()V

    :cond_7
    return-void
.end method

.method public setCoverListener(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->f:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;

    return-void
.end method

.method public setText(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setTextColor(I)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/ProgressButton;->setTextColor(I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedWifiAlertPlayButton.a (com.huawei.openalliance.ad.ppskit.linked.view.LinkedWifiAlertPlayButton$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedWifiAlertPlayButton$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method
