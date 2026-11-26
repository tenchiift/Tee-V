###### Class ja.b (ja.b)
.class public final Lja/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:[C


# direct methods
.method public constructor <init>(Ljavax/security/auth/x500/X500Principal;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "RFC2253"

    invoke-virtual {p1, v0}, Ljavax/security/auth/x500/X500Principal;->getName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lja/b;->a:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    iput p1, p0, Lja/b;->b:I

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 12

    add-int/lit8 v0, p1, 0x1

    iget v1, p0, Lja/b;->b:I

    iget-object v2, p0, Lja/b;->a:Ljava/lang/String;

    const-string v3, "Malformed DN: "

    if-ge v0, v1, :cond_6a

    iget-object v1, p0, Lja/b;->g:[C

    aget-char p1, v1, p1

    const/16 v4, 0x46

    const/16 v5, 0x41

    const/16 v6, 0x66

    const/16 v7, 0x61

    const/16 v8, 0x39

    const/16 v9, 0x30

    if-lt p1, v9, :cond_20

    if-gt p1, v8, :cond_20

    sub-int/2addr p1, v9

    goto :goto_2d

    :cond_20
    if-lt p1, v7, :cond_27

    if-gt p1, v6, :cond_27

    add-int/lit8 p1, p1, -0x57

    goto :goto_2d

    :cond_27
    if-lt p1, v5, :cond_58

    if-gt p1, v4, :cond_58

    add-int/lit8 p1, p1, -0x37

    :goto_2d
    aget-char v0, v1, v0

    if-lt v0, v9, :cond_35

    if-gt v0, v8, :cond_35

    sub-int/2addr v0, v9

    goto :goto_42

    :cond_35
    if-lt v0, v7, :cond_3c

    if-gt v0, v6, :cond_3c

    add-int/lit8 v0, v0, -0x57

    goto :goto_42

    :cond_3c
    if-lt v0, v5, :cond_46

    if-gt v0, v4, :cond_46

    add-int/lit8 v0, v0, -0x37

    :goto_42
    shl-int/lit8 p1, p1, 0x4

    add-int/2addr p1, v0

    return p1

    :cond_46
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_58
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6a
    new-instance p1, Ljava/lang/IllegalStateException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b()C
    .registers 11

    iget v0, p0, Lja/b;->c:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lja/b;->c:I

    iget v2, p0, Lja/b;->b:I

    if-eq v0, v2, :cond_88

    iget-object v3, p0, Lja/b;->g:[C

    aget-char v3, v3, v0

    const/16 v4, 0x20

    if-eq v3, v4, :cond_87

    const/16 v4, 0x25

    if-eq v3, v4, :cond_87

    const/16 v4, 0x5c

    if-eq v3, v4, :cond_87

    const/16 v5, 0x5f

    if-eq v3, v5, :cond_87

    const/16 v5, 0x22

    if-eq v3, v5, :cond_87

    const/16 v5, 0x23

    if-eq v3, v5, :cond_87

    packed-switch v3, :pswitch_data_9e

    packed-switch v3, :pswitch_data_a8

    invoke-virtual {p0, v0}, Lja/b;->a(I)I

    move-result v0

    iget v3, p0, Lja/b;->c:I

    add-int/2addr v3, v1

    iput v3, p0, Lja/b;->c:I

    const/16 v3, 0x80

    if-ge v0, v3, :cond_3b

    int-to-char v0, v0

    return v0

    :cond_3b
    const/16 v5, 0xc0

    if-lt v0, v5, :cond_84

    const/16 v5, 0xf7

    if-gt v0, v5, :cond_84

    const/16 v5, 0xdf

    if-gt v0, v5, :cond_4b

    and-int/lit8 v0, v0, 0x1f

    const/4 v5, 0x1

    goto :goto_56

    :cond_4b
    const/16 v5, 0xef

    if-gt v0, v5, :cond_53

    and-int/lit8 v0, v0, 0xf

    const/4 v5, 0x2

    goto :goto_56

    :cond_53
    and-int/lit8 v0, v0, 0x7

    const/4 v5, 0x3

    :goto_56
    const/4 v6, 0x0

    :goto_57
    if-ge v6, v5, :cond_82

    iget v7, p0, Lja/b;->c:I

    add-int/lit8 v8, v7, 0x1

    iput v8, p0, Lja/b;->c:I

    if-eq v8, v2, :cond_84

    iget-object v9, p0, Lja/b;->g:[C

    aget-char v8, v9, v8

    if-eq v8, v4, :cond_68

    goto :goto_84

    :cond_68
    add-int/lit8 v7, v7, 0x2

    iput v7, p0, Lja/b;->c:I

    invoke-virtual {p0, v7}, Lja/b;->a(I)I

    move-result v7

    iget v8, p0, Lja/b;->c:I

    add-int/2addr v8, v1

    iput v8, p0, Lja/b;->c:I

    and-int/lit16 v8, v7, 0xc0

    if-eq v8, v3, :cond_7a

    goto :goto_84

    :cond_7a
    shl-int/lit8 v0, v0, 0x6

    and-int/lit8 v7, v7, 0x3f

    add-int/2addr v0, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_57

    :cond_82
    int-to-char v0, v0

    return v0

    :cond_84
    :goto_84
    const/16 v0, 0x3f

    return v0

    :cond_87
    :pswitch_87
    return v3

    :cond_88
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected end of DN: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lja/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_data_9e
    .packed-switch 0x2a
        :pswitch_87
        :pswitch_87
        :pswitch_87
    .end packed-switch

    :pswitch_data_a8
    .packed-switch 0x3b
        :pswitch_87
        :pswitch_87
        :pswitch_87
        :pswitch_87
    .end packed-switch
.end method

.method public final c()Ljava/lang/String;
    .registers 8

    :goto_0
    iget v0, p0, Lja/b;->c:I

    iget v1, p0, Lja/b;->b:I

    const/16 v2, 0x20

    if-ge v0, v1, :cond_13

    iget-object v3, p0, Lja/b;->g:[C

    aget-char v3, v3, v0

    if-ne v3, v2, :cond_13

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    goto :goto_0

    :cond_13
    if-ne v0, v1, :cond_17

    const/4 v0, 0x0

    return-object v0

    :cond_17
    iput v0, p0, Lja/b;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    :goto_1d
    iget v0, p0, Lja/b;->c:I

    const/16 v3, 0x3d

    if-ge v0, v1, :cond_30

    iget-object v4, p0, Lja/b;->g:[C

    aget-char v4, v4, v0

    if-eq v4, v3, :cond_30

    if-eq v4, v2, :cond_30

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    goto :goto_1d

    :cond_30
    iget-object v4, p0, Lja/b;->a:Ljava/lang/String;

    const-string v5, "Unexpected end of DN: "

    if-ge v0, v1, :cond_c2

    iput v0, p0, Lja/b;->e:I

    iget-object v6, p0, Lja/b;->g:[C

    aget-char v0, v6, v0

    if-ne v0, v2, :cond_6a

    :goto_3e
    iget v0, p0, Lja/b;->c:I

    if-ge v0, v1, :cond_4f

    iget-object v6, p0, Lja/b;->g:[C

    aget-char v6, v6, v0

    if-eq v6, v3, :cond_4f

    if-ne v6, v2, :cond_4f

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    goto :goto_3e

    :cond_4f
    iget-object v6, p0, Lja/b;->g:[C

    aget-char v6, v6, v0

    if-ne v6, v3, :cond_58

    if-eq v0, v1, :cond_58

    goto :goto_6a

    :cond_58
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6a
    :goto_6a
    iget v0, p0, Lja/b;->c:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    :goto_70
    iget v0, p0, Lja/b;->c:I

    if-ge v0, v1, :cond_7f

    iget-object v3, p0, Lja/b;->g:[C

    aget-char v3, v3, v0

    if-ne v3, v2, :cond_7f

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lja/b;->c:I

    goto :goto_70

    :cond_7f
    iget v0, p0, Lja/b;->e:I

    iget v1, p0, Lja/b;->d:I

    sub-int v2, v0, v1

    const/4 v3, 0x4

    if-le v2, v3, :cond_b7

    iget-object v2, p0, Lja/b;->g:[C

    add-int/lit8 v4, v1, 0x3

    aget-char v4, v2, v4

    const/16 v5, 0x2e

    if-ne v4, v5, :cond_b7

    aget-char v4, v2, v1

    const/16 v5, 0x4f

    if-eq v4, v5, :cond_9c

    const/16 v5, 0x6f

    if-ne v4, v5, :cond_b7

    :cond_9c
    add-int/lit8 v4, v1, 0x1

    aget-char v4, v2, v4

    const/16 v5, 0x49

    if-eq v4, v5, :cond_a8

    const/16 v5, 0x69

    if-ne v4, v5, :cond_b7

    :cond_a8
    add-int/lit8 v4, v1, 0x2

    aget-char v2, v2, v4

    const/16 v4, 0x44

    if-eq v2, v4, :cond_b4

    const/16 v4, 0x64

    if-ne v2, v4, :cond_b7

    :cond_b4
    add-int/2addr v1, v3

    iput v1, p0, Lja/b;->d:I

    :cond_b7
    new-instance v1, Ljava/lang/String;

    iget-object v2, p0, Lja/b;->g:[C

    iget v3, p0, Lja/b;->d:I

    sub-int/2addr v0, v3

    invoke-direct {v1, v2, v3, v0}, Ljava/lang/String;-><init>([CII)V

    return-object v1

    :cond_c2
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
