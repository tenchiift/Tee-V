###### Class vh.c0 (vh.c0)
.class public final Lvh/c0;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Z

.field public static volatile b:Z

.field public static volatile c:Z


# direct methods
.method public static a(Lng/e;Ljava/lang/Object;Lvh/c0$b;ZLvh/c0$b;)I
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lng/e;

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-eqz v2, :cond_148

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lah/v1;->g(Lng/e;)Ljava/lang/Integer;

    move-result-object v5

    const v6, 0x7fffffff

    if-eqz v5, :cond_22

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_25

    :cond_22
    const v5, 0x7fffffff

    :goto_25
    move-object v7, v1

    check-cast v7, Lng/e;

    invoke-static {v7}, Lah/v1;->g(Lng/e;)Ljava/lang/Integer;

    move-result-object v8

    if-eqz v8, :cond_32

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :cond_32
    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x0

    if-eqz v5, :cond_3e

    goto :goto_3f

    :cond_3e
    move-object v6, v8

    :goto_3f
    if-eqz v6, :cond_46

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_46
    invoke-static {v0}, Lah/v1;->h(Lng/e;)Z

    move-result v5

    invoke-static {v7}, Lah/v1;->h(Lng/e;)Z

    move-result v6

    const/4 v9, 0x1

    if-eqz p3, :cond_5b

    if-eqz v5, :cond_56

    if-nez v6, :cond_56

    return v4

    :cond_56
    if-eqz v6, :cond_5b

    if-nez v5, :cond_5b

    return v9

    :cond_5b
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    const/4 v11, 0x2

    if-eqz v10, :cond_bb

    if-eq v10, v9, :cond_ae

    if-eq v10, v11, :cond_a5

    const/4 v12, 0x3

    if-ne v10, v12, :cond_9f

    sget-boolean v10, Lvh/c0;->a:Z

    if-nez v10, :cond_79

    sget-boolean v10, Lvh/c0;->b:Z

    if-eqz v10, :cond_74

    if-eqz v5, :cond_74

    goto :goto_79

    :cond_74
    invoke-static {v2, v0, v8, v11}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v5

    goto :goto_7a

    :cond_79
    :goto_79
    const/4 v5, 0x0

    :goto_7a
    sget-boolean v10, Lvh/c0;->a:Z

    if-nez v10, :cond_8a

    sget-boolean v10, Lvh/c0;->b:Z

    if-eqz v10, :cond_85

    if-eqz v6, :cond_85

    goto :goto_8a

    :cond_85
    invoke-static {v2, v7, v8, v11}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result v2

    goto :goto_8b

    :cond_8a
    :goto_8a
    const/4 v2, 0x0

    :goto_8b
    if-lez v5, :cond_90

    if-gtz v2, :cond_90

    goto :goto_d9

    :cond_90
    if-gtz v5, :cond_96

    if-lez v2, :cond_96

    const/4 v4, 0x1

    goto :goto_d9

    :cond_96
    if-lez v5, :cond_9d

    if-lez v2, :cond_9d

    sub-int v4, v5, v2

    goto :goto_d9

    :cond_9d
    const/4 v4, 0x0

    goto :goto_d9

    :cond_9f
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_a5
    iget-object v2, v0, Lng/e;->c:Ljava/lang/String;

    iget-object v4, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2, v4}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    goto :goto_d9

    :cond_ae
    invoke-static {v0}, Lah/v1;->f(Lng/e;)I

    move-result v2

    invoke-static {v7}, Lah/v1;->f(Lng/e;)I

    move-result v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v4

    goto :goto_d9

    :cond_bb
    iget-wide v4, v0, Lng/e;->j:D

    const-wide/16 v12, 0x0

    cmpl-double v2, v4, v12

    if-lez v2, :cond_c4

    goto :goto_c9

    :cond_c4
    invoke-static {v0}, Lah/v1;->o(Lng/e;)I

    move-result v2

    int-to-double v4, v2

    :goto_c9
    iget-wide v14, v7, Lng/e;->j:D

    cmpl-double v2, v14, v12

    if-lez v2, :cond_d0

    goto :goto_d5

    :cond_d0
    invoke-static {v7}, Lah/v1;->o(Lng/e;)I

    move-result v2

    int-to-double v14, v2

    :goto_d5
    invoke-static {v14, v15, v4, v5}, Ljava/lang/Double;->compare(DD)I

    move-result v4

    :goto_d9
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v4, :cond_e0

    goto :goto_e1

    :cond_e0
    move-object v2, v8

    :goto_e1
    if-eqz v2, :cond_e8

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_e8
    invoke-virtual/range {p4 .. p4}, Ljava/lang/Enum;->ordinal()I

    move-result v2

    if-eq v2, v9, :cond_fa

    if-eq v2, v11, :cond_f1

    goto :goto_102

    :cond_f1
    iget-object v2, v0, Lng/e;->c:Ljava/lang/String;

    iget-object v3, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    goto :goto_102

    :cond_fa
    iget v2, v0, Lng/e;->o:I

    iget v3, v7, Lng/e;->o:I

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v3

    :goto_102
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v3, :cond_109

    goto :goto_10a

    :cond_109
    move-object v2, v8

    :goto_10a
    if-eqz v2, :cond_111

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_111
    iget-object v2, v0, Lng/e;->c:Ljava/lang/String;

    iget-object v3, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v2, v3}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v2, :cond_120

    goto :goto_121

    :cond_120
    move-object v3, v8

    :goto_121
    if-eqz v3, :cond_128

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_128
    iget v2, v0, Lng/e;->o:I

    iget v3, v7, Lng/e;->o:I

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v2, :cond_137

    move-object v8, v3

    :cond_137
    if-eqz v8, :cond_13e

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0

    :cond_13e
    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    :cond_148
    instance-of v0, v1, Lng/h;

    if-eqz v0, :cond_14d

    return v4

    :cond_14d
    instance-of v0, v1, Lng/i;

    if-eqz v0, :cond_152

    return v4

    :cond_152
    instance-of v0, v1, Ljh/j;

    if-eqz v0, :cond_157

    return v4

    :cond_157
    return v3
.end method

.method public static b(Ljh/j;Ljava/lang/Object;)I
    .registers 9

    instance-of v0, p1, Lng/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_d

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    const/4 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    goto :goto_38

    :cond_d
    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_13

    const/4 p0, 0x1

    return p0

    :cond_13
    instance-of v0, p1, Lng/h;

    if-eqz v0, :cond_25

    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object v0

    iget v2, p1, Lng/h;->h:I

    iget p1, p1, Lng/h;->i:I

    move v3, p1

    move-object p1, v0

    const/4 v0, 0x0

    goto :goto_38

    :cond_25
    instance-of v0, p1, Ljh/j;

    if-eqz v0, :cond_94

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, p1, Lfg/c;->a:Ljava/lang/String;

    iget v2, p1, Lfg/c;->j:I

    iget v3, p1, Lfg/c;->k:I

    iget p1, p1, Lfg/c;->m:I

    move-object v6, v0

    move v0, p1

    move-object p1, v6

    :goto_38
    iget-object v4, p0, Ljh/j;->c:Lfg/c;

    iget-object v4, v4, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v4, p1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v5, 0x0

    if-eqz p1, :cond_48

    goto :goto_49

    :cond_48
    move-object v4, v5

    :goto_49
    if-eqz v4, :cond_50

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_50
    iget-object p1, p0, Ljh/j;->c:Lfg/c;

    iget p1, p1, Lfg/c;->j:I

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz p1, :cond_5f

    goto :goto_60

    :cond_5f
    move-object v2, v5

    :goto_60
    if-eqz v2, :cond_67

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_67
    iget-object p1, p0, Ljh/j;->c:Lfg/c;

    iget p1, p1, Lfg/c;->k:I

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz p1, :cond_76

    goto :goto_77

    :cond_76
    move-object v2, v5

    :goto_77
    if-eqz v2, :cond_7e

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_7e
    iget-object p0, p0, Ljh/j;->c:Lfg/c;

    iget p0, p0, Lfg/c;->m:I

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p0, :cond_8d

    move-object v5, p1

    :cond_8d
    if-eqz v5, :cond_94

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_94
    return v1
.end method

.method public static c(Lng/c;Ljava/lang/Object;Lvh/c0$b;)I
    .registers 11

    instance-of v0, p1, Lng/c;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_c6

    sget-boolean v0, Lvh/c0;->c:Z

    if-nez v0, :cond_21

    invoke-virtual {p0}, Lng/c;->k()I

    move-result v0

    move-object v3, p1

    check-cast v3, Lng/c;

    invoke-virtual {v3}, Lng/c;->k()I

    move-result v3

    if-nez v0, :cond_19

    if-eqz v3, :cond_21

    :cond_19
    if-ge v0, v3, :cond_1d

    goto/16 :goto_a5

    :cond_1d
    if-le v0, v3, :cond_21

    goto/16 :goto_a1

    :cond_21
    invoke-virtual {p0}, Lng/c;->p()Lah/r;

    move-result-object v0

    move-object v3, p1

    check-cast v3, Lng/c;

    invoke-virtual {v3}, Lng/c;->p()Lah/r;

    move-result-object v4

    iget-object v5, v0, Lah/r;->e:Ljava/lang/Integer;

    const v6, 0x7fffffff

    if-eqz v5, :cond_38

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_3b

    :cond_38
    const v5, 0x7fffffff

    :goto_3b
    iget-object v7, v4, Lah/r;->e:Ljava/lang/Integer;

    if-eqz v7, :cond_43

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v6

    :cond_43
    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    if-eqz v5, :cond_4f

    goto :goto_50

    :cond_4f
    move-object v6, v7

    :goto_50
    if-eqz v6, :cond_57

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_57
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-eq p2, v2, :cond_80

    const/4 v5, 0x2

    if-eq p2, v5, :cond_77

    iget-object p2, v4, Lah/r;->d:Ljava/lang/Integer;

    if-eqz p2, :cond_69

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_6a

    :cond_69
    const/4 p2, 0x0

    :goto_6a
    iget-object v0, v0, Lah/r;->d:Ljava/lang/Integer;

    if-eqz v0, :cond_72

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :cond_72
    invoke-static {p2, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p2

    goto :goto_88

    :cond_77
    iget-object p2, p0, Lng/c;->b:Ljava/lang/String;

    iget-object v0, v3, Lng/c;->b:Ljava/lang/String;

    invoke-static {p2, v0}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    goto :goto_88

    :cond_80
    iget p2, p0, Lng/c;->f:I

    iget v0, v3, Lng/c;->f:I

    invoke-static {p2, v0}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p2

    :goto_88
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p2, :cond_8f

    goto :goto_90

    :cond_8f
    move-object v0, v7

    :goto_90
    if-eqz v0, :cond_97

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_97
    iget-object p2, p0, Lng/c;->a:Log/i;

    iget p2, p2, Log/i;->c:I

    iget-object v0, v3, Lng/c;->a:Log/i;

    iget v0, v0, Log/i;->c:I

    if-ge p2, v0, :cond_a3

    :goto_a1
    const/4 p0, -0x1

    return p0

    :cond_a3
    if-le p2, v0, :cond_a6

    :goto_a5
    return v2

    :cond_a6
    iget-object p2, p0, Lng/c;->b:Ljava/lang/String;

    iget-object v0, v3, Lng/c;->b:Ljava/lang/String;

    invoke-static {p2, v0}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-eqz p2, :cond_b5

    move-object v7, v0

    :cond_b5
    if-eqz v7, :cond_bc

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_bc
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p0

    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    sub-int/2addr p0, p1

    return p0

    :cond_c6
    instance-of p2, p1, Lng/h;

    if-eqz p2, :cond_d7

    iget-object p0, p0, Lng/c;->b:Ljava/lang/String;

    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_d7
    instance-of p2, p1, Ljh/j;

    if-eqz p2, :cond_e8

    iget-object p0, p0, Lng/c;->b:Ljava/lang/String;

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p0, p1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_e8
    instance-of p0, p1, Lng/e;

    if-eqz p0, :cond_ed

    return v2

    :cond_ed
    return v1
.end method

.method public static d(Lng/h;Ljava/lang/Object;)I
    .registers 7

    instance-of v0, p1, Lng/h;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_61

    invoke-virtual {p0}, Lng/h;->k()Ljava/lang/String;

    move-result-object v0

    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v0, :cond_1c

    goto :goto_1d

    :cond_1c
    move-object v3, v4

    :goto_1d
    if-eqz v3, :cond_24

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_24
    iget v0, p0, Lng/h;->h:I

    iget v3, p1, Lng/h;->h:I

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v0, :cond_33

    goto :goto_34

    :cond_33
    move-object v3, v4

    :goto_34
    if-eqz v3, :cond_3b

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_3b
    iget v0, p0, Lng/h;->i:I

    iget v3, p1, Lng/h;->i:I

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v0, :cond_4a

    move-object v4, v3

    :cond_4a
    if-eqz v4, :cond_51

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_51
    iget p0, p0, Lng/h;->c:I

    int-to-long v3, p0

    iget p0, p1, Lng/h;->c:I

    int-to-long p0, p0

    cmp-long v0, v3, p0

    if-gez v0, :cond_5d

    const/4 p0, -0x1

    return p0

    :cond_5d
    if-nez v0, :cond_60

    return v2

    :cond_60
    return v1

    :cond_61
    instance-of v0, p1, Lng/i;

    if-eqz v0, :cond_72

    invoke-virtual {p0}, Lng/h;->k()Ljava/lang/String;

    move-result-object p0

    check-cast p1, Lng/i;

    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    invoke-static {p0, p1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_72
    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_77

    return v1

    :cond_77
    instance-of v0, p1, Ljh/j;

    if-eqz v0, :cond_8a

    invoke-virtual {p0}, Lng/h;->k()Ljava/lang/String;

    move-result-object p0

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p0, p1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_8a
    return v2
.end method

.method public static e(Ljava/lang/Object;)Lvh/c0$a;
    .registers 6

    new-instance v0, Lvh/c0$a;

    instance-of v1, p0, Lng/c;

    const/4 v2, 0x0

    if-eqz v1, :cond_41

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_41

    check-cast p0, Lng/c;

    invoke-virtual {p0}, Lng/c;->p()Lah/r;

    move-result-object p0

    iget-object p0, p0, Lah/r;->f:Ljava/lang/Integer;

    if-eqz p0, :cond_41

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    sget-object v1, Lvh/c0$b;->f:Ljc/a;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_27
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lvh/c0$b;

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-ne v4, p0, :cond_27

    goto :goto_3c

    :cond_3b
    move-object v3, v2

    :goto_3c
    check-cast v3, Lvh/c0$b;

    if-eqz v3, :cond_41

    move-object v2, v3

    :cond_41
    const/4 p0, 0x1

    if-nez v2, :cond_50

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->a0:Lkg/g3;

    invoke-virtual {v2, p0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkg/g3$a;->n(Lkg/g3$a;Ljava/lang/String;)Lvh/c0$b;

    move-result-object v2

    :cond_50
    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/g3;->b0:Lkg/g3;

    invoke-virtual {v3, p0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lkg/g3$a;->n(Lkg/g3$a;Ljava/lang/String;)Lvh/c0$b;

    move-result-object p0

    invoke-direct {v0, v2, p0}, Lvh/c0$a;-><init>(Lvh/c0$b;Lvh/c0$b;)V

    return-object v0
.end method

.method public static f(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/Collection;
    .registers 4

    invoke-interface {p0}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    return-object p0

    :cond_8
    invoke-static {p1}, Lvh/c0;->e(Ljava/lang/Object;)Lvh/c0$a;

    move-result-object p1

    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0, p1}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    invoke-virtual {v0, p0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

###### Class vh.c0.a (vh.c0$a)
.class public final Lvh/c0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Lvh/c0$b;

.field public final b:Lvh/c0$b;

.field public final c:Z

.field public final d:Lvh/c0$b;


# direct methods
.method public constructor <init>(Lvh/c0$b;Lvh/c0$b;)V
    .registers 7

    sget-object v0, Lkg/g3;->c0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/f3;->d0:Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_17

    sget-object v3, Lkg/g3;->a0:Lkg/g3;

    invoke-virtual {v3, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v3

    :cond_17
    sget-object v1, Lvh/c0$b;->a:Lvh/c0$b;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lkg/g3$a;->m(Ljava/lang/String;)Lvh/c0$b;

    move-result-object v1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/c0$a;->a:Lvh/c0$b;

    iput-object p2, p0, Lvh/c0$a;->b:Lvh/c0$b;

    iput-boolean v0, p0, Lvh/c0$a;->c:Z

    iput-object v1, p0, Lvh/c0$a;->d:Lvh/c0$b;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6

    if-nez p1, :cond_5

    if-nez p2, :cond_5

    goto :goto_43

    :cond_5
    if-nez p1, :cond_b

    if-eqz p2, :cond_b

    const/4 p1, -0x1

    return p1

    :cond_b
    if-nez p2, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    instance-of v0, p1, Lng/h;

    if-eqz v0, :cond_1a

    check-cast p1, Lng/h;

    invoke-static {p1, p2}, Lvh/c0;->d(Lng/h;Ljava/lang/Object;)I

    move-result p1

    return p1

    :cond_1a
    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_2b

    check-cast p1, Lng/e;

    iget-boolean v0, p0, Lvh/c0$a;->c:Z

    iget-object v1, p0, Lvh/c0$a;->b:Lvh/c0$b;

    iget-object v2, p0, Lvh/c0$a;->a:Lvh/c0$b;

    invoke-static {p1, p2, v2, v0, v1}, Lvh/c0;->a(Lng/e;Ljava/lang/Object;Lvh/c0$b;ZLvh/c0$b;)I

    move-result p1

    return p1

    :cond_2b
    instance-of v0, p1, Lng/c;

    if-eqz v0, :cond_38

    check-cast p1, Lng/c;

    iget-object v0, p0, Lvh/c0$a;->d:Lvh/c0$b;

    invoke-static {p1, p2, v0}, Lvh/c0;->c(Lng/c;Ljava/lang/Object;Lvh/c0$b;)I

    move-result p1

    return p1

    :cond_38
    instance-of v0, p1, Ljh/j;

    if-eqz v0, :cond_43

    check-cast p1, Ljh/j;

    invoke-static {p1, p2}, Lvh/c0;->b(Ljh/j;Ljava/lang/Object;)I

    move-result p1

    return p1

    :cond_43
    :goto_43
    const/4 p1, 0x0

    return p1
.end method

###### Class vh.c0.b (vh.c0$b)
.class public final enum Lvh/c0$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lvh/c0$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lvh/c0$b;

.field public static final enum b:Lvh/c0$b;

.field public static final enum c:Lvh/c0$b;

.field public static final enum d:Lvh/c0$b;

.field public static final synthetic e:[Lvh/c0$b;

.field public static final synthetic f:Ljc/a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lvh/c0$b;

    const-string v1, "Frequency"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lvh/c0$b;->a:Lvh/c0$b;

    new-instance v1, Lvh/c0$b;

    const-string v3, "Provider"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lvh/c0$b;->b:Lvh/c0$b;

    new-instance v3, Lvh/c0$b;

    const-string v5, "Name"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lvh/c0$b;->c:Lvh/c0$b;

    new-instance v5, Lvh/c0$b;

    const-string v7, "Number"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lvh/c0$b;->d:Lvh/c0$b;

    const/4 v7, 0x4

    new-array v7, v7, [Lvh/c0$b;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lvh/c0$b;->e:[Lvh/c0$b;

    new-instance v0, Ljc/a;

    invoke-direct {v0, v7}, Ljc/a;-><init>([Ljava/lang/Enum;)V

    sput-object v0, Lvh/c0$b;->f:Ljc/a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lvh/c0$b;
    .registers 2

    const-class v0, Lvh/c0$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lvh/c0$b;

    return-object p0
.end method

.method public static values()[Lvh/c0$b;
    .registers 1

    sget-object v0, Lvh/c0$b;->e:[Lvh/c0$b;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lvh/c0$b;

    return-object v0
.end method
