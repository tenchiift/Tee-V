###### Class ld.v (ld.v)
.class public final Lld/v;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/f;


# instance fields
.field public a:Lkd/q;

.field public b:Ljava/lang/String;

.field public final c:Ljava/util/ArrayList;

.field public final d:Z

.field public final e:Ljava/util/ArrayList;

.field public final f:Lld/m;

.field public final g:Lkd/f;

.field public final h:Ljava/util/LinkedHashSet;

.field public final i:Ljava/lang/String;

.field public final j:Ljava/lang/String;

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lkd/m;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lld/m;Lkd/f;Ljava/util/LinkedHashSet;Lkd/q;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/List;)V
    .registers 23

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/v;->f:Lld/m;

    iput-object p2, p0, Lld/v;->g:Lkd/f;

    iput-object p3, p0, Lld/v;->h:Ljava/util/LinkedHashSet;

    iput-object p6, p0, Lld/v;->i:Ljava/lang/String;

    move-object/from16 p1, p7

    iput-object p1, p0, Lld/v;->j:Ljava/lang/String;

    move-object/from16 p1, p8

    iput-object p1, p0, Lld/v;->k:Ljava/lang/String;

    move-object/from16 p1, p9

    iput-object p1, p0, Lld/v;->l:Ljava/lang/String;

    move-object/from16 p1, p11

    iput-object p1, p0, Lld/v;->m:Ljava/util/List;

    iput-object p4, p0, Lld/v;->a:Lkd/q;

    iput-object p5, p0, Lld/v;->b:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-static/range {p12 .. p12}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual/range {p12 .. p12}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p3, 0x0

    const/4 v0, 0x0

    :goto_2e
    if-ge v0, p2, :cond_94

    move-object/from16 v1, p12

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v0, v0, 0x1

    check-cast v2, Lld/x$a;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v2, Lld/x$a;->a:Ljava/lang/String;

    if-eqz v3, :cond_8c

    iget-object v4, v2, Lld/x$a;->b:Ljava/lang/String;

    if-eqz v4, :cond_84

    iget-object v5, v2, Lld/x$a;->c:Ljava/lang/String;

    if-eqz v5, :cond_7c

    iget-object v5, v2, Lld/x$a;->d:Ljava/lang/String;

    if-eqz v5, :cond_74

    iget-object v6, v2, Lld/x$a;->e:Ljava/lang/String;

    if-eqz v6, :cond_6c

    new-instance v7, Lld/x;

    iget-object v8, v2, Lld/x$a;->g:Ljava/util/ArrayList;

    iget-object v2, v2, Lld/x$a;->h:Ljava/util/ArrayList;

    move-object p5, p0

    move-object/from16 p11, v2

    move-object p6, v3

    move-object/from16 p7, v4

    move-object/from16 p8, v5

    move-object/from16 p9, v6

    move-object p4, v7

    move-object/from16 p10, v8

    invoke-direct/range {p4 .. p11}, Lld/x;-><init>(Lld/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    move-object v3, p4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_6c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "eventSubURL must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_74
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "controlURL must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "SCPDURL must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_84
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "serviceId must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "serviceType must be set."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_94
    iput-object p1, p0, Lld/v;->c:Ljava/util/ArrayList;

    iget-object p1, p0, Lld/v;->g:Lkd/f;

    if-eqz p1, :cond_9b

    const/4 p3, 0x1

    :cond_9b
    iput-boolean p3, p0, Lld/v;->d:Z

    move-object/from16 p1, p13

    check-cast p1, Ljava/lang/Iterable;

    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_ae
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_c2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lld/v$a;

    invoke-virtual {p3, p0}, Lld/v$a;->a(Lld/v;)Lld/v;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ae

    :cond_c2
    iput-object p2, p0, Lld/v;->e:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-object v0, p0, Lld/v;->a:Lkd/q;

    invoke-interface {v0}, Lkd/q;->a()V

    const/4 v0, 0x0

    return v0
.end method

.method public final b()J
    .registers 3

    iget-object v0, p0, Lld/v;->a:Lkd/q;

    invoke-interface {v0}, Lkd/q;->b()J

    move-result-wide v0

    return-wide v0
.end method

.method public final c()I
    .registers 2

    iget-object v0, p0, Lld/v;->a:Lkd/q;

    invoke-interface {v0}, Lkd/q;->c()I

    move-result v0

    return v0
.end method

.method public final d(Lkd/q;)V
    .registers 6

    iget-object v0, p0, Lld/v;->a:Lkd/q;

    invoke-interface {v0}, Lkd/q;->a()V

    iget-boolean v0, p0, Lld/v;->d:Z

    if-nez v0, :cond_3a

    invoke-interface {p1}, Lkd/q;->g()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lld/v;->h:Ljava/util/LinkedHashSet;

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_3a

    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "uuid and udn does not match! uuid="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Lkd/q;->g()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " udn="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3a
    :goto_3a
    invoke-interface {p1}, Lkd/q;->getLocation()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5a

    iput-object v0, p0, Lld/v;->b:Ljava/lang/String;

    iput-object p1, p0, Lld/v;->a:Lkd/q;

    iget-object v0, p0, Lld/v;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_4b
    if-ge v2, v1, :cond_59

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lkd/f;

    invoke-interface {v3, p1}, Lkd/f;->d(Lkd/q;)V

    goto :goto_4b

    :cond_59
    return-void

    :cond_5a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final e()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/v;->l:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget-object v0, p0, Lld/v;->b:Ljava/lang/String;

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    if-nez p1, :cond_3

    goto :goto_b

    :cond_3
    if-ne p1, p0, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    instance-of v0, p1, Lkd/f;

    if-nez v0, :cond_d

    :goto_b
    const/4 p1, 0x0

    return p1

    :cond_d
    check-cast p1, Lkd/f;

    invoke-interface {p1}, Lkd/f;->i()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lld/v;->i:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final f()Ljava/lang/String;
    .registers 3

    :try_start_0
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lld/v;->b:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0
    :try_end_b
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_b} :catch_c

    return-object v0

    :catch_c
    const-string v0, ""

    return-object v0
.end method

.method public final g()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkd/m;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lld/v;->m:Ljava/util/List;

    return-object v0
.end method

.method public final h()Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lld/v;->e:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lld/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/v;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/v;->k:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Lkd/q;
    .registers 2

    iget-object v0, p0, Lld/v;->a:Lkd/q;

    return-object v0
.end method

.method public final l()Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Lld/v;->c:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final m(Lkd/h;)V
    .registers 9

    sget-object v0, Lld/m;->n:Landroidx/appcompat/app/m;

    iget-object v1, p0, Lld/v;->m:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_63

    :cond_b
    iget-object v0, v0, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lkd/m;

    instance-of v3, v2, Lld/w;

    if-nez v3, :cond_31

    const/4 v2, 0x0

    :cond_31
    check-cast v2, Lld/w;

    if-eqz v2, :cond_20

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_20

    :cond_39
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_3e
    if-ge v2, v0, :cond_63

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lld/w;

    :try_start_48
    invoke-virtual {p0}, Lld/v;->e()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lld/v;->a:Lkd/q;

    invoke-interface {v5}, Lkd/q;->c()I

    move-result v5

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v6, Lkd/g;->a:I

    iget-object v3, v3, Lld/w;->c:Ljava/lang/String;

    invoke-static {v5, v4, v3}, Lkd/g;->a(ILjava/lang/String;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v3

    invoke-virtual {p1, v3}, Lkd/h;->b(Ljava/net/URL;)Lkd/l;
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_60} :catch_61

    goto :goto_3e

    :catch_61
    nop

    goto :goto_3e

    :cond_63
    :goto_63
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/v;->k:Ljava/lang/String;

    return-object v0
.end method

###### Class ld.v.a (ld.v$a)
.class public final Lld/v$a;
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

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public final i:Ljava/util/ArrayList;

.field public final j:Ljava/util/ArrayList;

.field public k:Ljava/lang/Object;

.field public final l:Ljava/util/LinkedHashMap;

.field public final m:Lld/m;

.field public n:Lkd/q;


# direct methods
.method public constructor <init>(Lld/m;Lkd/q;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lld/v$a;->m:Lld/m;

    iput-object p2, p0, Lld/v$a;->n:Lkd/q;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lld/v$a;->i:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lld/v$a;->j:Ljava/util/ArrayList;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lld/v$a;->k:Ljava/lang/Object;

    iget-object p1, p0, Lld/v$a;->n:Lkd/q;

    invoke-interface {p1}, Lkd/q;->getLocation()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3c

    iput-object p1, p0, Lld/v$a;->a:Ljava/lang/String;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance p2, Lcc/j;

    const-string v0, ""

    invoke-direct {p2, v0, p1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p1, 0x1

    new-array p1, p1, [Lcc/j;

    const/4 v0, 0x0

    aput-object p2, p1, v0

    invoke-static {p1}, Ldc/b0;->h([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object p1

    iput-object p1, p0, Lld/v$a;->l:Ljava/util/LinkedHashMap;

    return-void

    :cond_3c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public static b(Lld/v$a;Ljava/util/LinkedHashSet;)V
    .registers 3

    iget-object v0, p0, Lld/v$a;->c:Ljava/lang/String;

    if-eqz v0, :cond_7

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    iget-object p0, p0, Lld/v$a;->k:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Iterable;

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lld/v$a;

    invoke-static {v0, p1}, Lld/v$a;->b(Lld/v$a;Ljava/util/LinkedHashSet;)V

    goto :goto_f

    :cond_1f
    return-void
.end method


# virtual methods
.method public final a(Lld/v;)Lld/v;
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lld/v$a;->b:Ljava/lang/String;

    if-eqz v1, :cond_9c

    iget-object v9, v0, Lld/v$a;->d:Ljava/lang/String;

    if-eqz v9, :cond_94

    iget-object v10, v0, Lld/v$a;->e:Ljava/lang/String;

    if-eqz v10, :cond_8c

    iget-object v1, v0, Lld/v$a;->f:Ljava/lang/String;

    if-eqz v1, :cond_84

    iget-object v1, v0, Lld/v$a;->g:Ljava/lang/String;

    if-eqz v1, :cond_7c

    iget-object v8, v0, Lld/v$a;->c:Ljava/lang/String;

    if-eqz v8, :cond_74

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {v0, v5}, Lld/v$a;->b(Lld/v$a;Ljava/util/LinkedHashSet;)V

    if-nez p1, :cond_5c

    iget-object v1, v0, Lld/v$a;->n:Lkd/q;

    invoke-interface {v1}, Lkd/q;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_35

    instance-of v1, v1, Lnd/a;

    if-eqz v1, :cond_35

    goto :goto_5c

    :cond_35
    invoke-interface {v5, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_5c

    :cond_3c
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "uuid and udn does not match! uuid="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " udn="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_5c
    :goto_5c
    new-instance v2, Lld/v;

    iget-object v6, v0, Lld/v$a;->n:Lkd/q;

    iget-object v7, v0, Lld/v$a;->a:Ljava/lang/String;

    iget-object v11, v0, Lld/v$a;->h:Ljava/lang/String;

    iget-object v14, v0, Lld/v$a;->j:Ljava/util/ArrayList;

    iget-object v15, v0, Lld/v$a;->k:Ljava/lang/Object;

    iget-object v3, v0, Lld/v$a;->m:Lld/m;

    iget-object v12, v0, Lld/v$a;->l:Ljava/util/LinkedHashMap;

    iget-object v13, v0, Lld/v$a;->i:Ljava/util/ArrayList;

    move-object/from16 v4, p1

    invoke-direct/range {v2 .. v15}, Lld/v;-><init>(Lld/m;Lkd/f;Ljava/util/LinkedHashSet;Lkd/q;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/List;)V

    return-object v2

    :cond_74
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "UDN must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "modelName must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_84
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "manufacturer must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_8c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "friendlyName must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_94
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "deviceType must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9c
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "description must be set."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public final c(Lkd/q;)V
    .registers 4

    iget-object v0, p0, Lld/v$a;->n:Lkd/q;

    invoke-interface {v0}, Lkd/q;->a()V

    invoke-interface {p1}, Lkd/q;->getLocation()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_28

    iput-object v0, p0, Lld/v$a;->a:Ljava/lang/String;

    iput-object p1, p0, Lld/v$a;->n:Lkd/q;

    iget-object v0, p0, Lld/v$a;->k:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_17
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lld/v$a;

    invoke-virtual {v1, p1}, Lld/v$a;->c(Lkd/q;)V

    goto :goto_17

    :cond_27
    return-void

    :cond_28
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method
