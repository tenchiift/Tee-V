###### Class xc.n (xc.n)
.class public Lxc/n;
.super Lxc/l;


# direct methods
.method public static synthetic A(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    return p0
.end method

.method public static B(Ljava/lang/String;C)Z
    .registers 5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_18

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x1

    sub-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0, p1, v1}, La4/c;->i(CCZ)Z

    move-result p0

    if-eqz p0, :cond_18

    return v2

    :cond_18
    return v1
.end method

.method public static C(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    invoke-static {p0}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int v3, v0, v1

    const/4 v5, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x0

    move-object v2, p0

    move-object v4, p1

    invoke-static/range {v2 .. v7}, Lxc/n;->Q(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result p0

    return p0
.end method

.method public static final D(Ljava/lang/CharSequence;)I
    .registers 1

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    return p0
.end method

.method public static E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I
    .registers 10

    if-nez p3, :cond_e

    instance-of v0, p0, Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_e

    :cond_7
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    return p0

    :cond_e
    :goto_e
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, p3

    invoke-static/range {v0 .. v5}, Lxc/n;->F(Ljava/lang/CharSequence;Ljava/lang/CharSequence;IIZZ)I

    move-result p0

    return p0
.end method

.method public static final F(Ljava/lang/CharSequence;Ljava/lang/CharSequence;IIZZ)I
    .registers 20

    move/from16 v1, p2

    move/from16 v3, p3

    const/4 v4, 0x0

    if-nez p5, :cond_18

    new-instance v5, Luc/f;

    if-gez v1, :cond_c

    const/4 v1, 0x0

    :cond_c
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v4

    if-le v3, v4, :cond_13

    move v3, v4

    :cond_13
    const/4 v4, 0x1

    invoke-direct {v5, v1, v3, v4}, Luc/d;-><init>(III)V

    goto :goto_26

    :cond_18
    invoke-static {p0}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result v5

    if-le v1, v5, :cond_1f

    move v1, v5

    :cond_1f
    if-gez v3, :cond_22

    const/4 v3, 0x0

    :cond_22
    invoke-static {v1, v3}, Luc/j;->s(II)Luc/d;

    move-result-object v5

    :goto_26
    iget v6, v5, Luc/d;->c:I

    iget v7, v5, Luc/d;->b:I

    iget v1, v5, Luc/d;->a:I

    instance-of v3, p0, Ljava/lang/String;

    if-eqz v3, :cond_5c

    instance-of v3, p1, Ljava/lang/String;

    if-eqz v3, :cond_5c

    if-lez v6, :cond_38

    if-le v1, v7, :cond_3c

    :cond_38
    if-gez v6, :cond_79

    if-gt v7, v1, :cond_79

    :cond_3c
    move v12, v1

    :goto_3d
    move-object v8, p1

    check-cast v8, Ljava/lang/String;

    move-object v11, p0

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v10, 0x0

    if-nez p4, :cond_4f

    invoke-virtual {v8, v10, v11, v12, v13}, Ljava/lang/String;->regionMatches(ILjava/lang/String;II)Z

    move-result v1

    goto :goto_55

    :cond_4f
    move/from16 v9, p4

    invoke-virtual/range {v8 .. v13}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result v1

    :goto_55
    if-eqz v1, :cond_58

    return v12

    :cond_58
    if-eq v12, v7, :cond_79

    add-int/2addr v12, v6

    goto :goto_3d

    :cond_5c
    if-lez v6, :cond_60

    if-le v1, v7, :cond_64

    :cond_60
    if-gez v6, :cond_79

    if-gt v7, v1, :cond_79

    :cond_64
    move v3, v1

    :goto_65
    const/4 v1, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    move-object v2, p0

    move-object v0, p1

    move/from16 v5, p4

    invoke-static/range {v0 .. v5}, Lxc/n;->Q(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result v1

    if-eqz v1, :cond_75

    return v3

    :cond_75
    if-eq v3, v7, :cond_79

    add-int/2addr v3, v6

    goto :goto_65

    :cond_79
    const/4 v0, -0x1

    return v0
.end method

.method public static G(Ljava/lang/CharSequence;CII)I
    .registers 5

    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    const/4 p2, 0x0

    :cond_6
    instance-of p3, p0, Ljava/lang/String;

    if-nez p3, :cond_14

    const/4 p3, 0x1

    new-array p3, p3, [C

    aput-char p1, p3, v0

    invoke-static {p0, p3, p2, v0}, Lxc/n;->I(Ljava/lang/CharSequence;[CIZ)I

    move-result p0

    return p0

    :cond_14
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    return p0
.end method

.method public static synthetic H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I
    .registers 7

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p2, 0x0

    :cond_6
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_b

    const/4 p3, 0x0

    :cond_b
    invoke-static {p0, p1, p2, p3}, Lxc/n;->E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result p0

    return p0
.end method

.method public static final I(Ljava/lang/CharSequence;[CIZ)I
    .registers 10

    const/4 v0, 0x0

    if-nez p3, :cond_29

    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_29

    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_29

    array-length p3, p1

    if-eqz p3, :cond_21

    if-ne p3, v2, :cond_19

    aget-char p1, p1, v0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->indexOf(II)I

    move-result p0

    return p0

    :cond_19
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Array has more than one element."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_21
    new-instance p0, Ljava/util/NoSuchElementException;

    const-string p1, "Array is empty."

    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_29
    if-gez p2, :cond_2c

    const/4 p2, 0x0

    :cond_2c
    invoke-static {p0}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result v1

    if-gt p2, v1, :cond_4b

    :goto_32
    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    array-length v3, p1

    const/4 v4, 0x0

    :goto_38
    if-ge v4, v3, :cond_46

    aget-char v5, p1, v4

    invoke-static {v5, v2, p3}, La4/c;->i(CCZ)Z

    move-result v5

    if-eqz v5, :cond_43

    return p2

    :cond_43
    add-int/lit8 v4, v4, 0x1

    goto :goto_38

    :cond_46
    if-eq p2, v1, :cond_4b

    add-int/lit8 p2, p2, 0x1

    goto :goto_32

    :cond_4b
    const/4 p0, -0x1

    return p0
.end method

.method public static J(Ljava/lang/CharSequence;)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_16

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    invoke-static {v2}, La4/c;->l(C)Z

    move-result v2

    if-nez v2, :cond_13

    return v0

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    const/4 p0, 0x1

    return p0
.end method

.method public static K(ILjava/lang/String;Ljava/lang/String;)I
    .registers 9

    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_a

    invoke-static {p1}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result p0

    move v2, p0

    goto :goto_c

    :cond_a
    const/4 p0, 0x0

    const/4 v2, 0x0

    :goto_c
    invoke-static {p1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1c

    const/4 v3, 0x0

    const/4 v5, 0x1

    const/4 v4, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Lxc/n;->F(Ljava/lang/CharSequence;Ljava/lang/CharSequence;IIZZ)I

    move-result p0

    return p0

    :cond_1c
    move-object v0, p1

    move-object v1, p2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static L(Ljava/lang/CharSequence;CII)I
    .registers 6

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_8

    invoke-static {p0}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result p2

    :cond_8
    instance-of p3, p0, Ljava/lang/String;

    if-nez p3, :cond_3a

    const/4 p3, 0x1

    new-array p3, p3, [C

    const/4 v0, 0x0

    aput-char p1, p3, v0

    instance-of p1, p0, Ljava/lang/String;

    if-eqz p1, :cond_1f

    aget-char p1, p3, v0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    return p0

    :cond_1f
    invoke-static {p0}, Lxc/n;->D(Ljava/lang/CharSequence;)I

    move-result p1

    if-le p2, p1, :cond_26

    move p2, p1

    :cond_26
    :goto_26
    const/4 p1, -0x1

    if-ge p1, p2, :cond_39

    invoke-interface {p0, p2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p1

    aget-char v1, p3, v0

    invoke-static {v1, p1, v0}, La4/c;->i(CCZ)Z

    move-result p1

    if-eqz p1, :cond_36

    return p2

    :cond_36
    add-int/lit8 p2, p2, -0x1

    goto :goto_26

    :cond_39
    return p1

    :cond_3a
    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result p0

    return p0
.end method

.method public static M(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    new-instance v0, Lxc/c;

    invoke-direct {v0, p0}, Lxc/c;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Lxc/c;->hasNext()Z

    move-result p0

    if-nez p0, :cond_e

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_e
    invoke-virtual {v0}, Lxc/c;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0}, Lxc/c;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_25
    invoke-virtual {v0}, Lxc/c;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_33

    invoke-virtual {v0}, Lxc/c;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    :cond_33
    return-object v1
.end method

.method public static N(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-gt v1, v0, :cond_11

    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_2c

    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr v1, p0

    const/4 p0, 0x1

    if-gt p0, v1, :cond_2b

    :goto_21
    const/16 v2, 0x30

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq p0, v1, :cond_2b

    add-int/lit8 p0, p0, 0x1

    goto :goto_21

    :cond_2b
    move-object p0, v0

    :goto_2c
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static O(ILjava/lang/String;)Ljava/lang/String;
    .registers 5

    if-ltz p0, :cond_32

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-gt p0, v0, :cond_12

    const/4 p0, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, p0, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    goto :goto_2d

    :cond_12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr p0, v1

    const/4 v1, 0x1

    if-gt v1, p0, :cond_29

    :goto_1f
    const/16 v2, 0x30

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eq v1, p0, :cond_29

    add-int/lit8 v1, v1, 0x1

    goto :goto_1f

    :cond_29
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-object p0, v0

    :goto_2d
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_32
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Desired length "

    const-string v1, " is less than zero."

    invoke-static {p0, v0, v1}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static P(Ljava/lang/CharSequence;[CI)Lxc/b;
    .registers 6

    invoke-static {p2}, Lxc/n;->U(I)V

    new-instance v0, Lxc/b;

    new-instance v1, Lcom/unity3d/services/core/configuration/b;

    const/4 v2, 0x4

    invoke-direct {v1, p1, v2}, Lcom/unity3d/services/core/configuration/b;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v0, p0, p2, v1}, Lxc/b;-><init>(Ljava/lang/CharSequence;ILpc/p;)V

    return-object v0
.end method

.method public static final Q(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z
    .registers 10

    const/4 v0, 0x0

    if-ltz p3, :cond_2f

    if-ltz p1, :cond_2f

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, p4

    if-gt p1, v1, :cond_2f

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v1

    sub-int/2addr v1, p4

    if-le p3, v1, :cond_14

    goto :goto_2f

    :cond_14
    const/4 v1, 0x0

    :goto_15
    if-ge v1, p4, :cond_2d

    add-int v2, p1, v1

    invoke-interface {p0, v2}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    add-int v3, p3, v1

    invoke-interface {p2, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    invoke-static {v2, v3, p5}, La4/c;->i(CCZ)Z

    move-result v2

    if-nez v2, :cond_2a

    return v0

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    :cond_2d
    const/4 p0, 0x1

    return p0

    :cond_2f
    :goto_2f
    return v0
.end method

.method public static R(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1}, Lxc/n;->a0(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_e
    return-object p0
.end method

.method public static S(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0, p1}, Lxc/n;->C(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr v0, p1

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_14
    return-object p0
.end method

.method public static T(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_1a

    const-string v0, "\""

    invoke-static {p0, v0}, Lxc/n;->a0(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-static {p0, v0}, Lxc/n;->C(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    invoke-static {v0, v0, p0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1a
    return-object p0
.end method

.method public static final U(I)V
    .registers 2

    if-ltz p0, :cond_3

    return-void

    :cond_3
    const-string v0, "Limit must be non-negative, but was "

    invoke-static {p0, v0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static final V(Ljava/lang/CharSequence;Ljava/lang/String;I)Ljava/util/List;
    .registers 11

    invoke-static {p2}, Lxc/n;->U(I)V

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, v0}, Lxc/n;->E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_52

    const/4 v3, 0x1

    if-ne p2, v3, :cond_f

    goto :goto_52

    :cond_f
    if-lez p2, :cond_13

    const/4 v4, 0x1

    goto :goto_14

    :cond_13
    const/4 v4, 0x0

    :goto_14
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    if-eqz v4, :cond_1e

    if-le p2, v6, :cond_1d

    goto :goto_1e

    :cond_1d
    move v6, p2

    :cond_1e
    :goto_1e
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    :cond_22
    invoke-interface {p0, v6, v1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/2addr v6, v1

    if-eqz v4, :cond_3c

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v7, p2, -0x1

    if-eq v1, v7, :cond_42

    :cond_3c
    invoke-static {p0, p1, v6, v0}, Lxc/n;->E(Ljava/lang/CharSequence;Ljava/lang/String;IZ)I

    move-result v1

    if-ne v1, v2, :cond_22

    :cond_42
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result p1

    invoke-interface {p0, v6, p1}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v5

    :cond_52
    :goto_52
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static W(Ljava/lang/CharSequence;[CI)Ljava/util/List;
    .registers 6

    and-int/lit8 p2, p2, 0x4

    const/4 v0, 0x0

    if-eqz p2, :cond_7

    const/4 p2, 0x0

    goto :goto_8

    :cond_7
    const/4 p2, 0x2

    :goto_8
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_17

    aget-char p1, p1, v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lxc/n;->V(Ljava/lang/CharSequence;Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_17
    invoke-static {p0, p1, p2}, Lxc/n;->P(Ljava/lang/CharSequence;[CI)Lxc/b;

    move-result-object p1

    new-instance p2, Lwc/n;

    invoke-direct {p2, p1}, Lwc/n;-><init>(Lxc/b;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-static {p2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p2}, Lwc/n;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2d
    move-object v0, p2

    check-cast v0, Lxc/b$a;

    invoke-virtual {v0}, Lxc/b$a;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4d

    invoke-virtual {v0}, Lxc/b$a;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Luc/f;

    iget v1, v0, Luc/d;->a:I

    iget v0, v0, Luc/d;->b:I

    add-int/2addr v0, v2

    invoke-interface {p0, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    :cond_4d
    return-object p1
.end method

.method public static X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;
    .registers 7

    and-int/lit8 p3, p3, 0x4

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    const/4 p2, 0x0

    :cond_6
    array-length p3, p1

    const/4 v1, 0x1

    if-ne p3, v1, :cond_18

    aget-object p3, p1, v0

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_13

    goto :goto_18

    :cond_13
    invoke-static {p0, p3, p2}, Lxc/n;->V(Ljava/lang/CharSequence;Ljava/lang/String;I)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_18
    :goto_18
    invoke-static {p2}, Lxc/n;->U(I)V

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    new-instance p3, Lxc/b;

    new-instance v0, Lch/i;

    const/4 v2, 0x2

    invoke-direct {v0, p1, v2}, Lch/i;-><init>(Ljava/lang/Object;I)V

    invoke-direct {p3, p0, p2, v0}, Lxc/b;-><init>(Ljava/lang/CharSequence;ILpc/p;)V

    new-instance p1, Lwc/n;

    invoke-direct {p1, p3}, Lwc/n;-><init>(Lxc/b;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result p3

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p1}, Lwc/n;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3c
    move-object p3, p1

    check-cast p3, Lxc/b$a;

    invoke-virtual {p3}, Lxc/b$a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-virtual {p3}, Lxc/b$a;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Luc/f;

    iget v0, p3, Luc/d;->a:I

    iget p3, p3, Luc/d;->b:I

    add-int/2addr p3, v1

    invoke-interface {p0, v0, p3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    :cond_5c
    return-object p2
.end method

.method public static Y(Ljava/lang/String;[C)Lwc/t;
    .registers 4

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lxc/n;->P(Ljava/lang/CharSequence;[CI)Lxc/b;

    move-result-object p1

    new-instance v0, Lch/j;

    const/16 v1, 0x8

    invoke-direct {v0, p0, v1}, Lch/j;-><init>(Ljava/lang/Object;I)V

    new-instance p0, Lwc/t;

    invoke-direct {p0, p1, v0}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    return-object p0
.end method

.method public static Z(Ljava/lang/CharSequence;C)Z
    .registers 4

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_13

    invoke-interface {p0, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result p0

    invoke-static {p0, p1, v1}, La4/c;->i(CCZ)Z

    move-result p0

    if-eqz p0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    return v1
.end method

.method public static a0(Ljava/lang/String;Ljava/lang/CharSequence;)Z
    .registers 8

    invoke-static {p0}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    instance-of v0, p1, Ljava/lang/String;

    if-eqz v0, :cond_12

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0

    :cond_12
    const/4 v3, 0x0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v1, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v5}, Lxc/n;->Q(Ljava/lang/CharSequence;ILjava/lang/CharSequence;IIZ)Z

    move-result p0

    return p0
.end method

.method public static b0(Ljava/lang/String;Luc/f;)Ljava/lang/String;
    .registers 3

    iget v0, p1, Luc/d;->a:I

    iget p1, p1, Luc/d;->b:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p1, p0, v0, v1}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_a

    return-object p2

    :cond_a
    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p0, p1, v0, v0, v1}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    return-object p0

    :cond_a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p1, p0, v0, v1}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_a

    return-object p2

    :cond_a
    add-int/lit8 p0, p0, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    invoke-virtual {p1, p0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic f0(Ljava/lang/String;C)Ljava/lang/String;
    .registers 2

    invoke-static {p1, p0, p0}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x6

    invoke-static {v0, p0, p1}, Lxc/n;->K(ILjava/lang/String;Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return-object p0

    :cond_9
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p1, v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h0(Ljava/lang/String;C)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    return-object p0

    :cond_a
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v1, v0}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_a

    return-object p0

    :cond_a
    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-static {p1, p0, v1, v0}, Lxc/n;->L(Ljava/lang/CharSequence;CII)I

    move-result p0

    const/4 v0, -0x1

    if-ne p0, v0, :cond_a

    return-object p2

    :cond_a
    invoke-virtual {p1, v1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static k0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x6

    invoke-static {v0, p0, p1}, Lxc/n;->K(ILjava/lang/String;Ljava/lang/String;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_9

    return-object p0

    :cond_9
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    .registers 6

    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-gt v2, v0, :cond_26

    if-nez v3, :cond_e

    move v4, v2

    goto :goto_f

    :cond_e
    move v4, v0

    :goto_f
    invoke-interface {p0, v4}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v4

    invoke-static {v4}, La4/c;->l(C)Z

    move-result v4

    if-nez v3, :cond_20

    if-nez v4, :cond_1d

    const/4 v3, 0x1

    goto :goto_8

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_20
    if-nez v4, :cond_23

    goto :goto_26

    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_26
    :goto_26
    add-int/2addr v0, v1

    invoke-interface {p0, v2, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    return-object p0
.end method

.method public static varargs m0(Ljava/lang/String;[C)Ljava/lang/String;
    .registers 7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    if-gt v2, v0, :cond_26

    if-nez v3, :cond_e

    move v4, v2

    goto :goto_f

    :cond_e
    move v4, v0

    :goto_f
    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {p1, v4}, Ldc/k;->t([CC)Z

    move-result v4

    if-nez v3, :cond_20

    if-nez v4, :cond_1d

    const/4 v3, 0x1

    goto :goto_8

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_20
    if-nez v4, :cond_23

    goto :goto_26

    :cond_23
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_26
    :goto_26
    add-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z
    .registers 11

    instance-of v0, p1, Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    check-cast p1, Ljava/lang/String;

    const/4 v0, 0x2

    invoke-static {p0, p1, v1, p2, v0}, Lxc/n;->H(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result p0

    if-ltz p0, :cond_20

    goto :goto_1e

    :cond_f
    invoke-interface {p0}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    move-object v3, p1

    move v6, p2

    invoke-static/range {v2 .. v7}, Lxc/n;->F(Ljava/lang/CharSequence;Ljava/lang/CharSequence;IIZZ)I

    move-result p0

    if-ltz p0, :cond_20

    :goto_1e
    const/4 p0, 0x1

    return p0

    :cond_20
    return v1
.end method

.method public static z(Ljava/lang/CharSequence;C)Z
    .registers 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, v0}, Lxc/n;->G(Ljava/lang/CharSequence;CII)I

    move-result p0

    if-ltz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    return v1
.end method
