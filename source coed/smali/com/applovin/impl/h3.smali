###### Class com.applovin.impl.h3 (com.applovin.impl.h3)
.class public abstract Lcom/applovin/impl/h3;
.super Lcom/applovin/impl/p3;


# instance fields
.field private a:Lcom/applovin/impl/i3;

.field private b:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Lcom/applovin/impl/p3;-><init>()V

    iget-object v0, p0, Lcom/applovin/impl/p3;->communicatorTopics:Ljava/util/List;

    const-string v1, "adapter_initialization_status"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/applovin/impl/p3;->communicatorTopics:Ljava/util/List;

    const-string v1, "network_sdk_version_updated"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/h3;)Lcom/applovin/impl/i3;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    return-object p0
.end method


# virtual methods
.method public getSdk()Lcom/applovin/impl/sdk/l;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    if-eqz v0, :cond_d

    invoke-virtual {v0}, Lcom/applovin/impl/i3;->h()Lcom/applovin/impl/g3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/g3;->o()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    return-object v0

    :cond_d
    const/4 v0, 0x0

    return-object v0
.end method

.method public initialize(Lcom/applovin/impl/g3;)V
    .registers 4

    invoke-virtual {p1}, Lcom/applovin/impl/g3;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    new-instance v0, Lcom/applovin/impl/i3;

    invoke-direct {v0, p1, p0}, Lcom/applovin/impl/i3;-><init>(Lcom/applovin/impl/g3;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    new-instance v1, Lcom/applovin/impl/h3$a;

    invoke-direct {v1, p0, p1}, Lcom/applovin/impl/h3$a;-><init>(Lcom/applovin/impl/h3;Lcom/applovin/impl/g3;)V

    invoke-virtual {v0, v1}, Lcom/applovin/impl/u2;->a(Lcom/applovin/impl/u2$a;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/applovin/impl/p3;->onCreate(Landroid/os/Bundle;)V

    sget p1, Lcom/applovin/sdk/R$layout;->mediation_debugger_list_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    sget p1, Lcom/applovin/sdk/R$id;->listView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/applovin/impl/h3;->b:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public onMessageReceived(Lcom/applovin/communicator/AppLovinCommunicatorMessage;)V
    .registers 4

    invoke-virtual {p1}, Lcom/applovin/communicator/AppLovinCommunicatorMessage;->getMessageData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "adapter_class"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    invoke-virtual {v0}, Lcom/applovin/impl/i3;->h()Lcom/applovin/impl/g3;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/g3;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    iget-object p1, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    invoke-virtual {p1}, Lcom/applovin/impl/i3;->k()V

    iget-object p1, p0, Lcom/applovin/impl/h3;->a:Lcom/applovin/impl/i3;

    invoke-virtual {p1}, Lcom/applovin/impl/u2;->c()V

    :cond_26
    return-void
.end method

###### Class com.applovin.impl.h3.a (com.applovin.impl.h3$a)
.class Lcom/applovin/impl/h3$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/u2$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/g3;

.field final synthetic b:Lcom/applovin/impl/h3;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/h3;Lcom/applovin/impl/g3;)V
    .registers 3

    iput-object p1, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    iput-object p2, p0, Lcom/applovin/impl/h3$a;->a:Lcom/applovin/impl/g3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/applovin/impl/l2;Lcom/applovin/impl/t2;)V
    .registers 6

    invoke-virtual {p1}, Lcom/applovin/impl/l2;->b()I

    move-result v0

    sget-object v1, Lcom/applovin/impl/i3$a;->e:Lcom/applovin/impl/i3$a;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ne v0, v1, :cond_6e

    iget-object v0, p0, Lcom/applovin/impl/h3$a;->a:Lcom/applovin/impl/g3;

    invoke-virtual {v0}, Lcom/applovin/impl/g3;->o()Lcom/applovin/impl/sdk/l;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/h3$a;->a:Lcom/applovin/impl/g3;

    invoke-virtual {v1}, Lcom/applovin/impl/g3;->y()Lcom/applovin/impl/g3$b;

    move-result-object v1

    iget-object v2, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-static {v2}, Lcom/applovin/impl/h3;->a(Lcom/applovin/impl/h3;)Lcom/applovin/impl/i3;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/applovin/impl/i3;->a(Lcom/applovin/impl/l2;)Z

    move-result p1

    if-eqz p1, :cond_60

    sget-object p1, Lcom/applovin/impl/g3$b;->h:Lcom/applovin/impl/g3$b;

    if-ne p1, v1, :cond_39

    iget-object p1, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->e()Lcom/applovin/impl/c;

    move-result-object p2

    new-instance v0, Lcom/applovin/impl/h3$a$a;

    invoke-direct {v0, p0}, Lcom/applovin/impl/h3$a$a;-><init>(Lcom/applovin/impl/h3$a;)V

    const-class v1, Lcom/applovin/mediation/MaxDebuggerMultiAdActivity;

    invoke-static {p1, v1, p2, v0}, Lcom/applovin/impl/d;->a(Landroid/content/Context;Ljava/lang/Class;Lcom/applovin/impl/c;Lcom/applovin/impl/d$b;)V

    return-void

    :cond_39
    sget-object p1, Lcom/applovin/impl/g3$b;->g:Lcom/applovin/impl/g3$b;

    if-ne p1, v1, :cond_52

    invoke-virtual {v0}, Lcom/applovin/impl/sdk/l;->u0()Lcom/applovin/impl/i7;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/i7;->a()V

    invoke-virtual {p2}, Lcom/applovin/impl/t2;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/applovin/impl/t2;->b()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/q7;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_52
    invoke-virtual {p2}, Lcom/applovin/impl/t2;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/applovin/impl/t2;->b()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/q7;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_60
    invoke-virtual {p2}, Lcom/applovin/impl/t2;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/applovin/impl/t2;->b()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/q7;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_6e
    invoke-virtual {p2}, Lcom/applovin/impl/t2;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/applovin/impl/t2;->b()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/applovin/impl/h3$a;->b:Lcom/applovin/impl/h3;

    invoke-static {p1, p2, v0}, Lcom/applovin/impl/q7;->a(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)V

    return-void
.end method

###### Class com.applovin.impl.h3.a.C0067a (com.applovin.impl.h3$a$a)
.class Lcom/applovin/impl/h3$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/d$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/applovin/impl/h3$a;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/h3$a;)V
    .registers 2

    iput-object p1, p0, Lcom/applovin/impl/h3$a$a;->a:Lcom/applovin/impl/h3$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic a(Landroid/app/Activity;)V
    .registers 2

    check-cast p1, Lcom/applovin/mediation/MaxDebuggerMultiAdActivity;

    invoke-virtual {p0, p1}, Lcom/applovin/impl/h3$a$a;->a(Lcom/applovin/mediation/MaxDebuggerMultiAdActivity;)V

    return-void
.end method

.method public a(Lcom/applovin/mediation/MaxDebuggerMultiAdActivity;)V
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/h3$a$a;->a:Lcom/applovin/impl/h3$a;

    iget-object v0, v0, Lcom/applovin/impl/h3$a;->a:Lcom/applovin/impl/g3;

    nop

    return-void
.end method
