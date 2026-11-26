###### Class vd.x (vd.x)
.class public final Lvd/x;
.super Ldc/d;

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ldc/d<",
        "Lvd/h;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field public final a:[Lvd/h;

.field public final b:[I


# direct methods
.method public constructor <init>([Lvd/h;[I)V
    .registers 3

    invoke-direct {p0}, Ldc/d;-><init>()V

    iput-object p1, p0, Lvd/x;->a:[Lvd/h;

    iput-object p2, p0, Lvd/x;->b:[I

    return-void
.end method


# virtual methods
.method public final bridge contains(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lvd/h;

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    check-cast p1, Lvd/h;

    invoke-super {p0, p1}, Ldc/b;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lvd/x;->a:[Lvd/h;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final getSize()I
    .registers 2

    iget-object v0, p0, Lvd/x;->a:[Lvd/h;

    array-length v0, v0

    return v0
.end method

.method public final bridge indexOf(Ljava/lang/Object;)I
    .registers 3

    instance-of v0, p1, Lvd/h;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    check-cast p1, Lvd/h;

    invoke-super {p0, p1}, Ldc/d;->indexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public final bridge lastIndexOf(Ljava/lang/Object;)I
    .registers 3

    instance-of v0, p1, Lvd/h;

    if-nez v0, :cond_6

    const/4 p1, -0x1

    return p1

    :cond_6
    check-cast p1, Lvd/h;

    invoke-super {p0, p1}, Ldc/d;->lastIndexOf(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

###### Class vd.x.a (vd.x$a)
.class public final Lvd/x$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(JLvd/e;ILjava/util/ArrayList;IILjava/util/ArrayList;)V
    .registers 28

    move-object/from16 v0, p2

    move/from16 v1, p3

    move-object/from16 v5, p4

    move/from16 v2, p5

    move/from16 v10, p6

    move-object/from16 v8, p7

    const-string v3, "Failed requirement."

    if-ge v2, v10, :cond_1af

    move v4, v2

    :goto_11
    if-ge v4, v10, :cond_28

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvd/h;

    invoke-virtual {v6}, Lvd/h;->p()I

    move-result v6

    if-lt v6, v1, :cond_22

    add-int/lit8 v4, v4, 0x1

    goto :goto_11

    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_28
    invoke-virtual/range {p4 .. p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvd/h;

    add-int/lit8 v4, v10, -0x1

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/h;

    invoke-virtual {v3}, Lvd/h;->p()I

    move-result v6

    if-ne v1, v6, :cond_55

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvd/h;

    move-object/from16 v19, v6

    move v6, v2

    move v2, v3

    move-object/from16 v3, v19

    goto :goto_57

    :cond_55
    move v6, v2

    const/4 v2, -0x1

    :goto_57
    invoke-virtual {v3, v1}, Lvd/h;->v(I)B

    move-result v7

    invoke-virtual {v4, v1}, Lvd/h;->v(I)B

    move-result v9

    const/4 v12, 0x4

    const/4 v13, 0x2

    if-eq v7, v9, :cond_127

    add-int/lit8 v3, v6, 0x1

    const/4 v4, 0x1

    :goto_66
    if-ge v3, v10, :cond_85

    add-int/lit8 v7, v3, -0x1

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvd/h;

    invoke-virtual {v7, v1}, Lvd/h;->v(I)B

    move-result v7

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lvd/h;

    invoke-virtual {v9, v1}, Lvd/h;->v(I)B

    move-result v9

    if-eq v7, v9, :cond_82

    add-int/lit8 v4, v4, 0x1

    :cond_82
    add-int/lit8 v3, v3, 0x1

    goto :goto_66

    :cond_85
    iget-wide v14, v0, Lvd/e;->b:J

    const/16 v16, -0x1

    int-to-long v11, v12

    div-long/2addr v14, v11

    add-long v14, v14, p0

    move-wide/from16 v17, v11

    int-to-long v11, v13

    add-long/2addr v14, v11

    mul-int/lit8 v3, v4, 0x2

    int-to-long v11, v3

    add-long/2addr v14, v11

    invoke-virtual {v0, v4}, Lvd/e;->v(I)V

    invoke-virtual {v0, v2}, Lvd/e;->v(I)V

    move v2, v6

    :goto_9c
    if-ge v2, v10, :cond_c0

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvd/h;

    invoke-virtual {v3, v1}, Lvd/h;->v(I)B

    move-result v3

    if-eq v2, v6, :cond_b8

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/h;

    invoke-virtual {v4, v1}, Lvd/h;->v(I)B

    move-result v4

    if-eq v3, v4, :cond_bd

    :cond_b8
    and-int/lit16 v3, v3, 0xff

    invoke-virtual {v0, v3}, Lvd/e;->v(I)V

    :cond_bd
    add-int/lit8 v2, v2, 0x1

    goto :goto_9c

    :cond_c0
    new-instance v4, Lvd/e;

    invoke-direct {v4}, Lvd/e;-><init>()V

    move v7, v6

    :goto_c6
    if-ge v7, v10, :cond_123

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lvd/h;

    invoke-virtual {v2, v1}, Lvd/h;->v(I)B

    move-result v2

    add-int/lit8 v3, v7, 0x1

    move v6, v3

    :goto_d5
    if-ge v6, v10, :cond_e7

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lvd/h;

    invoke-virtual {v9, v1}, Lvd/h;->v(I)B

    move-result v9

    if-eq v2, v9, :cond_e4

    goto :goto_e8

    :cond_e4
    add-int/lit8 v6, v6, 0x1

    goto :goto_d5

    :cond_e7
    move v6, v10

    :goto_e8
    if-ne v3, v6, :cond_109

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvd/h;

    invoke-virtual {v3}, Lvd/h;->p()I

    move-result v3

    if-ne v2, v3, :cond_109

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lvd/e;->v(I)V

    move-object v9, v8

    move-wide v2, v14

    move v8, v6

    goto :goto_11f

    :cond_109
    iget-wide v2, v4, Lvd/e;->b:J

    div-long v2, v2, v17

    add-long/2addr v2, v14

    long-to-int v3, v2

    mul-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Lvd/e;->v(I)V

    add-int/lit8 v5, v1, 0x1

    move-object v9, v8

    move-wide v2, v14

    move v8, v6

    move-object/from16 v6, p4

    invoke-static/range {v2 .. v9}, Lvd/x$a;->a(JLvd/e;ILjava/util/ArrayList;IILjava/util/ArrayList;)V

    move-object v5, v6

    :goto_11f
    move-wide v14, v2

    move v7, v8

    move-object v8, v9

    goto :goto_c6

    :cond_123
    invoke-virtual {v0, v4}, Lvd/e;->O(Lvd/i0;)J

    return-void

    :cond_127
    move-object v9, v8

    const/16 v16, -0x1

    invoke-virtual {v3}, Lvd/h;->p()I

    move-result v7

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v8, 0x0

    move v11, v1

    :goto_138
    if-ge v11, v7, :cond_149

    invoke-virtual {v3, v11}, Lvd/h;->v(I)B

    move-result v14

    invoke-virtual {v4, v11}, Lvd/h;->v(I)B

    move-result v15

    if-ne v14, v15, :cond_149

    add-int/lit8 v8, v8, 0x1

    add-int/lit8 v11, v11, 0x1

    goto :goto_138

    :cond_149
    iget-wide v14, v0, Lvd/e;->b:J

    int-to-long v11, v12

    div-long/2addr v14, v11

    add-long v14, v14, p0

    move-wide/from16 v17, v11

    int-to-long v11, v13

    add-long/2addr v14, v11

    int-to-long v11, v8

    add-long/2addr v14, v11

    const-wide/16 v11, 0x1

    add-long/2addr v14, v11

    neg-int v4, v8

    invoke-virtual {v0, v4}, Lvd/e;->v(I)V

    invoke-virtual {v0, v2}, Lvd/e;->v(I)V

    add-int v4, v1, v8

    :goto_161
    if-ge v1, v4, :cond_16f

    invoke-virtual {v3, v1}, Lvd/h;->v(I)B

    move-result v2

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v0, v2}, Lvd/e;->v(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_161

    :cond_16f
    add-int/lit8 v1, v6, 0x1

    if-ne v1, v10, :cond_195

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvd/h;

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v1

    if-ne v4, v1, :cond_18d

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lvd/e;->v(I)V

    return-void

    :cond_18d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Check failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_195
    new-instance v3, Lvd/e;

    invoke-direct {v3}, Lvd/e;-><init>()V

    iget-wide v1, v3, Lvd/e;->b:J

    div-long v1, v1, v17

    add-long/2addr v1, v14

    long-to-int v2, v1

    mul-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Lvd/e;->v(I)V

    move-object v8, v9

    move v7, v10

    move-wide v1, v14

    invoke-static/range {v1 .. v8}, Lvd/x$a;->a(JLvd/e;ILjava/util/ArrayList;IILjava/util/ArrayList;)V

    invoke-virtual {v0, v3}, Lvd/e;->O(Lvd/i0;)J

    return-void

    :cond_1af
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static varargs b([Lvd/h;)Lvd/x;
    .registers 12

    array-length v0, p0

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-nez v0, :cond_11

    new-instance p0, Lvd/x;

    new-array v0, v2, [Lvd/h;

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lvd/x;-><init>([Lvd/h;[I)V

    return-object p0

    :cond_11
    new-instance v7, Ljava/util/ArrayList;

    new-instance v0, Ldc/h;

    invoke-direct {v0, p0, v2}, Ldc/h;-><init>([Ljava/lang/Object;Z)V

    invoke-direct {v7, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v7}, Ldc/p;->R(Ljava/util/List;)V

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    :goto_28
    if-ge v3, v0, :cond_34

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_28

    :cond_34
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v3, 0x0

    :goto_37
    if-ge v1, v0, :cond_4c

    aget-object v4, p0, v1

    add-int/lit8 v5, v3, 0x1

    invoke-static {v7, v4}, Ldc/l;->G(Ljava/util/ArrayList;Ljava/lang/Comparable;)I

    move-result v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v10, v4, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    move v3, v5

    goto :goto_37

    :cond_4c
    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvd/h;

    invoke-virtual {v0}, Lvd/h;->p()I

    move-result v0

    if-lez v0, :cond_f5

    const/4 v0, 0x0

    :goto_59
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_c5

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvd/h;

    add-int/lit8 v3, v0, 0x1

    move v4, v3

    :goto_68
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_c3

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v6

    invoke-virtual {v5, v2, v1, v6}, Lvd/h;->x(ILvd/h;I)Z

    move-result v6

    if-eqz v6, :cond_c3

    invoke-virtual {v5}, Lvd/h;->p()I

    move-result v6

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v8

    if-eq v6, v8, :cond_ab

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    if-le v5, v6, :cond_a8

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_68

    :cond_a8
    add-int/lit8 v4, v4, 0x1

    goto :goto_68

    :cond_ab
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "duplicate option: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c3
    move v0, v3

    goto :goto_59

    :cond_c5
    new-instance v5, Lvd/e;

    invoke-direct {v5}, Lvd/e;-><init>()V

    const/4 v8, 0x0

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    const-wide/16 v3, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v10}, Lvd/x$a;->a(JLvd/e;ILjava/util/ArrayList;IILjava/util/ArrayList;)V

    iget-wide v0, v5, Lvd/e;->b:J

    const/4 v3, 0x4

    int-to-long v3, v3

    div-long/2addr v0, v3

    long-to-int v1, v0

    new-array v0, v1, [I

    :goto_dd
    if-ge v2, v1, :cond_e8

    invoke-virtual {v5}, Lvd/e;->readInt()I

    move-result v3

    aput v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_dd

    :cond_e8
    new-instance v1, Lvd/x;

    array-length v2, p0

    invoke-static {p0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Lvd/h;

    invoke-direct {v1, p0, v0}, Lvd/x;-><init>([Lvd/h;[I)V

    return-object v1

    :cond_f5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "the empty byte string is not a supported option"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
