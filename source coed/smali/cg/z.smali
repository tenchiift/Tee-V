###### Class cg.z (cg.z)
.class public final Lcg/z;
.super Ljava/lang/Object;


# static fields
.field public static final m:Lag/z;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lag/z<",
            "Ljava/lang/String;",
            "Lcg/z;",
            ">;"
        }
    .end annotation
.end field

.field public static final n:Lcc/n;

.field public static final o:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Z

.field public final c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Z

.field public final e:Z

.field public final f:Z

.field public final g:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final h:Z

.field public final i:Z

.field public final j:Z

.field public final k:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lag/z;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Lag/z;-><init>(I)V

    sput-object v0, Lcg/z;->m:Lag/z;

    new-instance v0, Lcg/y;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lcg/z;->n:Lcc/n;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcg/z;->o:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;ZLpc/a;ZLpc/a;ZLpc/a;I)V
    .registers 22

    move/from16 v0, p8

    and-int/lit8 v1, v0, 0x2

    const/4 v2, 0x1

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    move v1, p2

    :goto_a
    and-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    if-eqz v3, :cond_11

    move-object v3, v4

    goto :goto_13

    :cond_11
    move-object/from16 v3, p3

    :goto_13
    and-int/lit8 v5, v0, 0x8

    const/4 v6, 0x0

    if-eqz v5, :cond_1a

    const/4 v5, 0x0

    goto :goto_1b

    :cond_1a
    const/4 v5, 0x1

    :goto_1b
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_21

    const/4 v7, 0x0

    goto :goto_23

    :cond_21
    move/from16 v7, p4

    :goto_23
    and-int/lit8 v8, v0, 0x20

    if-eqz v8, :cond_29

    const/4 v8, 0x0

    goto :goto_2a

    :cond_29
    const/4 v8, 0x1

    :goto_2a
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_30

    move-object v9, v4

    goto :goto_32

    :cond_30
    move-object/from16 v9, p5

    :goto_32
    if-eqz v9, :cond_36

    const/4 v10, 0x1

    goto :goto_37

    :cond_36
    const/4 v10, 0x0

    :goto_37
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_3d

    const/4 v11, 0x0

    goto :goto_3e

    :cond_3d
    const/4 v11, 0x1

    :goto_3e
    and-int/lit16 v12, v0, 0x400

    if-eqz v12, :cond_43

    goto :goto_45

    :cond_43
    move-object/from16 v4, p7

    :goto_45
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_4a

    const/4 v2, 0x0

    :cond_4a
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/z;->a:Ljava/lang/String;

    iput-boolean v1, p0, Lcg/z;->b:Z

    iput-object v3, p0, Lcg/z;->c:Lpc/a;

    iput-boolean v5, p0, Lcg/z;->d:Z

    iput-boolean v7, p0, Lcg/z;->e:Z

    iput-boolean v8, p0, Lcg/z;->f:Z

    iput-object v9, p0, Lcg/z;->g:Lpc/a;

    iput-boolean v10, p0, Lcg/z;->h:Z

    iput-boolean v11, p0, Lcg/z;->i:Z

    move/from16 v0, p6

    iput-boolean v0, p0, Lcg/z;->j:Z

    iput-object v4, p0, Lcg/z;->k:Lpc/a;

    iput-boolean v2, p0, Lcg/z;->l:Z

    sget-object v0, Lcg/z;->m:Lag/z;

    invoke-virtual {v0, p1, p0}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    sget-object v0, Lcg/z;->n:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-virtual {p0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 3

    sget-object v0, Lcg/z;->o:Ljava/util/HashMap;

    iget-object v1, p0, Lcg/z;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_18

    iget-object v0, p0, Lcg/z;->c:Lpc/a;

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0

    :cond_17
    const/4 v0, 0x0

    :cond_18
    return-object v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcg/k;->d(Lcg/z;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lcg/z;->b()Ljava/lang/String;

    move-result-object v0

    :cond_b
    return-object v0
.end method

.method public final d()I
    .registers 3

    invoke-virtual {p0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    const/16 v1, 0xa

    invoke-static {v1, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_13
    const/4 v0, 0x0

    return v0
.end method

.method public final e(Ljava/lang/Object;)V
    .registers 4

    sget-object v0, Lcg/k;->a:Landroid/content/Context;

    const/4 v0, 0x0

    if-nez p1, :cond_7

    move-object p1, v0

    goto :goto_29

    :cond_7
    instance-of v1, p1, Ljava/lang/Boolean;

    if-eqz v1, :cond_25

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_22

    sget-object p1, Lcg/z;->n:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    invoke-static {p1}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_29

    :cond_22
    const-string p1, "0"

    goto :goto_29

    :cond_25
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_29
    invoke-static {p0, p1, v0}, Lcg/k;->k(Lcg/z;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class cg.z.a (cg.z$a)
.class public final Lcg/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lpc/l;)Ljava/util/List;
    .registers 5

    if-eqz p0, :cond_55

    sget-object v0, Lcg/z;->m:Lag/z;

    invoke-virtual {v0}, Lag/z;->e()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lag/z$a;

    iget-object v2, v2, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v2, Lcg/z;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_2b
    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3a
    :goto_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p0, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_54
    return-object v1

    :cond_55
    sget-object p0, Lcg/z;->m:Lag/z;

    invoke-virtual {p0}, Lag/z;->e()Ljava/util/List;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lag/z$a;

    iget-object v1, v1, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v1, Lcg/z;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6a

    :cond_7e
    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static varargs b([Lcg/z;)V
    .registers 6

    sget-object v0, Lcg/z;->m:Lag/z;

    invoke-virtual {v0}, Lag/z;->e()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lag/z$a;

    iget-object v2, v2, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_29
    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    array-length v2, p0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    array-length v2, p0

    const/4 v3, 0x0

    :goto_35
    if-ge v3, v2, :cond_41

    aget-object v4, p0, v3

    iget-object v4, v4, Lcg/z;->a:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_35

    :cond_41
    invoke-static {v1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p0

    if-eqz p0, :cond_4c

    return-void

    :cond_4c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method
