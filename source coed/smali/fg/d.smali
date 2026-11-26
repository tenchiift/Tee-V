###### Class fg.d (fg.d)
.class public final Lfg/d;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Loe/m;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Loe/m;->d()Loe/b;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, -0x1

    goto :goto_10

    :cond_8
    sget-object v1, Lfg/d$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    :goto_10
    const/4 v1, 0x1

    if-eq v0, v1, :cond_32

    const/4 v1, 0x2

    if-eq v0, v1, :cond_21

    const/4 v1, 0x3

    if-eq v0, v1, :cond_21

    const/4 v1, 0x4

    if-eq v0, v1, :cond_21

    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_21
    invoke-virtual {p0}, Loe/m;->s()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {p0, v0}, Loe/m;->p([B)V

    new-instance p0, Ljava/lang/String;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    :cond_32
    invoke-virtual {p0}, Loe/m;->D()V

    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(Loe/i;Lfg/c;Ljava/lang/StringBuilder;)V
    .registers 7

    iget-object v0, p1, Lfg/c;->i:Ljava/lang/String;

    invoke-virtual {p0, v0}, Loe/i;->u(Ljava/lang/String;)V

    iget-wide v0, p1, Lfg/c;->g:J

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    invoke-virtual {p0, v1}, Loe/i;->m(I)V

    iget-wide v0, p1, Lfg/c;->h:J

    div-long/2addr v0, v2

    long-to-int v1, v0

    invoke-virtual {p0, v1}, Loe/i;->m(I)V

    iget-object v0, p1, Lfg/c;->a:Ljava/lang/String;

    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_21

    goto :goto_2f

    :cond_21
    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0, v1}, Loe/i;->i(I)V

    invoke-virtual {p0, v0}, Loe/i;->a([B)V

    goto :goto_32

    :cond_2f
    :goto_2f
    invoke-virtual {p0}, Loe/i;->q()V

    :goto_32
    invoke-virtual {p1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4d

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_3f

    goto :goto_4d

    :cond_3f
    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    array-length v1, v0

    invoke-virtual {p0, v1}, Loe/i;->i(I)V

    invoke-virtual {p0, v0}, Loe/i;->a([B)V

    goto :goto_50

    :cond_4d
    :goto_4d
    invoke-virtual {p0}, Loe/i;->q()V

    :goto_50
    invoke-virtual {p1}, Lfg/c;->f()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroidx/appcompat/widget/i;->q(Loe/i;Ljava/util/List;Ljava/lang/StringBuilder;)V

    invoke-virtual {p1}, Lfg/c;->j()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroidx/appcompat/widget/i;->q(Loe/i;Ljava/util/List;Ljava/lang/StringBuilder;)V

    iget v0, p1, Lfg/c;->f:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Loe/i;->s(S)V

    iget v0, p1, Lfg/c;->j:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Loe/i;->s(S)V

    iget v0, p1, Lfg/c;->k:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Loe/i;->s(S)V

    iget v0, p1, Lfg/c;->m:I

    int-to-short v0, v0

    invoke-virtual {p0, v0}, Loe/i;->s(S)V

    iget-object v0, p1, Lfg/c;->l:Ljava/lang/String;

    invoke-static {p0, v0}, Landroidx/appcompat/widget/i;->r(Loe/i;Ljava/lang/String;)V

    invoke-virtual {p1}, Lfg/c;->h()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroidx/appcompat/widget/i;->q(Loe/i;Ljava/util/List;Ljava/lang/StringBuilder;)V

    iget v0, p1, Lfg/c;->o:I

    int-to-byte v0, v0

    invoke-virtual {p0, v0}, Loe/i;->k(B)V

    iget-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    invoke-static {p0, v0}, Landroidx/appcompat/widget/i;->r(Loe/i;Ljava/lang/String;)V

    iget-wide v0, p1, Lfg/c;->q:D

    invoke-virtual {p0, v0, v1}, Loe/i;->l(D)V

    invoke-virtual {p1}, Lfg/c;->g()Ljava/util/List;

    move-result-object v0

    invoke-static {p0, v0, p2}, Landroidx/appcompat/widget/i;->q(Loe/i;Ljava/util/List;Ljava/lang/StringBuilder;)V

    iget p2, p1, Lfg/c;->r:I

    invoke-virtual {p0, p2}, Loe/i;->m(I)V

    iget-object p2, p1, Lfg/c;->s:Ljava/lang/String;

    invoke-static {p0, p2}, Landroidx/appcompat/widget/i;->r(Loe/i;Ljava/lang/String;)V

    iget-object p1, p1, Lfg/c;->t:Ljava/lang/String;

    invoke-static {p0, p1}, Landroidx/appcompat/widget/i;->r(Loe/i;Ljava/lang/String;)V

    return-void
.end method

.method public static c(Loe/m;B)Lfg/c;
    .registers 10

    new-instance v0, Lfg/c;

    invoke-direct {v0}, Lfg/c;-><init>()V

    invoke-virtual {p0}, Loe/m;->G()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Loe/m;->x()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    invoke-virtual {p0}, Loe/m;->x()I

    move-result v6

    int-to-long v6, v6

    mul-long v6, v6, v4

    iput-object v1, v0, Lfg/c;->i:Ljava/lang/String;

    iput-wide v2, v0, Lfg/c;->g:J

    iput-wide v6, v0, Lfg/c;->h:J

    invoke-static {p0}, Lfg/d;->a(Loe/m;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_27

    const-string v1, ""

    :cond_27
    iput-object v1, v0, Lfg/c;->a:Ljava/lang/String;

    invoke-static {p0}, Lfg/d;->a(Loe/m;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->b:Ljava/lang/String;

    invoke-static {p0}, Landroidx/appcompat/widget/i;->t(Loe/m;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->d:Ljava/util/List;

    invoke-static {p0}, Landroidx/appcompat/widget/i;->t(Loe/m;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->e:Ljava/util/List;

    invoke-virtual {p0}, Loe/m;->F()S

    move-result v1

    iput v1, v0, Lfg/c;->f:I

    invoke-virtual {p0}, Loe/m;->F()S

    move-result v1

    iput v1, v0, Lfg/c;->j:I

    invoke-virtual {p0}, Loe/m;->F()S

    move-result v1

    iput v1, v0, Lfg/c;->k:I

    const/4 v1, 0x5

    if-lt p1, v1, :cond_56

    invoke-virtual {p0}, Loe/m;->F()S

    move-result v1

    iput v1, v0, Lfg/c;->m:I

    :cond_56
    invoke-static {p0}, Landroidx/appcompat/widget/i;->u(Loe/m;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->l:Ljava/lang/String;

    invoke-static {p0}, Landroidx/appcompat/widget/i;->t(Loe/m;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->n:Ljava/util/List;

    invoke-virtual {p0}, Loe/m;->v()B

    move-result v1

    iput v1, v0, Lfg/c;->o:I

    invoke-static {p0}, Landroidx/appcompat/widget/i;->u(Loe/m;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {p0}, Loe/m;->w()D

    move-result-wide v1

    iput-wide v1, v0, Lfg/c;->q:D

    invoke-static {p0}, Landroidx/appcompat/widget/i;->t(Loe/m;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->c:Ljava/util/List;

    const/4 v1, -0x1

    if-ne p1, v1, :cond_a3

    invoke-virtual {p0}, Loe/m;->b()Z

    move-result v1

    if-eqz v1, :cond_a3

    invoke-virtual {p0}, Loe/m;->d()Loe/b;

    move-result-object v1

    sget-object v2, Loe/b;->g:Loe/b;

    if-eq v1, v2, :cond_98

    iget-object v1, v1, Loe/b;->a:Lpe/a;

    sget-object v2, Lpe/a;->c:Lpe/a;

    if-ne v1, v2, :cond_a3

    invoke-virtual {p0}, Loe/m;->x()I

    move-result v1

    iput v1, v0, Lfg/c;->r:I

    goto :goto_ac

    :cond_98
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Loe/c;

    const-string p1, "Cannot convert NEVER_USED to ValueType"

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a3
    const/4 v1, 0x3

    if-lt p1, v1, :cond_ac

    invoke-virtual {p0}, Loe/m;->x()I

    move-result v1

    iput v1, v0, Lfg/c;->r:I

    :cond_ac
    :goto_ac
    const/4 v1, 0x6

    if-lt p1, v1, :cond_bb

    invoke-static {p0}, Landroidx/appcompat/widget/i;->u(Loe/m;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->s:Ljava/lang/String;

    invoke-static {p0}, Landroidx/appcompat/widget/i;->u(Loe/m;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lfg/c;->t:Ljava/lang/String;

    :cond_bb
    return-object v0
.end method

###### Class fg.d.a (fg.d$a)
.class public final synthetic Lfg/d$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    invoke-static {}, Loe/b;->values()[Loe/b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x4

    :try_start_8
    sget-object v2, Loe/b;->b:Loe/b;

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_d} :catch_d

    :catch_d
    :try_start_d
    sget-object v2, Loe/b;->b:Loe/b;

    const/4 v2, 0x7

    const/4 v3, 0x2

    aput v3, v0, v2
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d .. :try_end_13} :catch_13

    :catch_13
    :try_start_13
    sget-object v2, Loe/b;->b:Loe/b;

    const/16 v2, 0x8

    const/4 v3, 0x3

    aput v3, v0, v2
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_13 .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1a
    sget-object v2, Loe/b;->b:Loe/b;

    const/16 v2, 0x9

    aput v1, v0, v2
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_20} :catch_20

    :catch_20
    sput-object v0, Lfg/d$a;->a:[I

    return-void
.end method
