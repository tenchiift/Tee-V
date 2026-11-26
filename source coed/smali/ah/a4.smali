###### Class ah.a4 (ah.a4)
.class public final Lah/a4;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcc/j<",
            "Lah/a4$a;",
            "Lpc/a<",
            "Lbh/a;",
            ">;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lah/a4$a;

    const v1, 0x105416

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, v2}, Lah/a4$a;-><init>(IIZ)V

    new-instance v1, Lah/l;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Lah/l;-><init>(I)V

    new-instance v4, Lcc/j;

    invoke-direct {v4, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lah/a4$a;

    const v1, 0x10547a

    const v5, 0x105419

    invoke-direct {v0, v1, v5, v2}, Lah/a4$a;-><init>(IIZ)V

    new-instance v1, Lah/m0;

    const/4 v5, 0x2

    invoke-direct {v1, v5}, Lah/m0;-><init>(I)V

    new-instance v6, Lcc/j;

    invoke-direct {v6, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lah/a4$a;

    const v1, 0x1054e0

    const v7, 0x105541    # 1.499951E-39f

    invoke-direct {v0, v1, v7, v2}, Lah/a4$a;-><init>(IIZ)V

    new-instance v1, Lah/q0;

    invoke-direct {v1, v5}, Lah/q0;-><init>(I)V

    new-instance v8, Lcc/j;

    invoke-direct {v8, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lah/a4$a;

    const v1, 0x1055a5    # 1.500091E-39f

    invoke-direct {v0, v7, v1, v3}, Lah/a4$a;-><init>(IIZ)V

    new-instance v1, Lah/a3;

    invoke-direct {v1, v3}, Lah/a3;-><init>(I)V

    new-instance v7, Lcc/j;

    invoke-direct {v7, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcc/j;

    aput-object v4, v0, v2

    aput-object v6, v0, v3

    aput-object v8, v0, v5

    const/4 v1, 0x3

    aput-object v7, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lah/a4;->a:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Z)Ljava/util/ArrayList;
    .registers 8

    sget-object v0, Lkg/f3;->a:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    iget-object v1, p0, Lah/a4;->a:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Lah/a4$a;

    iget v5, v4, Lah/a4$a;->b:I

    if-le v5, v0, :cond_13

    iget-boolean v4, v4, Lah/a4$a;->c:Z

    if-ne v4, p1, :cond_13

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_30
    new-instance p1, Lah/k3;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lah/k3;-><init>(I)V

    invoke-static {v2, p1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_49
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcc/j;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lbh/a;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49

    :cond_63
    return-object v0
.end method

.method public final b()V
    .registers 7

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lah/a4;->a(Z)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_9
    if-ge v0, v2, :cond_2f

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    check-cast v3, Lbh/a;

    sget-object v4, Lag/g0;->c:Lcc/n;

    :try_start_15
    invoke-virtual {v3}, Lbh/a;->a()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_20

    :catch_19
    move-exception v3

    sget-object v4, Lag/g0;->c:Lcc/n;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_20
    sget-object v3, Lah/e2;->a:Lah/e2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lah/e2;->d:Lah/p2;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x1

    invoke-static {v3}, Lah/p2;->k(Z)V

    goto :goto_9

    :cond_2f
    sget-object v0, Lkg/f3;->a:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, 0x1055a5

    cmp-long v5, v1, v3

    if-gez v5, :cond_44

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_44
    return-void
.end method

###### Class ah.a4.a (ah.a4$a)
.class public final Lah/a4$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Z


# direct methods
.method public constructor <init>(IIZ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lah/a4$a;->a:I

    iput p2, p0, Lah/a4$a;->b:I

    iput-boolean p3, p0, Lah/a4$a;->c:Z

    return-void
.end method
