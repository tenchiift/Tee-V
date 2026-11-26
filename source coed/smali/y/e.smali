###### Class y.e (y.e)
.class public final Ly/e;
.super Ly/b;


# instance fields
.field public f:[Ly/f;

.field public g:[Ly/f;

.field public h:I

.field public i:Ly/e$b;


# virtual methods
.method public final a([Z)Ly/f;
    .registers 11

    const/4 v0, -0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    :goto_3
    iget v3, p0, Ly/e;->h:I

    if-ge v1, v3, :cond_4d

    iget-object v3, p0, Ly/e;->f:[Ly/f;

    aget-object v4, v3, v1

    iget v5, v4, Ly/f;->b:I

    aget-boolean v5, p1, v5

    if-eqz v5, :cond_12

    goto :goto_4a

    :cond_12
    iget-object v5, p0, Ly/e;->i:Ly/e$b;

    iput-object v4, v5, Ly/e$b;->a:Ly/f;

    const/16 v4, 0x8

    if-ne v2, v0, :cond_30

    :goto_1a
    if-ltz v4, :cond_4a

    iget-object v3, v5, Ly/e$b;->a:Ly/f;

    iget-object v3, v3, Ly/f;->h:[F

    aget v3, v3, v4

    const/4 v6, 0x0

    cmpl-float v7, v3, v6

    if-lez v7, :cond_28

    goto :goto_4a

    :cond_28
    cmpg-float v3, v3, v6

    if-gez v3, :cond_2d

    goto :goto_49

    :cond_2d
    add-int/lit8 v4, v4, -0x1

    goto :goto_1a

    :cond_30
    aget-object v3, v3, v2

    :goto_32
    if-ltz v4, :cond_4a

    iget-object v6, v3, Ly/f;->h:[F

    aget v6, v6, v4

    iget-object v7, v5, Ly/e$b;->a:Ly/f;

    iget-object v7, v7, Ly/f;->h:[F

    aget v7, v7, v4

    cmpl-float v8, v7, v6

    if-nez v8, :cond_45

    add-int/lit8 v4, v4, -0x1

    goto :goto_32

    :cond_45
    cmpg-float v3, v7, v6

    if-gez v3, :cond_4a

    :goto_49
    move v2, v1

    :cond_4a
    :goto_4a
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_4d
    if-ne v2, v0, :cond_51

    const/4 p1, 0x0

    return-object p1

    :cond_51
    iget-object p1, p0, Ly/e;->f:[Ly/f;

    aget-object p1, p1, v2

    return-object p1
.end method

.method public final e()Z
    .registers 2

    iget v0, p0, Ly/e;->h:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final i(Ly/d;Ly/b;Z)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    iget-object v2, v1, Ly/b;->a:Ly/f;

    if-nez v2, :cond_9

    return-void

    :cond_9
    iget-object v3, v2, Ly/f;->h:[F

    iget-object v4, v1, Ly/b;->d:Ly/b$a;

    invoke-interface {v4}, Ly/b$a;->h()I

    move-result v5

    const/4 v7, 0x0

    :goto_12
    if-ge v7, v5, :cond_8c

    invoke-interface {v4, v7}, Ly/b$a;->e(I)Ly/f;

    move-result-object v8

    invoke-interface {v4, v7}, Ly/b$a;->i(I)F

    move-result v9

    iget-object v10, v0, Ly/e;->i:Ly/e$b;

    iput-object v8, v10, Ly/e$b;->a:Ly/f;

    iget-boolean v11, v8, Ly/f;->a:Z

    const v12, 0x38d1b717    # 1.0E-4f

    const/16 v13, 0x9

    const/4 v14, 0x0

    if-eqz v11, :cond_59

    const/4 v8, 0x1

    const/4 v11, 0x0

    :goto_2c
    if-ge v11, v13, :cond_4f

    iget-object v15, v10, Ly/e$b;->a:Ly/f;

    iget-object v15, v15, Ly/f;->h:[F

    aget v16, v15, v11

    aget v17, v3, v11

    mul-float v17, v17, v9

    add-float v17, v17, v16

    aput v17, v15, v11

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->abs(F)F

    move-result v15

    cmpg-float v15, v15, v12

    if-gez v15, :cond_4b

    iget-object v15, v10, Ly/e$b;->a:Ly/f;

    iget-object v15, v15, Ly/f;->h:[F

    aput v14, v15, v11

    goto :goto_4c

    :cond_4b
    const/4 v8, 0x0

    :goto_4c
    add-int/lit8 v11, v11, 0x1

    goto :goto_2c

    :cond_4f
    if-eqz v8, :cond_80

    iget-object v8, v10, Ly/e$b;->b:Ly/e;

    iget-object v10, v10, Ly/e$b;->a:Ly/f;

    invoke-virtual {v8, v10}, Ly/e;->k(Ly/f;)V

    goto :goto_80

    :cond_59
    const/4 v11, 0x0

    :goto_5a
    if-ge v11, v13, :cond_7d

    aget v15, v3, v11

    cmpl-float v16, v15, v14

    if-eqz v16, :cond_74

    mul-float v15, v15, v9

    invoke-static {v15}, Ljava/lang/Math;->abs(F)F

    move-result v16

    cmpg-float v16, v16, v12

    if-gez v16, :cond_6d

    const/4 v15, 0x0

    :cond_6d
    iget-object v6, v10, Ly/e$b;->a:Ly/f;

    iget-object v6, v6, Ly/f;->h:[F

    aput v15, v6, v11

    goto :goto_7a

    :cond_74
    iget-object v6, v10, Ly/e$b;->a:Ly/f;

    iget-object v6, v6, Ly/f;->h:[F

    aput v14, v6, v11

    :goto_7a
    add-int/lit8 v11, v11, 0x1

    goto :goto_5a

    :cond_7d
    invoke-virtual {v0, v8}, Ly/e;->j(Ly/f;)V

    :cond_80
    :goto_80
    iget v6, v0, Ly/b;->b:F

    iget v8, v1, Ly/b;->b:F

    mul-float v8, v8, v9

    add-float/2addr v8, v6

    iput v8, v0, Ly/b;->b:F

    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    :cond_8c
    invoke-virtual {v0, v2}, Ly/e;->k(Ly/f;)V

    return-void
.end method

.method public final j(Ly/f;)V
    .registers 7

    iget v0, p0, Ly/e;->h:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Ly/e;->f:[Ly/f;

    array-length v3, v2

    if-le v0, v3, :cond_1f

    array-length v0, v2

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ly/f;

    iput-object v0, p0, Ly/e;->f:[Ly/f;

    array-length v2, v0

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ly/f;

    iput-object v0, p0, Ly/e;->g:[Ly/f;

    :cond_1f
    iget-object v0, p0, Ly/e;->f:[Ly/f;

    iget v2, p0, Ly/e;->h:I

    aput-object p1, v0, v2

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Ly/e;->h:I

    if-le v3, v1, :cond_5d

    aget-object v0, v0, v2

    iget v0, v0, Ly/f;->b:I

    iget v2, p1, Ly/f;->b:I

    if-le v0, v2, :cond_5d

    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_35
    iget v3, p0, Ly/e;->h:I

    if-ge v2, v3, :cond_44

    iget-object v3, p0, Ly/e;->g:[Ly/f;

    iget-object v4, p0, Ly/e;->f:[Ly/f;

    aget-object v4, v4, v2

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_35

    :cond_44
    iget-object v2, p0, Ly/e;->g:[Ly/f;

    new-instance v4, Ly/e$a;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v0, v3, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;IILjava/util/Comparator;)V

    :goto_4e
    iget v2, p0, Ly/e;->h:I

    if-ge v0, v2, :cond_5d

    iget-object v2, p0, Ly/e;->f:[Ly/f;

    iget-object v3, p0, Ly/e;->g:[Ly/f;

    aget-object v3, v3, v0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_4e

    :cond_5d
    iput-boolean v1, p1, Ly/f;->a:Z

    invoke-virtual {p1, p0}, Ly/f;->a(Ly/b;)V

    return-void
.end method

.method public final k(Ly/f;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Ly/e;->h:I

    if-ge v1, v2, :cond_26

    iget-object v2, p0, Ly/e;->f:[Ly/f;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_23

    :goto_c
    iget v2, p0, Ly/e;->h:I

    add-int/lit8 v3, v2, -0x1

    if-ge v1, v3, :cond_1c

    iget-object v2, p0, Ly/e;->f:[Ly/f;

    add-int/lit8 v3, v1, 0x1

    aget-object v4, v2, v3

    aput-object v4, v2, v1

    move v1, v3

    goto :goto_c

    :cond_1c
    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ly/e;->h:I

    iput-boolean v0, p1, Ly/f;->a:Z

    return-void

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_26
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    iget-object v0, p0, Ly/e;->i:Ly/e$b;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " goal -> ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Ly/b;->b:F

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, ") : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_18
    iget v3, p0, Ly/e;->h:I

    if-ge v2, v3, :cond_39

    iget-object v3, p0, Ly/e;->f:[Ly/f;

    aget-object v3, v3, v2

    iput-object v3, v0, Ly/e$b;->a:Ly/f;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    :cond_39
    return-object v1
.end method

###### Class y.e.a (y.e$a)
.class public final Ly/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ly/f;",
        ">;"
    }
.end annotation


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ly/f;

    check-cast p2, Ly/f;

    iget p1, p1, Ly/f;->b:I

    iget p2, p2, Ly/f;->b:I

    sub-int/2addr p1, p2

    return p1
.end method

###### Class y.e.b (y.e$b)
.class public final Ly/e$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public a:Ly/f;

.field public final synthetic b:Ly/e;


# direct methods
.method public constructor <init>(Ly/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly/e$b;->b:Ly/e;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Ly/e$b;->a:Ly/f;

    const-string v1, "[ "

    if-eqz v0, :cond_24

    const/4 v0, 0x0

    :goto_7
    const/16 v2, 0x9

    if-ge v0, v2, :cond_24

    invoke-static {v1}, Landroidx/appcompat/app/q;->d(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Ly/e$b;->a:Ly/f;

    iget-object v2, v2, Ly/f;->h:[F

    aget v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_24
    const-string v0, "] "

    invoke-static {v1, v0}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ly/e$b;->a:Ly/f;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
