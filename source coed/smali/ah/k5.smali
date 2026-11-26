###### Class ah.k5 (ah.k5)
.class public final Lah/k5;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcg/v$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Ljh/j;Lfg/c;Lng/h;)Ljava/lang/String;
    .registers 12

    const/4 v0, 0x0

    if-eqz p0, :cond_61

    invoke-virtual {p0}, Ljh/j;->d()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Ljh/j;->c:Lfg/c;

    iget p2, p2, Lfg/c;->j:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    iget-object v1, p0, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->k:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Ljh/j;->c:Lfg/c;

    iget v2, v2, Lfg/c;->m:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-lez v2, :cond_22

    move-object v0, v3

    :cond_22
    iget-object p0, p0, Ljh/j;->c:Lfg/c;

    iget-object p0, p0, Lfg/c;->l:Ljava/lang/String;

    if-eqz p0, :cond_38

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2f

    goto :goto_3a

    :cond_2f
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    goto :goto_3a

    :cond_38
    const-string p0, ""

    :goto_3a
    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 p2, 0x1

    aput-object v1, v2, p2

    const/4 p2, 0x2

    aput-object v0, v2, p2

    const/4 p2, 0x3

    aput-object p0, v2, p2

    invoke-static {v2}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, "/"

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p0

    const-string p2, "["

    const-string v0, "]"

    invoke-static {p1, p2, p0, v0}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_61
    const-string p0, "/"

    if-eqz p1, :cond_7c

    iget-object p2, p1, Lfg/c;->i:Ljava/lang/String;

    iget-wide v0, p1, Lfg/c;->g:J

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7c
    if-eqz p2, :cond_97

    iget-object p1, p2, Lng/h;->a:Ljava/lang/String;

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_97
    return-object v0
.end method

.method public static b(Ljava/util/List;)Ljava/util/List;
    .registers 7

    sget-object v0, Lah/k5;->a:Ljava/util/List;

    if-nez v0, :cond_1c

    sget-object v0, Lcg/l;->m:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-eqz v0, :cond_19

    iget-object v0, v0, Lcg/w;->d:Lcg/r;

    check-cast v0, Lcg/v;

    if-eqz v0, :cond_19

    iget-object v0, v0, Lcg/v;->b:Ljava/util/ArrayList;

    goto :goto_1a

    :cond_19
    move-object v0, v1

    :goto_1a
    sput-object v0, Lah/k5;->a:Ljava/util/List;

    :cond_1c
    if-eqz v0, :cond_64

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_29
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcg/v$a;

    if-eqz p0, :cond_45

    iget-byte v4, v3, Lcg/v$a;->b:B

    invoke-static {v4}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v4

    invoke-interface {p0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_45

    goto :goto_29

    :cond_45
    iget-byte v4, v3, Lcg/v$a;->b:B

    const/4 v5, 0x1

    if-eq v4, v5, :cond_4d

    const/4 v5, 0x2

    if-ne v4, v5, :cond_5f

    :cond_4d
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    iget-object v3, v3, Lcg/v$a;->f:Lfg/c;

    iget-object v3, v3, Lfg/c;->i:Ljava/lang/String;

    invoke-static {v4, v3}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v3

    if-nez v3, :cond_5f

    goto :goto_29

    :cond_5f
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_29

    :cond_63
    return-object v1

    :cond_64
    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0
.end method

.method public static c(Lcc/j;Lcc/o;Ljh/j;I)V
    .registers 11

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p0, v1

    :cond_6
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_b

    move-object p1, v1

    :cond_b
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_10

    move-object p2, v1

    :cond_10
    new-instance p3, Lah/s1;

    const/4 v0, 0x2

    invoke-direct {p3, v0}, Lah/s1;-><init>(I)V

    const-string v0, "category"

    const-string v2, "channel"

    const-string v3, "type"

    if-eqz p0, :cond_60

    iget-object p1, p0, Lcc/j;->a:Ljava/lang/Object;

    move-object p2, p1

    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->r()Z

    move-result v4

    if-eqz v4, :cond_36

    sget-object v4, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v4

    if-nez v4, :cond_36

    goto/16 :goto_b3

    :cond_36
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    const-string v5, "live"

    invoke-virtual {v4, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p2, p2, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v4, v2, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p0, p0, Lcc/j;->b:Ljava/lang/Object;

    check-cast p0, Lng/c;

    if-eqz p0, :cond_50

    iget-object p0, p0, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v4, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_50
    sget-object p0, Lcg/l;->f:Lcg/l;

    new-instance p2, Lcg/w;

    const/16 v0, 0xb

    invoke-direct {p2, v1, v4, v1, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p0, p2}, Lcg/l;->a(Lcg/w;)V

    invoke-virtual {p3, p1}, Lah/s1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_60
    if-eqz p1, :cond_ac

    iget-object p0, p1, Lcc/o;->c:Ljava/lang/Object;

    iget-object p2, p1, Lcc/o;->a:Ljava/lang/Object;

    move-object v4, p2

    check-cast v4, Lng/e;

    invoke-virtual {v4}, Lng/e;->r()Z

    move-result v5

    if-eqz v5, :cond_7b

    sget-object v5, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->k()Z

    move-result v5

    if-nez v5, :cond_7b

    goto :goto_b3

    :cond_7b
    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    const-string v6, "archive"

    invoke-virtual {v5, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v4, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v5, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p1, Lcc/o;->b:Ljava/lang/Object;

    check-cast p1, Lng/c;

    if-eqz p1, :cond_95

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    invoke-virtual {v5, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_95
    sget-object p1, Lcg/l;->f:Lcg/l;

    new-instance v0, Lcg/w;

    check-cast p0, Lfg/c;

    const/16 v2, 0x9

    invoke-direct {v0, p0, v5, v1, v2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {p1, v0}, Lcg/l;->a(Lcg/w;)V

    const/16 p1, 0xd

    invoke-static {v1, p0, v1, v1, p1}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    invoke-virtual {p3, p2}, Lah/s1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_ac
    if-eqz p2, :cond_b3

    const/16 p0, 0xe

    invoke-static {p2, v1, v1, v1, p0}, Lah/k5;->d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V

    :cond_b3
    :goto_b3
    return-void
.end method

.method public static d(Ljh/j;Lfg/c;Lng/h;Ljava/lang/Integer;I)V
    .registers 13

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v3, v1

    goto :goto_8

    :cond_7
    move-object v3, p0

    :goto_8
    and-int/lit8 p0, p4, 0x2

    if-eqz p0, :cond_e

    move-object v4, v1

    goto :goto_f

    :cond_e
    move-object v4, p1

    :goto_f
    and-int/lit8 p0, p4, 0x4

    if-eqz p0, :cond_15

    move-object v5, v1

    goto :goto_16

    :cond_15
    move-object v5, p2

    :goto_16
    and-int/lit8 p0, p4, 0x8

    if-eqz p0, :cond_1c

    move-object v6, v1

    goto :goto_1d

    :cond_1c
    move-object v6, p3

    :goto_1d
    new-instance v2, Lah/j5;

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Lah/j5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    return-void
.end method

.method public static e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;
    .registers 5

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p0, v1

    :cond_6
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_b

    move-object p1, v1

    :cond_b
    invoke-static {p0, p1, v1}, Lah/k5;->a(Ljh/j;Lfg/c;Lng/h;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_12

    goto :goto_3e

    :cond_12
    invoke-static {v1}, Lah/k5;->b(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_32

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    move-object v0, p2

    check-cast v0, Lcg/v$a;

    iget-object v0, v0, Lcg/v$a;->a:Ljava/lang/String;

    invoke-static {v0, p0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_33

    :cond_32
    move-object p2, v1

    :goto_33
    check-cast p2, Lcg/v$a;

    if-eqz p2, :cond_3e

    iget p0, p2, Lcg/v$a;->d:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :cond_3e
    :goto_3e
    return-object v1
.end method
