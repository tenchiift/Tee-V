###### Class vd.z (vd.z)
.class public final Lvd/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable<",
        "Lvd/z;",
        ">;"
    }
.end annotation


# static fields
.field public static final b:Ljava/lang/String;


# instance fields
.field public final a:Lvd/h;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    sput-object v0, Lvd/z;->b:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lvd/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/z;->a:Lvd/h;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .registers 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Lwd/c;->a(Lvd/z;)I

    move-result v1

    const/4 v2, -0x1

    const/16 v3, 0x5c

    iget-object v4, p0, Lvd/z;->a:Lvd/h;

    if-ne v1, v2, :cond_12

    const/4 v1, 0x0

    goto :goto_20

    :cond_12
    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v2

    if-ge v1, v2, :cond_20

    invoke-virtual {v4, v1}, Lvd/h;->v(I)B

    move-result v2

    if-ne v2, v3, :cond_20

    add-int/lit8 v1, v1, 0x1

    :cond_20
    :goto_20
    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v2

    move v5, v1

    :goto_25
    if-ge v1, v2, :cond_41

    invoke-virtual {v4, v1}, Lvd/h;->v(I)B

    move-result v6

    const/16 v7, 0x2f

    if-eq v6, v7, :cond_35

    invoke-virtual {v4, v1}, Lvd/h;->v(I)B

    move-result v6

    if-ne v6, v3, :cond_3e

    :cond_35
    invoke-virtual {v4, v5, v1}, Lvd/h;->z(II)Lvd/h;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v1, 0x1

    :cond_3e
    add-int/lit8 v1, v1, 0x1

    goto :goto_25

    :cond_41
    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v1

    if-ge v5, v1, :cond_52

    invoke-virtual {v4}, Lvd/h;->p()I

    move-result v1

    invoke-virtual {v4, v5, v1}, Lvd/h;->z(II)Lvd/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_52
    return-object v0
.end method

.method public final b()Lvd/z;
    .registers 11

    sget-object v0, Lwd/c;->d:Lvd/h;

    iget-object v1, p0, Lvd/z;->a:Lvd/h;

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ca

    sget-object v2, Lwd/c;->a:Lvd/h;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ca

    sget-object v3, Lwd/c;->b:Lvd/h;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ca

    sget-object v4, Lwd/c;->e:Lvd/h;

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v5

    iget-object v6, v4, Lvd/h;->a:[B

    array-length v7, v6

    sub-int/2addr v5, v7

    array-length v6, v6

    invoke-virtual {v1, v5, v4, v6}, Lvd/h;->x(ILvd/h;I)Z

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v4, :cond_50

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v4

    if-ne v4, v6, :cond_36

    goto/16 :goto_ca

    :cond_36
    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v1, v4, v2, v7}, Lvd/h;->x(ILvd/h;I)Z

    move-result v4

    if-eqz v4, :cond_43

    goto/16 :goto_ca

    :cond_43
    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v4

    sub-int/2addr v4, v5

    invoke-virtual {v1, v4, v3, v7}, Lvd/h;->x(ILvd/h;I)Z

    move-result v4

    if-eqz v4, :cond_50

    goto/16 :goto_ca

    :cond_50
    sget v4, Lvd/b;->b:I

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v2}, Lvd/h;->u()[B

    move-result-object v2

    invoke-virtual {v1, v2, v4}, Lvd/h;->w([BI)I

    move-result v2

    const/4 v8, -0x1

    if-eq v2, v8, :cond_61

    goto :goto_6c

    :cond_61
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v3}, Lvd/h;->u()[B

    move-result-object v2

    invoke-virtual {v1, v2, v4}, Lvd/h;->w([BI)I

    move-result v2

    :goto_6c
    const/4 v4, 0x0

    if-ne v2, v6, :cond_86

    invoke-virtual {p0}, Lvd/z;->e()Ljava/lang/Character;

    move-result-object v9

    if-eqz v9, :cond_86

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v0

    if-ne v0, v5, :cond_7c

    goto :goto_ca

    :cond_7c
    new-instance v0, Lvd/z;

    invoke-static {v1, v4, v5, v7}, Lvd/h;->A(Lvd/h;III)Lvd/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/z;-><init>(Lvd/h;)V

    return-object v0

    :cond_86
    if-ne v2, v7, :cond_93

    invoke-virtual {v3}, Lvd/h;->p()I

    move-result v5

    invoke-virtual {v1, v4, v3, v5}, Lvd/h;->x(ILvd/h;I)Z

    move-result v3

    if-eqz v3, :cond_93

    goto :goto_ca

    :cond_93
    if-ne v2, v8, :cond_ac

    invoke-virtual {p0}, Lvd/z;->e()Ljava/lang/Character;

    move-result-object v3

    if-eqz v3, :cond_ac

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v0

    if-ne v0, v6, :cond_a2

    goto :goto_ca

    :cond_a2
    new-instance v0, Lvd/z;

    invoke-static {v1, v4, v6, v7}, Lvd/h;->A(Lvd/h;III)Lvd/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/z;-><init>(Lvd/h;)V

    return-object v0

    :cond_ac
    if-ne v2, v8, :cond_b4

    new-instance v1, Lvd/z;

    invoke-direct {v1, v0}, Lvd/z;-><init>(Lvd/h;)V

    return-object v1

    :cond_b4
    if-nez v2, :cond_c0

    new-instance v0, Lvd/z;

    invoke-static {v1, v4, v7, v7}, Lvd/h;->A(Lvd/h;III)Lvd/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/z;-><init>(Lvd/h;)V

    return-object v0

    :cond_c0
    new-instance v0, Lvd/z;

    invoke-static {v1, v4, v2, v7}, Lvd/h;->A(Lvd/h;III)Lvd/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/z;-><init>(Lvd/h;)V

    return-object v0

    :cond_ca
    :goto_ca
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c(Lvd/z;)Lvd/z;
    .registers 13

    invoke-static {p0}, Lwd/c;->a(Lvd/z;)I

    move-result v0

    iget-object v1, p0, Lvd/z;->a:Lvd/h;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ne v0, v4, :cond_d

    move-object v5, v2

    goto :goto_16

    :cond_d
    new-instance v5, Lvd/z;

    invoke-virtual {v1, v3, v0}, Lvd/h;->z(II)Lvd/h;

    move-result-object v0

    invoke-direct {v5, v0}, Lvd/z;-><init>(Lvd/h;)V

    :goto_16
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lvd/z;->a:Lvd/h;

    invoke-static {p1}, Lwd/c;->a(Lvd/z;)I

    move-result v6

    if-ne v6, v4, :cond_22

    goto :goto_2b

    :cond_22
    new-instance v2, Lvd/z;

    invoke-virtual {v0, v3, v6}, Lvd/h;->z(II)Lvd/h;

    move-result-object v6

    invoke-direct {v2, v6}, Lvd/z;-><init>(Lvd/h;)V

    :goto_2b
    invoke-static {v5, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-string v5, " and "

    if-eqz v2, :cond_df

    invoke-virtual {p0}, Lvd/z;->a()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {p1}, Lvd/z;->a()Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/4 v8, 0x0

    :goto_48
    if-ge v8, v7, :cond_5b

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_5b

    add-int/lit8 v8, v8, 0x1

    goto :goto_48

    :cond_5b
    if-ne v8, v7, :cond_6e

    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v1

    invoke-virtual {v0}, Lvd/h;->p()I

    move-result v0

    if-ne v1, v0, :cond_6e

    const-string p1, "."

    invoke-static {p1}, Lvd/z$a;->b(Ljava/lang/String;)Lvd/z;

    move-result-object p1

    return-object p1

    :cond_6e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v6, v8, v0}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v0

    sget-object v1, Lwd/c;->e:Lvd/h;

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne v0, v4, :cond_c1

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-static {p1}, Lwd/c;->c(Lvd/z;)Lvd/h;

    move-result-object p1

    if-nez p1, :cond_95

    invoke-static {p0}, Lwd/c;->c(Lvd/z;)Lvd/h;

    move-result-object p1

    if-nez p1, :cond_95

    sget-object p1, Lvd/z;->b:Ljava/lang/String;

    invoke-static {p1}, Lwd/c;->f(Ljava/lang/String;)Lvd/h;

    move-result-object p1

    :cond_95
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    move v4, v8

    :goto_9a
    if-ge v4, v1, :cond_a7

    sget-object v5, Lwd/c;->e:Lvd/h;

    invoke-virtual {v0, v5}, Lvd/e;->q(Lvd/h;)V

    invoke-virtual {v0, p1}, Lvd/e;->q(Lvd/h;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_9a

    :cond_a7
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_ab
    if-ge v8, v1, :cond_bc

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvd/h;

    invoke-virtual {v0, v4}, Lvd/e;->q(Lvd/h;)V

    invoke-virtual {v0, p1}, Lvd/e;->q(Lvd/h;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_ab

    :cond_bc
    invoke-static {v0, v3}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object p1

    return-object p1

    :cond_c1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Impossible relative path to resolve: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_df
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Paths of different roots cannot be relative to each other: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lvd/z;

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    iget-object p1, p1, Lvd/z;->a:Lvd/h;

    invoke-virtual {v0, p1}, Lvd/h;->l(Lvd/h;)I

    move-result p1

    return p1
.end method

.method public final d(Ljava/lang/String;)Lvd/z;
    .registers 3

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, p1}, Lvd/e;->F(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {v0, p1}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object v0

    invoke-static {p0, v0, p1}, Lwd/c;->b(Lvd/z;Lvd/z;Z)Lvd/z;

    move-result-object p1

    return-object p1
.end method

.method public final e()Ljava/lang/Character;
    .registers 4

    sget-object v0, Lwd/c;->a:Lvd/h;

    iget-object v1, p0, Lvd/z;->a:Lvd/h;

    invoke-static {v1, v0}, Lvd/h;->s(Lvd/h;Lvd/h;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_c

    goto :goto_3a

    :cond_c
    invoke-virtual {v1}, Lvd/h;->p()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_14

    goto :goto_3a

    :cond_14
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lvd/h;->v(I)B

    move-result v0

    const/16 v2, 0x3a

    if-eq v0, v2, :cond_1e

    goto :goto_3a

    :cond_1e
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lvd/h;->v(I)B

    move-result v0

    int-to-char v0, v0

    const/16 v1, 0x61

    if-gt v1, v0, :cond_2d

    const/16 v1, 0x7b

    if-ge v0, v1, :cond_2d

    goto :goto_35

    :cond_2d
    const/16 v1, 0x41

    if-gt v1, v0, :cond_3a

    const/16 v1, 0x5b

    if-ge v0, v1, :cond_3a

    :goto_35
    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0

    :cond_3a
    :goto_3a
    const/4 v0, 0x0

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 3

    instance-of v0, p1, Lvd/z;

    if-eqz v0, :cond_12

    check-cast p1, Lvd/z;

    iget-object p1, p1, Lvd/z;->a:Lvd/h;

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->hashCode()I

    move-result v0

    return v0
.end method

.method public final toFile()Ljava/io/File;
    .registers 3

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {v1}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class vd.z.a (vd.z$a)
.class public final Lvd/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/io/File;)Lvd/z;
    .registers 2

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lwd/c;->a:Lvd/h;

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, p0}, Lvd/e;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/String;)Lvd/z;
    .registers 2

    sget-object v0, Lwd/c;->a:Lvd/h;

    new-instance v0, Lvd/e;

    invoke-direct {v0}, Lvd/e;-><init>()V

    invoke-virtual {v0, p0}, Lvd/e;->F(Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object p0

    return-object p0
.end method
