###### Class ed.j (ed.j)
.class public Led/j;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Ljava/io/OutputStream;Ljava/lang/String;)V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_11

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    invoke-virtual {p0, v1}, Ljava/io/OutputStream;->write(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_11
    return-void
.end method

.method public static final b()Ljava/util/LinkedHashMap;
    .registers 4

    const/16 v0, 0x2b

    new-array v0, v0, [Lkg/g3;

    sget-object v1, Lkg/g3;->Y1:Lkg/g3;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->Z1:Lkg/g3;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->a2:Lkg/g3;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->b2:Lkg/g3;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->c2:Lkg/g3;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->d2:Lkg/g3;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->e2:Lkg/g3;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->f2:Lkg/g3;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->g2:Lkg/g3;

    const/16 v2, 0x8

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->h2:Lkg/g3;

    const/16 v2, 0x9

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->i2:Lkg/g3;

    const/16 v2, 0xa

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->j2:Lkg/g3;

    const/16 v2, 0xb

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->k2:Lkg/g3;

    const/16 v2, 0xc

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->l2:Lkg/g3;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->m2:Lkg/g3;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->n2:Lkg/g3;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->o2:Lkg/g3;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lkg/g3;->p2:Lkg/g3;

    const/16 v3, 0x11

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->q2:Lkg/g3;

    const/16 v3, 0x12

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->r2:Lkg/g3;

    const/16 v3, 0x13

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->s2:Lkg/g3;

    const/16 v3, 0x14

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->t2:Lkg/g3;

    const/16 v3, 0x15

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->u2:Lkg/g3;

    const/16 v3, 0x16

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->v2:Lkg/g3;

    const/16 v3, 0x17

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->w2:Lkg/g3;

    const/16 v3, 0x18

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->x2:Lkg/g3;

    const/16 v3, 0x19

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->y2:Lkg/g3;

    const/16 v3, 0x1a

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->z2:Lkg/g3;

    const/16 v3, 0x1b

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->A2:Lkg/g3;

    const/16 v3, 0x1c

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->B2:Lkg/g3;

    const/16 v3, 0x1d

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->C2:Lkg/g3;

    const/16 v3, 0x1e

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->D2:Lkg/g3;

    const/16 v3, 0x1f

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->E2:Lkg/g3;

    const/16 v3, 0x20

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->F2:Lkg/g3;

    const/16 v3, 0x21

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->G2:Lkg/g3;

    const/16 v3, 0x22

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->H2:Lkg/g3;

    const/16 v3, 0x23

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->I2:Lkg/g3;

    const/16 v3, 0x24

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->J2:Lkg/g3;

    const/16 v3, 0x25

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->K2:Lkg/g3;

    const/16 v3, 0x26

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->L2:Lkg/g3;

    const/16 v3, 0x27

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->M2:Lkg/g3;

    const/16 v3, 0x28

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->N2:Lkg/g3;

    const/16 v3, 0x29

    aput-object v1, v0, v3

    sget-object v1, Lkg/g3;->O2:Lkg/g3;

    const/16 v3, 0x2a

    aput-object v1, v0, v3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    if-ge v3, v2, :cond_111

    goto :goto_112

    :cond_111
    move v2, v3

    :goto_112
    invoke-direct {v1, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_119
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_12b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lkg/g3;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_119

    :cond_12b
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public static final c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    if-nez p0, :cond_3

    return-object p1

    :cond_3
    instance-of v0, p0, Ljava/util/ArrayList;

    if-eqz v0, :cond_e

    move-object v0, p0

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0

    :cond_e
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method


# virtual methods
.method public d(Z)V
    .registers 2

    return-void
.end method

.method public e(Z)V
    .registers 2

    return-void
.end method
