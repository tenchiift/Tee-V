###### Class com.huawei.openalliance.ad.ppskit.augreality.view.b (com.huawei.openalliance.ad.ppskit.augreality.view.b)
.class public Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "HorizontalScrollViewAdapter"


# instance fields
.field private b:Landroid/content/Context;

.field private c:Landroid/view/LayoutInflater;

.field private d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

.field private e:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;"
        }
    .end annotation
.end field

.field private g:Lcom/huawei/openalliance/ad/ppskit/ay;

.field private h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;",
            ">;",
            "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->e:Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->h:Z

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->c:Landroid/view/LayoutInflater;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->e:Ljava/util/Map;

    new-instance p1, Lcom/huawei/openalliance/ad/ppskit/ao;

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/ao;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b()V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;Z)Z
    .registers 2

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->h:Z

    return p1
.end method

.method private b()V
    .registers 4

    iget-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->h:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->h:Z

    const-string v0, "onClick"

    const-string v1, "HorizontalScrollViewAdapter"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->c()Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "ENTER DETAIL FAILED"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$2;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V

    const-wide/16 v1, 0x1f4

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/utils/dn;->a(Ljava/lang/Runnable;J)V

    return-void
.end method

.method private c()Z
    .registers 7

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->e:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/uriaction/p;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/util/Map;Z)Lcom/huawei/openalliance/ad/ppskit/xe;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->g:Lcom/huawei/openalliance/ad/ppskit/ay;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->ac()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->d:Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    const-string v5, "arAdClick"

    invoke-interface {v1, v2, v4, v5}, Lcom/huawei/openalliance/ad/ppskit/ay;->d(Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/xe;->a()Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    return v0

    :cond_22
    return v3
.end method


# virtual methods
.method public a()I
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public a(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    if-nez p2, :cond_55

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;

    const/4 v0, 0x0

    invoke-direct {p2, p0, v0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->c:Landroid/view/LayoutInflater;

    const v1, 0x7f0d00aa

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p3

    const v0, 0x7f0a09a0

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->a:Landroid/widget/ImageView;

    const v0, 0x7f0a09a1

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->b:Landroid/widget/TextView;

    const v0, 0x7f0a099e

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->c:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/s;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/aj;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/aj;->f()Z

    move-result v0

    if-eqz v0, :cond_51

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->b:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080183

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->c:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_51
    invoke-virtual {p3, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_5e

    :cond_55
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;

    move-object v3, p3

    move-object p3, p2

    move-object p2, v3

    :goto_5e
    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->a:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->c()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->b:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->c:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/a;->f()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_aa

    iget-object p1, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->c:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_aa
    iget-object p1, p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->c:Landroid/widget/TextView;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p3
.end method

.method public a(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->f:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public b(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.b.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.augreality.view.b$1)
.class Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;->a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;->a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.b.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.augreality.view.b$2)
.class Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$2;->a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$2;->a:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;->a(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;Z)Z

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.augreality.view.b.a (com.huawei.openalliance.ad.ppskit.augreality.view.b$a)
.class Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field a:Landroid/widget/ImageView;

.field b:Landroid/widget/TextView;

.field c:Landroid/widget/TextView;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;->d:Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/augreality/view/b$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/augreality/view/b;)V

    return-void
.end method
