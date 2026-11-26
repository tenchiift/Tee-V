###### Class ah.i5 (ah.i5)
.class public final Lah/i5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/i5;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(ILjava/lang/String;)C
    .registers 3

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lt p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    invoke-virtual {p1, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    invoke-static {p0}, Ljava/lang/Character;->toLowerCase(C)C

    move-result p0

    return p0
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)I
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v3, 0x0

    :goto_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_f4

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x31

    if-lt v4, v5, :cond_f0

    const/16 v6, 0x39

    if-gt v4, v6, :cond_f0

    const/4 v3, 0x0

    :goto_18
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_eb

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-lt v4, v5, :cond_e7

    if-gt v4, v6, :cond_e7

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_28
    invoke-static {v3, v0}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v5

    invoke-static {v4, v1}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v7

    const/4 v6, 0x0

    :goto_31
    invoke-static {v5}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v8

    const/16 v9, 0x30

    if-nez v8, :cond_d9

    if-ne v5, v9, :cond_3d

    goto/16 :goto_d9

    :cond_3d
    const/4 v8, 0x0

    :goto_3e
    invoke-static {v7}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v10

    if-nez v10, :cond_cb

    if-ne v7, v9, :cond_48

    goto/16 :goto_cb

    :cond_48
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    const/4 v11, -0x1

    if-eqz v9, :cond_9c

    invoke-static {v7}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-eqz v9, :cond_9c

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_60
    invoke-static {v13, v9}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v2

    const/16 v16, 0x1

    invoke-static {v14, v12}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v10

    invoke-static {v2}, Lah/i5;->c(C)Z

    move-result v17

    if-nez v17, :cond_77

    invoke-static {v10}, Lah/i5;->c(C)Z

    move-result v17

    if-nez v17, :cond_77

    goto :goto_8b

    :cond_77
    invoke-static {v2}, Lah/i5;->c(C)Z

    move-result v17

    if-nez v17, :cond_7f

    const/4 v15, -0x1

    goto :goto_8b

    :cond_7f
    invoke-static {v10}, Lah/i5;->c(C)Z

    move-result v17

    if-nez v17, :cond_87

    const/4 v15, 0x1

    goto :goto_8b

    :cond_87
    if-nez v2, :cond_8e

    if-nez v10, :cond_8e

    :goto_8b
    if-eqz v15, :cond_9e

    return v15

    :cond_8e
    if-nez v15, :cond_97

    if-ge v2, v10, :cond_94

    const/4 v15, -0x1

    goto :goto_97

    :cond_94
    if-le v2, v10, :cond_97

    const/4 v15, 0x1

    :cond_97
    :goto_97
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v14, v14, 0x1

    goto :goto_60

    :cond_9c
    const/16 v16, 0x1

    :cond_9e
    if-nez v5, :cond_bf

    if-nez v7, :cond_bf

    sub-int/2addr v6, v8

    if-eqz v6, :cond_a6

    return v6

    :cond_a6
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    if-ne v2, v3, :cond_b5

    invoke-virtual/range {p0 .. p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_b5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    :cond_bf
    if-ge v5, v7, :cond_c2

    return v11

    :cond_c2
    if-le v5, v7, :cond_c5

    return v16

    :cond_c5
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_28

    :cond_cb
    :goto_cb
    if-ne v7, v9, :cond_d0

    add-int/lit8 v8, v8, 0x1

    goto :goto_d1

    :cond_d0
    const/4 v8, 0x0

    :goto_d1
    add-int/lit8 v4, v4, 0x1

    invoke-static {v4, v1}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v7

    goto/16 :goto_3e

    :cond_d9
    :goto_d9
    if-ne v5, v9, :cond_de

    add-int/lit8 v6, v6, 0x1

    goto :goto_df

    :cond_de
    const/4 v6, 0x0

    :goto_df
    add-int/lit8 v3, v3, 0x1

    invoke-static {v3, v0}, Lah/i5;->a(ILjava/lang/String;)C

    move-result v5

    goto/16 :goto_31

    :cond_e7
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_18

    :cond_eb
    invoke-virtual/range {p0 .. p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0

    :cond_f0
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5

    :cond_f4
    invoke-virtual/range {p0 .. p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public static c(C)Z
    .registers 2

    invoke-static {p0}, Ljava/lang/Character;->isDigit(C)Z

    move-result v0

    if-nez v0, :cond_11

    const/16 v0, 0x2e

    if-eq p0, v0, :cond_11

    const/16 v0, 0x2c

    if-ne p0, v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    iget v0, p0, Lah/i5;->a:I

    packed-switch v0, :pswitch_data_4e

    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_12

    goto :goto_1a

    :cond_12
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_1a
    check-cast p2, Lng/e;

    invoke-virtual {p2}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-nez v0, :cond_27

    goto :goto_2f

    :cond_27
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :goto_2f
    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    :pswitch_34
    check-cast p2, Ljh/j;

    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget-wide v0, p2, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-wide v0, p1, Lfg/c;->q:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_34
    .end packed-switch
.end method
