###### Class we.b (we.b)
.class public final Lwe/b;
.super Lwe/a;


# instance fields
.field public final m:Lve/d;

.field public final n:Lxe/a;

.field public final o:Lwe/b$b;

.field public final p:Lwe/b$a;

.field public final q:Lwe/b$a;


# direct methods
.method public constructor <init>(Lve/d;Lxe/a;III)V
    .registers 6

    invoke-direct {p0, p5}, Lwe/a;-><init>(I)V

    new-instance p5, Lwe/b$a;

    invoke-direct {p5, p0}, Lwe/b$a;-><init>(Lwe/b;)V

    iput-object p5, p0, Lwe/b;->p:Lwe/b$a;

    new-instance p5, Lwe/b$a;

    invoke-direct {p5, p0}, Lwe/b$a;-><init>(Lwe/b;)V

    iput-object p5, p0, Lwe/b;->q:Lwe/b$a;

    iput-object p1, p0, Lwe/b;->m:Lve/d;

    iput-object p2, p0, Lwe/b;->n:Lxe/a;

    new-instance p1, Lwe/b$b;

    invoke-direct {p1, p0, p3, p4}, Lwe/b$b;-><init>(Lwe/b;II)V

    iput-object p1, p0, Lwe/b;->o:Lwe/b$b;

    invoke-virtual {p0}, Lwe/b;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    invoke-super {p0}, Lwe/a;->a()V

    const/4 v0, 0x0

    :goto_4
    iget-object v1, p0, Lwe/b;->o:Lwe/b$b;

    iget-object v1, v1, Lwe/b$b;->c:[Lwe/b$b$a;

    array-length v2, v1

    if-ge v0, v2, :cond_15

    aget-object v1, v1, v0

    iget-object v1, v1, Lwe/a$b$a;->a:[S

    invoke-static {v1}, Lk7/c;->m([S)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_15
    iget-object v0, p0, Lwe/b;->p:Lwe/b$a;

    invoke-virtual {v0}, Lwe/a$a;->a()V

    iget-object v0, p0, Lwe/b;->q:Lwe/b$a;

    invoke-virtual {v0}, Lwe/a$a;->a()V

    return-void
.end method

.method public final b()V
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lwe/b;->m:Lve/d;

    iget v1, v0, Lve/d;->g:I

    if-lez v1, :cond_b

    iget v2, v0, Lve/d;->h:I

    invoke-virtual {v0, v2, v1}, Lve/d;->a(II)V

    :cond_b
    :goto_b
    iget v1, v0, Lve/d;->d:I

    iget v2, v0, Lve/d;->f:I

    iget-object v3, p0, Lwe/b;->n:Lxe/a;

    if-ge v1, v2, :cond_1a3

    iget v2, p0, Lwe/a;->a:I

    and-int/2addr v1, v2

    iget-object v2, p0, Lwe/a;->d:[[S

    iget-object v4, p0, Lwe/a;->c:Lwe/g;

    iget v5, v4, Lwe/g;->a:I

    aget-object v2, v2, v5

    invoke-virtual {v3, v2, v1}, Lxe/a;->s([SI)I

    move-result v2

    const/4 v5, 0x7

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v2, :cond_a2

    iget-object v1, p0, Lwe/b;->o:Lwe/b$b;

    iget-object v2, v1, Lwe/b$b;->d:Lwe/b;

    iget-object v2, v2, Lwe/b;->m:Lve/d;

    iget v3, v2, Lve/d;->d:I

    add-int/lit8 v4, v3, -0x1

    if-gtz v3, :cond_36

    iget v8, v2, Lve/d;->b:I

    add-int/2addr v4, v8

    :cond_36
    iget-object v2, v2, Lve/d;->a:[B

    aget-byte v2, v2, v4

    and-int/lit16 v2, v2, 0xff

    invoke-virtual {v1, v2, v3}, Lwe/a$b;->a(II)I

    move-result v2

    iget-object v1, v1, Lwe/b$b;->c:[Lwe/b$b$a;

    aget-object v1, v1, v2

    iget-object v2, v1, Lwe/a$b$a;->a:[S

    iget-object v1, v1, Lwe/b$b$a;->b:Lwe/b$b;

    iget-object v1, v1, Lwe/b$b;->d:Lwe/b;

    iget-object v8, v1, Lwe/b;->n:Lxe/a;

    iget-object v9, v1, Lwe/b;->m:Lve/d;

    iget-object v10, v1, Lwe/a;->c:Lwe/g;

    iget v3, v10, Lwe/g;->a:I

    const/16 v11, 0x100

    if-ge v3, v5, :cond_61

    :cond_56
    shl-int/lit8 v1, v6, 0x1

    invoke-virtual {v8, v2, v6}, Lxe/a;->s([SI)I

    move-result v3

    or-int v6, v1, v3

    if-lt v6, v11, :cond_56

    goto :goto_8c

    :cond_61
    iget-object v1, v1, Lwe/a;->b:[I

    aget v1, v1, v7

    iget v3, v9, Lve/d;->d:I

    sub-int v4, v3, v1

    sub-int/2addr v4, v6

    if-lt v1, v3, :cond_6f

    iget v1, v9, Lve/d;->b:I

    add-int/2addr v4, v1

    :cond_6f
    iget-object v1, v9, Lve/d;->a:[B

    aget-byte v1, v1, v4

    and-int/lit16 v1, v1, 0xff

    const/16 v3, 0x100

    const/4 v4, 0x1

    :cond_78
    shl-int/2addr v1, v6

    and-int v5, v1, v3

    add-int v12, v3, v5

    add-int/2addr v12, v4

    invoke-virtual {v8, v2, v12}, Lxe/a;->s([SI)I

    move-result v12

    shl-int/2addr v4, v6

    or-int/2addr v4, v12

    rsub-int/lit8 v12, v12, 0x0

    not-int v5, v5

    xor-int/2addr v5, v12

    and-int/2addr v3, v5

    if-lt v4, v11, :cond_78

    move v6, v4

    :goto_8c
    int-to-byte v1, v6

    iget-object v2, v9, Lve/d;->a:[B

    iget v3, v9, Lve/d;->d:I

    add-int/lit8 v4, v3, 0x1

    iput v4, v9, Lve/d;->d:I

    aput-byte v1, v2, v3

    iget v1, v9, Lve/d;->e:I

    if-ge v1, v4, :cond_9d

    iput v4, v9, Lve/d;->e:I

    :cond_9d
    invoke-virtual {v10}, Lwe/g;->b()V

    goto/16 :goto_b

    :cond_a2
    iget-object v2, p0, Lwe/a;->e:[S

    iget v8, v4, Lwe/g;->a:I

    invoke-virtual {v3, v2, v8}, Lxe/a;->s([SI)I

    move-result v2

    const/4 v8, 0x2

    const/4 v9, 0x3

    iget-object v10, p0, Lwe/a;->b:[I

    if-nez v2, :cond_146

    invoke-virtual {v4}, Lwe/g;->d()V

    aget v2, v10, v8

    aput v2, v10, v9

    aget v2, v10, v6

    aput v2, v10, v8

    aget v2, v10, v7

    aput v2, v10, v6

    iget-object v2, p0, Lwe/b;->p:Lwe/b$a;

    invoke-virtual {v2, v1}, Lwe/b$a;->b(I)I

    move-result v2

    const/4 v1, 0x6

    if-ge v2, v1, :cond_ca

    add-int/lit8 v9, v2, -0x2

    :cond_ca
    iget-object v1, p0, Lwe/a;->j:[[S

    aget-object v1, v1, v9

    invoke-virtual {v3, v1}, Lxe/a;->t([S)I

    move-result v1

    const/4 v4, 0x4

    if-ge v1, v4, :cond_d9

    aput v1, v10, v7

    goto/16 :goto_19c

    :cond_d9
    shr-int/lit8 v4, v1, 0x1

    add-int/lit8 v5, v4, -0x1

    and-int/lit8 v9, v1, 0x1

    or-int/2addr v8, v9

    shl-int v11, v8, v5

    aput v11, v10, v7

    const/16 v5, 0xe

    if-ge v1, v5, :cond_107

    add-int/lit8 v1, v1, -0x4

    iget-object v4, p0, Lwe/a;->k:[[S

    aget-object v1, v4, v1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v8, 0x0

    :goto_f1
    invoke-virtual {v3, v1, v4}, Lxe/a;->s([SI)I

    move-result v9

    shl-int/2addr v4, v6

    or-int/2addr v4, v9

    add-int/lit8 v12, v8, 0x1

    shl-int v8, v9, v8

    or-int/2addr v5, v8

    array-length v8, v1

    if-lt v4, v8, :cond_105

    or-int v1, v11, v5

    aput v1, v10, v7

    goto/16 :goto_19c

    :cond_105
    move v8, v12

    goto :goto_f1

    :cond_107
    add-int/lit8 v4, v4, -0x5

    const/4 v1, 0x0

    :cond_10a
    invoke-virtual {v3}, Lxe/a;->u()V

    iget v5, v3, Lxe/a;->a:I

    ushr-int/2addr v5, v6

    iput v5, v3, Lxe/a;->a:I

    iget v8, v3, Lxe/a;->b:I

    sub-int v9, v8, v5

    ushr-int/lit8 v9, v9, 0x1f

    add-int/lit8 v12, v9, -0x1

    and-int/2addr v5, v12

    sub-int/2addr v8, v5

    iput v8, v3, Lxe/a;->b:I

    shl-int/2addr v1, v6

    rsub-int/lit8 v5, v9, 0x1

    or-int/2addr v1, v5

    add-int/lit8 v4, v4, -0x1

    if-nez v4, :cond_10a

    shl-int/lit8 v1, v1, 0x4

    or-int v5, v11, v1

    aput v5, v10, v7

    const/4 v1, 0x1

    const/4 v4, 0x0

    const/4 v8, 0x0

    :goto_12f
    iget-object v9, p0, Lwe/a;->l:[S

    invoke-virtual {v3, v9, v1}, Lxe/a;->s([SI)I

    move-result v11

    shl-int/2addr v1, v6

    or-int/2addr v1, v11

    add-int/lit8 v12, v8, 0x1

    shl-int v8, v11, v8

    or-int/2addr v4, v8

    array-length v8, v9

    if-lt v1, v8, :cond_144

    or-int v1, v5, v4

    aput v1, v10, v7

    goto :goto_19c

    :cond_144
    move v8, v12

    goto :goto_12f

    :cond_146
    iget-object v2, p0, Lwe/a;->f:[S

    iget v11, v4, Lwe/g;->a:I

    invoke-virtual {v3, v2, v11}, Lxe/a;->s([SI)I

    move-result v2

    if-nez v2, :cond_168

    iget-object v2, p0, Lwe/a;->i:[[S

    iget v8, v4, Lwe/g;->a:I

    aget-object v2, v2, v8

    invoke-virtual {v3, v2, v1}, Lxe/a;->s([SI)I

    move-result v2

    if-nez v2, :cond_192

    iget v1, v4, Lwe/g;->a:I

    if-ge v1, v5, :cond_163

    const/16 v1, 0x9

    goto :goto_165

    :cond_163
    const/16 v1, 0xb

    :goto_165
    iput v1, v4, Lwe/g;->a:I

    goto :goto_19b

    :cond_168
    iget-object v2, p0, Lwe/a;->g:[S

    iget v5, v4, Lwe/g;->a:I

    invoke-virtual {v3, v2, v5}, Lxe/a;->s([SI)I

    move-result v2

    if-nez v2, :cond_175

    aget v2, v10, v6

    goto :goto_18c

    :cond_175
    iget-object v2, p0, Lwe/a;->h:[S

    iget v5, v4, Lwe/g;->a:I

    invoke-virtual {v3, v2, v5}, Lxe/a;->s([SI)I

    move-result v2

    if-nez v2, :cond_182

    aget v2, v10, v8

    goto :goto_188

    :cond_182
    aget v2, v10, v9

    aget v3, v10, v8

    aput v3, v10, v9

    :goto_188
    aget v3, v10, v6

    aput v3, v10, v8

    :goto_18c
    aget v3, v10, v7

    aput v3, v10, v6

    aput v2, v10, v7

    :cond_192
    invoke-virtual {v4}, Lwe/g;->c()V

    iget-object v2, p0, Lwe/b;->q:Lwe/b$a;

    invoke-virtual {v2, v1}, Lwe/b$a;->b(I)I

    move-result v6

    :goto_19b
    move v2, v6

    :goto_19c
    aget v1, v10, v7

    invoke-virtual {v0, v1, v2}, Lve/d;->a(II)V

    goto/16 :goto_b

    :cond_1a3
    invoke-virtual {v3}, Lxe/a;->u()V

    return-void
.end method

###### Class we.b.a (we.b$a)
.class public final Lwe/b$a;
.super Lwe/a$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic e:Lwe/b;


# direct methods
.method public constructor <init>(Lwe/b;)V
    .registers 2

    iput-object p1, p0, Lwe/b$a;->e:Lwe/b;

    invoke-direct {p0}, Lwe/a$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(I)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lwe/b$a;->e:Lwe/b;

    iget-object v1, v0, Lwe/b;->n:Lxe/a;

    const/4 v2, 0x0

    iget-object v3, p0, Lwe/a$a;->a:[S

    invoke-virtual {v1, v3, v2}, Lxe/a;->s([SI)I

    move-result v1

    if-nez v1, :cond_1a

    iget-object v0, v0, Lwe/b;->n:Lxe/a;

    iget-object v1, p0, Lwe/a$a;->b:[[S

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Lxe/a;->t([S)I

    move-result p1

    add-int/lit8 p1, p1, 0x2

    return p1

    :cond_1a
    iget-object v1, v0, Lwe/b;->n:Lxe/a;

    const/4 v2, 0x1

    invoke-virtual {v1, v3, v2}, Lxe/a;->s([SI)I

    move-result v1

    if-nez v1, :cond_30

    iget-object v0, v0, Lwe/b;->n:Lxe/a;

    iget-object v1, p0, Lwe/a$a;->c:[[S

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Lxe/a;->t([S)I

    move-result p1

    add-int/lit8 p1, p1, 0xa

    return p1

    :cond_30
    iget-object p1, v0, Lwe/b;->n:Lxe/a;

    iget-object v0, p0, Lwe/a$a;->d:[S

    invoke-virtual {p1, v0}, Lxe/a;->t([S)I

    move-result p1

    add-int/lit8 p1, p1, 0x12

    return p1
.end method

###### Class we.b.C0384b (we.b$b)
.class public final Lwe/b$b;
.super Lwe/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lwe/b$b$a;
    }
.end annotation


# instance fields
.field public final c:[Lwe/b$b$a;

.field public final synthetic d:Lwe/b;


# direct methods
.method public constructor <init>(Lwe/b;II)V
    .registers 4

    iput-object p1, p0, Lwe/b$b;->d:Lwe/b;

    invoke-direct {p0, p2, p3}, Lwe/a$b;-><init>(II)V

    const/4 p1, 0x1

    add-int/2addr p2, p3

    shl-int/2addr p1, p2

    new-array p1, p1, [Lwe/b$b$a;

    iput-object p1, p0, Lwe/b$b;->c:[Lwe/b$b$a;

    const/4 p1, 0x0

    :goto_d
    iget-object p2, p0, Lwe/b$b;->c:[Lwe/b$b$a;

    array-length p3, p2

    if-ge p1, p3, :cond_1c

    new-instance p3, Lwe/b$b$a;

    invoke-direct {p3, p0}, Lwe/b$b$a;-><init>(Lwe/b$b;)V

    aput-object p3, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_d

    :cond_1c
    return-void
.end method

###### Class we.b.C0384b.a (we.b$b$a)
.class public final Lwe/b$b$a;
.super Lwe/a$b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic b:Lwe/b$b;


# direct methods
.method public constructor <init>(Lwe/b$b;)V
    .registers 2

    iput-object p1, p0, Lwe/b$b$a;->b:Lwe/b$b;

    invoke-direct {p0}, Lwe/a$b$a;-><init>()V

    return-void
.end method
