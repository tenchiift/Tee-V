###### Class hh.z (hh.z)
.class public final Lhh/z;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Z

.field public final e:Z

.field public final f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public final g:Ljava/lang/String;

.field public final h:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V
    .registers 11

    and-int/lit8 v0, p7, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p2, v1

    :cond_6
    and-int/lit8 v0, p7, 0x4

    if-eqz v0, :cond_b

    move-object p3, v1

    :cond_b
    and-int/lit8 v0, p7, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_11

    const/4 p4, 0x0

    :cond_11
    and-int/lit8 v0, p7, 0x20

    if-eqz v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v2, 0x1

    :goto_17
    and-int/lit8 v0, p7, 0x40

    if-eqz v0, :cond_1c

    move-object p5, v1

    :cond_1c
    and-int/lit16 p7, p7, 0x80

    if-eqz p7, :cond_21

    move-object p6, v1

    :cond_21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lhh/z;->a:I

    iput-object p2, p0, Lhh/z;->b:Ljava/lang/String;

    iput-object p3, p0, Lhh/z;->c:Ljava/util/List;

    iput-boolean p4, p0, Lhh/z;->d:Z

    iput-boolean v2, p0, Lhh/z;->e:Z

    iput-object p5, p0, Lhh/z;->f:Landroid/util/SparseArray;

    iput-object p6, p0, Lhh/z;->g:Ljava/lang/String;

    if-nez p2, :cond_40

    const-wide p1, 0x1d4700000000L

    sget-object p3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_4c

    :cond_40
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {p1}, Lokhttp3/internal/Util;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    :goto_4c
    iput-object p1, p0, Lhh/z;->h:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 10

    const-string v0, " "

    iget v1, p0, Lhh/z;->a:I

    iget-object v2, p0, Lhh/z;->c:Ljava/util/List;

    if-nez v2, :cond_30

    const/16 v2, 0xa

    if-gt v1, v2, :cond_11

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_11
    iget-object v2, p0, Lhh/z;->g:Ljava/lang/String;

    if-nez v2, :cond_1d

    sget-object v2, Lvh/y0;->a:Lvh/y0;

    iget-object v3, p0, Lhh/z;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_1d
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_30
    check-cast v2, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3b
    :goto_3b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v4, v5}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object v4

    if-eqz v4, :cond_55

    iget-object v4, v4, Log/a0$a;->d:Ljava/lang/String;

    goto :goto_56

    :cond_55
    const/4 v4, 0x0

    :goto_56
    if-eqz v4, :cond_3b

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    :cond_5c
    const-wide v4, 0x1d6000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x0

    const/16 v8, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_5

    goto/16 :goto_7b

    :cond_5
    instance-of v1, p1, Lhh/z;

    const/4 v2, 0x0

    if-nez v1, :cond_c

    goto/16 :goto_7a

    :cond_c
    check-cast p1, Lhh/z;

    iget-object v1, p1, Lhh/z;->b:Ljava/lang/String;

    iget-object v3, p1, Lhh/z;->c:Ljava/util/List;

    iget-object v4, p0, Lhh/z;->c:Ljava/util/List;

    invoke-static {v4, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    goto :goto_7a

    :cond_1b
    iget-boolean v3, p0, Lhh/z;->e:Z

    iget-boolean v4, p1, Lhh/z;->e:Z

    if-eq v3, v4, :cond_22

    goto :goto_7a

    :cond_22
    iget-object v3, p0, Lhh/z;->f:Landroid/util/SparseArray;

    iget-object p1, p1, Lhh/z;->f:Landroid/util/SparseArray;

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    goto :goto_7a

    :cond_2d
    iget-object p1, p0, Lhh/z;->b:Ljava/lang/String;

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7b

    if-eqz p1, :cond_7a

    const-wide v3, 0x1d4800000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-ne v3, v0, :cond_7a

    if-eqz v1, :cond_7a

    const-wide v3, 0x1d4d00000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-ne v3, v0, :cond_7a

    const-wide v3, 0x1d5200000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x1d5600000000L

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7a

    goto :goto_7b

    :cond_7a
    :goto_7a
    return v2

    :cond_7b
    :goto_7b
    return v0
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lhh/z;->c:Ljava/util/List;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EPG {"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lhh/z;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lhh/z;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class hh.z.a (hh.z$a)
.class public final Lhh/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/util/ArrayList;Lhh/o;Z)Ljava/util/List;
    .registers 26

    move-object/from16 v0, p0

    const-wide v1, 0x1c3400000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x1c4400000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-nez v2, :cond_47

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :cond_28
    :goto_28
    if-ge v6, v2, :cond_47

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lhh/z;

    iget-object v7, v7, Lhh/z;->b:Ljava/lang/String;

    if-eqz v7, :cond_28

    const-wide v8, 0x1c4a00000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_28

    :cond_47
    sget-object v2, Lkg/g3;->m4:Lkg/g3;

    const/16 v6, 0x3b

    invoke-static {v2, v6}, Lkg/g3;->s(Lkg/g3;C)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_61

    const/16 v6, 0x64

    goto :goto_62

    :cond_61
    const/4 v6, 0x1

    :goto_62
    invoke-static {v2, v6}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_71
    :goto_71
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_91

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/String;

    const-wide v10, 0x1c4e00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_71

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_71

    :cond_91
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v8, 0x0

    :goto_96
    const/4 v9, 0x6

    if-ge v8, v2, :cond_161

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v8, v8, 0x1

    check-cast v10, Ljava/lang/String;

    const/16 v11, 0x7c

    invoke-static {v10, v11, v4, v9}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result v9

    const/4 v11, -0x1

    if-ne v9, v11, :cond_ac

    move-object v12, v10

    goto :goto_b8

    :cond_ac
    invoke-virtual {v10, v4, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x1c5000000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_b8
    if-ne v9, v11, :cond_bc

    move-object v9, v5

    goto :goto_ce

    :cond_bc
    add-int/lit8 v9, v9, 0x1

    invoke-virtual {v10, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x1c5f00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v9}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_ce
    const-wide v10, 0x1c6e00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_15d

    if-nez v9, :cond_f1

    const-wide v10, 0x1c7200000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v10}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_f2

    :cond_f1
    move-object v10, v9

    :goto_f2
    if-nez v9, :cond_12e

    const-wide v13, 0x1c7600000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_112

    const-wide v13, 0x1c8000000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v10, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_12e

    :cond_112
    :try_start_112
    invoke-static {v12}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "\u00bb"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10
    :try_end_12e
    .catch Ljava/lang/Exception; {:try_start_112 .. :try_end_12e} :catch_12e

    :catch_12e
    :cond_12e
    move-object/from16 v21, v10

    const-wide v9, 0x1c8a00000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v15, Lhh/z;

    move-object/from16 v10, p1

    iget-object v11, v10, Lhh/o;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v11}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v16

    sget-object v11, Lkg/g3;->n4:Lkg/g3;

    invoke-virtual {v11, v7}, Lkg/g3;->l(Z)Z

    move-result v19

    const/16 v20, 0x0

    const/16 v22, 0x74

    const/16 v18, 0x0

    move-object/from16 v17, v12

    invoke-direct/range {v15 .. v22}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-interface {v1, v9, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_96

    :cond_15d
    move-object/from16 v10, p1

    goto/16 :goto_96

    :cond_161
    new-instance v2, Lah/r2;

    invoke-direct {v2, v0, v7}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    new-instance v6, Lcc/n;

    invoke-direct {v6, v2}, Lcc/n;-><init>(Lpc/a;)V

    if-eqz p2, :cond_2fa

    sget-boolean v2, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v2, :cond_2fa

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_178

    goto :goto_194

    :cond_178
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_180
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_194

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    if-eqz v8, :cond_180

    goto/16 :goto_2fa

    :cond_194
    :goto_194
    invoke-static {}, Lvh/z;->c()Z

    move-result v2

    if-nez v2, :cond_1d4

    sget-object v2, Log/a0;->c:Ljava/util/List;

    check-cast v2, Ljava/lang/Iterable;

    instance-of v8, v2, Ljava/util/Collection;

    if-eqz v8, :cond_1ad

    move-object v8, v2

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1ad

    goto/16 :goto_2ca

    :cond_1ad
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1b1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2ca

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Log/a0$a;

    iget-object v8, v8, Log/a0$a;->l:Log/v;

    if-eqz v8, :cond_1c2

    goto :goto_1c3

    :cond_1c2
    move-object v8, v5

    :goto_1c3
    iget-object v8, v8, Log/v;->o:[Ljava/lang/String;

    const-wide v10, 0x1c8e00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Ldc/k;->u([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1b1

    :cond_1d4
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-wide v10, 0x1c9100000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v8

    const-wide v10, 0x1c9900000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v8, v8, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lcc/j;

    invoke-direct {v10, v2, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-wide v11, 0x1ca400000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/4 v11, 0x4

    invoke-static {v11, v8, v5}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v8

    const-wide v11, 0x1cae00000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v11, 0x1cb200000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v8, v11}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v8, v8, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v8}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v11, Lcc/j;

    invoke-direct {v11, v2, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-wide v12, 0x1cbd00000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v8, v5}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v5

    const-wide v8, 0x1cca00000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v5, v5, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v5}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcc/j;

    invoke-direct {v8, v2, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x3

    new-array v2, v2, [Lcc/j;

    aput-object v10, v2, v4

    aput-object v11, v2, v7

    const/4 v4, 0x2

    aput-object v8, v2, v4

    invoke-static {v2}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_271
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2ca

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v8

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljava/lang/String;

    const-wide v4, 0x1cd700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/AbstractMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_271

    const-wide v4, 0x1cdb00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v9, v4}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lhh/z;

    const/4 v13, 0x0

    const/16 v14, 0xfc

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v14}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-interface {v1, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Log/a0;->c:Ljava/util/List;

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->size()I

    move-result v4

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-gt v4, v5, :cond_271

    :cond_2ca
    :goto_2ca
    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2fa

    const-wide v4, 0x1cdf00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lhh/z;

    const-wide v5, 0x1cf100000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x0

    const/16 v11, 0xfc

    const/16 v5, 0x8

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-interface {v1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2fa
    :goto_2fa
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-wide v1, 0x1d3500000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Ldc/s;->Z(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static b(Lhh/o;Log/a0$a;)Ljava/util/ArrayList;
    .registers 21

    move-object/from16 v0, p0

    const-wide v1, 0x1c0f00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_18

    invoke-static/range {p1 .. p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_1a

    :cond_18
    sget-object v2, Log/a0;->c:Ljava/util/List;

    :goto_1a
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_185

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/a0$a;

    iget-object v7, v4, Log/a0$a;->l:Log/v;

    iget-object v8, v4, Log/a0$a;->m:Lag/z;

    const/4 v9, 0x0

    if-eqz v7, :cond_34

    goto :goto_35

    :cond_34
    move-object v7, v9

    :goto_35
    invoke-virtual {v7}, Log/v;->a()Z

    move-result v7

    if-nez v7, :cond_1e

    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    const-wide v10, 0x1c1500000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    const-wide v11, 0x1c1a00000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b4

    iget-object v10, v4, Log/a0$a;->j:Log/m;

    if-eqz v10, :cond_61

    goto :goto_62

    :cond_61
    move-object v10, v9

    :goto_62
    invoke-virtual {v10}, Log/m;->r()Z

    move-result v10

    if-eqz v10, :cond_83

    new-instance v11, Lhh/z;

    iget v10, v4, Log/a0$a;->a:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v10}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    const/16 v17, 0x0

    const/16 v18, 0xfa

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v11 .. v18}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_83
    iget-object v10, v4, Log/a0$a;->j:Log/m;

    if-eqz v10, :cond_88

    move-object v9, v10

    :cond_88
    invoke-virtual {v9, v0}, Log/m;->i(Lhh/o;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_92
    :goto_92
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lhh/z;

    iget-object v11, v10, Lhh/z;->b:Ljava/lang/String;

    if-nez v11, :cond_a3

    goto :goto_92

    :cond_a3
    iget-object v12, v10, Lhh/z;->f:Landroid/util/SparseArray;

    if-nez v12, :cond_ad

    invoke-virtual {v7, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_92

    :cond_ad
    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_92

    :cond_b4
    const-wide v9, 0x1c1c00000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-wide v10, 0x1c2000000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x1c2500000000L

    invoke-static {v11, v12, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x1c2a00000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v13, 0x1c2f00000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    filled-new-array {v9, v10, v11, v12, v13}, [Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_f4
    :goto_f4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_110

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v8, v11}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_f4

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f4

    :cond_110
    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v8

    if-eqz v8, :cond_11d

    const/4 v6, 0x5

    :cond_11d
    invoke-static {v10, v6}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v6}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_130
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_14e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    sget-object v10, Lfh/i0;->e:Lfh/i0$a;

    new-instance v11, Lfh/i0$b;

    invoke-direct {v11, v4, v5, v5}, Lfh/i0$b;-><init>(Log/a0$a;II)V

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9, v11}, Lfh/i0$a;->b(Ljava/lang/String;Lfh/i0$b;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_130

    :cond_14e
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v6

    :cond_152
    :goto_152
    if-ge v5, v6, :cond_1e

    invoke-virtual {v8, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v5, v5, 0x1

    move-object v12, v9

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v7, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_152

    new-instance v10, Lhh/z;

    iget-object v9, v0, Lhh/o;->c:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v9}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v11

    iget v9, v4, Log/a0$a;->a:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    const/16 v16, 0x0

    const/16 v17, 0xf8

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v17}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-virtual {v1, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_152

    :cond_185
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v6, :cond_256

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_195
    if-ge v3, v2, :cond_1ae

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v7, v4

    check-cast v7, Lhh/z;

    iget-object v8, v7, Lhh/z;->b:Ljava/lang/String;

    if-nez v8, :cond_1a5

    goto :goto_195

    :cond_1a5
    iget-object v7, v7, Lhh/z;->f:Landroid/util/SparseArray;

    if-eqz v7, :cond_1aa

    goto :goto_195

    :cond_1aa
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_195

    :cond_1ae
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_1bc
    if-ge v4, v3, :cond_1f4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v4, v4, 0x1

    check-cast v7, Lhh/z;

    iget-object v8, v7, Lhh/z;->b:Ljava/lang/String;

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :cond_1d2
    :goto_1d2
    if-ge v11, v10, :cond_1eb

    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    add-int/lit8 v11, v11, 0x1

    move-object v13, v12

    check-cast v13, Lhh/z;

    iget-object v13, v13, Lhh/z;->b:Ljava/lang/String;

    iget-object v14, v7, Lhh/z;->b:Ljava/lang/String;

    invoke-static {v13, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1d2

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d2

    :cond_1eb
    new-instance v7, Lcc/j;

    invoke-direct {v7, v8, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1bc

    :cond_1f4
    invoke-static {v2}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1fe
    :goto_1fe
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_256

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    move-object v9, v3

    check-cast v9, Ljava/lang/String;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-eq v3, v6, :cond_1fe

    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    invoke-static {v2}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lhh/z;

    iget v8, v2, Lhh/z;->a:I

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_234
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_248

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lhh/z;

    iget-object v3, v3, Lhh/z;->c:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3, v10}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_234

    :cond_248
    new-instance v7, Lhh/z;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xf8

    invoke-direct/range {v7 .. v14}, Lhh/z;-><init>(ILjava/lang/String;Ljava/util/List;ZLandroid/util/SparseArray;Ljava/lang/String;I)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1fe

    :cond_256
    return-object v1
.end method
