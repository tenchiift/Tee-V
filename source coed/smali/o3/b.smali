###### Class o3.b (o3.b)
.class public final Lo3/b;
.super Ljava/lang/Object;


# instance fields
.field public a:Lo3/b$e;

.field public b:Lo3/b$s;

.field public c:Z


# direct methods
.method public static a(Ljava/util/ArrayList;ILo3/g$k0;)I
    .registers 4

    const/4 v0, 0x0

    if-gez p1, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    iget-object p1, p2, Lo3/g$m0;->b:Lo3/g$i0;

    if-eq p0, p1, :cond_d

    goto :goto_27

    :cond_d
    invoke-interface {p1}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_27

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lo3/g$m0;

    if-ne p1, p2, :cond_24

    return v0

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    :cond_27
    :goto_27
    const/4 p0, -0x1

    return p0
.end method

.method public static c(Lo3/b$c;)Ljava/util/ArrayList;
    .registers 10

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :cond_5
    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v1

    if-nez v1, :cond_57

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_15

    goto :goto_45

    :cond_15
    iget v2, p0, Lo3/j$h;->b:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x7a

    const/16 v6, 0x61

    const/16 v7, 0x5a

    const/16 v8, 0x41

    if-lt v4, v8, :cond_27

    if-le v4, v7, :cond_2b

    :cond_27
    if-lt v4, v6, :cond_43

    if-gt v4, v5, :cond_43

    :cond_2b
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v3

    :goto_2f
    if-lt v3, v8, :cond_33

    if-le v3, v7, :cond_37

    :cond_33
    if-lt v3, v6, :cond_3c

    if-gt v3, v5, :cond_3c

    :cond_37
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v3

    goto :goto_2f

    :cond_3c
    iget v3, p0, Lo3/j$h;->b:I

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_45

    :cond_43
    iput v2, p0, Lo3/j$h;->b:I

    :goto_45
    if-nez v3, :cond_48

    goto :goto_57

    :cond_48
    :try_start_48
    invoke-static {v3}, Lo3/b$e;->valueOf(Ljava/lang/String;)Lo3/b$e;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_48 .. :try_end_4f} :catch_50

    goto :goto_51

    :catch_50
    nop

    :goto_51
    invoke-virtual {p0}, Lo3/j$h;->p()Z

    move-result v1

    if-nez v1, :cond_5

    :cond_57
    :goto_57
    return-object v0
.end method

.method public static f(Lo3/b$q;ILjava/util/ArrayList;ILo3/g$k0;)Z
    .registers 8

    iget-object v0, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/b$r;

    invoke-static {v0, p4}, Lo3/b;->i(Lo3/b$r;Lo3/g$k0;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_37

    :cond_f
    iget-object v0, v0, Lo3/b$r;->a:Lo3/b$d;

    sget-object v1, Lo3/b$d;->a:Lo3/b$d;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_27

    if-nez p1, :cond_19

    goto :goto_23

    :cond_19
    :goto_19
    if-ltz p3, :cond_37

    add-int/lit8 p4, p1, -0x1

    invoke-static {p0, p4, p2, p3}, Lo3/b;->h(Lo3/b$q;ILjava/util/ArrayList;I)Z

    move-result p4

    if-eqz p4, :cond_24

    :goto_23
    return v2

    :cond_24
    add-int/lit8 p3, p3, -0x1

    goto :goto_19

    :cond_27
    sget-object v1, Lo3/b$d;->b:Lo3/b$d;

    if-ne v0, v1, :cond_31

    sub-int/2addr p1, v2

    invoke-static {p0, p1, p2, p3}, Lo3/b;->h(Lo3/b$q;ILjava/util/ArrayList;I)Z

    move-result p0

    return p0

    :cond_31
    invoke-static {p2, p3, p4}, Lo3/b;->a(Ljava/util/ArrayList;ILo3/g$k0;)I

    move-result v0

    if-gtz v0, :cond_39

    :cond_37
    :goto_37
    const/4 p0, 0x0

    return p0

    :cond_39
    iget-object p4, p4, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-interface {p4}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object p4

    sub-int/2addr v0, v2

    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Lo3/g$k0;

    sub-int/2addr p1, v2

    invoke-static {p0, p1, p2, p3, p4}, Lo3/b;->f(Lo3/b$q;ILjava/util/ArrayList;ILo3/g$k0;)Z

    move-result p0

    return p0
.end method

.method public static g(Lo3/b$q;Lo3/g$k0;)Z
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p1, Lo3/g$m0;->b:Lo3/g$i0;

    :goto_7
    const/4 v2, 0x0

    if-eqz v1, :cond_12

    invoke-virtual {v0, v2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    check-cast v1, Lo3/g$m0;

    iget-object v1, v1, Lo3/g$m0;->b:Lo3/g$i0;

    goto :goto_7

    :cond_12
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    iget-object v4, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    if-nez v4, :cond_1e

    const/4 v4, 0x0

    goto :goto_22

    :cond_1e
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    :goto_22
    if-ne v4, v3, :cond_31

    iget-object p0, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lo3/b$r;

    invoke-static {p0, p1}, Lo3/b;->i(Lo3/b$r;Lo3/g$k0;)Z

    move-result p0

    return p0

    :cond_31
    iget-object v4, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    if-nez v4, :cond_36

    goto :goto_3a

    :cond_36
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_3a
    sub-int/2addr v2, v3

    invoke-static {p0, v2, v0, v1, p1}, Lo3/b;->f(Lo3/b$q;ILjava/util/ArrayList;ILo3/g$k0;)Z

    move-result p0

    return p0
.end method

.method public static h(Lo3/b$q;ILjava/util/ArrayList;I)Z
    .registers 8

    iget-object v0, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/b$r;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/g$k0;

    invoke-static {v0, v1}, Lo3/b;->i(Lo3/b$r;Lo3/g$k0;)Z

    move-result v2

    if-nez v2, :cond_15

    goto :goto_3d

    :cond_15
    iget-object v0, v0, Lo3/b$r;->a:Lo3/b$d;

    sget-object v2, Lo3/b$d;->a:Lo3/b$d;

    const/4 v3, 0x1

    if-ne v0, v2, :cond_2c

    if-nez p1, :cond_1f

    goto :goto_2b

    :cond_1f
    if-lez p3, :cond_3d

    add-int/lit8 v0, p1, -0x1

    add-int/lit8 p3, p3, -0x1

    invoke-static {p0, v0, p2, p3}, Lo3/b;->h(Lo3/b$q;ILjava/util/ArrayList;I)Z

    move-result v0

    if-eqz v0, :cond_1f

    :goto_2b
    return v3

    :cond_2c
    sget-object v2, Lo3/b$d;->b:Lo3/b$d;

    if-ne v0, v2, :cond_37

    sub-int/2addr p1, v3

    sub-int/2addr p3, v3

    invoke-static {p0, p1, p2, p3}, Lo3/b;->h(Lo3/b$q;ILjava/util/ArrayList;I)Z

    move-result p0

    return p0

    :cond_37
    invoke-static {p2, p3, v1}, Lo3/b;->a(Ljava/util/ArrayList;ILo3/g$k0;)I

    move-result v0

    if-gtz v0, :cond_3f

    :cond_3d
    :goto_3d
    const/4 p0, 0x0

    return p0

    :cond_3f
    iget-object v1, v1, Lo3/g$m0;->b:Lo3/g$i0;

    invoke-interface {v1}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object v1

    sub-int/2addr v0, v3

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lo3/g$k0;

    sub-int/2addr p1, v3

    invoke-static {p0, p1, p2, p3, v0}, Lo3/b;->f(Lo3/b$q;ILjava/util/ArrayList;ILo3/g$k0;)Z

    move-result p0

    return p0
.end method

.method public static i(Lo3/b$r;Lo3/g$k0;)Z
    .registers 9

    iget-object v0, p0, Lo3/b$r;->b:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    invoke-virtual {p1}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto :goto_6c

    :cond_16
    iget-object v0, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    if-eqz v0, :cond_53

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_1f
    if-ge v3, v2, :cond_53

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lo3/b$a;

    iget-object v5, v4, Lo3/b$a;->a:Ljava/lang/String;

    iget-object v4, v4, Lo3/b$a;->c:Ljava/lang/String;

    const-string v6, "id"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4a

    const-string v6, "class"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3e

    goto :goto_6c

    :cond_3e
    iget-object v5, p1, Lo3/g$k0;->g:Ljava/util/ArrayList;

    if-nez v5, :cond_43

    goto :goto_6c

    :cond_43
    invoke-interface {v5, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    goto :goto_6c

    :cond_4a
    iget-object v5, p1, Lo3/g$k0;->c:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1f

    goto :goto_6c

    :cond_53
    iget-object p0, p0, Lo3/b$r;->d:Ljava/util/ArrayList;

    if-eqz p0, :cond_6d

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_5c
    if-ge v2, v0, :cond_6d

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lo3/b$f;

    invoke-interface {v3, p1}, Lo3/b$f;->a(Lo3/g$k0;)Z

    move-result v3

    if-nez v3, :cond_5c

    :goto_6c
    return v1

    :cond_6d
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public final b(Lo3/b$p;Lo3/b$c;)V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/a;
        }
    .end annotation

    invoke-virtual {p2}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lo3/j$h;->q()V

    if-eqz v0, :cond_1b0

    iget-boolean v1, p0, Lo3/b;->c:Z

    const-string v2, "Invalid @media rule: expected \'}\' at end of rule set"

    const/16 v3, 0x7d

    const/4 v4, 0x0

    const/16 v5, 0x7b

    const/4 v6, 0x1

    if-nez v1, :cond_6c

    const-string v1, "media"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6c

    invoke-static {p2}, Lo3/b;->c(Lo3/b$c;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {p2, v5}, Lo3/j$h;->d(C)Z

    move-result v1

    if-eqz v1, :cond_64

    invoke-virtual {p2}, Lo3/j$h;->q()V

    iget-object v1, p0, Lo3/b;->a:Lo3/b$e;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :cond_31
    if-ge v7, v5, :cond_4d

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lo3/b$e;

    sget-object v9, Lo3/b$e;->a:Lo3/b$e;

    if-eq v8, v9, :cond_41

    if-ne v8, v1, :cond_31

    :cond_41
    iput-boolean v6, p0, Lo3/b;->c:Z

    invoke-virtual {p0, p2}, Lo3/b;->e(Lo3/b$c;)Lo3/b$p;

    move-result-object v0

    invoke-virtual {p1, v0}, Lo3/b$p;->b(Lo3/b$p;)V

    iput-boolean v4, p0, Lo3/b;->c:Z

    goto :goto_50

    :cond_4d
    invoke-virtual {p0, p2}, Lo3/b;->e(Lo3/b$c;)Lo3/b$p;

    :goto_50
    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result p1

    if-nez p1, :cond_1ac

    invoke-virtual {p2, v3}, Lo3/j$h;->d(C)Z

    move-result p1

    if-eqz p1, :cond_5e

    goto/16 :goto_1ac

    :cond_5e
    new-instance p1, Lo3/a;

    invoke-direct {p1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_64
    new-instance p1, Lo3/a;

    const-string p2, "Invalid @media rule: missing rule set"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6c
    iget-boolean p1, p0, Lo3/b;->c:Z

    const/16 v1, 0x3b

    if-nez p1, :cond_174

    const-string p1, "import"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_174

    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_83

    goto/16 :goto_14b

    :cond_83
    iget p1, p2, Lo3/j$h;->b:I

    const-string v3, "url("

    invoke-virtual {p2, v3}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8f

    goto/16 :goto_14b

    :cond_8f
    invoke-virtual {p2}, Lo3/j$h;->q()V

    invoke-virtual {p2}, Lo3/b$c;->s()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_130

    iget-object v3, p2, Lo3/j$h;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :cond_9f
    :goto_9f
    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result v5

    if-nez v5, :cond_124

    iget v5, p2, Lo3/j$h;->b:I

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0x27

    if-eq v5, v7, :cond_124

    const/16 v7, 0x22

    if-eq v5, v7, :cond_124

    const/16 v7, 0x28

    if-eq v5, v7, :cond_124

    const/16 v7, 0x29

    if-eq v5, v7, :cond_124

    invoke-static {v5}, Lo3/j$h;->g(I)Z

    move-result v7

    if-nez v7, :cond_124

    invoke-static {v5}, Ljava/lang/Character;->isISOControl(I)Z

    move-result v7

    if-eqz v7, :cond_c8

    goto :goto_124

    :cond_c8
    iget v7, p2, Lo3/j$h;->b:I

    add-int/2addr v7, v6

    iput v7, p2, Lo3/j$h;->b:I

    const/16 v7, 0x5c

    if-ne v5, v7, :cond_11e

    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result v5

    if-eqz v5, :cond_d8

    goto :goto_9f

    :cond_d8
    iget v5, p2, Lo3/j$h;->b:I

    add-int/lit8 v7, v5, 0x1

    iput v7, p2, Lo3/j$h;->b:I

    invoke-virtual {v3, v5}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v7, 0xa

    if-eq v5, v7, :cond_9f

    const/16 v7, 0xd

    if-eq v5, v7, :cond_9f

    const/16 v7, 0xc

    if-ne v5, v7, :cond_ef

    goto :goto_9f

    :cond_ef
    invoke-static {v5}, Lo3/b$c;->r(I)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_11e

    const/4 v5, 0x1

    :goto_f7
    const/4 v9, 0x5

    if-gt v5, v9, :cond_119

    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result v9

    if-eqz v9, :cond_101

    goto :goto_119

    :cond_101
    iget v9, p2, Lo3/j$h;->b:I

    invoke-virtual {v3, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Lo3/b$c;->r(I)I

    move-result v9

    if-ne v9, v8, :cond_10e

    goto :goto_119

    :cond_10e
    iget v10, p2, Lo3/j$h;->b:I

    add-int/2addr v10, v6

    iput v10, p2, Lo3/j$h;->b:I

    mul-int/lit8 v7, v7, 0x10

    add-int/2addr v7, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_f7

    :cond_119
    :goto_119
    int-to-char v5, v7

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_9f

    :cond_11e
    int-to-char v5, v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_9f

    :cond_124
    :goto_124
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-nez v3, :cond_12c

    move-object v3, v0

    goto :goto_130

    :cond_12c
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_130
    :goto_130
    if-nez v3, :cond_135

    iput p1, p2, Lo3/j$h;->b:I

    goto :goto_14b

    :cond_135
    invoke-virtual {p2}, Lo3/j$h;->q()V

    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_14a

    const-string v4, ")"

    invoke-virtual {p2, v4}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_147

    goto :goto_14a

    :cond_147
    iput p1, p2, Lo3/j$h;->b:I

    goto :goto_14b

    :cond_14a
    :goto_14a
    move-object v0, v3

    :goto_14b
    if-nez v0, :cond_151

    invoke-virtual {p2}, Lo3/b$c;->s()Ljava/lang/String;

    move-result-object v0

    :cond_151
    if-eqz v0, :cond_16c

    invoke-virtual {p2}, Lo3/j$h;->q()V

    invoke-static {p2}, Lo3/b;->c(Lo3/b$c;)Ljava/util/ArrayList;

    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result p1

    if-nez p1, :cond_1ac

    invoke-virtual {p2, v1}, Lo3/j$h;->d(C)Z

    move-result p1

    if-eqz p1, :cond_166

    goto :goto_1ac

    :cond_166
    new-instance p1, Lo3/a;

    invoke-direct {p1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_16c
    new-instance p1, Lo3/a;

    const-string p2, "Invalid @import rule: expected string or url()"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_174
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Ignoring @"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " rule"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "CSSParser"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18c
    :goto_18c
    invoke-virtual {p2}, Lo3/j$h;->f()Z

    move-result p1

    if-nez p1, :cond_1ac

    invoke-virtual {p2}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v1, :cond_19f

    if-nez v4, :cond_19f

    goto :goto_1ac

    :cond_19f
    if-ne p1, v5, :cond_1a4

    add-int/lit8 v4, v4, 0x1

    goto :goto_18c

    :cond_1a4
    if-ne p1, v3, :cond_18c

    if-lez v4, :cond_18c

    add-int/lit8 v4, v4, -0x1

    if-nez v4, :cond_18c

    :cond_1ac
    :goto_1ac
    invoke-virtual {p2}, Lo3/j$h;->q()V

    return-void

    :cond_1b0
    new-instance p1, Lo3/a;

    const-string p2, "Invalid \'@\' rule"

    invoke-direct {p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d(Lo3/b$p;Lo3/b$c;)Z
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/a;
        }
    .end annotation

    move-object/from16 v0, p2

    invoke-virtual {v0}, Lo3/b$c;->u()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_e9

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e9

    const/16 v3, 0x7b

    invoke-virtual {v0, v3}, Lo3/j$h;->d(C)Z

    move-result v3

    if-eqz v3, :cond_e1

    invoke-virtual {v0}, Lo3/j$h;->q()V

    new-instance v3, Lo3/g$d0;

    invoke-direct {v3}, Lo3/g$d0;-><init>()V

    :cond_1f
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lo3/j$h;->q()V

    const/16 v5, 0x3a

    invoke-virtual {v0, v5}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_d9

    invoke-virtual {v0}, Lo3/j$h;->q()V

    iget-object v5, v0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v6

    const/4 v7, 0x1

    const/16 v8, 0x21

    const/16 v9, 0x7d

    const/16 v10, 0x3b

    const/4 v11, 0x0

    if-eqz v6, :cond_42

    goto :goto_75

    :cond_42
    iget v6, v0, Lo3/j$h;->b:I

    invoke-virtual {v5, v6}, Ljava/lang/String;->charAt(I)C

    move-result v12

    move v13, v6

    :goto_49
    const/4 v14, -0x1

    if-eq v12, v14, :cond_6a

    if-eq v12, v10, :cond_6a

    if-eq v12, v9, :cond_6a

    if-eq v12, v8, :cond_6a

    const/16 v14, 0xa

    if-eq v12, v14, :cond_6a

    const/16 v14, 0xd

    if-ne v12, v14, :cond_5b

    goto :goto_6a

    :cond_5b
    invoke-static {v12}, Lo3/j$h;->g(I)Z

    move-result v12

    if-nez v12, :cond_65

    iget v12, v0, Lo3/j$h;->b:I

    add-int/lit8 v13, v12, 0x1

    :cond_65
    invoke-virtual {v0}, Lo3/j$h;->a()I

    move-result v12

    goto :goto_49

    :cond_6a
    :goto_6a
    iget v12, v0, Lo3/j$h;->b:I

    if-le v12, v6, :cond_73

    invoke-virtual {v5, v6, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_75

    :cond_73
    iput v6, v0, Lo3/j$h;->b:I

    :goto_75
    if-eqz v11, :cond_d1

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0, v8}, Lo3/j$h;->d(C)Z

    move-result v5

    if-eqz v5, :cond_97

    invoke-virtual {v0}, Lo3/j$h;->q()V

    const-string v5, "important"

    invoke-virtual {v0, v5}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_8f

    invoke-virtual {v0}, Lo3/j$h;->q()V

    goto :goto_97

    :cond_8f
    new-instance v0, Lo3/a;

    const-string v1, "Malformed rule set: found unexpected \'!\'"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_97
    :goto_97
    invoke-virtual {v0, v10}, Lo3/j$h;->d(C)Z

    invoke-static {v3, v4, v11}, Lo3/j;->E(Lo3/g$d0;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v4

    if-nez v4, :cond_ac

    invoke-virtual {v0, v9}, Lo3/j$h;->d(C)Z

    move-result v4

    if-eqz v4, :cond_1f

    :cond_ac
    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_b3
    if-ge v2, v0, :cond_d0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lo3/b$q;

    new-instance v5, Lo3/b$o;

    iget-object v6, p0, Lo3/b;->b:Lo3/b$s;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v4, v5, Lo3/b$o;->a:Lo3/b$q;

    iput-object v3, v5, Lo3/b$o;->b:Lo3/g$d0;

    iput-object v6, v5, Lo3/b$o;->c:Lo3/b$s;

    move-object/from16 v4, p1

    invoke-virtual {v4, v5}, Lo3/b$p;->a(Lo3/b$o;)V

    goto :goto_b3

    :cond_d0
    return v7

    :cond_d1
    new-instance v0, Lo3/a;

    const-string v1, "Expected property value"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d9
    new-instance v0, Lo3/a;

    const-string v1, "Expected \':\'"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e1
    new-instance v0, Lo3/a;

    const-string v1, "Malformed rule block: expected \'{\'"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e9
    return v2
.end method

.method public final e(Lo3/b$c;)Lo3/b$p;
    .registers 5

    new-instance v0, Lo3/b$p;

    invoke-direct {v0}, Lo3/b$p;-><init>()V

    :goto_5
    :try_start_5
    invoke-virtual {p1}, Lo3/j$h;->f()Z

    move-result v1

    if-nez v1, :cond_32

    const-string v1, "<!--"

    invoke-virtual {p1, v1}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_14

    goto :goto_5

    :cond_14
    const-string v1, "-->"

    invoke-virtual {p1, v1}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_5

    :cond_1d
    const/16 v1, 0x40

    invoke-virtual {p1, v1}, Lo3/j$h;->d(C)Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-virtual {p0, v0, p1}, Lo3/b;->b(Lo3/b$p;Lo3/b$c;)V

    goto :goto_5

    :catch_29
    move-exception p1

    goto :goto_33

    :cond_2b
    invoke-virtual {p0, v0, p1}, Lo3/b;->d(Lo3/b$p;Lo3/b$c;)Z

    move-result v1
    :try_end_2f
    .catch Lo3/a; {:try_start_5 .. :try_end_2f} :catch_29

    if-eqz v1, :cond_32

    goto :goto_5

    :cond_32
    return-object v0

    :goto_33
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CSS parser terminated early due to error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CSSParser"

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

###### Class o3.b.a (o3.b$a)
.class public final Lo3/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lo3/b$b;

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/b$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lo3/b$a;->b:Lo3/b$b;

    iput-object p3, p0, Lo3/b$a;->c:Ljava/lang/String;

    return-void
.end method

###### Class o3.b.EnumC0290b (o3.b$b)
.class public final enum Lo3/b$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/b$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/b$b;

.field public static final enum b:Lo3/b$b;

.field public static final enum c:Lo3/b$b;

.field public static final enum d:Lo3/b$b;

.field public static final synthetic e:[Lo3/b$b;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lo3/b$b;

    const-string v1, "EXISTS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/b$b;->a:Lo3/b$b;

    new-instance v1, Lo3/b$b;

    const-string v3, "EQUALS"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/b$b;->b:Lo3/b$b;

    new-instance v3, Lo3/b$b;

    const-string v5, "INCLUDES"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/b$b;->c:Lo3/b$b;

    new-instance v5, Lo3/b$b;

    const-string v7, "DASHMATCH"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lo3/b$b;->d:Lo3/b$b;

    const/4 v7, 0x4

    new-array v7, v7, [Lo3/b$b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lo3/b$b;->e:[Lo3/b$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/b$b;
    .registers 2

    const-class v0, Lo3/b$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/b$b;

    return-object p0
.end method

.method public static values()[Lo3/b$b;
    .registers 1

    sget-object v0, Lo3/b$b;->e:[Lo3/b$b;

    invoke-virtual {v0}, [Lo3/b$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/b$b;

    return-object v0
.end method

###### Class o3.b.c (o3.b$c)
.class public final Lo3/b$c;
.super Lo3/j$h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lo3/b$c$a;
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    const-string v0, "(?s)/\\*.*?\\*/"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lo3/j$h;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static r(I)I
    .registers 3

    const/16 v0, 0x30

    if-lt p0, v0, :cond_a

    const/16 v1, 0x39

    if-gt p0, v1, :cond_a

    sub-int/2addr p0, v0

    return p0

    :cond_a
    const/16 v0, 0x41

    if-lt p0, v0, :cond_15

    const/16 v0, 0x46

    if-gt p0, v0, :cond_15

    add-int/lit8 p0, p0, -0x37

    return p0

    :cond_15
    const/16 v0, 0x61

    if-lt p0, v0, :cond_20

    const/16 v0, 0x66

    if-gt p0, v0, :cond_20

    add-int/lit8 p0, p0, -0x57

    return p0

    :cond_20
    const/4 p0, -0x1

    return p0
.end method


# virtual methods
.method public final s()Ljava/lang/String;
    .registers 9

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_17

    :cond_7
    iget-object v0, p0, Lo3/j$h;->a:Ljava/lang/String;

    iget v1, p0, Lo3/j$h;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x27

    if-eq v0, v1, :cond_19

    const/16 v1, 0x22

    if-eq v0, v1, :cond_19

    :goto_17
    const/4 v0, 0x0

    return-object v0

    :cond_19
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lo3/j$h;->b:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    iput v2, p0, Lo3/j$h;->b:I

    invoke-virtual {p0}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :goto_2c
    const/4 v4, -0x1

    if-eq v2, v4, :cond_87

    if-eq v2, v0, :cond_87

    const/16 v5, 0x5c

    if-ne v2, v5, :cond_7a

    invoke-virtual {p0}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v4, :cond_40

    goto :goto_2c

    :cond_40
    const/16 v5, 0xa

    if-eq v2, v5, :cond_71

    const/16 v5, 0xd

    if-eq v2, v5, :cond_71

    const/16 v5, 0xc

    if-ne v2, v5, :cond_4d

    goto :goto_71

    :cond_4d
    invoke-static {v2}, Lo3/b$c;->r(I)I

    move-result v5

    if-eq v5, v4, :cond_7a

    const/4 v6, 0x1

    :goto_54
    const/4 v7, 0x5

    if-gt v6, v7, :cond_6c

    invoke-virtual {p0}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-static {v2}, Lo3/b$c;->r(I)I

    move-result v7

    if-ne v7, v4, :cond_66

    goto :goto_6c

    :cond_66
    mul-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_54

    :cond_6c
    :goto_6c
    int-to-char v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2c

    :cond_71
    :goto_71
    invoke-virtual {p0}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2c

    :cond_7a
    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lo3/j$h;->h()Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2c

    :cond_87
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final t()Ljava/lang/String;
    .registers 11

    invoke-virtual {p0}, Lo3/j$h;->f()Z

    move-result v0

    iget-object v1, p0, Lo3/j$h;->a:Ljava/lang/String;

    if-eqz v0, :cond_b

    iget v0, p0, Lo3/j$h;->b:I

    goto :goto_52

    :cond_b
    iget v0, p0, Lo3/j$h;->b:I

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2d

    if-ne v2, v3, :cond_19

    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v2

    :cond_19
    const/16 v4, 0x5f

    const/16 v5, 0x7a

    const/16 v6, 0x61

    const/16 v7, 0x5a

    const/16 v8, 0x41

    if-lt v2, v8, :cond_27

    if-le v2, v7, :cond_2d

    :cond_27
    if-lt v2, v6, :cond_2b

    if-le v2, v5, :cond_2d

    :cond_2b
    if-ne v2, v4, :cond_4e

    :cond_2d
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v2

    :goto_31
    if-lt v2, v8, :cond_35

    if-le v2, v7, :cond_49

    :cond_35
    if-lt v2, v6, :cond_39

    if-le v2, v5, :cond_49

    :cond_39
    const/16 v9, 0x30

    if-lt v2, v9, :cond_41

    const/16 v9, 0x39

    if-le v2, v9, :cond_49

    :cond_41
    if-eq v2, v3, :cond_49

    if-ne v2, v4, :cond_46

    goto :goto_49

    :cond_46
    iget v2, p0, Lo3/j$h;->b:I

    goto :goto_4f

    :cond_49
    :goto_49
    invoke-virtual {p0}, Lo3/j$h;->a()I

    move-result v2

    goto :goto_31

    :cond_4e
    move v2, v0

    :goto_4f
    iput v0, p0, Lo3/j$h;->b:I

    move v0, v2

    :goto_52
    iget v2, p0, Lo3/j$h;->b:I

    if-ne v0, v2, :cond_58

    const/4 v0, 0x0

    return-object v0

    :cond_58
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput v0, p0, Lo3/j$h;->b:I

    return-object v1
.end method

.method public final u()Ljava/util/ArrayList;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo3/a;
        }
    .end annotation

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_a

    return-object v2

    :cond_a
    new-instance v1, Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v4, Lo3/b$q;

    invoke-direct {v4}, Lo3/b$q;-><init>()V

    :goto_15
    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v5

    if-nez v5, :cond_45e

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v5

    if-eqz v5, :cond_23

    goto/16 :goto_45e

    :cond_23
    iget v5, v0, Lo3/j$h;->b:I

    iget-object v6, v4, Lo3/b$q;->a:Ljava/util/ArrayList;

    const/16 v7, 0x2b

    if-eqz v6, :cond_4c

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_32

    goto :goto_4c

    :cond_32
    const/16 v6, 0x3e

    invoke-virtual {v0, v6}, Lo3/j$h;->d(C)Z

    move-result v6

    if-eqz v6, :cond_40

    invoke-virtual {v0}, Lo3/j$h;->q()V

    sget-object v6, Lo3/b$d;->b:Lo3/b$d;

    goto :goto_4d

    :cond_40
    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    move-result v6

    if-eqz v6, :cond_4c

    invoke-virtual {v0}, Lo3/j$h;->q()V

    sget-object v6, Lo3/b$d;->c:Lo3/b$d;

    goto :goto_4d

    :cond_4c
    :goto_4c
    move-object v6, v2

    :goto_4d
    const/16 v8, 0x2a

    invoke-virtual {v0, v8}, Lo3/j$h;->d(C)Z

    move-result v8

    if-eqz v8, :cond_5b

    new-instance v8, Lo3/b$r;

    invoke-direct {v8, v6, v2}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    goto :goto_6e

    :cond_5b
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_6d

    new-instance v9, Lo3/b$r;

    invoke-direct {v9, v6, v8}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    iget v8, v4, Lo3/b$q;->b:I

    add-int/2addr v8, v3

    iput v8, v4, Lo3/b$q;->b:I

    move-object v8, v9

    goto :goto_6e

    :cond_6d
    move-object v8, v2

    :goto_6e
    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v9

    if-nez v9, :cond_437

    const/16 v9, 0x2e

    invoke-virtual {v0, v9}, Lo3/j$h;->d(C)Z

    move-result v9

    sget-object v10, Lo3/b$b;->b:Lo3/b$b;

    if-eqz v9, :cond_9c

    if-nez v8, :cond_85

    new-instance v8, Lo3/b$r;

    invoke-direct {v8, v6, v2}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    :cond_85
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_94

    const-string v11, "class"

    invoke-virtual {v8, v11, v10, v9}, Lo3/b$r;->a(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto :goto_6e

    :cond_94
    new-instance v1, Lo3/a;

    const-string v2, "Invalid \".class\" simpleSelectors"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_9c
    const/16 v9, 0x23

    invoke-virtual {v0, v9}, Lo3/j$h;->d(C)Z

    move-result v9

    if-eqz v9, :cond_c7

    if-nez v8, :cond_ab

    new-instance v8, Lo3/b$r;

    invoke-direct {v8, v6, v2}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    :cond_ab
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_bf

    const-string v11, "id"

    invoke-virtual {v8, v11, v10, v9}, Lo3/b$r;->a(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V

    iget v9, v4, Lo3/b$q;->b:I

    const v10, 0xf4240

    add-int/2addr v9, v10

    iput v9, v4, Lo3/b$q;->b:I

    goto :goto_6e

    :cond_bf
    new-instance v1, Lo3/a;

    const-string v2, "Invalid \"#id\" simpleSelectors"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c7
    const/16 v9, 0x5b

    invoke-virtual {v0, v9}, Lo3/j$h;->d(C)Z

    move-result v9

    if-eqz v9, :cond_149

    if-nez v8, :cond_d6

    new-instance v8, Lo3/b$r;

    invoke-direct {v8, v6, v2}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    :cond_d6
    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v9

    const-string v11, "Invalid attribute simpleSelectors"

    if-eqz v9, :cond_143

    invoke-virtual {v0}, Lo3/j$h;->q()V

    const/16 v12, 0x3d

    invoke-virtual {v0, v12}, Lo3/j$h;->d(C)Z

    move-result v12

    if-eqz v12, :cond_ed

    goto :goto_104

    :cond_ed
    const-string v10, "~="

    invoke-virtual {v0, v10}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_f8

    sget-object v10, Lo3/b$b;->c:Lo3/b$b;

    goto :goto_104

    :cond_f8
    const-string v10, "|="

    invoke-virtual {v0, v10}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_103

    sget-object v10, Lo3/b$b;->d:Lo3/b$b;

    goto :goto_104

    :cond_103
    move-object v10, v2

    :goto_104
    if-eqz v10, :cond_128

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v12

    if-eqz v12, :cond_111

    move-object v12, v2

    goto :goto_11c

    :cond_111
    invoke-virtual {v0}, Lo3/j$h;->k()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_118

    goto :goto_11c

    :cond_118
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v12

    :goto_11c
    if-eqz v12, :cond_122

    invoke-virtual {v0}, Lo3/j$h;->q()V

    goto :goto_129

    :cond_122
    new-instance v1, Lo3/a;

    invoke-direct {v1, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_128
    move-object v12, v2

    :goto_129
    const/16 v13, 0x5d

    invoke-virtual {v0, v13}, Lo3/j$h;->d(C)Z

    move-result v13

    if-eqz v13, :cond_13d

    if-nez v10, :cond_135

    sget-object v10, Lo3/b$b;->a:Lo3/b$b;

    :cond_135
    invoke-virtual {v8, v9, v10, v12}, Lo3/b$r;->a(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto/16 :goto_6e

    :cond_13d
    new-instance v1, Lo3/a;

    invoke-direct {v1, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_143
    new-instance v1, Lo3/a;

    invoke-direct {v1, v11}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_149
    const/16 v9, 0x3a

    invoke-virtual {v0, v9}, Lo3/j$h;->d(C)Z

    move-result v9

    if-eqz v9, :cond_437

    if-nez v8, :cond_158

    new-instance v8, Lo3/b$r;

    invoke-direct {v8, v6, v2}, Lo3/b$r;-><init>(Lo3/b$d;Ljava/lang/String;)V

    :cond_158
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_42f

    sget-object v10, Lo3/b$i;->e:Ljava/util/HashMap;

    invoke-virtual {v10, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lo3/b$i;

    if-eqz v10, :cond_169

    goto :goto_16b

    :cond_169
    sget-object v10, Lo3/b$i;->d:Lo3/b$i;

    :goto_16b
    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    const-string v13, "Invalid or missing parameter section for pseudo class: "

    const/16 v14, 0x29

    const/16 v15, 0x28

    packed-switch v11, :pswitch_data_46e

    new-instance v1, Lo3/a;

    const-string v2, "Unsupported pseudo class: "

    invoke-virtual {v2, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_184
    new-instance v10, Lo3/b$k;

    invoke-direct {v10, v9}, Lo3/b$k;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    :goto_18c
    const/16 v12, 0x2b

    goto/16 :goto_419

    :pswitch_190
    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v10

    if-eqz v10, :cond_197

    goto :goto_1c9

    :cond_197
    iget v10, v0, Lo3/j$h;->b:I

    invoke-virtual {v0, v15}, Lo3/j$h;->d(C)Z

    move-result v11

    if-nez v11, :cond_1a0

    goto :goto_1c9

    :cond_1a0
    invoke-virtual {v0}, Lo3/j$h;->q()V

    move-object v11, v2

    :cond_1a4
    invoke-virtual {v0}, Lo3/b$c;->t()Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_1ad

    iput v10, v0, Lo3/j$h;->b:I

    goto :goto_1c9

    :cond_1ad
    if-nez v11, :cond_1b4

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    :cond_1b4
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/j$h;->p()Z

    move-result v12

    if-nez v12, :cond_1a4

    invoke-virtual {v0, v14}, Lo3/j$h;->d(C)Z

    move-result v11

    if-eqz v11, :cond_1c7

    goto :goto_1c9

    :cond_1c7
    iput v10, v0, Lo3/j$h;->b:I

    :goto_1c9
    new-instance v10, Lo3/b$k;

    invoke-direct {v10, v9}, Lo3/b$k;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto :goto_18c

    :pswitch_1d2
    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v10

    if-eqz v10, :cond_1db

    :goto_1d8
    move-object v11, v2

    goto/16 :goto_24a

    :cond_1db
    iget v10, v0, Lo3/j$h;->b:I

    invoke-virtual {v0, v15}, Lo3/j$h;->d(C)Z

    move-result v11

    if-nez v11, :cond_1e4

    goto :goto_1d8

    :cond_1e4
    invoke-virtual {v0}, Lo3/j$h;->q()V

    invoke-virtual {v0}, Lo3/b$c;->u()Ljava/util/ArrayList;

    move-result-object v11

    if-nez v11, :cond_1f0

    iput v10, v0, Lo3/j$h;->b:I

    goto :goto_1d8

    :cond_1f0
    invoke-virtual {v0, v14}, Lo3/j$h;->d(C)Z

    move-result v14

    if-nez v14, :cond_1f9

    iput v10, v0, Lo3/j$h;->b:I

    goto :goto_1d8

    :cond_1f9
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v14, 0x0

    :goto_1fe
    if-ge v14, v10, :cond_24a

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Lo3/b$q;

    iget-object v15, v15, Lo3/b$q;->a:Ljava/util/ArrayList;

    if-nez v15, :cond_20d

    goto :goto_24a

    :cond_20d
    invoke-virtual {v15}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v2, 0x0

    :goto_212
    if-ge v2, v7, :cond_245

    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v12, v16

    check-cast v12, Lo3/b$r;

    iget-object v12, v12, Lo3/b$r;->d:Ljava/util/ArrayList;

    if-nez v12, :cond_223

    goto :goto_245

    :cond_223
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v3

    move/from16 v18, v2

    const/4 v2, 0x0

    :goto_22a
    if-ge v2, v3, :cond_241

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v19

    add-int/lit8 v2, v2, 0x1

    move/from16 v20, v2

    move-object/from16 v2, v19

    check-cast v2, Lo3/b$f;

    instance-of v2, v2, Lo3/b$j;

    if-eqz v2, :cond_23e

    const/4 v11, 0x0

    goto :goto_24a

    :cond_23e
    move/from16 v2, v20

    goto :goto_22a

    :cond_241
    move/from16 v2, v18

    const/4 v3, 0x1

    goto :goto_212

    :cond_245
    :goto_245
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v7, 0x2b

    goto :goto_1fe

    :cond_24a
    :goto_24a
    if-eqz v11, :cond_26e

    new-instance v10, Lo3/b$j;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iput-object v11, v10, Lo3/b$j;->a:Ljava/util/List;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/high16 v3, -0x80000000

    const/4 v12, 0x0

    :cond_25a
    :goto_25a
    if-ge v12, v2, :cond_26a

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v12, v12, 0x1

    check-cast v7, Lo3/b$q;

    iget v7, v7, Lo3/b$q;->b:I

    if-le v7, v3, :cond_25a

    move v3, v7

    goto :goto_25a

    :cond_26a
    iput v3, v4, Lo3/b$q;->b:I

    goto/16 :goto_18c

    :cond_26e
    new-instance v1, Lo3/a;

    invoke-virtual {v13, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_278
    new-instance v10, Lo3/b$h;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto/16 :goto_18c

    :pswitch_282
    new-instance v10, Lo3/b$l;

    iget-object v2, v8, Lo3/b$r;->b:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-direct {v10, v3, v2}, Lo3/b$l;-><init>(ZLjava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto/16 :goto_18c

    :pswitch_28f
    new-instance v10, Lo3/b$l;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v10, v2, v3}, Lo3/b$l;-><init>(ZLjava/lang/String;)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto/16 :goto_18c

    :pswitch_29b
    move-object v3, v2

    new-instance v17, Lo3/b$g;

    const/16 v22, 0x1

    iget-object v2, v8, Lo3/b$r;->b:Ljava/lang/String;

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    move-object/from16 v18, v2

    invoke-direct/range {v17 .. v22}, Lo3/b$g;-><init>(Ljava/lang/String;IIZZ)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    :goto_2b0
    move-object/from16 v10, v17

    goto/16 :goto_18c

    :pswitch_2b4
    move-object v3, v2

    new-instance v9, Lo3/b$g;

    const/4 v14, 0x1

    iget-object v10, v8, Lo3/b$r;->b:Ljava/lang/String;

    const/4 v11, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x1

    invoke-direct/range {v9 .. v14}, Lo3/b$g;-><init>(Ljava/lang/String;IIZZ)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    move-object v10, v9

    goto/16 :goto_18c

    :pswitch_2c6
    move-object v3, v2

    new-instance v10, Lo3/b$g;

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    invoke-direct/range {v10 .. v15}, Lo3/b$g;-><init>(Ljava/lang/String;IIZZ)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto/16 :goto_18c

    :pswitch_2d6
    move-object v3, v2

    new-instance v17, Lo3/b$g;

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x1

    invoke-direct/range {v17 .. v22}, Lo3/b$g;-><init>(Ljava/lang/String;IIZZ)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto :goto_2b0

    :pswitch_2ea
    move-object v3, v2

    sget-object v2, Lo3/b$i;->a:Lo3/b$i;

    if-eq v10, v2, :cond_2f7

    sget-object v2, Lo3/b$i;->b:Lo3/b$i;

    if-ne v10, v2, :cond_2f4

    goto :goto_2f7

    :cond_2f4
    const/16 v22, 0x0

    goto :goto_2f9

    :cond_2f7
    :goto_2f7
    const/16 v22, 0x1

    :goto_2f9
    sget-object v2, Lo3/b$i;->b:Lo3/b$i;

    if-eq v10, v2, :cond_305

    sget-object v2, Lo3/b$i;->c:Lo3/b$i;

    if-ne v10, v2, :cond_302

    goto :goto_305

    :cond_302
    const/16 v23, 0x0

    goto :goto_307

    :cond_305
    :goto_305
    const/16 v23, 0x1

    :goto_307
    invoke-virtual {v0}, Lo3/j$h;->f()Z

    move-result v2

    if-eqz v2, :cond_312

    :goto_30d
    move-object v7, v3

    const/16 v12, 0x2b

    goto/16 :goto_3e1

    :cond_312
    iget v2, v0, Lo3/j$h;->b:I

    invoke-virtual {v0, v15}, Lo3/j$h;->d(C)Z

    move-result v7

    if-nez v7, :cond_31b

    goto :goto_30d

    :cond_31b
    invoke-virtual {v0}, Lo3/j$h;->q()V

    const-string v7, "odd"

    invoke-virtual {v0, v7}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v7

    const/4 v10, 0x2

    if-eqz v7, :cond_331

    new-instance v7, Lo3/b$c$a;

    const/4 v11, 0x1

    invoke-direct {v7, v10, v11}, Lo3/b$c$a;-><init>(II)V

    :goto_32d
    const/16 v12, 0x2b

    goto/16 :goto_3d2

    :cond_331
    const/4 v11, 0x1

    const-string v7, "even"

    invoke-virtual {v0, v7}, Lo3/j$h;->e(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_341

    new-instance v7, Lo3/b$c$a;

    const/4 v12, 0x0

    invoke-direct {v7, v10, v12}, Lo3/b$c$a;-><init>(II)V

    goto :goto_32d

    :cond_341
    const/16 v7, 0x2b

    const/4 v12, 0x0

    invoke-virtual {v0, v7}, Lo3/j$h;->d(C)Z

    move-result v10

    const/16 v15, 0x2d

    if-eqz v10, :cond_34d

    goto :goto_355

    :cond_34d
    invoke-virtual {v0, v15}, Lo3/j$h;->d(C)Z

    move-result v10

    if-eqz v10, :cond_355

    const/4 v10, -0x1

    goto :goto_356

    :cond_355
    :goto_355
    const/4 v10, 0x1

    :goto_356
    iget v3, v0, Lo3/j$h;->b:I

    iget v7, v0, Lo3/j$h;->c:I

    iget-object v11, v0, Lo3/j$h;->a:Ljava/lang/String;

    invoke-static {v3, v7, v11}, Lo3/c;->a(IILjava/lang/String;)Lo3/c;

    move-result-object v3

    if-eqz v3, :cond_366

    iget v12, v3, Lo3/c;->a:I

    iput v12, v0, Lo3/j$h;->b:I

    :cond_366
    const/16 v12, 0x6e

    invoke-virtual {v0, v12}, Lo3/j$h;->d(C)Z

    move-result v12

    if-nez v12, :cond_37f

    const/16 v12, 0x4e

    invoke-virtual {v0, v12}, Lo3/j$h;->d(C)Z

    move-result v12

    if-eqz v12, :cond_377

    goto :goto_37f

    :cond_377
    move-object v7, v3

    move/from16 v16, v10

    const/4 v3, 0x0

    const/4 v10, 0x1

    const/16 v12, 0x2b

    goto :goto_3ba

    :cond_37f
    :goto_37f
    if-eqz v3, :cond_382

    goto :goto_38b

    :cond_382
    new-instance v3, Lo3/c;

    const-wide/16 v14, 0x1

    iget v12, v0, Lo3/j$h;->b:I

    invoke-direct {v3, v12, v14, v15}, Lo3/c;-><init>(IJ)V

    :goto_38b
    invoke-virtual {v0}, Lo3/j$h;->q()V

    const/16 v12, 0x2b

    invoke-virtual {v0, v12}, Lo3/j$h;->d(C)Z

    move-result v14

    if-nez v14, :cond_3a1

    const/16 v15, 0x2d

    invoke-virtual {v0, v15}, Lo3/j$h;->d(C)Z

    move-result v14

    if-eqz v14, :cond_3a1

    const/16 v16, -0x1

    goto :goto_3a3

    :cond_3a1
    const/16 v16, 0x1

    :goto_3a3
    if-eqz v14, :cond_3b9

    invoke-virtual {v0}, Lo3/j$h;->q()V

    iget v14, v0, Lo3/j$h;->b:I

    invoke-static {v14, v7, v11}, Lo3/c;->a(IILjava/lang/String;)Lo3/c;

    move-result-object v7

    if-eqz v7, :cond_3b5

    iget v11, v7, Lo3/c;->a:I

    iput v11, v0, Lo3/j$h;->b:I

    goto :goto_3ba

    :cond_3b5
    iput v2, v0, Lo3/j$h;->b:I

    :goto_3b7
    const/4 v7, 0x0

    goto :goto_3e1

    :cond_3b9
    const/4 v7, 0x0

    :goto_3ba
    new-instance v11, Lo3/b$c$a;

    if-nez v3, :cond_3c0

    const/4 v3, 0x0

    goto :goto_3c5

    :cond_3c0
    iget-wide v14, v3, Lo3/c;->b:J

    long-to-int v3, v14

    mul-int v3, v3, v10

    :goto_3c5
    if-nez v7, :cond_3c9

    const/4 v7, 0x0

    goto :goto_3ce

    :cond_3c9
    iget-wide v14, v7, Lo3/c;->b:J

    long-to-int v7, v14

    mul-int v7, v7, v16

    :goto_3ce
    invoke-direct {v11, v3, v7}, Lo3/b$c$a;-><init>(II)V

    move-object v7, v11

    :goto_3d2
    invoke-virtual {v0}, Lo3/j$h;->q()V

    const/16 v3, 0x29

    invoke-virtual {v0, v3}, Lo3/j$h;->d(C)Z

    move-result v3

    if-eqz v3, :cond_3de

    goto :goto_3e1

    :cond_3de
    iput v2, v0, Lo3/j$h;->b:I

    goto :goto_3b7

    :goto_3e1
    if-eqz v7, :cond_3fa

    new-instance v18, Lo3/b$g;

    iget v2, v7, Lo3/b$c$a;->a:I

    iget v3, v7, Lo3/b$c$a;->b:I

    iget-object v7, v8, Lo3/b$r;->b:Ljava/lang/String;

    move/from16 v20, v2

    move/from16 v21, v3

    move-object/from16 v19, v7

    invoke-direct/range {v18 .. v23}, Lo3/b$g;-><init>(Ljava/lang/String;IIZZ)V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    move-object/from16 v10, v18

    goto :goto_419

    :cond_3fa
    new-instance v1, Lo3/a;

    invoke-virtual {v13, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_404
    const/16 v12, 0x2b

    new-instance v10, Lo3/b$m;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    goto :goto_419

    :pswitch_40f
    const/16 v12, 0x2b

    new-instance v10, Lo3/b$n;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v4}, Lo3/b$q;->a()V

    :goto_419
    iget-object v2, v8, Lo3/b$r;->d:Ljava/util/ArrayList;

    if-nez v2, :cond_424

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v8, Lo3/b$r;->d:Ljava/util/ArrayList;

    :cond_424
    iget-object v2, v8, Lo3/b$r;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/16 v7, 0x2b

    goto/16 :goto_6e

    :cond_42f
    new-instance v1, Lo3/a;

    const-string v2, "Invalid pseudo class"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_437
    if-eqz v8, :cond_45c

    iget-object v2, v4, Lo3/b$q;->a:Ljava/util/ArrayList;

    if-nez v2, :cond_444

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v4, Lo3/b$q;->a:Ljava/util/ArrayList;

    :cond_444
    iget-object v2, v4, Lo3/b$q;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lo3/j$h;->p()Z

    move-result v2

    if-nez v2, :cond_453

    :goto_44f
    const/4 v2, 0x0

    const/4 v3, 0x1

    goto/16 :goto_15

    :cond_453
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v4, Lo3/b$q;

    invoke-direct {v4}, Lo3/b$q;-><init>()V

    goto :goto_44f

    :cond_45c
    iput v5, v0, Lo3/j$h;->b:I

    :cond_45e
    :goto_45e
    iget-object v2, v4, Lo3/b$q;->a:Ljava/util/ArrayList;

    if-eqz v2, :cond_46c

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_469

    goto :goto_46c

    :cond_469
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_46c
    :goto_46c
    return-object v1

    nop

    :pswitch_data_46e
    .packed-switch 0x0
        :pswitch_40f
        :pswitch_404
        :pswitch_2ea
        :pswitch_2ea
        :pswitch_2ea
        :pswitch_2ea
        :pswitch_2d6
        :pswitch_2c6
        :pswitch_2b4
        :pswitch_29b
        :pswitch_28f
        :pswitch_282
        :pswitch_278
        :pswitch_1d2
        :pswitch_190
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
        :pswitch_184
    .end packed-switch
.end method

###### Class o3.b.c.a (o3.b$c$a)
.class public final Lo3/b$c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lo3/b$c$a;->a:I

    iput p2, p0, Lo3/b$c$a;->b:I

    return-void
.end method

###### Class o3.b.d (o3.b$d)
.class public final enum Lo3/b$d;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/b$d;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/b$d;

.field public static final enum b:Lo3/b$d;

.field public static final enum c:Lo3/b$d;

.field public static final synthetic d:[Lo3/b$d;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lo3/b$d;

    const-string v1, "DESCENDANT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/b$d;->a:Lo3/b$d;

    new-instance v1, Lo3/b$d;

    const-string v3, "CHILD"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/b$d;->b:Lo3/b$d;

    new-instance v3, Lo3/b$d;

    const-string v5, "FOLLOWS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/b$d;->c:Lo3/b$d;

    const/4 v5, 0x3

    new-array v5, v5, [Lo3/b$d;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lo3/b$d;->d:[Lo3/b$d;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/b$d;
    .registers 2

    const-class v0, Lo3/b$d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/b$d;

    return-object p0
.end method

.method public static values()[Lo3/b$d;
    .registers 1

    sget-object v0, Lo3/b$d;->d:[Lo3/b$d;

    invoke-virtual {v0}, [Lo3/b$d;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/b$d;

    return-object v0
.end method

###### Class o3.b.e (o3.b$e)
.class public final enum Lo3/b$e;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/b$e;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/b$e;

.field public static final enum b:Lo3/b$e;

.field public static final synthetic c:[Lo3/b$e;


# direct methods
.method static constructor <clinit>()V
    .registers 23

    new-instance v0, Lo3/b$e;

    const-string v1, "all"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/b$e;->a:Lo3/b$e;

    new-instance v1, Lo3/b$e;

    const-string v3, "aural"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lo3/b$e;

    const-string v5, "braille"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v5, Lo3/b$e;

    const-string v7, "embossed"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lo3/b$e;

    const-string v9, "handheld"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v9, Lo3/b$e;

    const-string v11, "print"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v11, Lo3/b$e;

    const-string v13, "projection"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v13, Lo3/b$e;

    const-string v15, "screen"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lo3/b$e;->b:Lo3/b$e;

    new-instance v15, Lo3/b$e;

    const/16 v17, 0x7

    const-string v2, "speech"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/b$e;

    const/16 v19, 0x8

    const-string v4, "tty"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v4, Lo3/b$e;

    const/16 v21, 0x9

    const-string v6, "tv"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    const/16 v6, 0xb

    new-array v6, v6, [Lo3/b$e;

    aput-object v0, v6, v16

    aput-object v1, v6, v18

    aput-object v3, v6, v20

    aput-object v5, v6, v22

    aput-object v7, v6, v10

    aput-object v9, v6, v12

    aput-object v11, v6, v14

    aput-object v13, v6, v17

    aput-object v15, v6, v19

    aput-object v2, v6, v21

    aput-object v4, v6, v8

    sput-object v6, Lo3/b$e;->c:[Lo3/b$e;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/b$e;
    .registers 2

    const-class v0, Lo3/b$e;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/b$e;

    return-object p0
.end method

.method public static values()[Lo3/b$e;
    .registers 1

    sget-object v0, Lo3/b$e;->c:[Lo3/b$e;

    invoke-virtual {v0}, [Lo3/b$e;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/b$e;

    return-object v0
.end method

###### Class o3.b.f (o3.b$f)
.class public interface abstract Lo3/b$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "f"
.end annotation


# virtual methods
.method public abstract a(Lo3/g$k0;)Z
.end method

###### Class o3.b.g (o3.b$g)
.class public final Lo3/b$g;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Z

.field public final d:Z

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;IIZZ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lo3/b$g;->a:I

    iput p3, p0, Lo3/b$g;->b:I

    iput-boolean p4, p0, Lo3/b$g;->c:Z

    iput-boolean p5, p0, Lo3/b$g;->d:Z

    iput-object p1, p0, Lo3/b$g;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 9

    iget-boolean v0, p0, Lo3/b$g;->d:Z

    iget-object v1, p0, Lo3/b$g;->e:Ljava/lang/String;

    if-eqz v0, :cond_c

    if-nez v1, :cond_c

    invoke-virtual {p1}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v1

    :cond_c
    iget-object v0, p1, Lo3/g$m0;->b:Lo3/g$i0;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_3c

    invoke-interface {v0}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_1c
    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lo3/g$m0;

    check-cast v6, Lo3/g$k0;

    if-ne v6, p1, :cond_2d

    move v4, v5

    :cond_2d
    if-eqz v1, :cond_39

    invoke-virtual {v6}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1c

    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_1c

    :cond_3c
    const/4 v4, 0x0

    const/4 v5, 0x1

    :cond_3e
    iget-boolean p1, p0, Lo3/b$g;->c:Z

    if-eqz p1, :cond_44

    add-int/2addr v4, v3

    goto :goto_46

    :cond_44
    sub-int v4, v5, v4

    :goto_46
    iget p1, p0, Lo3/b$g;->a:I

    iget v0, p0, Lo3/b$g;->b:I

    if-nez p1, :cond_4f

    if-ne v4, v0, :cond_65

    goto :goto_64

    :cond_4f
    sub-int/2addr v4, v0

    rem-int v0, v4, p1

    if-nez v0, :cond_65

    invoke-static {v4}, Ljava/lang/Integer;->signum(I)I

    move-result v0

    if-eqz v0, :cond_64

    invoke-static {v4}, Ljava/lang/Integer;->signum(I)I

    move-result v0

    invoke-static {p1}, Ljava/lang/Integer;->signum(I)I

    move-result p1

    if-ne v0, p1, :cond_65

    :cond_64
    :goto_64
    return v3

    :cond_65
    return v2
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    iget-boolean v0, p0, Lo3/b$g;->c:Z

    if-eqz v0, :cond_7

    const-string v0, ""

    goto :goto_9

    :cond_7
    const-string v0, "last-"

    :goto_9
    iget-boolean v1, p0, Lo3/b$g;->d:Z

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    iget v6, p0, Lo3/b$g;->b:I

    iget v7, p0, Lo3/b$g;->a:I

    if-eqz v1, :cond_31

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v0, v7, v5

    aput-object v1, v7, v4

    aput-object v6, v7, v3

    iget-object v0, p0, Lo3/b$g;->e:Ljava/lang/String;

    aput-object v0, v7, v2

    const-string v0, "nth-%schild(%dn%+d of type <%s>)"

    invoke-static {v0, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_31
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v2, v2, [Ljava/lang/Object;

    aput-object v0, v2, v5

    aput-object v1, v2, v4

    aput-object v6, v2, v3

    const-string v0, "nth-%schild(%dn%+d)"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.h (o3.b$h)
.class public final Lo3/b$h;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 3

    instance-of v0, p1, Lo3/g$i0;

    if-eqz v0, :cond_13

    check-cast p1, Lo3/g$i0;

    invoke-interface {p1}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_11

    goto :goto_13

    :cond_11
    const/4 p1, 0x0

    return p1

    :cond_13
    :goto_13
    const/4 p1, 0x1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "empty"

    return-object v0
.end method

###### Class o3.b.i (o3.b$i)
.class public final enum Lo3/b$i;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "i"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/b$i;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/b$i;

.field public static final enum b:Lo3/b$i;

.field public static final enum c:Lo3/b$i;

.field public static final enum d:Lo3/b$i;

.field public static final e:Ljava/util/HashMap;

.field public static final synthetic f:[Lo3/b$i;


# direct methods
.method static constructor <clinit>()V
    .registers 49

    new-instance v0, Lo3/b$i;

    const-string v1, "target"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/b$i;

    const-string v3, "root"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v3, Lo3/b$i;

    const-string v5, "nth_child"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lo3/b$i;->a:Lo3/b$i;

    new-instance v5, Lo3/b$i;

    const-string v7, "nth_last_child"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v7, Lo3/b$i;

    const-string v9, "nth_of_type"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lo3/b$i;->b:Lo3/b$i;

    new-instance v9, Lo3/b$i;

    const-string v11, "nth_last_of_type"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lo3/b$i;->c:Lo3/b$i;

    new-instance v11, Lo3/b$i;

    const-string v13, "first_child"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v13, Lo3/b$i;

    const-string v15, "last_child"

    const/16 v16, 0x0

    const/4 v2, 0x7

    invoke-direct {v13, v15, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v15, Lo3/b$i;

    const/16 v17, 0x7

    const-string v2, "first_of_type"

    const/16 v18, 0x1

    const/16 v4, 0x8

    invoke-direct {v15, v2, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/b$i;

    const/16 v19, 0x8

    const-string v4, "last_of_type"

    const/16 v20, 0x2

    const/16 v6, 0x9

    invoke-direct {v2, v4, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v4, Lo3/b$i;

    const/16 v21, 0x9

    const-string v6, "only_child"

    const/16 v22, 0x3

    const/16 v8, 0xa

    invoke-direct {v4, v6, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v6, Lo3/b$i;

    const/16 v23, 0xa

    const-string v8, "only_of_type"

    const/16 v24, 0x4

    const/16 v10, 0xb

    invoke-direct {v6, v8, v10}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v8, Lo3/b$i;

    const/16 v25, 0xb

    const-string v10, "empty"

    const/16 v26, 0x5

    const/16 v12, 0xc

    invoke-direct {v8, v10, v12}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v10, Lo3/b$i;

    const/16 v27, 0xc

    const-string v12, "not"

    const/16 v28, 0x6

    const/16 v14, 0xd

    invoke-direct {v10, v12, v14}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v12, Lo3/b$i;

    const/16 v29, 0xd

    const-string v14, "lang"

    move-object/from16 v30, v0

    const/16 v0, 0xe

    invoke-direct {v12, v14, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v14, Lo3/b$i;

    const/16 v31, 0xe

    const-string v0, "link"

    move-object/from16 v32, v1

    const/16 v1, 0xf

    invoke-direct {v14, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/b$i;

    const/16 v33, 0xf

    const-string v1, "visited"

    move-object/from16 v34, v2

    const/16 v2, 0x10

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/b$i;

    const/16 v35, 0x10

    const-string v2, "hover"

    move-object/from16 v36, v0

    const/16 v0, 0x11

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/b$i;

    const/16 v37, 0x11

    const-string v0, "active"

    move-object/from16 v38, v1

    const/16 v1, 0x12

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/b$i;

    const/16 v39, 0x12

    const-string v1, "focus"

    move-object/from16 v40, v2

    const/16 v2, 0x13

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/b$i;

    const/16 v41, 0x13

    const-string v2, "enabled"

    move-object/from16 v42, v0

    const/16 v0, 0x14

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v2, Lo3/b$i;

    const/16 v43, 0x14

    const-string v0, "disabled"

    move-object/from16 v44, v1

    const/16 v1, 0x15

    invoke-direct {v2, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/b$i;

    const/16 v45, 0x15

    const-string v1, "checked"

    move-object/from16 v46, v2

    const/16 v2, 0x16

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v1, Lo3/b$i;

    const-string v2, "indeterminate"

    move-object/from16 v47, v0

    const/16 v0, 0x17

    invoke-direct {v1, v2, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    new-instance v0, Lo3/b$i;

    const-string v2, "UNSUPPORTED"

    move-object/from16 v48, v1

    const/16 v1, 0x18

    invoke-direct {v0, v2, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/b$i;->d:Lo3/b$i;

    const/16 v1, 0x19

    new-array v1, v1, [Lo3/b$i;

    aput-object v30, v1, v16

    aput-object v32, v1, v18

    aput-object v3, v1, v20

    aput-object v5, v1, v22

    aput-object v7, v1, v24

    aput-object v9, v1, v26

    aput-object v11, v1, v28

    aput-object v13, v1, v17

    aput-object v15, v1, v19

    aput-object v34, v1, v21

    aput-object v4, v1, v23

    aput-object v6, v1, v25

    aput-object v8, v1, v27

    aput-object v10, v1, v29

    aput-object v12, v1, v31

    aput-object v14, v1, v33

    aput-object v36, v1, v35

    aput-object v38, v1, v37

    aput-object v40, v1, v39

    aput-object v42, v1, v41

    aput-object v44, v1, v43

    aput-object v46, v1, v45

    const/16 v2, 0x16

    aput-object v47, v1, v2

    const/16 v2, 0x17

    aput-object v48, v1, v2

    const/16 v2, 0x18

    aput-object v0, v1, v2

    sput-object v1, Lo3/b$i;->f:[Lo3/b$i;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lo3/b$i;->e:Ljava/util/HashMap;

    invoke-static {}, Lo3/b$i;->values()[Lo3/b$i;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_16e
    if-ge v2, v1, :cond_18a

    aget-object v3, v0, v2

    sget-object v4, Lo3/b$i;->d:Lo3/b$i;

    if-eq v3, v4, :cond_187

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x5f

    const/16 v6, 0x2d

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lo3/b$i;->e:Ljava/util/HashMap;

    invoke-virtual {v5, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_187
    add-int/lit8 v2, v2, 0x1

    goto :goto_16e

    :cond_18a
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/b$i;
    .registers 2

    const-class v0, Lo3/b$i;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/b$i;

    return-object p0
.end method

.method public static values()[Lo3/b$i;
    .registers 1

    sget-object v0, Lo3/b$i;->f:[Lo3/b$i;

    invoke-virtual {v0}, [Lo3/b$i;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/b$i;

    return-object v0
.end method

###### Class o3.b.j (o3.b$j)
.class public final Lo3/b$j;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "j"
.end annotation


# instance fields
.field public a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lo3/b$q;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 4

    iget-object v0, p0, Lo3/b$j;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/b$q;

    invoke-static {v1, p1}, Lo3/b;->g(Lo3/b$q;Lo3/g$k0;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_1a
    const/4 p1, 0x1

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "not("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lo3/b$j;->a:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.k (o3.b$k)
.class public final Lo3/b$k;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "k"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo3/b$k;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lo3/b$k;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class o3.b.l (o3.b$l)
.class public final Lo3/b$l;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "l"
.end annotation


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(ZLjava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lo3/b$l;->a:Z

    iput-object p2, p0, Lo3/b$l;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 7

    iget-boolean v0, p0, Lo3/b$l;->a:Z

    iget-object v1, p0, Lo3/b$l;->b:Ljava/lang/String;

    if-eqz v0, :cond_c

    if-nez v1, :cond_c

    invoke-virtual {p1}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v1

    :cond_c
    iget-object p1, p1, Lo3/g$m0;->b:Lo3/g$i0;

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_38

    invoke-interface {p1}, Lo3/g$i0;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    :cond_1b
    :goto_1b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lo3/g$m0;

    check-cast v4, Lo3/g$k0;

    if-eqz v1, :cond_35

    invoke-virtual {v4}, Lo3/g$m0;->o()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1b

    :cond_35
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_38
    const/4 v3, 0x1

    :cond_39
    if-ne v3, v2, :cond_3c

    return v2

    :cond_3c
    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-boolean v0, p0, Lo3/b$l;->a:Z

    if-eqz v0, :cond_f

    const-string v0, "only-of-type <"

    const-string v1, ">"

    iget-object v2, p0, Lo3/b$l;->b:Ljava/lang/String;

    invoke-static {v0, v2, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_f
    const-string v0, "only-child"

    return-object v0
.end method

###### Class o3.b.m (o3.b$m)
.class public final Lo3/b$m;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "m"
.end annotation


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 2

    iget-object p1, p1, Lo3/g$m0;->b:Lo3/g$i0;

    if-nez p1, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "root"

    return-object v0
.end method

###### Class o3.b.n (o3.b$n)
.class public final Lo3/b$n;
.super Ljava/lang/Object;

# interfaces
.implements Lo3/b$f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "n"
.end annotation


# virtual methods
.method public final a(Lo3/g$k0;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "target"

    return-object v0
.end method

###### Class o3.b.o (o3.b$o)
.class public final Lo3/b$o;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "o"
.end annotation


# instance fields
.field public a:Lo3/b$q;

.field public b:Lo3/g$d0;

.field public c:Lo3/b$s;


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lo3/b$o;->a:Lo3/b$q;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " {...} (src="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo3/b$o;->c:Lo3/b$s;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.p (o3.b$p)
.class public final Lo3/b$p;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "p"
.end annotation


# instance fields
.field public a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a(Lo3/b$o;)V
    .registers 5

    iget-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iget-object v1, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_2f

    iget-object v1, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lo3/b$o;

    iget-object v1, v1, Lo3/b$o;->a:Lo3/b$q;

    iget v1, v1, Lo3/b$q;->b:I

    iget-object v2, p1, Lo3/b$o;->a:Lo3/b$q;

    iget v2, v2, Lo3/b$q;->b:I

    if-le v1, v2, :cond_2c

    iget-object v1, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void

    :cond_2c
    add-int/lit8 v0, v0, 0x1

    goto :goto_c

    :cond_2f
    iget-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Lo3/b$p;)V
    .registers 5

    iget-object v0, p1, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_5

    goto :goto_2b

    :cond_5
    iget-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_16

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p1, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    :cond_16
    iget-object p1, p1, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_1d
    if-ge v1, v0, :cond_2b

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lo3/b$o;

    invoke-virtual {p0, v2}, Lo3/b$p;->a(Lo3/b$o;)V

    goto :goto_1d

    :cond_2b
    :goto_2b
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    if-nez v0, :cond_7

    const-string v0, ""

    return-object v0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lo3/b$p;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_2a

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lo3/b$o;

    invoke-virtual {v4}, Lo3/b$o;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_13

    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.q (o3.b$q)
.class public final Lo3/b$q;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "q"
.end annotation


# instance fields
.field public a:Ljava/util/ArrayList;

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lo3/b$q;->b:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget v0, p0, Lo3/b$q;->b:I

    add-int/lit16 v0, v0, 0x3e8

    iput v0, p0, Lo3/b$q;->b:I

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lo3/b$q;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1f

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lo3/b$r;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_c

    :cond_1f
    const/16 v1, 0x5b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v1, p0, Lo3/b$q;->b:I

    const/16 v2, 0x5d

    invoke-static {v0, v1, v2}, Landroidx/appcompat/widget/y;->f(Ljava/lang/StringBuilder;IC)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.r (o3.b$r)
.class public final Lo3/b$r;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "r"
.end annotation


# instance fields
.field public final a:Lo3/b$d;

.field public final b:Ljava/lang/String;

.field public c:Ljava/util/ArrayList;

.field public d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lo3/b$d;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lo3/b$r;->a:Lo3/b$d;

    iput-object v0, p0, Lo3/b$r;->b:Ljava/lang/String;

    iput-object v0, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    iput-object v0, p0, Lo3/b$r;->d:Ljava/util/ArrayList;

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    sget-object p1, Lo3/b$d;->a:Lo3/b$d;

    :goto_11
    iput-object p1, p0, Lo3/b$r;->a:Lo3/b$d;

    iput-object p2, p0, Lo3/b$r;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    if-nez v0, :cond_b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    :cond_b
    iget-object v0, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    new-instance v1, Lo3/b$a;

    invoke-direct {v1, p1, p2, p3}, Lo3/b$a;-><init>(Ljava/lang/String;Lo3/b$b;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lo3/b$d;->b:Lo3/b$d;

    iget-object v2, p0, Lo3/b$r;->a:Lo3/b$d;

    if-ne v2, v1, :cond_11

    const-string v1, "> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1a

    :cond_11
    sget-object v1, Lo3/b$d;->c:Lo3/b$d;

    if-ne v2, v1, :cond_1a

    const-string v1, "+ "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1a
    :goto_1a
    iget-object v1, p0, Lo3/b$r;->b:Ljava/lang/String;

    if-nez v1, :cond_20

    const-string v1, "*"

    :cond_20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lo3/b$r;->c:Ljava/util/ArrayList;

    const/4 v2, 0x0

    if-eqz v1, :cond_73

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    :goto_2d
    if-ge v4, v3, :cond_73

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Lo3/b$a;

    const/16 v6, 0x5b

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v6, v5, Lo3/b$a;->a:Ljava/lang/String;

    iget-object v7, v5, Lo3/b$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v5, Lo3/b$a;->b:Lo3/b$b;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    const/4 v6, 0x1

    if-eq v5, v6, :cond_65

    const/4 v6, 0x2

    if-eq v5, v6, :cond_5c

    const/4 v6, 0x3

    if-eq v5, v6, :cond_53

    goto :goto_6d

    :cond_53
    const-string v5, "|="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6d

    :cond_5c
    const-string v5, "~="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6d

    :cond_65
    const/16 v5, 0x3d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6d
    const/16 v5, 0x5d

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2d

    :cond_73
    iget-object v1, p0, Lo3/b$r;->d:Ljava/util/ArrayList;

    if-eqz v1, :cond_8e

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_7b
    if-ge v2, v3, :cond_8e

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Lo3/b$f;

    const/16 v5, 0x3a

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_7b

    :cond_8e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class o3.b.s (o3.b$s)
.class public final enum Lo3/b$s;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "s"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lo3/b$s;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lo3/b$s;

.field public static final enum b:Lo3/b$s;

.field public static final synthetic c:[Lo3/b$s;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lo3/b$s;

    const-string v1, "Document"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lo3/b$s;->a:Lo3/b$s;

    new-instance v1, Lo3/b$s;

    const-string v3, "RenderOptions"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lo3/b$s;->b:Lo3/b$s;

    const/4 v3, 0x2

    new-array v3, v3, [Lo3/b$s;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Lo3/b$s;->c:[Lo3/b$s;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lo3/b$s;
    .registers 2

    const-class v0, Lo3/b$s;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lo3/b$s;

    return-object p0
.end method

.method public static values()[Lo3/b$s;
    .registers 1

    sget-object v0, Lo3/b$s;->c:[Lo3/b$s;

    invoke-virtual {v0}, [Lo3/b$s;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lo3/b$s;

    return-object v0
.end method
