###### Class a1.g (a1.g)
.class public final La1/g;
.super Lic/i;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "androidx.datastore.core.DataMigrationInitializer$Companion$runMigrations$2"
    f = "DataMigrationInitializer.kt"
    l = {
        0x2c,
        0x2e
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Ljava/util/Iterator;

.field public b:La1/d;

.field public c:Ljava/lang/Object;

.field public d:I

.field public synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "La1/d<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field public final synthetic g:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/ArrayList;Lgc/d;)V
    .registers 4

    iput-object p1, p0, La1/g;->f:Ljava/util/List;

    iput-object p2, p0, La1/g;->g:Ljava/util/ArrayList;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, La1/g;

    iget-object v1, p0, La1/g;->f:Ljava/util/List;

    iget-object v2, p0, La1/g;->g:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2, p2}, La1/g;-><init>(Ljava/util/List;Ljava/util/ArrayList;Lgc/d;)V

    iput-object p1, v0, La1/g;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, La1/g;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/g;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, La1/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, La1/g;->d:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    sget-object v3, Lhc/a;->a:Lhc/a;

    if-eqz v0, :cond_2f

    if-eq v0, v2, :cond_1e

    if-ne v0, v1, :cond_16

    iget-object v0, p0, La1/g;->a:Ljava/util/Iterator;

    iget-object v4, p0, La1/g;->e:Ljava/lang/Object;

    check-cast v4, Ljava/util/List;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_3e

    :cond_16
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1e
    iget-object v0, p0, La1/g;->c:Ljava/lang/Object;

    iget-object v4, p0, La1/g;->b:La1/d;

    iget-object v5, p0, La1/g;->a:Ljava/util/Iterator;

    iget-object v6, p0, La1/g;->e:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object v8, v6

    move-object v6, v4

    move-object v4, v8

    goto :goto_60

    :cond_2f
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iget-object p1, p0, La1/g;->e:Ljava/lang/Object;

    iget-object v0, p0, La1/g;->f:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object v4, p0, La1/g;->g:Ljava/util/ArrayList;

    :goto_3e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_86

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La1/d;

    iput-object v4, p0, La1/g;->e:Ljava/lang/Object;

    iput-object v0, p0, La1/g;->a:Ljava/util/Iterator;

    iput-object v5, p0, La1/g;->b:La1/d;

    iput-object p1, p0, La1/g;->c:Ljava/lang/Object;

    iput v2, p0, La1/g;->d:I

    invoke-interface {v5, p1, p0}, La1/d;->shouldMigrate(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v3, :cond_5b

    goto :goto_81

    :cond_5b
    move-object v8, v0

    move-object v0, p1

    move-object p1, v6

    move-object v6, v5

    move-object v5, v8

    :goto_60
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_84

    new-instance p1, La1/g$a;

    const/4 v7, 0x0

    invoke-direct {p1, v6, v7}, La1/g$a;-><init>(La1/d;Lgc/d;)V

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v4, p0, La1/g;->e:Ljava/lang/Object;

    iput-object v5, p0, La1/g;->a:Ljava/util/Iterator;

    iput-object v7, p0, La1/g;->b:La1/d;

    iput-object v7, p0, La1/g;->c:Ljava/lang/Object;

    iput v1, p0, La1/g;->d:I

    invoke-interface {v6, v0, p0}, La1/d;->migrate(Ljava/lang/Object;Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v3, :cond_82

    :goto_81
    return-object v3

    :cond_82
    :goto_82
    move-object v0, v5

    goto :goto_3e

    :cond_84
    move-object p1, v0

    goto :goto_82

    :cond_86
    return-object p1
.end method

###### Class a1.g.a (a1.g$a)
.class public final La1/g$a;
.super Lic/i;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lic/i;",
        "Lpc/l<",
        "Lgc/d<",
        "-",
        "Lcc/r;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lic/e;
    c = "androidx.datastore.core.DataMigrationInitializer$Companion$runMigrations$2$1$1"
    f = "DataMigrationInitializer.kt"
    l = {
        0x2d
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:La1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/d<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(La1/d;Lgc/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "La1/d<",
            "Ljava/lang/Object;",
            ">;",
            "Lgc/d<",
            "-",
            "La1/g$a;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, La1/g$a;->b:La1/d;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p2}, Lic/i;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Lgc/d;)Lgc/d;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, La1/g$a;

    iget-object v1, p0, La1/g$a;->b:La1/d;

    invoke-direct {v0, v1, p1}, La1/g$a;-><init>(La1/d;Lgc/d;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lgc/d;

    invoke-virtual {p0, p1}, La1/g$a;->create(Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, La1/g$a;

    sget-object v0, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, v0}, La1/g$a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, La1/g$a;->a:I

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    if-ne v0, v1, :cond_b

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto :goto_23

    :cond_b
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_13
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput v1, p0, La1/g$a;->a:I

    iget-object p1, p0, La1/g$a;->b:La1/d;

    invoke-interface {p1, p0}, La1/d;->cleanUp(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    sget-object v0, Lhc/a;->a:Lhc/a;

    if-ne p1, v0, :cond_23

    return-object v0

    :cond_23
    :goto_23
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
