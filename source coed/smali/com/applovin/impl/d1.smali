###### Class com.applovin.impl.d1 (com.applovin.impl.d1)
.class public abstract Lcom/applovin/impl/d1;
.super Landroid/app/Activity;


# instance fields
.field private a:Lcom/applovin/impl/e1;

.field private b:Landroid/widget/FrameLayout;

.field private c:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/d1;)Lcom/applovin/impl/e1;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    return-object p0
.end method

.method private a(I)V
    .registers 5

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {p1, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iget-object v1, p0, Lcom/applovin/impl/d1;->b:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/applovin/impl/d1;->b:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->bringChildToFront(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/e1;Lcom/applovin/impl/c;)V
    .registers 4

    iput-object p1, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    new-instance v0, Lcom/applovin/impl/d1$a;

    invoke-direct {v0, p0, p2}, Lcom/applovin/impl/d1$a;-><init>(Lcom/applovin/impl/d1;Lcom/applovin/impl/c;)V

    invoke-virtual {p1, v0}, Lcom/applovin/impl/u2;->a(Lcom/applovin/impl/u2$a;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "MAX Creative Debugger"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    sget p1, Lcom/applovin/sdk/R$layout;->mediation_debugger_list_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    const p1, 0x1020002

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/applovin/impl/d1;->b:Landroid/widget/FrameLayout;

    sget p1, Lcom/applovin/sdk/R$id;->listView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/applovin/impl/d1;->c:Landroid/widget/ListView;

    iget-object p1, p0, Lcom/applovin/impl/d1;->b:Landroid/widget/FrameLayout;

    sget-object v0, Lcom/applovin/impl/sdk/l;->E0:Lcom/applovin/impl/sdk/l;

    invoke-static {p1, v0}, Lcom/applovin/impl/g8;->a(Landroid/view/View;Lcom/applovin/impl/sdk/l;)V

    return-void
.end method

.method public onDestroy()V
    .registers 3

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    iget-object v0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    if-eqz v0, :cond_10

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/applovin/impl/u2;->a(Lcom/applovin/impl/u2$a;)V

    iget-object v0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    invoke-virtual {v0}, Lcom/applovin/impl/e1;->g()V

    :cond_10
    return-void
.end method

.method public onStart()V
    .registers 3

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-object v0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    if-nez v0, :cond_b

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_b
    iget-object v1, p0, Lcom/applovin/impl/d1;->c:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    if-eqz v0, :cond_28

    invoke-virtual {v0}, Lcom/applovin/impl/e1;->e()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->z()Lcom/applovin/impl/f1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/f1;->g()Z

    move-result v0

    if-nez v0, :cond_28

    sget v0, Lcom/applovin/sdk/R$string;->applovin_creative_debugger_disabled_text:I

    invoke-direct {p0, v0}, Lcom/applovin/impl/d1;->a(I)V

    return-void

    :cond_28
    iget-object v0, p0, Lcom/applovin/impl/d1;->a:Lcom/applovin/impl/e1;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Lcom/applovin/impl/e1;->f()Z

    move-result v0

    if-eqz v0, :cond_37

    sget v0, Lcom/applovin/sdk/R$string;->applovin_creative_debugger_no_ads_text:I

    invoke-direct {p0, v0}, Lcom/applovin/impl/d1;->a(I)V

    :cond_37
    return-void
.end method

###### Class com.applovin.impl.d1.a (com.applovin.impl.d1$a)
.class Lcom/applovin/impl/d1$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/c;

.field final synthetic b:Lcom/applovin/impl/d1;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/d1;Lcom/applovin/impl/c;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/d1$a;->b:Lcom/applovin/impl/d1;

    iput-object p2, p0, Lcom/applovin/impl/d1$a;->a:Lcom/applovin/impl/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 5

    invoke-virtual {p1}, Lcom/applovin/impl/l2;->b()I

    move-result p2

    sget-object v0, Lcom/applovin/impl/e1$a;->a:Lcom/applovin/impl/e1$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eq p2, v0, :cond_d

    return-void

    :cond_d
    iget-object p2, p0, Lcom/applovin/impl/d1$a;->b:Lcom/applovin/impl/d1;

    iget-object v0, p0, Lcom/applovin/impl/d1$a;->a:Lcom/applovin/impl/c;

    new-instance v1, Lcom/applovin/impl/d1$a$a;

    invoke-direct {v1, p0, p1}, Lcom/applovin/impl/d1$a$a;-><init>(Lcom/applovin/impl/d1$a;Lcom/applovin/impl/l2;)V

    const-class p1, Lcom/applovin/creative/MaxCreativeDebuggerDisplayedAdActivity;

    invoke-static {p2, p1, v0, v1}, Lcom/applovin/impl/d;->a(Landroid/content/Context;Ljava/lang/Class;Lcom/applovin/impl/c;Lcom/applovin/impl/d$b;)V

    return-void
.end method

###### Class com.applovin.impl.d1.a.C0065a (com.applovin.impl.d1$a$a)
.class Lcom/applovin/impl/d1$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/l2;

.field final synthetic b:Lcom/applovin/impl/d1$a;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/d1$a;Lcom/applovin/impl/l2;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/d1$a$a;->b:Lcom/applovin/impl/d1$a;

    iput-object p2, p0, Lcom/applovin/impl/d1$a$a;->a:Lcom/applovin/impl/l2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/app/Activity;)V
    .registers 2

    check-cast p1, Lcom/applovin/creative/MaxCreativeDebuggerDisplayedAdActivity;

    invoke-virtual {p0, p1}, Lcom/applovin/impl/d1$a$a;->a(Lcom/applovin/creative/MaxCreativeDebuggerDisplayedAdActivity;)V

    return-void
.end method

.method public a(Lcom/applovin/creative/MaxCreativeDebuggerDisplayedAdActivity;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/d1$a$a;->b:Lcom/applovin/impl/d1$a;

    iget-object v0, v0, Lcom/applovin/impl/d1$a;->b:Lcom/applovin/impl/d1;

    invoke-static {v0}, Lcom/applovin/impl/d1;->a(Lcom/applovin/impl/d1;)Lcom/applovin/impl/e1;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/e1;->d()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/d1$a$a;->a:Lcom/applovin/impl/l2;

    invoke-virtual {v1}, Lcom/applovin/impl/l2;->a()I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/applovin/impl/r1;

    iget-object v1, p0, Lcom/applovin/impl/d1$a$a;->b:Lcom/applovin/impl/d1$a;

    iget-object v1, v1, Lcom/applovin/impl/d1$a;->b:Lcom/applovin/impl/d1;

    invoke-static {v1}, Lcom/applovin/impl/d1;->a(Lcom/applovin/impl/d1;)Lcom/applovin/impl/e1;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/e1;->e()Lcom/applovin/impl/sdk/l;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/applovin/impl/p1;->a(Lcom/applovin/impl/r1;Lcom/applovin/impl/sdk/l;)V

    return-void
.end method
