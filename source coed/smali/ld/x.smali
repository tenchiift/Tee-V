###### Class ld.x (ld.x)
.class public final Lld/x;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/p;


# static fields
.field public static final g:Lld/x$b;


# instance fields
.field public final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkd/a;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lkd/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lld/v;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;

.field public final f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lld/x$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lld/x;->g:Lld/x$b;

    return-void
.end method

.method public constructor <init>(Lld/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/x;->c:Lld/v;

    iput-object p2, p0, Lld/x;->d:Ljava/lang/String;

    iput-object p3, p0, Lld/x;->e:Ljava/lang/String;

    iput-object p4, p0, Lld/x;->f:Ljava/lang/String;

    iget-object p1, p1, Lld/v;->f:Lld/m;

    check-cast p7, Ljava/lang/Iterable;

    new-instance p1, Ljava/util/ArrayList;

    invoke-static {p7}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_35

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lkd/r;

    invoke-interface {p3}, Lkd/r;->getName()Ljava/lang/String;

    move-result-object p4

    new-instance p5, Lcc/j;

    invoke-direct {p5, p4, p3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_35
    invoke-static {p1}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lld/x;->b:Ljava/util/Map;

    new-instance p2, Le/q;

    const/4 p3, 0x2

    invoke-direct {p2, p0, p3}, Le/q;-><init>(Ljava/lang/Object;I)V

    new-instance p3, Lcc/n;

    invoke-direct {p3, p2}, Lcc/n;-><init>(Lpc/a;)V

    sget-object p2, Lld/x;->g:Lld/x$b;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p6}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_55

    sget-object p1, Ldc/v;->a:Ldc/v;

    goto/16 :goto_17d

    :cond_55
    check-cast p6, Ljava/lang/Iterable;

    invoke-interface {p6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_5b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_b8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lld/a$a;

    iput-object p0, p3, Lld/a$a;->a:Lld/x;

    iget-object p3, p3, Lld/a$a;->c:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p5

    :goto_70
    if-ge p4, p5, :cond_5b

    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p7

    add-int/lit8 p4, p4, 0x1

    check-cast p7, Lld/f$a;

    iget-object v0, p7, Lld/f$a;->c:Ljava/lang/String;

    if-eqz v0, :cond_b0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/r;

    if-eqz v1, :cond_87

    goto :goto_9f

    :cond_87
    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkd/r;

    if-eqz v2, :cond_a2

    iput-object v1, p7, Lld/f$a;->c:Ljava/lang/String;

    new-instance v1, Lld/y;

    invoke-direct {v1, v0}, Lld/y;-><init>(Ljava/lang/String;)V

    move-object v1, v2

    :goto_9f
    iput-object v1, p7, Lld/f$a;->d:Lkd/r;

    goto :goto_70

    :cond_a2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "There is no StateVariable ["

    const/16 p3, 0x5d

    invoke-static {p3, p2, v0}, La3/c;->d(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "relatedStateVariable name is null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b8
    new-instance p1, Ljava/util/ArrayList;

    invoke-static {p6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_c5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_157

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lld/a$a;

    iget-object p5, p3, Lld/a$a;->a:Lld/x;

    if-eqz p5, :cond_14f

    iget-object p6, p3, Lld/a$a;->b:Ljava/lang/String;

    const-string p7, "name must be set."

    if-eqz p6, :cond_149

    iget-object p3, p3, Lld/a$a;->c:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_eb
    if-ge v2, v1, :cond_116

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lld/f$a;

    iget-object v4, v3, Lld/f$a;->a:Ljava/lang/String;

    if-eqz v4, :cond_110

    iget-object v5, v3, Lld/f$a;->d:Lkd/r;

    if-eqz v5, :cond_108

    new-instance v6, Lld/f;

    iget-boolean v3, v3, Lld/f$a;->b:Z

    invoke-direct {v6, v4, v3, v5}, Lld/f;-><init>(Ljava/lang/String;ZLkd/r;)V

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_eb

    :cond_108
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "related state variable must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_110
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_116
    new-instance p3, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p7

    invoke-direct {p3, p7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p7

    const/4 v1, 0x0

    :goto_124
    if-ge v1, p7, :cond_13b

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lkd/b;

    invoke-interface {v2}, Lkd/b;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_124

    :cond_13b
    invoke-static {p3}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p3

    new-instance p7, Lld/a;

    invoke-direct {p7, p5, p6, p3}, Lld/a;-><init>(Lld/x;Ljava/lang/String;Ljava/util/Map;)V

    invoke-virtual {p1, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_c5

    :cond_149
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p7}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_14f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "service must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_157
    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_164
    if-ge p4, p3, :cond_179

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p5

    add-int/lit8 p4, p4, 0x1

    check-cast p5, Lld/a;

    iget-object p6, p5, Lld/a;->c:Ljava/lang/String;

    new-instance p7, Lcc/j;

    invoke-direct {p7, p6, p5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_164

    :cond_179
    invoke-static {p2}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object p1

    :goto_17d
    iput-object p1, p0, Lld/x;->a:Ljava/util/Map;

    new-instance p1, Lld/b;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Lld/b;-><init>(Ljava/lang/Object;I)V

    new-instance p1, Lld/c;

    invoke-direct {p1, p0, p2}, Lld/c;-><init>(Ljava/lang/Object;I)V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Lkd/a;
    .registers 3

    iget-object v0, p0, Lld/x;->a:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkd/a;

    return-object p1
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/x;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final c()Lld/v;
    .registers 2

    iget-object v0, p0, Lld/x;->c:Lld/v;

    return-object v0
.end method

.method public final d(Ljava/lang/String;)Lkd/r;
    .registers 3

    iget-object v0, p0, Lld/x;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkd/r;

    return-object p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-nez p1, :cond_3

    goto :goto_27

    :cond_3
    if-ne p1, p0, :cond_6

    goto :goto_25

    :cond_6
    instance-of v0, p1, Lkd/p;

    if-nez v0, :cond_b

    goto :goto_27

    :cond_b
    check-cast p1, Lkd/p;

    invoke-interface {p1}, Lkd/p;->c()Lld/v;

    move-result-object v0

    iget-object v1, p0, Lld/x;->c:Lld/v;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lld/x;->e:Ljava/lang/String;

    invoke-interface {p1}, Lkd/p;->b()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    :goto_25
    const/4 p1, 0x1

    return p1

    :cond_27
    :goto_27
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lld/x;->c:Lld/v;

    iget-object v0, v0, Lld/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lld/x;->e:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

###### Class ld.x.a (ld.x$a)
.class public final Lld/x$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public final g:Ljava/util/ArrayList;

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lld/x$a;->g:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lld/x$a;->h:Ljava/util/ArrayList;

    return-void
.end method

###### Class ld.x.b (ld.x$b)
.class public final Lld/x$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation
