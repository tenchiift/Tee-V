###### Class ah.r0 (ah.r0)
.class public final Lah/r0;
.super Ljava/lang/Object;


# static fields
.field public static a:Lah/r0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lah/r0$b;

    invoke-direct {v0}, Lah/r0$b;-><init>()V

    sput-object v0, Lah/r0;->a:Lah/r0$b;

    return-void
.end method

.method public static a(Lng/e;)Lng/e;
    .registers 3

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_32

    :cond_b
    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_18

    goto :goto_32

    :cond_18
    sget-object v1, Lah/r0;->a:Lah/r0$b;

    iget-object v1, v1, Lah/r0$b;->b:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lah/r0$a;

    if-eqz v0, :cond_32

    iget-object v0, v0, Lah/r0$a;->b:Ljava/util/ArrayList;

    if-eqz v0, :cond_32

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    if-nez v0, :cond_31

    goto :goto_32

    :cond_31
    return-object v0

    :cond_32
    :goto_32
    return-object p0
.end method

.method public static b(Landroid/app/Activity;Lng/e;Lfg/c;)Lcc/j;
    .registers 11

    iget-boolean v0, p1, Lng/e;->k:Z

    if-eqz v0, :cond_14

    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v0

    iget-wide v2, p2, Lfg/c;->g:J

    cmp-long v4, v0, v2

    if-gtz v4, :cond_14

    new-instance p0, Lcc/j;

    invoke-direct {p0, p2, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p0

    :cond_14
    invoke-static {p1}, Lah/r0;->c(Lng/e;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_51

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lng/e;

    iget-boolean v3, v3, Lng/e;->k:Z

    if-eqz v3, :cond_1f

    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v3

    iget-wide v5, p2, Lfg/c;->g:J

    cmp-long v7, v3, v5

    if-gtz v7, :cond_1f

    goto :goto_3c

    :cond_3b
    move-object v2, v1

    :goto_3c
    check-cast v2, Lng/e;

    if-eqz v2, :cond_51

    const/4 p0, 0x6

    invoke-static {p0, v2}, Lah/r0;->e(ILng/e;)V

    iget-object p0, v2, Lng/e;->a:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-static {p2, p0, v1, p1}, Lfg/c;->b(Lfg/c;Ljava/lang/String;Lag/a0;I)Lfg/c;

    move-result-object p0

    new-instance p1, Lcc/j;

    invoke-direct {p1, p0, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_51
    iget-boolean v0, p1, Lng/e;->k:Z

    if-nez v0, :cond_60

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f130193

    :goto_5c
    invoke-static {p1, p0, v1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-object v1

    :cond_60
    invoke-virtual {p1}, Lng/e;->p()J

    move-result-wide v2

    iget-wide p1, p2, Lfg/c;->g:J

    cmp-long v0, v2, p1

    if-lez v0, :cond_72

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f13018c

    goto :goto_5c

    :cond_72
    return-object v1
.end method

.method public static c(Lng/e;)Ljava/util/List;
    .registers 3

    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_2e

    :cond_b
    sget-object v0, Lah/r0;->a:Lah/r0$b;

    iget-object v1, v0, Lah/r0$b;->b:Ljava/util/HashMap;

    iget-object v0, v0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_1a

    goto :goto_2e

    :cond_1a
    invoke-virtual {v1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lah/r0$a;

    if-eqz p0, :cond_2e

    iget-object p0, p0, Lah/r0$a;->b:Ljava/util/ArrayList;

    if-eqz p0, :cond_2e

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_2e

    return-object p0

    :cond_2e
    :goto_2e
    const/4 p0, 0x0

    return-object p0
.end method

.method public static d()V
    .registers 3

    sget-object v0, Lkg/g3;->S0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_22

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_22

    :cond_16
    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/q0;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lah/q0;-><init>(I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_22
    :goto_22
    new-instance v0, Lah/r0$b;

    invoke-direct {v0}, Lah/r0$b;-><init>()V

    sput-object v0, Lah/r0;->a:Lah/r0$b;

    return-void
.end method

.method public static e(ILng/e;)V
    .registers 10

    and-int/lit8 v0, p0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 p0, p0, 0x4

    if-eqz p0, :cond_e

    const/4 v1, 0x0

    :cond_e
    sget-object p0, Lah/r0;->a:Lah/r0$b;

    iget-object p0, p0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_19

    goto :goto_32

    :cond_19
    sget-object p0, Lah/r0;->a:Lah/r0$b;

    iget-object p0, p0, Lah/r0$b;->a:Ljava/util/HashMap;

    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_26

    goto :goto_32

    :cond_26
    sget-object v3, Lah/r0;->a:Lah/r0$b;

    iget-object v3, v3, Lah/r0$b;->b:Ljava/util/HashMap;

    invoke-virtual {v3, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lah/r0$a;

    if-nez p0, :cond_33

    :goto_32
    return-void

    :cond_33
    if-eqz v1, :cond_a2

    invoke-virtual {p1}, Lng/e;->q()Lah/m1;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    iput-object v3, v1, Lah/m1;->p:Ljava/lang/Boolean;

    sget-object v1, Lcc/r;->a:Lcc/r;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->i:Lah/v1;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v1, v1, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v1}, Lah/v1$a;->a()V

    iget-object v1, p0, Lah/r0$a;->b:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :cond_5f
    :goto_5f
    if-ge v5, v4, :cond_74

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Lng/e;

    invoke-static {v7, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5f

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    :cond_74
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v4, 0x0

    :cond_79
    :goto_79
    if-ge v4, v1, :cond_a2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v5

    iget-object v6, v5, Lah/m1;->p:Ljava/lang/Boolean;

    if-eqz v6, :cond_79

    const/4 v6, 0x0

    iput-object v6, v5, Lah/m1;->p:Ljava/lang/Boolean;

    sget-object v5, Lcc/r;->a:Lcc/r;

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->i:Lah/v1;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lag/g0;->c:Lcc/n;

    iget-object v5, v5, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v5}, Lah/v1$a;->a()V

    goto :goto_79

    :cond_a2
    new-instance v1, Ljava/util/ArrayList;

    iget-object v3, p0, Lah/r0$a;->b:Ljava/util/ArrayList;

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v0, :cond_b7

    invoke-static {v1}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lng/e;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b7
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iput-object v1, p0, Lah/r0$a;->b:Ljava/util/ArrayList;

    return-void
.end method

###### Class ah.r0.a (ah.r0$a)
.class public final Lah/r0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Lng/e;

.field public b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

###### Class ah.r0.b (ah.r0$b)
.class public final Lah/r0$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Ljava/util/HashMap;

.field public final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lah/r0$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public synthetic constructor <init>()V
    .registers 3

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    invoke-direct {p0, v0, v1}, Lah/r0$b;-><init>(Ljava/util/HashMap;Ljava/util/HashMap;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/HashMap;Ljava/util/HashMap;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/r0$b;->a:Ljava/util/HashMap;

    iput-object p2, p0, Lah/r0$b;->b:Ljava/util/HashMap;

    return-void
.end method
