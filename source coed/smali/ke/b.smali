###### Class ke.b (ke.b)
.class public Lke/b;
.super Lyd/a;


# static fields
.field public static final synthetic k:I


# instance fields
.field public j:I


# direct methods
.method public static h(Ljava/util/Set;Ljava/util/Set;)[Ljava/net/InetAddress;
    .registers 7

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/net/InetAddress;

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_30

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lle/j;

    aget-object v4, v0, v3

    if-nez v4, :cond_26

    invoke-virtual {v1}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_26

    goto :goto_7

    :cond_26
    aget-object p0, v0, v2

    if-nez p0, :cond_30

    invoke-virtual {v1}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object p0

    aput-object p0, v0, v2

    :cond_30
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_34
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_55

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lle/j;

    aget-object v1, v0, v3

    if-nez v1, :cond_4b

    invoke-virtual {p1}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object p1

    aput-object p1, v0, v3

    goto :goto_34

    :cond_4b
    aget-object p0, v0, v2

    if-nez p0, :cond_55

    invoke-virtual {p1}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object p0

    aput-object p0, v0, v2

    :cond_55
    return-object v0
.end method


# virtual methods
.method public d(Lce/a$a;)Lce/a$a;
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final e(Lce/a$a;)Lee/c;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lce/a;

    invoke-direct {v0, p1}, Lce/a;-><init>(Lce/a$a;)V

    new-instance p1, Lke/d;

    invoke-direct {p1, p0}, Lke/d;-><init>(Lke/b;)V

    invoke-virtual {p0, p1, v0}, Lke/b;->i(Lke/d;Lce/a;)Lee/c;

    move-result-object p1

    return-object p1
.end method

.method public final i(Lke/d;Lce/a;)Lee/c;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lce/a;->d()Lce/b;

    move-result-object v0

    iget-object v0, v0, Lce/b;->a:Lde/a;

    invoke-virtual {v0}, Lde/a;->p()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_10

    sget-object v0, Lde/a;->j:Lde/a;

    goto :goto_19

    :cond_10
    invoke-virtual {v0}, Lde/a;->k()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lde/a;->y(I)Lde/a;

    move-result-object v0

    :goto_19
    iget v1, p0, Lyd/a;->f:I

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x0

    if-eqz v3, :cond_80

    if-eq v3, v2, :cond_5b

    const/4 v7, 0x0

    if-eq v3, v5, :cond_46

    if-ne v3, v4, :cond_40

    sget-object v3, Lle/u$b;->h:Lle/u$b;

    invoke-virtual {p0, v0, v3}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v3

    sget-object v8, Lle/u$b;->d:Lle/u$b;

    invoke-virtual {p0, v0, v8}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v3, v0}, Lke/b;->h(Ljava/util/Set;Ljava/util/Set;)[Ljava/net/InetAddress;

    move-result-object v0

    aget-object v3, v0, v7

    aget-object v0, v0, v2

    goto :goto_a2

    :cond_40
    new-instance p1, Ljava/lang/AssertionError;

    invoke-direct {p1}, Ljava/lang/AssertionError;-><init>()V

    throw p1

    :cond_46
    sget-object v3, Lle/u$b;->d:Lle/u$b;

    invoke-virtual {p0, v0, v3}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v3

    sget-object v8, Lle/u$b;->h:Lle/u$b;

    invoke-virtual {p0, v0, v8}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v0

    invoke-static {v3, v0}, Lke/b;->h(Ljava/util/Set;Ljava/util/Set;)[Ljava/net/InetAddress;

    move-result-object v0

    aget-object v3, v0, v7

    aget-object v0, v0, v2

    goto :goto_a2

    :cond_5b
    sget-object v3, Lle/u$b;->h:Lle/u$b;

    invoke-virtual {p0, v0, v3}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v3, v6

    :goto_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lle/b;

    if-nez v3, :cond_79

    invoke-virtual {v7}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object v3

    goto :goto_66

    :cond_79
    invoke-virtual {v7}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object v0

    goto :goto_a2

    :cond_7e
    move-object v0, v6

    goto :goto_a2

    :cond_80
    sget-object v3, Lle/u$b;->d:Lle/u$b;

    invoke-virtual {p0, v0, v3}, Lyd/a;->a(Lde/a;Lle/u$b;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v3, v6

    :goto_8b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_7e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lle/a;

    if-nez v3, :cond_9e

    invoke-virtual {v7}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object v3

    goto :goto_8b

    :cond_9e
    invoke-virtual {v7}, Lle/j;->c()Ljava/net/InetAddress;

    move-result-object v0

    :goto_a2
    if-nez v3, :cond_ee

    sget-object v7, Lde/a;->j:Lde/a;

    invoke-static {v1}, Lt1/d;->a(I)I

    move-result v1

    iget-object v7, p0, Lyd/a;->c:Ljava/util/Random;

    if-eqz v1, :cond_e5

    if-eq v1, v2, :cond_db

    if-eq v1, v5, :cond_c8

    if-eq v1, v4, :cond_b5

    goto :goto_ee

    :cond_b5
    sget-object v0, Lae/a;->d:[Ljava/net/Inet6Address;

    array-length v1, v0

    invoke-virtual {v7, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget-object v3, v0, v1

    sget-object v0, Lae/a;->c:[Ljava/net/Inet4Address;

    array-length v1, v0

    invoke-virtual {v7, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget-object v0, v0, v1

    goto :goto_ee

    :cond_c8
    sget-object v0, Lae/a;->c:[Ljava/net/Inet4Address;

    array-length v1, v0

    invoke-virtual {v7, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget-object v3, v0, v1

    sget-object v0, Lae/a;->d:[Ljava/net/Inet6Address;

    array-length v1, v0

    invoke-virtual {v7, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget-object v0, v0, v1

    goto :goto_ee

    :cond_db
    sget-object v1, Lae/a;->d:[Ljava/net/Inet6Address;

    array-length v2, v1

    invoke-virtual {v7, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-object v3, v1, v2

    goto :goto_ee

    :cond_e5
    sget-object v1, Lae/a;->c:[Ljava/net/Inet4Address;

    array-length v2, v1

    invoke-virtual {v7, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    aget-object v3, v1, v2

    :cond_ee
    :goto_ee
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_f3
    invoke-virtual {p0, p1, p2, v3}, Lke/b;->j(Lke/d;Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object p1
    :try_end_f7
    .catch Ljava/io/IOException; {:try_start_f3 .. :try_end_f7} :catch_f8

    return-object p1

    :catch_f8
    move-exception v2

    instance-of v3, v2, Lke/a$a;

    if-nez v3, :cond_10f

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_10b

    :try_start_102
    invoke-virtual {p0, p1, p2, v0}, Lke/b;->j(Lke/d;Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object p1
    :try_end_106
    .catch Ljava/io/IOException; {:try_start_102 .. :try_end_106} :catch_107

    return-object p1

    :catch_107
    move-exception p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10b
    invoke-static {v1}, Lne/d;->a(Ljava/util/ArrayList;)V

    return-object v6

    :cond_10f
    throw v2
.end method

.method public final j(Lke/d;Lce/a;Ljava/net/InetAddress;)Lee/c;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lce/a;->d()Lce/b;

    move-result-object v0

    iget-object v1, p1, Lke/d;->b:Ljava/util/HashMap;

    invoke-virtual {v1, p3}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_15

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1, p3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_21

    :cond_15
    invoke-virtual {v1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1cf

    :goto_21
    iget v2, p1, Lke/d;->c:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p1, Lke/d;->c:I

    iget-object v4, p1, Lke/d;->a:Lke/b;

    iget v4, v4, Lke/b;->j:I

    if-gt v2, v4, :cond_1c7

    invoke-virtual {v1, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p2, p3}, Lyd/a;->f(Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object p3

    iget-object v0, p3, Lee/c;->a:Lce/a;

    iget-boolean v1, v0, Lce/a;->e:Z

    if-eqz v1, :cond_41

    return-object p3

    :cond_41
    new-instance p3, Ljava/util/ArrayList;

    iget-object v1, v0, Lce/a;->m:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {p3, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_58
    :goto_58
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_15d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lle/u;

    const-class v5, Lle/l;

    invoke-virtual {v4, v5}, Lle/u;->c(Ljava/lang/Class;)Lle/u;

    move-result-object v4

    if-nez v4, :cond_70

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_58

    :cond_70
    iget-object v4, v4, Lle/u;->f:Lle/h;

    check-cast v4, Lle/l;

    iget-object v4, v4, Lle/t;->c:Lde/a;

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0x8

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v6, v0, Lce/a;->n:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_88
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_e2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lle/u;

    iget-object v9, v8, Lle/u;->a:Lde/a;

    iget-object v10, v8, Lle/u;->f:Lle/h;

    invoke-virtual {v9, v4}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_9f

    goto :goto_88

    :cond_9f
    iget-object v8, v8, Lle/u;->b:Lle/u$b;

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    if-eq v8, v3, :cond_c7

    const/16 v9, 0x1c

    if-eq v8, v9, :cond_ac

    goto :goto_88

    :cond_ac
    iget-object v8, v4, Lde/a;->a:Ljava/lang/String;

    check-cast v10, Lle/b;

    :try_start_b0
    iget-object v9, v10, Lle/j;->c:[B

    invoke-virtual {v9}, [B->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-static {v8, v9}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v8
    :try_end_bc
    .catch Ljava/net/UnknownHostException; {:try_start_b0 .. :try_end_bc} :catch_c0

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :catch_c0
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_c7
    iget-object v8, v4, Lde/a;->a:Ljava/lang/String;

    check-cast v10, Lle/a;

    :try_start_cb
    iget-object v9, v10, Lle/j;->c:[B

    invoke-virtual {v9}, [B->clone()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-static {v8, v9}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v8
    :try_end_d7
    .catch Ljava/net/UnknownHostException; {:try_start_cb .. :try_end_d7} :catch_db

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_88

    :catch_db
    move-exception p1

    new-instance p2, Ljava/lang/RuntimeException;

    invoke-direct {p2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_e2
    sget v4, Lyd/a;->i:I

    invoke-static {v4}, Lt1/d;->a(I)I

    move-result v6

    if-eqz v6, :cond_fb

    if-eq v6, v3, :cond_f6

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/2addr v8, v6

    goto :goto_ff

    :cond_f6
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    goto :goto_ff

    :cond_fb
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v8

    :goto_ff
    if-nez v8, :cond_104

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_127

    :cond_104
    invoke-static {v4}, Landroidx/appcompat/widget/q;->a(I)Z

    move-result v6

    iget-object v9, p0, Lyd/a;->c:Ljava/util/Random;

    if-eqz v6, :cond_10f

    invoke-static {v5, v9}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    :cond_10f
    invoke-static {v4}, Landroidx/appcompat/widget/q;->b(I)Z

    move-result v4

    if-eqz v4, :cond_118

    invoke-static {v7, v9}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    :cond_118
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    :goto_127
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_12b
    :goto_12b
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_58

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    :try_start_137
    invoke-virtual {p0, p1, p2, v5}, Lke/b;->j(Lke/d;Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object p1
    :try_end_13b
    .catch Ljava/io/IOException; {:try_start_137 .. :try_end_13b} :catch_13c

    return-object p1

    :catch_13c
    move-exception v5

    instance-of v6, v5, Lke/a$a;

    if-nez v6, :cond_15c

    sget-object v6, Ljava/util/logging/Level;->FINER:Ljava/util/logging/Level;

    const-string v7, "Exception while recursing"

    sget-object v8, Lyd/a;->h:Ljava/util/logging/Logger;

    invoke-virtual {v8, v6, v7, v5}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget v6, p1, Lke/d;->c:I

    sub-int/2addr v6, v3

    iput v6, p1, Lke/d;->c:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-nez v5, :cond_12b

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_12b

    :cond_15c
    throw v5

    :cond_15d
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_162
    :goto_162
    if-ge v2, v0, :cond_1bc

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lle/u;

    invoke-virtual {p2}, Lce/a;->d()Lce/b;

    move-result-object v5

    iget-object v4, v4, Lle/u;->f:Lle/h;

    check-cast v4, Lle/l;

    iget-object v4, v4, Lle/t;->c:Lde/a;

    iget-object v6, v5, Lce/b;->a:Lde/a;

    invoke-virtual {v6, v4}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_189

    iget-object v5, v5, Lce/b;->b:Lle/u$b;

    sget-object v6, Lle/u$b;->d:Lle/u$b;

    if-eq v5, v6, :cond_162

    sget-object v6, Lle/u$b;->h:Lle/u$b;

    if-ne v5, v6, :cond_189

    goto :goto_162

    :cond_189
    :try_start_189
    invoke-virtual {p0, p1, v4}, Lke/b;->k(Lke/d;Lde/a;)Lke/b$a;

    move-result-object v4
    :try_end_18d
    .catch Ljava/io/IOException; {:try_start_189 .. :try_end_18d} :catch_18e

    goto :goto_198

    :catch_18e
    move-exception v4

    iget v5, p1, Lke/d;->c:I

    sub-int/2addr v5, v3

    iput v5, p1, Lke/d;->c:I

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    :goto_198
    if-nez v4, :cond_19b

    goto :goto_162

    :cond_19b
    iget-object v4, v4, Lke/b$a;->a:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1a1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_162

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/net/InetAddress;

    :try_start_1ad
    invoke-virtual {p0, p1, p2, v5}, Lke/b;->j(Lke/d;Lce/a;Ljava/net/InetAddress;)Lee/c;

    move-result-object p1
    :try_end_1b1
    .catch Ljava/io/IOException; {:try_start_1ad .. :try_end_1b1} :catch_1b2

    return-object p1

    :catch_1b2
    move-exception v5

    iget v6, p1, Lke/d;->c:I

    sub-int/2addr v6, v3

    iput v6, p1, Lke/d;->c:I

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a1

    :cond_1bc
    invoke-static {v1}, Lne/d;->a(Ljava/util/ArrayList;)V

    new-instance p1, Lke/a$c;

    const-string p2, "Did not receive an authoritative answer, nor did the result contain any glue records"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c7
    new-instance p1, Lke/a$b;

    const-string p2, "Maxmimum steps reached"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1cf
    new-instance p1, Lke/a$a;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "Resolution loop detected: We already asked "

    const-string v1, " about "

    invoke-static {v0, p2, v1, p3}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final k(Lke/d;Lde/a;)Lke/b$a;
    .registers 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0x8

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v4}, Ljava/util/ArrayList;-><init>(I)V

    iget v4, v1, Lyd/a;->f:I

    invoke-static {v4}, Landroidx/appcompat/widget/q;->a(I)Z

    move-result v6

    const v7, 0xffff

    iget-object v8, v1, Lyd/a;->b:Ljava/security/SecureRandom;

    const/4 v9, 0x1

    const-wide/16 v10, -0x1

    if-eqz v6, :cond_b6

    new-instance v6, Lce/b;

    sget-object v13, Lle/u$b;->d:Lle/u$b;

    invoke-direct {v6, v2, v13}, Lce/b;-><init>(Lde/a;Lle/u$b;)V

    sget-object v13, Lce/a;->w:Ljava/util/logging/Logger;

    new-instance v13, Lce/a$a;

    invoke-direct {v13}, Ljava/lang/Object;-><init>()V

    sget-object v14, Lce/a$b;->b:Lce/a$b;

    iput-object v14, v13, Lce/a$a;->b:Lce/a$b;

    sget-object v14, Lce/a$c;->b:Lce/a$c;

    iput-object v14, v13, Lce/a$a;->c:Lce/a$c;

    iput-wide v10, v13, Lce/a$a;->k:J

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14, v9}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v14, v13, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v14, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/util/Random;->nextInt()I

    move-result v14

    and-int/2addr v14, v7

    iput v14, v13, Lce/a$a;->a:I

    invoke-virtual {v1, v13}, Lke/b;->d(Lce/a$a;)Lce/a$a;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v14, Lce/a;

    invoke-direct {v14, v13}, Lce/a;-><init>(Lce/a$a;)V

    invoke-virtual {v1, v0, v14}, Lke/b;->i(Lke/d;Lce/a;)Lee/c;

    move-result-object v13

    if-eqz v13, :cond_60

    iget-object v13, v13, Lee/c;->a:Lce/a;

    goto :goto_61

    :cond_60
    const/4 v13, 0x0

    :goto_61
    if-eqz v13, :cond_b6

    iget-object v13, v13, Lce/a;->l:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_69
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_b6

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lle/u;

    invoke-virtual {v14, v6}, Lle/u;->d(Lce/b;)Z

    move-result v15

    const v16, 0xffff

    iget-object v7, v14, Lle/u;->f:Lle/h;

    if-eqz v15, :cond_9b

    iget-object v14, v2, Lde/a;->a:Ljava/lang/String;

    check-cast v7, Lle/a;

    :try_start_84
    iget-object v7, v7, Lle/j;->c:[B

    invoke-virtual {v7}, [B->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v14, v7}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v7
    :try_end_90
    .catch Ljava/net/UnknownHostException; {:try_start_84 .. :try_end_90} :catch_94

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    :catch_94
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_9b
    iget-object v15, v14, Lle/u;->b:Lle/u$b;

    sget-object v12, Lle/u$b;->f:Lle/u$b;

    if-ne v15, v12, :cond_b2

    iget-object v12, v14, Lle/u;->a:Lde/a;

    invoke-virtual {v12, v2}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_b2

    check-cast v7, Lle/t;

    iget-object v2, v7, Lle/t;->c:Lde/a;

    invoke-virtual {v1, v0, v2}, Lke/b;->k(Lke/d;Lde/a;)Lke/b$a;

    move-result-object v0

    return-object v0

    :cond_b2
    :goto_b2
    const v7, 0xffff

    goto :goto_69

    :cond_b6
    const v16, 0xffff

    invoke-static {v4}, Landroidx/appcompat/widget/q;->b(I)Z

    move-result v4

    if-eqz v4, :cond_14d

    new-instance v4, Lce/b;

    sget-object v6, Lle/u$b;->h:Lle/u$b;

    invoke-direct {v4, v2, v6}, Lce/b;-><init>(Lde/a;Lle/u$b;)V

    sget-object v6, Lce/a;->w:Ljava/util/logging/Logger;

    new-instance v6, Lce/a$a;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    sget-object v7, Lce/a$b;->b:Lce/a$b;

    iput-object v7, v6, Lce/a$a;->b:Lce/a$b;

    sget-object v7, Lce/a$c;->b:Lce/a$c;

    iput-object v7, v6, Lce/a$a;->c:Lce/a$c;

    iput-wide v10, v6, Lce/a$a;->k:J

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v7, v6, Lce/a$a;->l:Ljava/util/ArrayList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v8}, Ljava/util/Random;->nextInt()I

    move-result v7

    and-int v7, v7, v16

    iput v7, v6, Lce/a$a;->a:I

    invoke-virtual {v1, v6}, Lke/b;->d(Lce/a$a;)Lce/a$a;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Lce/a;

    invoke-direct {v7, v6}, Lce/a;-><init>(Lce/a$a;)V

    invoke-virtual {v1, v0, v7}, Lke/b;->i(Lke/d;Lce/a;)Lee/c;

    move-result-object v6

    if-eqz v6, :cond_fe

    iget-object v12, v6, Lee/c;->a:Lce/a;

    goto :goto_ff

    :cond_fe
    const/4 v12, 0x0

    :goto_ff
    if-eqz v12, :cond_14d

    iget-object v6, v12, Lce/a;->l:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_107
    :goto_107
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_14d

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lle/u;

    invoke-virtual {v7, v4}, Lle/u;->d(Lce/b;)Z

    move-result v8

    iget-object v9, v7, Lle/u;->f:Lle/h;

    if-eqz v8, :cond_136

    iget-object v7, v2, Lde/a;->a:Ljava/lang/String;

    check-cast v9, Lle/b;

    :try_start_11f
    iget-object v8, v9, Lle/j;->c:[B

    invoke-virtual {v8}, [B->clone()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    invoke-static {v7, v8}, Ljava/net/InetAddress;->getByAddress(Ljava/lang/String;[B)Ljava/net/InetAddress;

    move-result-object v7
    :try_end_12b
    .catch Ljava/net/UnknownHostException; {:try_start_11f .. :try_end_12b} :catch_12f

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_107

    :catch_12f
    move-exception v0

    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_136
    iget-object v8, v7, Lle/u;->b:Lle/u$b;

    sget-object v10, Lle/u$b;->f:Lle/u$b;

    if-ne v8, v10, :cond_107

    iget-object v7, v7, Lle/u;->a:Lde/a;

    invoke-virtual {v7, v2}, Lde/a;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_107

    check-cast v9, Lle/t;

    iget-object v2, v9, Lle/t;->c:Lde/a;

    invoke-virtual {v1, v0, v2}, Lke/b;->k(Lke/d;Lde/a;)Lke/b$a;

    move-result-object v0

    return-object v0

    :cond_14d
    new-instance v0, Lke/b$a;

    iget-object v2, v1, Lyd/a;->c:Ljava/util/Random;

    invoke-direct {v0, v3, v5, v2}, Lke/b$a;-><init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/Random;)V

    return-object v0
.end method

###### Class ke.b.a (ke.b$a)
.class public final Lke/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/Random;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lke/b;->k:I

    sget v0, Lyd/a;->i:I

    invoke-static {v0}, Lt1/d;->a(I)I

    move-result v1

    if-eqz v1, :cond_1f

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1a

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v1

    goto :goto_23

    :cond_1a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    goto :goto_23

    :cond_1f
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_23
    if-nez v2, :cond_2a

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lke/b$a;->a:Ljava/util/List;

    return-void

    :cond_2a
    invoke-static {v0}, Landroidx/appcompat/widget/q;->a(I)Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-static {p1, p3}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    :cond_33
    invoke-static {v0}, Landroidx/appcompat/widget/q;->b(I)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-static {p2, p3}, Ljava/util/Collections;->shuffle(Ljava/util/List;Ljava/util/Random;)V

    :cond_3c
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {p3}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lke/b$a;->a:Ljava/util/List;

    return-void
.end method
