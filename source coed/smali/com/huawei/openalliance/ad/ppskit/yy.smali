###### Class com.huawei.openalliance.ad.ppskit.yy (com.huawei.openalliance.ad.ppskit.yy)
.class public Lcom/huawei/openalliance/ad/ppskit/yy;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/utils/ch;


# static fields
.field private static final a:Ljava/lang/String; = "AppDetailOIDL"


# instance fields
.field private final b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/yy;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/yy;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    return-object p0
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "AppDetailOIDL"

    const-string v1, "get icon failed"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .registers 5

    if-eqz p2, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/yy;->b:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x40a00000    # 5.0f

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p1, p2, v0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FF)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/yy$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/huawei/openalliance/ad/ppskit/yy$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/yy;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;)V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.yy.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.yy$1)
.class Lcom/huawei/openalliance/ad/ppskit/yy$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/graphics/drawable/Drawable;

.field final synthetic b:Landroid/graphics/drawable/Drawable;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/yy;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/yy;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->a:Landroid/graphics/drawable/Drawable;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->b:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getAppDetailView()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppIconImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardappDetailtemplate()Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailTemplateView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;->setAppIconImageDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_2a
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->a:Landroid/graphics/drawable/Drawable;

    instance-of v0, v0, Lcom/huawei/openalliance/ad/ppskit/jk;

    if-nez v0, :cond_7a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardView()Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->b:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_7a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getmInsreTemplate()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_7a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardView()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/do;->d(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_7a

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/yy$1;->c:Lcom/huawei/openalliance/ad/ppskit/yy;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/yy;->a(Lcom/huawei/openalliance/ad/ppskit/yy;)Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;

    move-result-object v1

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardView;->getRewardView()Landroid/view/ViewGroup;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_7a
    const-string v0, "AppDetailOIDL"

    const-string v1, "get icon suucess"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
