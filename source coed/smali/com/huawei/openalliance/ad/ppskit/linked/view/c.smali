###### Class com.huawei.openalliance.ad.ppskit.linked.view.c (com.huawei.openalliance.ad.ppskit.linked.view.c)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/c;
.super Ljava/lang/Object;


# instance fields
.field protected a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801b6

    :goto_1d
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->a:Landroid/graphics/drawable/Drawable;

    goto :goto_2e

    :cond_24
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0801b4

    goto :goto_1d

    :goto_2e
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0600f5

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->b:I

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    return-object v0
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.c.a (com.huawei.openalliance.ad.ppskit.linked.view.c$a)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field protected a:Landroid/graphics/drawable/Drawable;

.field protected b:I

.field protected c:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xc

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->c:I

    return-void
.end method


# virtual methods
.method public a()Landroid/graphics/drawable/Drawable;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->a:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public a(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->b:I

    return-void
.end method

.method public a(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->a:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public b()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->b:I

    return v0
.end method

.method public b(I)V
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->c:I

    return-void
.end method

.method public c()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/c$a;->c:I

    return v0
.end method
