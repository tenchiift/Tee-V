###### Class wd.c (wd.c)
.class public final Lwd/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lvd/h;

.field public static final b:Lvd/h;

.field public static final c:Lvd/h;

.field public static final d:Lvd/h;

.field public static final e:Lvd/h;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lwd/c;->a:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "\\"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lwd/c;->b:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "/\\"

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lwd/c;->c:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, "."

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lwd/c;->d:Lvd/h;

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    const-string v2, ".."

    invoke-virtual {v2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object v2, v0, Lvd/h;->c:Ljava/lang/String;

    sput-object v0, Lwd/c;->e:Lvd/h;

    return-void
.end method

.method public static final a(Lvd/z;)I
    .registers 7

    iget-object p0, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result v0

    const/4 v1, -0x1

    if-nez v0, :cond_a

    goto :goto_69

    :cond_a
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lvd/h;->v(I)B

    move-result v2

    const/16 v3, 0x2f

    const/4 v4, 0x1

    if-ne v2, v3, :cond_15

    goto :goto_3c

    :cond_15
    invoke-virtual {p0, v0}, Lvd/h;->v(I)B

    move-result v2

    const/16 v3, 0x5c

    const/4 v5, 0x2

    if-ne v2, v3, :cond_3d

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result v0

    if-le v0, v5, :cond_3c

    invoke-virtual {p0, v4}, Lvd/h;->v(I)B

    move-result v0

    if-ne v0, v3, :cond_3c

    sget-object v0, Lwd/c;->b:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->u()[B

    move-result-object v0

    invoke-virtual {p0, v0, v5}, Lvd/h;->r([BI)I

    move-result v0

    if-ne v0, v1, :cond_3b

    invoke-virtual {p0}, Lvd/h;->p()I

    move-result p0

    return p0

    :cond_3b
    return v0

    :cond_3c
    :goto_3c
    return v4

    :cond_3d
    invoke-virtual {p0}, Lvd/h;->p()I

    move-result v2

    if-le v2, v5, :cond_69

    invoke-virtual {p0, v4}, Lvd/h;->v(I)B

    move-result v2

    const/16 v4, 0x3a

    if-ne v2, v4, :cond_69

    invoke-virtual {p0, v5}, Lvd/h;->v(I)B

    move-result v2

    if-ne v2, v3, :cond_69

    invoke-virtual {p0, v0}, Lvd/h;->v(I)B

    move-result p0

    int-to-char p0, p0

    const/16 v0, 0x61

    if-gt v0, p0, :cond_5f

    const/16 v0, 0x7b

    if-ge p0, v0, :cond_5f

    goto :goto_67

    :cond_5f
    const/16 v0, 0x41

    if-gt v0, p0, :cond_69

    const/16 v0, 0x5b

    if-ge p0, v0, :cond_69

    :goto_67
    const/4 p0, 0x3

    return p0

    :cond_69
    :goto_69
    return v1
.end method

.method public static final b(Lvd/z;Lvd/z;Z)Lvd/z;
    .registers 9

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lwd/c;->a(Lvd/z;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_b

    goto :goto_11

    :cond_b
    invoke-virtual {p1}, Lvd/z;->e()Ljava/lang/Character;

    move-result-object v0

    if-eqz v0, :cond_12

    :goto_11
    return-object p1

    :cond_12
    invoke-static {p0}, Lwd/c;->c(Lvd/z;)Lvd/h;

    move-result-object v0

    if-nez v0, :cond_24

    invoke-static {p1}, Lwd/c;->c(Lvd/z;)Lvd/h;

    move-result-object v0

    if-nez v0, :cond_24

    sget-object v0, Lvd/z;->b:Ljava/lang/String;

    invoke-static {v0}, Lwd/c;->f(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    :cond_24
    new-instance v1, Lvd/e;

    invoke-direct {v1}, Lvd/e;-><init>()V

    iget-object p0, p0, Lvd/z;->a:Lvd/h;

    invoke-virtual {v1, p0}, Lvd/e;->q(Lvd/h;)V

    iget-wide v2, v1, Lvd/e;->b:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-lez p0, :cond_39

    invoke-virtual {v1, v0}, Lvd/e;->q(Lvd/h;)V

    :cond_39
    iget-object p0, p1, Lvd/z;->a:Lvd/h;

    invoke-virtual {v1, p0}, Lvd/e;->q(Lvd/h;)V

    invoke-static {v1, p2}, Lwd/c;->d(Lvd/e;Z)Lvd/z;

    move-result-object p0

    return-object p0
.end method

.method public static final c(Lvd/z;)Lvd/h;
    .registers 4

    iget-object v0, p0, Lvd/z;->a:Lvd/h;

    sget-object v1, Lwd/c;->a:Lvd/h;

    invoke-static {v0, v1}, Lvd/h;->s(Lvd/h;Lvd/h;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_c

    return-object v1

    :cond_c
    iget-object p0, p0, Lvd/z;->a:Lvd/h;

    sget-object v0, Lwd/c;->b:Lvd/h;

    invoke-static {p0, v0}, Lvd/h;->s(Lvd/h;Lvd/h;)I

    move-result p0

    if-eq p0, v2, :cond_17

    return-object v0

    :cond_17
    const/4 p0, 0x0

    return-object p0
.end method

.method public static final d(Lvd/e;Z)Lvd/z;
    .registers 19

    move-object/from16 v0, p0

    new-instance v1, Lvd/e;

    invoke-direct {v1}, Lvd/e;-><init>()V

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_9
    sget-object v5, Lwd/c;->a:Lvd/h;

    const-wide/16 v6, 0x0

    invoke-virtual {v0, v6, v7, v5}, Lvd/e;->M(JLvd/h;)Z

    move-result v5

    if-nez v5, :cond_147

    sget-object v5, Lwd/c;->b:Lvd/h;

    invoke-virtual {v0, v6, v7, v5}, Lvd/e;->M(JLvd/h;)Z

    move-result v8

    if-eqz v8, :cond_1d

    goto/16 :goto_147

    :cond_1d
    const/4 v8, 0x2

    const/4 v9, 0x1

    if-lt v4, v8, :cond_29

    invoke-static {v2, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_29

    const/4 v8, 0x1

    goto :goto_2a

    :cond_29
    const/4 v8, 0x0

    :goto_2a
    const-wide/16 v10, -0x1

    sget-object v12, Lwd/c;->c:Lvd/h;

    if-eqz v8, :cond_3b

    invoke-virtual {v1, v2}, Lvd/e;->q(Lvd/h;)V

    invoke-virtual {v2}, Lvd/h;->p()I

    move-result v4

    invoke-virtual {v2, v4, v1}, Lvd/h;->F(ILvd/e;)V

    goto :goto_40

    :cond_3b
    if-lez v4, :cond_42

    invoke-virtual {v1, v2}, Lvd/e;->q(Lvd/h;)V

    :goto_40
    move-wide v15, v10

    goto :goto_9b

    :cond_42
    invoke-virtual {v0, v12}, Lvd/e;->k(Lvd/h;)J

    move-result-wide v13

    if-nez v2, :cond_5b

    cmp-long v2, v13, v10

    if-nez v2, :cond_53

    sget-object v2, Lvd/z;->b:Ljava/lang/String;

    invoke-static {v2}, Lwd/c;->f(Ljava/lang/String;)Lvd/h;

    move-result-object v2

    goto :goto_5b

    :cond_53
    invoke-virtual {v0, v13, v14}, Lvd/e;->i(J)B

    move-result v2

    invoke-static {v2}, Lwd/c;->e(B)Lvd/h;

    move-result-object v2

    :cond_5b
    :goto_5b
    invoke-static {v2, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_62

    goto :goto_40

    :cond_62
    iget-wide v4, v0, Lvd/e;->b:J

    move-wide v15, v4

    const-wide/16 v3, 0x2

    cmp-long v5, v15, v3

    if-gez v5, :cond_6c

    goto :goto_40

    :cond_6c
    move-wide v15, v10

    const-wide/16 v10, 0x1

    invoke-virtual {v0, v10, v11}, Lvd/e;->i(J)B

    move-result v5

    const/16 v10, 0x3a

    if-eq v5, v10, :cond_78

    goto :goto_9b

    :cond_78
    invoke-virtual {v0, v6, v7}, Lvd/e;->i(J)B

    move-result v5

    int-to-char v5, v5

    const/16 v10, 0x61

    if-gt v10, v5, :cond_86

    const/16 v10, 0x7b

    if-ge v5, v10, :cond_86

    goto :goto_8e

    :cond_86
    const/16 v10, 0x41

    if-gt v10, v5, :cond_9b

    const/16 v10, 0x5b

    if-ge v5, v10, :cond_9b

    :goto_8e
    cmp-long v5, v13, v3

    if-nez v5, :cond_98

    const-wide/16 v3, 0x3

    invoke-virtual {v1, v0, v3, v4}, Lvd/e;->write(Lvd/e;J)V

    goto :goto_9b

    :cond_98
    invoke-virtual {v1, v0, v3, v4}, Lvd/e;->write(Lvd/e;J)V

    :cond_9b
    :goto_9b
    iget-wide v3, v1, Lvd/e;->b:J

    cmp-long v5, v3, v6

    if-lez v5, :cond_a3

    const/4 v3, 0x1

    goto :goto_a4

    :cond_a3
    const/4 v3, 0x0

    :goto_a4
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    :cond_a9
    :goto_a9
    invoke-virtual {v0}, Lvd/e;->exhausted()Z

    move-result v5

    sget-object v10, Lwd/c;->d:Lvd/h;

    if-nez v5, :cond_11a

    invoke-virtual {v0, v12}, Lvd/e;->k(Lvd/h;)J

    move-result-wide v13

    cmp-long v5, v13, v15

    if-nez v5, :cond_c0

    iget-wide v13, v0, Lvd/e;->b:J

    invoke-virtual {v0, v13, v14}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v5

    goto :goto_c7

    :cond_c0
    invoke-virtual {v0, v13, v14}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v5

    invoke-virtual {v0}, Lvd/e;->readByte()B

    :goto_c7
    sget-object v11, Lwd/c;->e:Lvd/h;

    invoke-virtual {v5, v11}, Lvd/h;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_108

    if-eqz v3, :cond_d7

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a9

    :cond_d7
    if-eqz p1, :cond_104

    if-nez v3, :cond_ec

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_104

    invoke-static {v4}, Ldc/s;->i0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v10

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_ec

    goto :goto_104

    :cond_ec
    if-eqz v8, :cond_f4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-eq v5, v9, :cond_a9

    :cond_f4
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_fb

    goto :goto_a9

    :cond_fb
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    sub-int/2addr v5, v9

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_a9

    :cond_104
    :goto_104
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a9

    :cond_108
    invoke-virtual {v5, v10}, Lvd/h;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a9

    sget-object v10, Lvd/h;->d:Lvd/h;

    invoke-virtual {v5, v10}, Lvd/h;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a9

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a9

    :cond_11a
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x0

    :goto_11f
    if-ge v3, v0, :cond_132

    if-lez v3, :cond_126

    invoke-virtual {v1, v2}, Lvd/e;->q(Lvd/h;)V

    :cond_126
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvd/h;

    invoke-virtual {v1, v5}, Lvd/e;->q(Lvd/h;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_11f

    :cond_132
    iget-wide v2, v1, Lvd/e;->b:J

    cmp-long v0, v2, v6

    if-nez v0, :cond_13b

    invoke-virtual {v1, v10}, Lvd/e;->q(Lvd/h;)V

    :cond_13b
    new-instance v0, Lvd/z;

    iget-wide v2, v1, Lvd/e;->b:J

    invoke-virtual {v1, v2, v3}, Lvd/e;->readByteString(J)Lvd/h;

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/z;-><init>(Lvd/h;)V

    return-object v0

    :cond_147
    :goto_147
    invoke-virtual {v0}, Lvd/e;->readByte()B

    move-result v3

    if-nez v2, :cond_151

    invoke-static {v3}, Lwd/c;->e(B)Lvd/h;

    move-result-object v2

    :cond_151
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_9
.end method

.method public static final e(B)Lvd/h;
    .registers 3

    const/16 v0, 0x2f

    if-eq p0, v0, :cond_17

    const/16 v0, 0x5c

    if-ne p0, v0, :cond_b

    sget-object p0, Lwd/c;->b:Lvd/h;

    return-object p0

    :cond_b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "not a directory separator: "

    invoke-static {p0, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    sget-object p0, Lwd/c;->a:Lvd/h;

    return-object p0
.end method

.method public static final f(Ljava/lang/String;)Lvd/h;
    .registers 3

    const-string v0, "/"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object p0, Lwd/c;->a:Lvd/h;

    return-object p0

    :cond_b
    const-string v0, "\\"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-object p0, Lwd/c;->b:Lvd/h;

    return-object p0

    :cond_16
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "not a directory separator: "

    invoke-static {v1, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
