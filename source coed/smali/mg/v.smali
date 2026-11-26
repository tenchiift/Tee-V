###### Class mg.v (mg.v)
.class public final Lmg/v;
.super Ljava/lang/Object;


# direct methods
.method public static a(Lag/n;Lng/e;)V
    .registers 8

    iget-object v0, p1, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v0, p0, Lag/n;->a:Loe/i;

    iget-object v1, p1, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->b:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->d:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->e:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_22

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    goto :goto_23

    :cond_22
    const/4 v1, 0x0

    :goto_23
    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_33

    iget-object v1, v1, Lng/c;->a:Log/i;

    if-eqz v1, :cond_33

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    goto :goto_34

    :cond_33
    const/4 v1, 0x0

    :goto_34
    invoke-virtual {p0, v1}, Lag/n;->d(I)V

    iget-object v1, p1, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-object v1, p1, Lng/e;->h:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    iget-boolean v1, p1, Lng/e;->k:Z

    if-eqz v1, :cond_48

    const/16 v1, -0x3d

    goto :goto_4a

    :cond_48
    const/16 v1, -0x3e

    :goto_4a
    invoke-virtual {v0, v1}, Loe/i;->v(B)V

    iget-wide v1, p1, Lng/e;->l:J

    const-wide/16 v3, -0x20

    cmp-long v5, v1, v3

    if-gez v5, :cond_85

    const-wide/16 v3, -0x8000

    cmp-long v5, v1, v3

    if-gez v5, :cond_6f

    const-wide/32 v3, -0x80000000

    cmp-long v5, v1, v3

    if-gez v5, :cond_68

    const/16 v3, -0x2d

    invoke-virtual {v0, v3, v1, v2}, Loe/i;->A(BJ)V

    goto :goto_c3

    :cond_68
    const/16 v3, -0x2e

    long-to-int v2, v1

    invoke-virtual {v0, v3, v2}, Loe/i;->x(BI)V

    goto :goto_c3

    :cond_6f
    const-wide/16 v3, -0x80

    cmp-long v5, v1, v3

    if-gez v5, :cond_7d

    long-to-int v2, v1

    int-to-short v1, v2

    const/16 v2, -0x2f

    invoke-virtual {v0, v2, v1}, Loe/i;->D(BS)V

    goto :goto_c3

    :cond_7d
    long-to-int v2, v1

    int-to-byte v1, v2

    const/16 v2, -0x30

    invoke-virtual {v0, v2, v1}, Loe/i;->w(BB)V

    goto :goto_c3

    :cond_85
    const-wide/16 v3, 0x80

    cmp-long v5, v1, v3

    if-gez v5, :cond_91

    long-to-int v2, v1

    int-to-byte v1, v2

    invoke-virtual {v0, v1}, Loe/i;->v(B)V

    goto :goto_c3

    :cond_91
    const-wide/32 v3, 0x10000

    cmp-long v5, v1, v3

    if-gez v5, :cond_ae

    const-wide/16 v3, 0x100

    cmp-long v5, v1, v3

    if-gez v5, :cond_a6

    long-to-int v2, v1

    int-to-byte v1, v2

    const/16 v2, -0x34

    invoke-virtual {v0, v2, v1}, Loe/i;->w(BB)V

    goto :goto_c3

    :cond_a6
    long-to-int v2, v1

    int-to-short v1, v2

    const/16 v2, -0x33

    invoke-virtual {v0, v2, v1}, Loe/i;->D(BS)V

    goto :goto_c3

    :cond_ae
    const-wide v3, 0x100000000L

    cmp-long v5, v1, v3

    if-gez v5, :cond_be

    const/16 v3, -0x32

    long-to-int v2, v1

    invoke-virtual {v0, v3, v2}, Loe/i;->x(BI)V

    goto :goto_c3

    :cond_be
    const/16 v3, -0x31

    invoke-virtual {v0, v3, v1, v2}, Loe/i;->A(BJ)V

    :goto_c3
    iget v1, p1, Lng/e;->m:I

    invoke-virtual {p0, v1}, Lag/n;->d(I)V

    iget v1, p1, Lng/e;->o:I

    invoke-virtual {p0, v1}, Lag/n;->d(I)V

    iget v1, p1, Lng/e;->p:I

    invoke-virtual {p0, v1}, Lag/n;->d(I)V

    iget-wide v1, p1, Lng/e;->j:D

    invoke-virtual {v0, v1, v2}, Loe/i;->l(D)V

    iget-object p1, p1, Lng/e;->i:Lag/z;

    invoke-virtual {p1}, Lag/z;->e()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Loe/i;->p(I)V

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_ea
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_107

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lag/z$a;

    iget-object v2, v1, Lag/z$a;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v1, v1, Lag/z$a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v2}, Loe/i;->u(Ljava/lang/String;)V

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v1}, Lag/n;->e(Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_ea

    :cond_107
    return-void
.end method

.method public static b(Lag/m;Ljava/util/HashMap;B)Lng/e;
    .registers 12

    new-instance v0, Lng/e;

    invoke-direct {v0}, Lng/e;-><init>()V

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lag/m;->a:Loe/m;

    const-string v3, ""

    if-nez v1, :cond_10

    move-object v1, v3

    :cond_10
    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_17

    move-object v4, v3

    :cond_17
    invoke-virtual {v0, v1, v4}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v4, v0, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lng/e;->b:Ljava/lang/String;

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lng/e;->x(Ljava/lang/String;)V

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lng/e;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_37

    const-string v1, "?"

    :cond_37
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_45

    new-instance v4, Lng/c;

    invoke-direct {v4, v1, v1}, Lng/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p1, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_45
    check-cast v4, Lng/c;

    iput-object v4, v0, Lng/e;->f:Lng/c;

    const/4 p1, 0x0

    const/4 v1, 0x2

    if-lt p2, v1, :cond_75

    invoke-virtual {v2}, Loe/m;->x()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-lez v4, :cond_58

    goto :goto_59

    :cond_58
    move-object v5, p1

    :goto_59
    if-eqz v5, :cond_75

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v4

    sget-object v5, Log/i;->d:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Log/i;

    invoke-static {v4, v5}, Ldc/k;->x(I[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Log/i;

    if-eqz v4, :cond_75

    iget-object v5, v0, Lng/e;->f:Lng/c;

    if-eqz v5, :cond_75

    iput-object v4, v5, Lng/c;->a:Log/i;

    :cond_75
    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lng/e;->h:Ljava/lang/String;

    invoke-virtual {v2}, Loe/m;->u()Z

    move-result v4

    iput-boolean v4, v0, Lng/e;->k:Z

    invoke-virtual {v2}, Loe/m;->readByte()B

    move-result v4

    invoke-static {v4}, Loe/g$a;->a(B)Z

    move-result v5

    if-eqz v5, :cond_93

    :cond_91
    :goto_91
    int-to-long v4, v4

    goto :goto_e3

    :cond_93
    packed-switch v4, :pswitch_data_156

    const-string p0, "Integer"

    invoke-static {p0, v4}, Loe/m;->q(Ljava/lang/String;B)Loe/h;

    move-result-object p0

    throw p0

    :pswitch_9d
    invoke-virtual {v2}, Loe/m;->readLong()J

    move-result-wide v4

    goto :goto_e3

    :pswitch_a2
    invoke-virtual {v2}, Loe/m;->readInt()I

    move-result v4

    goto :goto_91

    :pswitch_a7
    invoke-virtual {v2}, Loe/m;->readShort()S

    move-result v4

    goto :goto_91

    :pswitch_ac
    invoke-virtual {v2}, Loe/m;->readByte()B

    move-result v4

    goto :goto_91

    :pswitch_b1
    invoke-virtual {v2}, Loe/m;->readLong()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v8, v4, v6

    if-ltz v8, :cond_bc

    goto :goto_e3

    :cond_bc
    invoke-static {v4, v5}, Loe/m;->l(J)Loe/e;

    move-result-object p0

    throw p0

    :pswitch_c1
    invoke-virtual {v2}, Loe/m;->readInt()I

    move-result v4

    if-gez v4, :cond_91

    const v5, 0x7fffffff

    and-int/2addr v4, v5

    int-to-long v4, v4

    const-wide v6, 0x80000000L

    add-long/2addr v4, v6

    goto :goto_e3

    :pswitch_d3
    invoke-virtual {v2}, Loe/m;->readShort()S

    move-result v4

    const v5, 0xffff

    and-int/2addr v4, v5

    goto :goto_91

    :pswitch_dc
    invoke-virtual {v2}, Loe/m;->readByte()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    goto :goto_91

    :goto_e3
    iput-wide v4, v0, Lng/e;->l:J

    invoke-virtual {v2}, Loe/m;->x()I

    move-result v4

    iput v4, v0, Lng/e;->m:I

    invoke-virtual {v2}, Loe/m;->x()I

    move-result v4

    iput v4, v0, Lng/e;->o:I

    invoke-virtual {v2}, Loe/m;->x()I

    move-result v4

    iput v4, v0, Lng/e;->p:I

    if-lt p2, v1, :cond_105

    invoke-virtual {v2}, Loe/m;->w()D

    move-result-wide v4

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    cmpl-double p2, v4, v6

    if-ltz p2, :cond_105

    iput-wide v4, v0, Lng/e;->j:D

    :cond_105
    invoke-virtual {v2}, Loe/m;->d()Loe/b;

    move-result-object p2

    sget-object v1, Loe/b;->f:Loe/b;

    if-ne p2, v1, :cond_111

    invoke-virtual {v2}, Loe/m;->D()V

    goto :goto_12f

    :cond_111
    invoke-virtual {v2}, Loe/m;->A()I

    move-result p1

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2, p1}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v1, 0x0

    :goto_11b
    if-ge v1, p1, :cond_12e

    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_124

    move-object v2, v3

    :cond_124
    invoke-virtual {p0}, Lag/m;->c()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p2, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_11b

    :cond_12e
    move-object p1, p2

    :goto_12f
    if-eqz p1, :cond_155

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_139
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_155

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p2, p1}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_139

    :cond_155
    return-object v0

    :pswitch_data_156
    .packed-switch -0x34
        :pswitch_dc
        :pswitch_d3
        :pswitch_c1
        :pswitch_b1
        :pswitch_ac
        :pswitch_a7
        :pswitch_a2
        :pswitch_9d
    .end packed-switch
.end method
