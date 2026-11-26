###### Class com.applovin.impl.z6 (com.applovin.impl.z6)
.class public abstract Lcom/applovin/impl/z6;
.super Lcom/applovin/impl/p3;


# instance fields
.field private a:Lcom/applovin/impl/sdk/l;

.field private b:Lcom/applovin/impl/u2;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/p3;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/t2;
    .registers 4

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getSdk()Lcom/applovin/impl/sdk/l;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/z6;->a:Lcom/applovin/impl/sdk/l;

    return-object v0
.end method

.method public initialize(Ljava/util/List;Lcom/applovin/impl/sdk/l;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/applovin/impl/d7;",
            ">;",
            "Lcom/applovin/impl/sdk/l;",
            ")V"
        }
    .end annotation

    iput-object p2, p0, Lcom/applovin/impl/z6;->a:Lcom/applovin/impl/sdk/l;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Lcom/applovin/impl/q0;->b()Lcom/applovin/impl/q0$a;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/applovin/impl/q0$a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->t0()Lcom/applovin/impl/c7;

    move-result-object p2

    invoke-virtual {p2}, Lcom/applovin/impl/c7;->b()Z

    move-result v5

    if-nez v5, :cond_27

    const-string p2, "Has User Consent"

    invoke-direct {p0, p2, v0}, Lcom/applovin/impl/z6;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/t2;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_27
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2b
    :goto_2b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_83

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/applovin/impl/d7;

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->a()Ljava/lang/Boolean;

    move-result-object v1

    if-eqz v1, :cond_6d

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->f()Lcom/applovin/impl/d7$a;

    move-result-object v2

    sget-object v6, Lcom/applovin/impl/d7$a;->a:Lcom/applovin/impl/d7$a;

    if-ne v2, v6, :cond_55

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->b()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lcom/applovin/impl/z6;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/t2;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_55
    invoke-virtual {p2}, Lcom/applovin/impl/d7;->f()Lcom/applovin/impl/d7$a;

    move-result-object v2

    sget-object v6, Lcom/applovin/impl/d7$a;->b:Lcom/applovin/impl/d7$a;

    if-ne v2, v6, :cond_2b

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->b()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lcom/applovin/impl/z6;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/t2;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_6d
    if-eqz v5, :cond_2b

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->f()Lcom/applovin/impl/d7$a;

    move-result-object v1

    sget-object v2, Lcom/applovin/impl/d7$a;->b:Lcom/applovin/impl/d7$a;

    if-ne v1, v2, :cond_2b

    invoke-virtual {p2}, Lcom/applovin/impl/d7;->b()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, v0}, Lcom/applovin/impl/z6;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/applovin/impl/t2;

    move-result-object p2

    invoke-virtual {v4, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2b

    :cond_83
    new-instance v0, Lcom/applovin/impl/z6$a;

    move-object v2, p0

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/applovin/impl/z6$a;-><init>(Lcom/applovin/impl/z6;Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;Z)V

    iput-object v0, v1, Lcom/applovin/impl/z6;->b:Lcom/applovin/impl/u2;

    invoke-virtual {v0}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Lcom/applovin/impl/p3;->onCreate(Landroid/os/Bundle;)V

    sget p1, Lcom/applovin/sdk/R$layout;->mediation_debugger_list_view:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(I)V

    const-string p1, "Network Consent Statuses"

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTitle(Ljava/lang/CharSequence;)V

    sget p1, Lcom/applovin/sdk/R$id;->listView:I

    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iget-object v0, p0, Lcom/applovin/impl/z6;->b:Lcom/applovin/impl/u2;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

###### Class com.applovin.impl.z6.a (com.applovin.impl.z6$a)
.class Lcom/applovin/impl/z6$a;
.super Lcom/applovin/impl/u2;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic e:Ljava/util/ArrayList;

.field final synthetic f:Ljava/util/ArrayList;

.field final synthetic g:Z

.field final synthetic h:Lcom/applovin/impl/z6;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/z6;Landroid/content/Context;Ljava/util/ArrayList;Ljava/util/ArrayList;Z)V
    .registers 6

    iput-object p1, p0, Lcom/applovin/impl/z6$a;->h:Lcom/applovin/impl/z6;

    iput-object p3, p0, Lcom/applovin/impl/z6$a;->e:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/applovin/impl/z6$a;->f:Ljava/util/ArrayList;

    iput-boolean p5, p0, Lcom/applovin/impl/z6$a;->g:Z

    invoke-direct {p0, p2}, Lcom/applovin/impl/u2;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public b()I
    .registers 2

    invoke-static {}, Lcom/applovin/impl/z6$b;->values()[Lcom/applovin/impl/z6$b;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method public c(I)Ljava/util/List;
    .registers 3

    sget-object v0, Lcom/applovin/impl/z6$b;->a:Lcom/applovin/impl/z6$b;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_b

    iget-object p1, p0, Lcom/applovin/impl/z6$a;->e:Ljava/util/ArrayList;

    return-object p1

    :cond_b
    iget-object p1, p0, Lcom/applovin/impl/z6$a;->f:Ljava/util/ArrayList;

    return-object p1
.end method

.method public d(I)I
    .registers 3

    sget-object v0, Lcom/applovin/impl/z6$b;->a:Lcom/applovin/impl/z6$b;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_f

    iget-object p1, p0, Lcom/applovin/impl/z6$a;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1

    :cond_f
    iget-object p1, p0, Lcom/applovin/impl/z6$a;->f:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1
.end method

.method public e(I)Lcom/applovin/impl/t2;
    .registers 3

    sget-object v0, Lcom/applovin/impl/z6$b;->a:Lcom/applovin/impl/z6$b;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_10

    new-instance p1, Lcom/applovin/impl/x4;

    const-string v0, "TCF VENDORS (TC STRING)"

    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_10
    new-instance p1, Lcom/applovin/impl/x4;

    iget-boolean v0, p0, Lcom/applovin/impl/z6$a;->g:Z

    if-eqz v0, :cond_19

    const-string v0, "ATP NETWORKS (AC STRING)"

    goto :goto_1b

    :cond_19
    const-string v0, "APPLOVIN PRIVACY SETTING"

    :goto_1b
    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

###### Class com.applovin.impl.z6.b (com.applovin.impl.z6$b)
.class final enum Lcom/applovin/impl/z6$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/z6$b;

.field public static final enum b:Lcom/applovin/impl/z6$b;

.field private static final synthetic c:[Lcom/applovin/impl/z6$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/z6$b;

    const-string v1, "TC_NETWORKS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z6$b;->a:Lcom/applovin/impl/z6$b;

    new-instance v0, Lcom/applovin/impl/z6$b;

    const-string v1, "AC_NETWORKS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/z6$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/z6$b;->b:Lcom/applovin/impl/z6$b;

    invoke-static {}, Lcom/applovin/impl/z6$b;->a()[Lcom/applovin/impl/z6$b;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/z6$b;->c:[Lcom/applovin/impl/z6$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/z6$b;
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/applovin/impl/z6$b;

    sget-object v1, Lcom/applovin/impl/z6$b;->a:Lcom/applovin/impl/z6$b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/z6$b;->b:Lcom/applovin/impl/z6$b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/z6$b;
    .registers 2

    const-class v0, Lcom/applovin/impl/z6$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/z6$b;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/z6$b;
    .registers 1

    sget-object v0, Lcom/applovin/impl/z6$b;->c:[Lcom/applovin/impl/z6$b;

    invoke-virtual {v0}, [Lcom/applovin/impl/z6$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/z6$b;

    return-object v0
.end method
