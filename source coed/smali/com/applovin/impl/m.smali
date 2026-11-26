###### Class com.applovin.impl.m (com.applovin.impl.m)
.class Lcom/applovin/impl/m;
.super Lcom/applovin/impl/u2;


# instance fields
.field private final e:Lcom/applovin/impl/n;

.field private final f:Lcom/applovin/impl/o;

.field private final g:Lcom/applovin/impl/k8;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/util/List;

.field private final j:Ljava/util/List;

.field private final k:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/n;Lcom/applovin/impl/o;Lcom/applovin/impl/k8;Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p4}, Lcom/applovin/impl/u2;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/applovin/impl/m;->e:Lcom/applovin/impl/n;

    iput-object p3, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz p2, :cond_b

    move-object p3, p2

    goto :goto_f

    :cond_b
    invoke-virtual {p1}, Lcom/applovin/impl/n;->f()Lcom/applovin/impl/o;

    move-result-object p3

    :goto_f
    iput-object p3, p0, Lcom/applovin/impl/m;->f:Lcom/applovin/impl/o;

    if-eqz p2, :cond_18

    invoke-virtual {p2}, Lcom/applovin/impl/o;->c()Ljava/lang/String;

    move-result-object p1

    goto :goto_1c

    :cond_18
    invoke-virtual {p1}, Lcom/applovin/impl/n;->d()Ljava/lang/String;

    move-result-object p1

    :goto_1c
    iput-object p1, p0, Lcom/applovin/impl/m;->h:Ljava/lang/String;

    invoke-direct {p0}, Lcom/applovin/impl/m;->h()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/m;->i:Ljava/util/List;

    invoke-direct {p0}, Lcom/applovin/impl/m;->e()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/m;->j:Ljava/util/List;

    invoke-direct {p0}, Lcom/applovin/impl/m;->l()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/m;->k:Ljava/util/List;

    invoke-virtual {p0}, Lcom/applovin/impl/u2;->notifyDataSetChanged()V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/m;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/u2;->a:Landroid/content/Context;

    return-object p0
.end method

.method private d()Lcom/applovin/impl/t2;
    .registers 3

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v0

    const-string v1, "Ad Format"

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/m;->e:Lcom/applovin/impl/n;

    invoke-virtual {v1}, Lcom/applovin/impl/n;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v0

    return-object v0
.end method

.method private e()Ljava/util/List;
    .registers 7

    iget-object v0, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/applovin/impl/k8;->d()Z

    move-result v0

    if-nez v0, :cond_10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_10
    iget-object v0, p0, Lcom/applovin/impl/m;->f:Lcom/applovin/impl/o;

    invoke-virtual {v0}, Lcom/applovin/impl/o;->a()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/impl/k8;

    iget-object v3, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz v3, :cond_4a

    invoke-virtual {v3}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/w2;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v4

    invoke-virtual {v4}, Lcom/applovin/impl/w2;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_23

    :cond_4a
    invoke-virtual {v2}, Lcom/applovin/impl/k8;->a()Lcom/applovin/impl/c4;

    move-result-object v3

    if-eqz v3, :cond_59

    invoke-virtual {v2}, Lcom/applovin/impl/k8;->a()Lcom/applovin/impl/c4;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/c4;->a()Ljava/lang/String;

    move-result-object v3

    goto :goto_5b

    :cond_59
    const-string v3, ""

    :goto_5b
    new-instance v4, Lcom/applovin/impl/m$b;

    iget-object v5, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-nez v5, :cond_63

    const/4 v5, 0x1

    goto :goto_64

    :cond_63
    const/4 v5, 0x0

    :goto_64
    invoke-direct {v4, p0, v2, v3, v5}, Lcom/applovin/impl/m$b;-><init>(Lcom/applovin/impl/m;Lcom/applovin/impl/k8;Ljava/lang/String;Z)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_6b
    return-object v1
.end method

.method private f()Lcom/applovin/impl/t2;
    .registers 3

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v0

    const-string v1, "AB Test Experiment Name"

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {p0}, Lcom/applovin/impl/m;->j()Lcom/applovin/impl/o;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/o;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v0

    return-object v0
.end method

.method private g()Lcom/applovin/impl/t2;
    .registers 3

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v0

    const-string v1, "ID"

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/m;->e:Lcom/applovin/impl/n;

    invoke-virtual {v1}, Lcom/applovin/impl/n;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v0

    return-object v0
.end method

.method private h()Ljava/util/List;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-direct {p0}, Lcom/applovin/impl/m;->g()Lcom/applovin/impl/t2;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0}, Lcom/applovin/impl/m;->d()Lcom/applovin/impl/t2;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/applovin/impl/m;->f:Lcom/applovin/impl/o;

    invoke-virtual {v1}, Lcom/applovin/impl/o;->b()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_23

    invoke-direct {p0}, Lcom/applovin/impl/m;->f()Lcom/applovin/impl/t2;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    iget-object v1, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz v1, :cond_2e

    invoke-direct {p0}, Lcom/applovin/impl/m;->i()Lcom/applovin/impl/t2;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2e
    return-object v0
.end method

.method private i()Lcom/applovin/impl/t2;
    .registers 3

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v0

    const-string v1, "Selected Network"

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    iget-object v1, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    invoke-virtual {v1}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v1

    invoke-virtual {v1}, Lcom/applovin/impl/w2;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v0

    return-object v0
.end method

.method private l()Ljava/util/List;
    .registers 8

    iget-object v0, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lcom/applovin/impl/k8;->d()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_10
    iget-object v0, p0, Lcom/applovin/impl/m;->f:Lcom/applovin/impl/o;

    invoke-virtual {v0}, Lcom/applovin/impl/o;->e()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_23
    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/applovin/impl/k8;

    iget-object v3, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    if-eqz v3, :cond_4a

    invoke-virtual {v3}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/w2;->c()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v4

    invoke-virtual {v4}, Lcom/applovin/impl/w2;->c()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4a

    goto :goto_23

    :cond_4a
    new-instance v3, Lcom/applovin/impl/m$b;

    iget-object v4, p0, Lcom/applovin/impl/m;->g:Lcom/applovin/impl/k8;

    const/4 v5, 0x1

    if-nez v4, :cond_53

    const/4 v4, 0x1

    goto :goto_54

    :cond_53
    const/4 v4, 0x0

    :goto_54
    const/4 v6, 0x0

    invoke-direct {v3, p0, v2, v6, v4}, Lcom/applovin/impl/m$b;-><init>(Lcom/applovin/impl/m;Lcom/applovin/impl/k8;Ljava/lang/String;Z)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Lcom/applovin/impl/k8;->c()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_63
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/applovin/impl/c4;

    invoke-static {}, Lcom/applovin/impl/t2;->a()Lcom/applovin/impl/t2$b;

    move-result-object v4

    invoke-virtual {v3}, Lcom/applovin/impl/c4;->a()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lcom/applovin/impl/t2$b;->d(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v4

    invoke-virtual {v3}, Lcom/applovin/impl/c4;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Lcom/applovin/impl/t2$b;->c(Ljava/lang/String;)Lcom/applovin/impl/t2$b;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/applovin/impl/t2$b;->b(Z)Lcom/applovin/impl/t2$b;

    move-result-object v3

    invoke-virtual {v3}, Lcom/applovin/impl/t2$b;->a()Lcom/applovin/impl/t2;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_63

    :cond_8f
    return-object v1
.end method


# virtual methods
.method public b()I
    .registers 2

    sget-object v0, Lcom/applovin/impl/m$a;->d:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    return v0
.end method

.method public c(I)Ljava/util/List;
    .registers 3

    sget-object v0, Lcom/applovin/impl/m$a;->a:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_b

    iget-object p1, p0, Lcom/applovin/impl/m;->i:Ljava/util/List;

    return-object p1

    :cond_b
    sget-object v0, Lcom/applovin/impl/m$a;->b:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_16

    iget-object p1, p0, Lcom/applovin/impl/m;->j:Ljava/util/List;

    return-object p1

    :cond_16
    iget-object p1, p0, Lcom/applovin/impl/m;->k:Ljava/util/List;

    return-object p1
.end method

.method public d(I)I
    .registers 3

    sget-object v0, Lcom/applovin/impl/m$a;->a:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_f

    iget-object p1, p0, Lcom/applovin/impl/m;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1

    :cond_f
    sget-object v0, Lcom/applovin/impl/m$a;->b:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_1e

    iget-object p1, p0, Lcom/applovin/impl/m;->j:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1

    :cond_1e
    iget-object p1, p0, Lcom/applovin/impl/m;->k:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public e(I)Lcom/applovin/impl/t2;
    .registers 3

    sget-object v0, Lcom/applovin/impl/m$a;->a:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_10

    new-instance p1, Lcom/applovin/impl/x4;

    const-string v0, "INFO"

    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_10
    sget-object v0, Lcom/applovin/impl/m$a;->b:Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-ne p1, v0, :cond_20

    new-instance p1, Lcom/applovin/impl/x4;

    const-string v0, "BIDDERS"

    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1

    :cond_20
    new-instance p1, Lcom/applovin/impl/x4;

    const-string v0, "WATERFALL"

    invoke-direct {p1, v0}, Lcom/applovin/impl/x4;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public j()Lcom/applovin/impl/o;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/m;->f:Lcom/applovin/impl/o;

    return-object v0
.end method

.method public k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/m;->h:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.impl.m.a (com.applovin.impl.m$a)
.class final enum Lcom/applovin/impl/m$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/m$a;

.field public static final enum b:Lcom/applovin/impl/m$a;

.field public static final enum c:Lcom/applovin/impl/m$a;

.field public static final enum d:Lcom/applovin/impl/m$a;

.field private static final synthetic e:[Lcom/applovin/impl/m$a;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/m$a;

    const-string v1, "INFO"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/m$a;->a:Lcom/applovin/impl/m$a;

    new-instance v0, Lcom/applovin/impl/m$a;

    const-string v1, "BIDDERS"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/m$a;->b:Lcom/applovin/impl/m$a;

    new-instance v0, Lcom/applovin/impl/m$a;

    const-string v1, "WATERFALL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/m$a;->c:Lcom/applovin/impl/m$a;

    new-instance v0, Lcom/applovin/impl/m$a;

    const-string v1, "COUNT"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/m$a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/m$a;->d:Lcom/applovin/impl/m$a;

    invoke-static {}, Lcom/applovin/impl/m$a;->a()[Lcom/applovin/impl/m$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/m$a;->e:[Lcom/applovin/impl/m$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/m$a;
    .registers 3

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/applovin/impl/m$a;

    sget-object v1, Lcom/applovin/impl/m$a;->a:Lcom/applovin/impl/m$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/m$a;->b:Lcom/applovin/impl/m$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/m$a;->c:Lcom/applovin/impl/m$a;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/m$a;->d:Lcom/applovin/impl/m$a;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/m$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/m$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/m$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/m$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/m$a;->e:[Lcom/applovin/impl/m$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/m$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/m$a;

    return-object v0
.end method

###### Class com.applovin.impl.m.b (com.applovin.impl.m$b)
.class Lcom/applovin/impl/m$b;
.super Lcom/applovin/impl/b4;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field private final p:Lcom/applovin/impl/k8;

.field final synthetic q:Lcom/applovin/impl/m;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/m;Lcom/applovin/impl/k8;Ljava/lang/String;Z)V
    .registers 7

    iput-object p1, p0, Lcom/applovin/impl/m$b;->q:Lcom/applovin/impl/m;

    invoke-virtual {p2}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object v0

    invoke-virtual {v0}, Lcom/applovin/impl/w2;->d()Lcom/applovin/impl/g3;

    move-result-object v0

    invoke-static {p1}, Lcom/applovin/impl/m;->a(Lcom/applovin/impl/m;)Landroid/content/Context;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lcom/applovin/impl/b4;-><init>(Lcom/applovin/impl/g3;Landroid/content/Context;)V

    iput-object p2, p0, Lcom/applovin/impl/m$b;->p:Lcom/applovin/impl/k8;

    invoke-virtual {p2}, Lcom/applovin/impl/k8;->b()Lcom/applovin/impl/w2;

    move-result-object p1

    invoke-virtual {p1}, Lcom/applovin/impl/w2;->a()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x12

    const/4 v0, 0x1

    const/high16 v1, -0x1000000

    invoke-static {p1, v1, p2, v0}, Lcom/applovin/impl/sdk/utils/StringUtils;->createSpannedString(Ljava/lang/String;III)Landroid/text/SpannedString;

    move-result-object p1

    iput-object p1, p0, Lcom/applovin/impl/t2;->c:Landroid/text/SpannedString;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_32

    new-instance p1, Landroid/text/SpannedString;

    invoke-direct {p1, p3}, Landroid/text/SpannedString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_33

    :cond_32
    const/4 p1, 0x0

    :goto_33
    iput-object p1, p0, Lcom/applovin/impl/t2;->d:Landroid/text/SpannedString;

    iput-boolean p4, p0, Lcom/applovin/impl/t2;->b:Z

    return-void
.end method


# virtual methods
.method public g()I
    .registers 2

    const v0, -0xbbbbbc

    return v0
.end method

.method public o()Z
    .registers 2

    iget-boolean v0, p0, Lcom/applovin/impl/t2;->b:Z

    return v0
.end method

.method public v()Lcom/applovin/impl/k8;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/m$b;->p:Lcom/applovin/impl/k8;

    return-object v0
.end method
