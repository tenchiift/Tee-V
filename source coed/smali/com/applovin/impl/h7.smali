###### Class com.applovin.impl.h7 (com.applovin.impl.h7)
.class public abstract Lcom/applovin/impl/h7;
.super Lcom/applovin/impl/p3;


# instance fields
.field private a:Lcom/applovin/impl/sdk/l;

.field private b:Ljava/util/List;

.field private c:Lcom/applovin/impl/u2;

.field private d:Ljava/util/List;

.field private e:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/applovin/impl/p3;-><init>()V

    iget-object v0, p0, Lcom/applovin/impl/p3;->communicatorTopics:Ljava/util/List;

    const-string v1, "network_sdk_version_updated"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/h7;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/h7;->d:Ljava/util/List;

    return-object p0
.end method

.method private a(Ljava/util/List;)Ljava/util/List;
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/applovin/impl/g3;

    new-instance v2, Lcom/applovin/impl/h7$c;

    invoke-direct {v2, p0, v1, p0, v1}, Lcom/applovin/impl/h7$c;-><init>(Lcom/applovin/impl/h7;Lcom/applovin/impl/g3;Landroid/content/Context;Lcom/applovin/impl/g3;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_22
    return-object v0
.end method

.method public static synthetic b(Lcom/applovin/impl/h7;)Lcom/applovin/impl/u2;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/h7;->c:Lcom/applovin/impl/u2;

    return-object p0
.end method

.method public static synthetic c(Lcom/applovin/impl/h7;)Lcom/applovin/impl/sdk/l;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/h7;->a:Lcom/applovin/impl/sdk/l;

    return-object p0
.end method


# virtual methods
.method public getSdk()Lcom/applovin/impl/sdk/l;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/h7;->a:Lcom/applovin/impl/sdk/l;

    return-object v0
.end method

.method public initialize(Ljava/util/List;Lcom/applovin/impl/sdk/l;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/applovin/impl/g3;",
            ">;",
            "Lcom/applovin/impl/sdk/l;",
            ")V"
        }
    .end annotation

    iput-object p2, p0, Lcom/applovin/impl/h7;->a:Lcom/applovin/impl/sdk/l;

    iput-object p1, p0, Lcom/applovin/impl/h7;->b:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/applovin/impl/h7;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/applovin/impl/h7;->d:Ljava/util/List;

    new-instance v0, Lcom/applovin/impl/h7$a;

    invoke-direct {v0, p0, p0, p1}, Lcom/applovin/impl/h7$a;-><init>(Lcom/applovin/impl/h7;Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Lcom/applovin/impl/h7;->c:Lcom/applovin/impl/u2;

    new-instance v1, Lcom/applovin/impl/h7$b;

    invoke-direct {v1, p0, p1, p2}, Lcom/applovin/impl/h7$b;-><init>(Lcom/applovin/impl/h7;Ljava/util/List;Lcom/applovin/impl/sdk/l;)V

    invoke-virtual {v0, v1}, Lcom/applovin/impl/u2;->a(Lcom/applovin/impl/u2$a;)V

    iget-object p1, p0, Lcom/applovin/impl/h7;->c:Lcom/applovin/impl/u2;

    invoke-virtual {p1}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/applovin/impl/p3;->onCreate(Landroid/os/Bundle;)V

    const-string p1, "Select Test Mode Network"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    sget p1, Lcom/applovin/sdk/R$layout;->mediation_debugger_list_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    sget p1, Lcom/applovin/sdk/R$id;->listView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/applovin/impl/h7;->e:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/applovin/impl/h7;->c:Lcom/applovin/impl/u2;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public onMessageReceived(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V
    .registers 2

    iget-object p1, p0, Lcom/applovin/impl/h7;->b:Ljava/util/List;

    invoke-direct {p0, p1}, Lcom/applovin/impl/h7;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/h7;->d:Ljava/util/List;

    iget-object p1, p0, Lcom/applovin/impl/h7;->c:Lcom/applovin/impl/u2;

    invoke-virtual {p1}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void
.end method

###### Class com.applovin.impl.h7.a (com.applovin.impl.h7$a)
.class Lcom/applovin/impl/h7$a;
.super Lcom/applovin/impl/u2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic e:Ljava/util/List;

.field final synthetic f:Lcom/applovin/impl/h7;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/h7;Landroid/content/Context;Ljava/util/List;)V
    .registers 4

    iput-object p1, p0, Lcom/applovin/impl/h7$a;->f:Lcom/applovin/impl/h7;

    iput-object p3, p0, Lcom/applovin/impl/h7$a;->e:Ljava/util/List;

    invoke-direct {p0, p2}, Lcom/applovin/impl/u2;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/applovin/impl/t2;
    .registers 3

    new-instance v0, Lcom/applovin/impl/t2$b;

    sget-object v1, Lcom/applovin/impl/t2$c;->c:Lcom/applovin/impl/t2$c;

    invoke-direct {v0, v1}, Lcom/applovin/impl/t2$b;-><init>(Lcom/applovin/impl/t2$c;)V

    const-string v1, "Select a network to load test ads using your MAX ad unit configuration. Once enabled, this functionality will reset on the next app session."

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v0

    return-object v0
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public c(I)Ljava/util/List;
    .registers 2

    iget-object p1, p0, Lcom/applovin/impl/h7$a;->f:Lcom/applovin/impl/h7;

    invoke-static {p1}, Lcom/applovin/impl/h7;->a(Lcom/applovin/impl/h7;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public d(I)I
    .registers 2

    iget-object p1, p0, Lcom/applovin/impl/h7$a;->e:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public e(I)Lcom/applovin/impl/t2;
    .registers 3

    new-instance p1, Lcom/applovin/impl/x4;

    const-string v0, "TEST MODE NETWORKS"

    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

###### Class com.applovin.impl.h7.b (com.applovin.impl.h7$b)
.class Lcom/applovin/impl/h7$b;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Lcom/applovin/impl/sdk/l;

.field final synthetic c:Lcom/applovin/impl/h7;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/h7;Ljava/util/List;Lcom/applovin/impl/sdk/l;)V
    .registers 4

    iput-object p1, p0, Lcom/applovin/impl/h7$b;->c:Lcom/applovin/impl/h7;

    iput-object p2, p0, Lcom/applovin/impl/h7$b;->a:Ljava/util/List;

    iput-object p3, p0, Lcom/applovin/impl/h7$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 3

    iget-object p2, p0, Lcom/applovin/impl/h7$b;->a:Ljava/util/List;

    invoke-virtual {p1}, Lcom/applovin/impl/l2;->a()I

    move-result p1

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/applovin/impl/g3;

    invoke-virtual {p1}, Lcom/applovin/impl/g3;->u()Ljava/util/List;

    move-result-object p1

    iget-object p2, p0, Lcom/applovin/impl/h7$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/impl/i7;->b()Ljava/util/List;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2b

    iget-object p1, p0, Lcom/applovin/impl/h7$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/applovin/impl/i7;->a(Ljava/util/List;)V

    goto :goto_34

    :cond_2b
    iget-object p2, p0, Lcom/applovin/impl/h7$b;->b:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/applovin/impl/i7;->a(Ljava/util/List;)V

    :goto_34
    iget-object p1, p0, Lcom/applovin/impl/h7$b;->c:Lcom/applovin/impl/h7;

    invoke-static {p1}, Lcom/applovin/impl/h7;->b(Lcom/applovin/impl/h7;)Lcom/applovin/impl/u2;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void
.end method

###### Class com.applovin.impl.h7.c (com.applovin.impl.h7$c)
.class Lcom/applovin/impl/h7$c;
.super Lcom/applovin/impl/b4;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic p:Lcom/applovin/impl/g3;

.field final synthetic q:Lcom/applovin/impl/h7;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/h7;Lcom/applovin/impl/g3;Landroid/content/Context;Lcom/applovin/impl/g3;)V
    .registers 5

    iput-object p1, p0, Lcom/applovin/impl/h7$c;->q:Lcom/applovin/impl/h7;

    iput-object p4, p0, Lcom/applovin/impl/h7$c;->p:Lcom/applovin/impl/g3;

    invoke-direct {p0, p2, p3}, Lcom/applovin/impl/b4;-><init>(Lcom/applovin/impl/g3;Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public d()I
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/h7$c;->p:Lcom/applovin/impl/g3;

    invoke-virtual {v0}, Lcom/applovin/impl/g3;->u()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/h7$c;->q:Lcom/applovin/impl/h7;

    invoke-static {v1}, Lcom/applovin/impl/h7;->c(Lcom/applovin/impl/h7;)Lcom/applovin/impl/sdk/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/i7;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    sget v0, Lcom/applovin/sdk/R$drawable;->applovin_ic_check_mark_borderless:I

    return v0

    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method public e()I
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/h7$c;->p:Lcom/applovin/impl/g3;

    invoke-virtual {v0}, Lcom/applovin/impl/g3;->u()Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/h7$c;->q:Lcom/applovin/impl/h7;

    invoke-static {v1}, Lcom/applovin/impl/h7;->c(Lcom/applovin/impl/h7;)Lcom/applovin/impl/sdk/l;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/i7;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const v0, -0xffff01

    return v0

    :cond_1e
    invoke-super {p0}, Lcom/applovin/impl/b4;->e()I

    move-result v0

    return v0
.end method

.method public k()Landroid/text/SpannedString;
    .registers 5

    invoke-virtual {p0}, Lcom/applovin/impl/b4;->o()Z

    move-result v0

    if-eqz v0, :cond_9

    const/high16 v0, -0x1000000

    goto :goto_c

    :cond_9
    const v0, -0x777778

    :goto_c
    iget-object v1, p0, Lcom/applovin/impl/h7$c;->p:Lcom/applovin/impl/g3;

    invoke-virtual {v1}, Lcom/applovin/impl/g3;->g()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x12

    const/4 v3, 0x1

    invoke-static {v1, v0, v2, v3}, Lcom/applovin/impl/sdk/utils/StringUtils;->createSpannedString(Ljava/lang/String;III)Landroid/text/SpannedString;

    move-result-object v0

    return-object v0
.end method
