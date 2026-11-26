###### Class s6.c (s6.c)
.class public final Ls6/c;
.super Ls6/d;


# instance fields
.field public final g:Ld7/x;

.field public final h:Ld7/w;

.field public i:I

.field public final j:I

.field public final k:[Ls6/c$b;

.field public l:Ls6/c$b;

.field public m:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation
.end field

.field public n:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation
.end field

.field public o:Ls6/c$c;

.field public p:I


# direct methods
.method public constructor <init>(ILjava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "[B>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ls6/d;-><init>()V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Ls6/c;->g:Ld7/x;

    new-instance v0, Ld7/w;

    invoke-direct {v0}, Ld7/w;-><init>()V

    iput-object v0, p0, Ls6/c;->h:Ld7/w;

    const/4 v0, -0x1

    iput v0, p0, Ls6/c;->i:I

    const/4 v1, 0x1

    if-ne p1, v0, :cond_18

    const/4 p1, 0x1

    :cond_18
    iput p1, p0, Ls6/c;->j:I

    const/4 p1, 0x0

    if-eqz p2, :cond_34

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v1, :cond_34

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    array-length v0, v0

    if-ne v0, v1, :cond_34

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    aget-byte p2, p2, p1

    :cond_34
    const/16 p2, 0x8

    new-array v0, p2, [Ls6/c$b;

    iput-object v0, p0, Ls6/c;->k:[Ls6/c$b;

    const/4 v0, 0x0

    :goto_3b
    if-ge v0, p2, :cond_49

    iget-object v1, p0, Ls6/c;->k:[Ls6/c$b;

    new-instance v2, Ls6/c$b;

    invoke-direct {v2}, Ls6/c$b;-><init>()V

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3b

    :cond_49
    iget-object p2, p0, Ls6/c;->k:[Ls6/c$b;

    aget-object p1, p2, p1

    iput-object p1, p0, Ls6/c;->l:Ls6/c$b;

    return-void
.end method


# virtual methods
.method public final b()Le8/m;
    .registers 3

    iget-object v0, p0, Ls6/c;->m:Ljava/util/List;

    iput-object v0, p0, Ls6/c;->n:Ljava/util/List;

    new-instance v1, Le8/m;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast v0, Ljava/util/List;

    invoke-direct {v1, v0}, Le8/m;-><init>(Ljava/lang/Object;)V

    return-object v1
.end method

.method public final c(Ls6/d$a;)V
    .registers 12

    iget-object p1, p1, Lf5/g;->c:Ljava/nio/ByteBuffer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v0

    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result p1

    iget-object v1, p0, Ls6/c;->g:Ld7/x;

    invoke-virtual {v1, p1, v0}, Ld7/x;->y(I[B)V

    :cond_12
    :goto_12
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result p1

    const/4 v0, 0x3

    if-lt p1, v0, :cond_b4

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result p1

    and-int/lit8 v2, p1, 0x3

    const/4 v3, 0x4

    and-int/2addr p1, v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne p1, v3, :cond_27

    const/4 p1, 0x1

    goto :goto_28

    :cond_27
    const/4 p1, 0x0

    :goto_28
    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v6

    int-to-byte v6, v6

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v7

    int-to-byte v7, v7

    const/4 v8, 0x2

    if-eq v2, v8, :cond_38

    if-eq v2, v0, :cond_38

    goto :goto_12

    :cond_38
    if-nez p1, :cond_3b

    goto :goto_12

    :cond_3b
    const-string p1, "Cea708Decoder"

    if-ne v2, v0, :cond_84

    invoke-virtual {p0}, Ls6/c;->f()V

    and-int/lit16 v0, v6, 0xc0

    shr-int/lit8 v0, v0, 0x6

    iget v2, p0, Ls6/c;->i:I

    const/4 v9, -0x1

    if-eq v2, v9, :cond_6e

    add-int/lit8 v2, v2, 0x1

    rem-int/2addr v2, v3

    if-eq v0, v2, :cond_6e

    invoke-virtual {p0}, Ls6/c;->h()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Sequence number discontinuity. previous="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Ls6/c;->i:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " current="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6e
    iput v0, p0, Ls6/c;->i:I

    and-int/lit8 p1, v6, 0x3f

    if-nez p1, :cond_76

    const/16 p1, 0x40

    :cond_76
    new-instance v2, Ls6/c$c;

    invoke-direct {v2, v0, p1}, Ls6/c$c;-><init>(II)V

    iput-object v2, p0, Ls6/c;->o:Ls6/c$c;

    iput v5, v2, Ls6/c$c;->c:I

    iget-object p1, v2, Ls6/c$c;->b:[B

    aput-byte v7, p1, v4

    goto :goto_a4

    :cond_84
    if-ne v2, v8, :cond_87

    const/4 v4, 0x1

    :cond_87
    invoke-static {v4}, Ld7/a;->b(Z)V

    iget-object v0, p0, Ls6/c;->o:Ls6/c$c;

    if-nez v0, :cond_95

    const-string v0, "Encountered DTVCC_PACKET_DATA before DTVCC_PACKET_START"

    invoke-static {p1, v0}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_12

    :cond_95
    iget-object p1, v0, Ls6/c$c;->b:[B

    iget v2, v0, Ls6/c$c;->c:I

    add-int/lit8 v3, v2, 0x1

    iput v3, v0, Ls6/c$c;->c:I

    aput-byte v6, p1, v2

    add-int/2addr v2, v8

    iput v2, v0, Ls6/c$c;->c:I

    aput-byte v7, p1, v3

    :goto_a4
    iget-object p1, p0, Ls6/c;->o:Ls6/c$c;

    iget v0, p1, Ls6/c$c;->c:I

    iget p1, p1, Ls6/c$c;->a:I

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr p1, v5

    if-ne v0, p1, :cond_12

    invoke-virtual {p0}, Ls6/c;->f()V

    goto/16 :goto_12

    :cond_b4
    return-void
.end method

.method public final e()Z
    .registers 3

    iget-object v0, p0, Ls6/c;->m:Ljava/util/List;

    iget-object v1, p0, Ls6/c;->n:Ljava/util/List;

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final f()V
    .registers 20

    move-object/from16 v0, p0

    iget-object v1, v0, Ls6/c;->o:Ls6/c$c;

    if-nez v1, :cond_7

    return-void

    :cond_7
    iget v2, v1, Ls6/c$c;->c:I

    iget-object v1, v1, Ls6/c$c;->b:[B

    iget-object v3, v0, Ls6/c;->h:Ld7/w;

    invoke-virtual {v3, v2, v1}, Ld7/w;->i(I[B)V

    const/4 v1, 0x3

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v2

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Ld7/w;->f(I)I

    move-result v4

    const/4 v5, 0x6

    const/4 v6, 0x7

    const-string v7, "Cea708Decoder"

    const/4 v8, 0x2

    if-ne v2, v6, :cond_2f

    invoke-virtual {v3, v8}, Ld7/w;->l(I)V

    invoke-virtual {v3, v5}, Ld7/w;->f(I)I

    move-result v2

    if-ge v2, v6, :cond_2f

    const-string v9, "Invalid extended service number: "

    invoke-static {v2, v9, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2f
    if-nez v4, :cond_4b

    if-eqz v2, :cond_50d

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "serviceNumber is non-zero ("

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") when blockSize is 0"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_50d

    :cond_4b
    iget v4, v0, Ls6/c;->j:I

    if-eq v2, v4, :cond_51

    goto/16 :goto_50d

    :cond_51
    const/4 v4, 0x0

    :goto_52
    invoke-virtual {v3}, Ld7/w;->b()I

    move-result v9

    if-lez v9, :cond_505

    const/16 v9, 0x8

    invoke-virtual {v3, v9}, Ld7/w;->f(I)I

    move-result v10

    const/16 v12, 0x17

    const/16 v14, 0x9f

    const/16 v15, 0x7f

    const/16 v13, 0x18

    const/16 v2, 0x1f

    const/16 v11, 0x10

    if-eq v10, v11, :cond_377

    const/16 v5, 0xa

    if-gt v10, v2, :cond_d4

    if-eqz v10, :cond_e9

    if-eq v10, v1, :cond_cd

    if-eq v10, v9, :cond_bd

    packed-switch v10, :pswitch_data_512

    const/16 v5, 0x11

    if-lt v10, v5, :cond_94

    if-gt v10, v12, :cond_94

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Currently unsupported COMMAND_EXT1 Command: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v9}, Ld7/w;->l(I)V

    goto :goto_e9

    :cond_94
    if-lt v10, v13, :cond_ad

    if-gt v10, v2, :cond_ad

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Currently unsupported COMMAND_P16 Command: "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    goto :goto_e9

    :cond_ad
    const-string v2, "Invalid C0 command: "

    invoke-static {v10, v2, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_e9

    :pswitch_b3
    iget-object v2, v0, Ls6/c;->l:Ls6/c$b;

    invoke-virtual {v2, v5}, Ls6/c$b;->a(C)V

    goto :goto_e9

    :pswitch_b9
    invoke-virtual {v0}, Ls6/c;->h()V

    goto :goto_e9

    :cond_bd
    iget-object v2, v0, Ls6/c;->l:Ls6/c$b;

    iget-object v2, v2, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_e9

    add-int/lit8 v9, v5, -0x1

    invoke-virtual {v2, v9, v5}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    goto :goto_e9

    :cond_cd
    invoke-virtual {v0}, Ls6/c;->g()Ljava/util/List;

    move-result-object v2

    iput-object v2, v0, Ls6/c;->m:Ljava/util/List;

    goto :goto_e9

    :cond_d4
    if-gt v10, v15, :cond_f0

    if-ne v10, v15, :cond_e0

    iget-object v2, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v4, 0x266b

    invoke-virtual {v2, v4}, Ls6/c$b;->a(C)V

    goto :goto_e8

    :cond_e0
    iget-object v2, v0, Ls6/c;->l:Ls6/c$b;

    and-int/lit16 v4, v10, 0xff

    int-to-char v4, v4

    invoke-virtual {v2, v4}, Ls6/c$b;->a(C)V

    :goto_e8
    const/4 v4, 0x1

    :cond_e9
    :goto_e9
    :pswitch_e9
    const/4 v5, 0x3

    const/4 v8, 0x0

    :goto_eb
    const/4 v10, 0x7

    :cond_ec
    :goto_ec
    const/4 v11, 0x2

    const/4 v12, 0x6

    goto/16 :goto_4ff

    :cond_f0
    if-gt v10, v14, :cond_360

    const/4 v2, 0x4

    iget-object v4, v0, Ls6/c;->k:[Ls6/c$b;

    packed-switch v10, :pswitch_data_51c

    :pswitch_f8
    const-string v2, "Invalid C1 command: "

    invoke-static {v10, v2, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :cond_fd
    :goto_fd
    :pswitch_fd
    const/4 v5, 0x3

    :cond_fe
    :goto_fe
    const/4 v6, 0x1

    :cond_ff
    const/4 v8, 0x0

    goto/16 :goto_35d

    :pswitch_102
    add-int/lit16 v10, v10, -0x98

    aget-object v5, v4, v10

    invoke-virtual {v3, v8}, Ld7/w;->l(I)V

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v11

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v12

    invoke-virtual {v3}, Ld7/w;->e()Z

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v13

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v14

    invoke-virtual {v3, v6}, Ld7/w;->f(I)I

    move-result v15

    invoke-virtual {v3, v9}, Ld7/w;->f(I)I

    move-result v9

    invoke-virtual {v3, v2}, Ld7/w;->f(I)I

    move-result v6

    invoke-virtual {v3, v2}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {v3, v8}, Ld7/w;->l(I)V

    const/4 v1, 0x6

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3, v8}, Ld7/w;->l(I)V

    const/4 v1, 0x3

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v8

    move/from16 v16, v2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v2

    iget-object v1, v5, Ls6/c$b;->a:Ljava/util/ArrayList;

    move-object/from16 v17, v4

    const/4 v4, 0x1

    iput-boolean v4, v5, Ls6/c$b;->c:Z

    iput-boolean v11, v5, Ls6/c$b;->d:Z

    iput-boolean v12, v5, Ls6/c$b;->k:Z

    iput v13, v5, Ls6/c$b;->e:I

    iput-boolean v14, v5, Ls6/c$b;->f:Z

    iput v15, v5, Ls6/c$b;->g:I

    iput v9, v5, Ls6/c$b;->h:I

    iput v6, v5, Ls6/c$b;->i:I

    iget v6, v5, Ls6/c$b;->j:I

    add-int/lit8 v9, v16, 0x1

    if-eq v6, v9, :cond_178

    iput v9, v5, Ls6/c$b;->j:I

    :goto_15e
    if-eqz v12, :cond_16b

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget v6, v5, Ls6/c$b;->j:I

    if-ge v4, v6, :cond_169

    goto :goto_16b

    :cond_169
    :goto_169
    const/4 v4, 0x0

    goto :goto_174

    :cond_16b
    :goto_16b
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v6, 0xf

    if-lt v4, v6, :cond_178

    goto :goto_169

    :goto_174
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_15e

    :cond_178
    if-eqz v8, :cond_19a

    iget v1, v5, Ls6/c$b;->m:I

    if-eq v1, v8, :cond_19a

    iput v8, v5, Ls6/c$b;->m:I

    add-int/lit8 v8, v8, -0x1

    sget-object v1, Ls6/c$b;->C:[I

    aget v1, v1, v8

    sget-object v4, Ls6/c$b;->B:[Z

    aget-boolean v4, v4, v8

    sget-object v4, Ls6/c$b;->z:[I

    aget v4, v4, v8

    sget-object v4, Ls6/c$b;->A:[I

    aget v4, v4, v8

    sget-object v4, Ls6/c$b;->y:[I

    aget v4, v4, v8

    iput v1, v5, Ls6/c$b;->o:I

    iput v4, v5, Ls6/c$b;->l:I

    :cond_19a
    if-eqz v2, :cond_1b9

    iget v1, v5, Ls6/c$b;->n:I

    if-eq v1, v2, :cond_1b9

    iput v2, v5, Ls6/c$b;->n:I

    add-int/lit8 v2, v2, -0x1

    sget-object v1, Ls6/c$b;->E:[I

    aget v1, v1, v2

    sget-object v1, Ls6/c$b;->D:[I

    aget v1, v1, v2

    const/4 v4, 0x0

    invoke-virtual {v5, v4, v4}, Ls6/c$b;->e(ZZ)V

    sget v1, Ls6/c$b;->w:I

    sget-object v4, Ls6/c$b;->F:[I

    aget v2, v4, v2

    invoke-virtual {v5, v1, v2}, Ls6/c$b;->f(II)V

    :cond_1b9
    iget v1, v0, Ls6/c;->p:I

    if-eq v1, v10, :cond_fd

    iput v10, v0, Ls6/c;->p:I

    aget-object v1, v17, v10

    iput-object v1, v0, Ls6/c;->l:Ls6/c$b;

    goto/16 :goto_fd

    :pswitch_1c5
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    iget-boolean v1, v1, Ls6/c$b;->c:Z

    if-nez v1, :cond_1d2

    const/16 v1, 0x20

    invoke-virtual {v3, v1}, Ld7/w;->l(I)V

    goto/16 :goto_fd

    :cond_1d2
    const/4 v1, 0x2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v6

    invoke-static {v4, v5, v6, v2}, Ls6/c$b;->c(IIII)I

    move-result v2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v6

    const/4 v8, 0x0

    invoke-static {v4, v5, v6, v8}, Ls6/c$b;->c(IIII)I

    invoke-virtual {v3}, Ld7/w;->e()Z

    invoke-virtual {v3}, Ld7/w;->e()Z

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v3, v9}, Ld7/w;->l(I)V

    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    iput v2, v1, Ls6/c$b;->o:I

    iput v4, v1, Ls6/c$b;->l:I

    goto/16 :goto_fd

    :pswitch_215
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    iget-boolean v1, v1, Ls6/c$b;->c:Z

    if-nez v1, :cond_220

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    goto/16 :goto_fd

    :cond_220
    invoke-virtual {v3, v2}, Ld7/w;->l(I)V

    invoke-virtual {v3, v2}, Ld7/w;->f(I)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {v3, v2}, Ld7/w;->l(I)V

    const/4 v2, 0x6

    invoke-virtual {v3, v2}, Ld7/w;->f(I)I

    iget-object v2, v0, Ls6/c;->l:Ls6/c$b;

    iget v4, v2, Ls6/c$b;->v:I

    if-eq v4, v1, :cond_238

    invoke-virtual {v2, v5}, Ls6/c$b;->a(C)V

    :cond_238
    iput v1, v2, Ls6/c$b;->v:I

    goto/16 :goto_fd

    :pswitch_23c
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    iget-boolean v1, v1, Ls6/c$b;->c:Z

    if-nez v1, :cond_247

    invoke-virtual {v3, v13}, Ld7/w;->l(I)V

    goto/16 :goto_fd

    :cond_247
    const/4 v1, 0x2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v6

    invoke-static {v4, v5, v6, v2}, Ls6/c$b;->c(IIII)I

    move-result v2

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v6

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v8

    invoke-static {v5, v6, v8, v4}, Ls6/c$b;->c(IIII)I

    move-result v4

    invoke-virtual {v3, v1}, Ld7/w;->l(I)V

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v6

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    move-result v8

    const/4 v9, 0x0

    invoke-static {v5, v6, v8, v9}, Ls6/c$b;->c(IIII)I

    iget-object v5, v0, Ls6/c;->l:Ls6/c$b;

    invoke-virtual {v5, v2, v4}, Ls6/c$b;->f(II)V

    goto/16 :goto_fd

    :pswitch_28a
    const/4 v1, 0x2

    iget-object v4, v0, Ls6/c;->l:Ls6/c$b;

    iget-boolean v4, v4, Ls6/c$b;->c:Z

    if-nez v4, :cond_296

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    goto/16 :goto_fd

    :cond_296
    invoke-virtual {v3, v2}, Ld7/w;->f(I)I

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3, v1}, Ld7/w;->f(I)I

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v1

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v2

    const/4 v5, 0x3

    invoke-virtual {v3, v5}, Ld7/w;->f(I)I

    invoke-virtual {v3, v5}, Ld7/w;->f(I)I

    iget-object v4, v0, Ls6/c;->l:Ls6/c$b;

    invoke-virtual {v4, v1, v2}, Ls6/c$b;->e(ZZ)V

    goto/16 :goto_fe

    :pswitch_2b5
    const/4 v5, 0x3

    invoke-virtual {v0}, Ls6/c;->h()V

    goto/16 :goto_fe

    :pswitch_2bb
    const/4 v5, 0x3

    invoke-virtual {v3, v9}, Ld7/w;->l(I)V

    goto/16 :goto_fe

    :pswitch_2c1
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v1, 0x1

    :goto_2c5
    if-gt v1, v9, :cond_fe

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v2

    if-eqz v2, :cond_2d4

    rsub-int/lit8 v2, v1, 0x8

    aget-object v2, v17, v2

    invoke-virtual {v2}, Ls6/c$b;->d()V

    :cond_2d4
    add-int/lit8 v1, v1, 0x1

    goto :goto_2c5

    :pswitch_2d7
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v4, 0x1

    :goto_2db
    if-gt v4, v9, :cond_fe

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v1

    if-eqz v1, :cond_2ef

    rsub-int/lit8 v1, v4, 0x8

    aget-object v1, v17, v1

    iget-boolean v2, v1, Ls6/c$b;->d:Z

    const/16 v18, 0x1

    xor-int/lit8 v2, v2, 0x1

    iput-boolean v2, v1, Ls6/c$b;->d:Z

    :cond_2ef
    add-int/lit8 v4, v4, 0x1

    goto :goto_2db

    :pswitch_2f2
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v4, 0x1

    :goto_2f6
    if-gt v4, v9, :cond_fe

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v1

    if-eqz v1, :cond_305

    rsub-int/lit8 v1, v4, 0x8

    aget-object v1, v17, v1

    const/4 v8, 0x0

    iput-boolean v8, v1, Ls6/c$b;->d:Z

    :cond_305
    add-int/lit8 v4, v4, 0x1

    goto :goto_2f6

    :pswitch_308
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v4, 0x1

    :goto_30c
    if-gt v4, v9, :cond_fe

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v1

    if-eqz v1, :cond_31c

    rsub-int/lit8 v1, v4, 0x8

    aget-object v1, v17, v1

    const/4 v6, 0x1

    iput-boolean v6, v1, Ls6/c$b;->d:Z

    goto :goto_31d

    :cond_31c
    const/4 v6, 0x1

    :goto_31d
    add-int/lit8 v4, v4, 0x1

    goto :goto_30c

    :pswitch_320
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v4, 0x1

    :goto_325
    if-gt v4, v9, :cond_ff

    invoke-virtual {v3}, Ld7/w;->e()Z

    move-result v1

    if-eqz v1, :cond_348

    rsub-int/lit8 v1, v4, 0x8

    aget-object v1, v17, v1

    iget-object v2, v1, Ls6/c$b;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object v2, v1, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->clear()V

    const/4 v2, -0x1

    iput v2, v1, Ls6/c$b;->p:I

    iput v2, v1, Ls6/c$b;->q:I

    iput v2, v1, Ls6/c$b;->r:I

    iput v2, v1, Ls6/c$b;->t:I

    const/4 v8, 0x0

    iput v8, v1, Ls6/c$b;->v:I

    goto :goto_349

    :cond_348
    const/4 v8, 0x0

    :goto_349
    add-int/lit8 v4, v4, 0x1

    goto :goto_325

    :pswitch_34c
    move-object/from16 v17, v4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v8, 0x0

    add-int/lit8 v10, v10, -0x80

    iget v1, v0, Ls6/c;->p:I

    if-eq v1, v10, :cond_35d

    iput v10, v0, Ls6/c;->p:I

    aget-object v1, v17, v10

    iput-object v1, v0, Ls6/c;->l:Ls6/c$b;

    :cond_35d
    :goto_35d
    const/4 v4, 0x1

    goto/16 :goto_eb

    :cond_360
    const/16 v1, 0xff

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v8, 0x0

    if-gt v10, v1, :cond_370

    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    and-int/lit16 v2, v10, 0xff

    int-to-char v2, v2

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_35d

    :cond_370
    const-string v1, "Invalid base command: "

    invoke-static {v10, v1, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_eb

    :cond_377
    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v8, 0x0

    invoke-virtual {v3, v9}, Ld7/w;->f(I)I

    move-result v1

    if-gt v1, v2, :cond_39c

    const/4 v10, 0x7

    if-gt v1, v10, :cond_385

    goto/16 :goto_ec

    :cond_385
    const/16 v6, 0xf

    if-gt v1, v6, :cond_38e

    invoke-virtual {v3, v9}, Ld7/w;->l(I)V

    goto/16 :goto_ec

    :cond_38e
    if-gt v1, v12, :cond_395

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    goto/16 :goto_ec

    :cond_395
    if-gt v1, v2, :cond_ec

    invoke-virtual {v3, v13}, Ld7/w;->l(I)V

    goto/16 :goto_ec

    :cond_39c
    const/4 v10, 0x7

    const/16 v2, 0xa0

    if-gt v1, v15, :cond_4b3

    const/16 v11, 0x20

    if-eq v1, v11, :cond_4a9

    const/16 v4, 0x21

    if-eq v1, v4, :cond_4a3

    const/16 v2, 0x25

    if-eq v1, v2, :cond_49b

    const/16 v2, 0x2a

    if-eq v1, v2, :cond_493

    const/16 v2, 0x2c

    if-eq v1, v2, :cond_48b

    const/16 v2, 0x3f

    if-eq v1, v2, :cond_483

    const/16 v2, 0x39

    if-eq v1, v2, :cond_47b

    const/16 v2, 0x3a

    if-eq v1, v2, :cond_473

    const/16 v2, 0x3c

    if-eq v1, v2, :cond_46b

    const/16 v2, 0x3d

    if-eq v1, v2, :cond_463

    packed-switch v1, :pswitch_data_560

    packed-switch v1, :pswitch_data_570

    const-string v2, "Invalid G2 character: "

    invoke-static {v1, v2, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_4b0

    :pswitch_3d6
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x250c

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_3df
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2518

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_3e8
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2500

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_3f1
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2514

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_3fa
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2510

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_403
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2502

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_40c
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x215e

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_415
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x215d

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_41e
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x215c

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_427
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x215b

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_430
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2022

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_439
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x201d

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_442
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x201c

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto/16 :goto_4b0

    :pswitch_44b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2019

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :pswitch_453
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2018

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :pswitch_45b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2588

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_463
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2120

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_46b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x153

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_473
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x161

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_47b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2122

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_483
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x178

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_48b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x152

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_493
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x160

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_49b
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x2026

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_4a3
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4b0

    :cond_4a9
    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v11, 0x20

    invoke-virtual {v1, v11}, Ls6/c$b;->a(C)V

    :goto_4b0
    const/4 v4, 0x1

    goto/16 :goto_ec

    :cond_4b3
    const/16 v11, 0x20

    if-gt v1, v14, :cond_4dc

    const/16 v2, 0x87

    if-gt v1, v2, :cond_4c0

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    goto/16 :goto_ec

    :cond_4c0
    const/16 v2, 0x8f

    if-gt v1, v2, :cond_4cb

    const/16 v1, 0x28

    invoke-virtual {v3, v1}, Ld7/w;->l(I)V

    goto/16 :goto_ec

    :cond_4cb
    if-gt v1, v14, :cond_ec

    const/4 v11, 0x2

    invoke-virtual {v3, v11}, Ld7/w;->l(I)V

    const/4 v12, 0x6

    invoke-virtual {v3, v12}, Ld7/w;->f(I)I

    move-result v1

    mul-int/lit8 v1, v1, 0x8

    invoke-virtual {v3, v1}, Ld7/w;->l(I)V

    goto :goto_4ff

    :cond_4dc
    const/16 v9, 0xff

    const/4 v11, 0x2

    const/4 v12, 0x6

    if-gt v1, v9, :cond_4fa

    if-ne v1, v2, :cond_4ec

    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x33c4

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    goto :goto_4f8

    :cond_4ec
    const-string v2, "Invalid G3 character: "

    invoke-static {v1, v2, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Ls6/c;->l:Ls6/c$b;

    const/16 v2, 0x5f

    invoke-virtual {v1, v2}, Ls6/c$b;->a(C)V

    :goto_4f8
    const/4 v4, 0x1

    goto :goto_4ff

    :cond_4fa
    const-string v2, "Invalid extended command: "

    invoke-static {v1, v2, v7}, La9/b;->e(ILjava/lang/String;Ljava/lang/String;)V

    :goto_4ff
    const/4 v1, 0x3

    const/4 v5, 0x6

    const/4 v6, 0x7

    const/4 v8, 0x2

    goto/16 :goto_52

    :cond_505
    if-eqz v4, :cond_50d

    invoke-virtual {v0}, Ls6/c;->g()Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Ls6/c;->m:Ljava/util/List;

    :cond_50d
    :goto_50d
    const/4 v1, 0x0

    iput-object v1, v0, Ls6/c;->o:Ls6/c$c;

    return-void

    nop

    :pswitch_data_512
    .packed-switch 0xc
        :pswitch_b9
        :pswitch_b3
        :pswitch_e9
    .end packed-switch

    :pswitch_data_51c
    .packed-switch 0x80
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_34c
        :pswitch_320
        :pswitch_308
        :pswitch_2f2
        :pswitch_2d7
        :pswitch_2c1
        :pswitch_2bb
        :pswitch_fd
        :pswitch_2b5
        :pswitch_28a
        :pswitch_23c
        :pswitch_215
        :pswitch_f8
        :pswitch_f8
        :pswitch_f8
        :pswitch_f8
        :pswitch_1c5
        :pswitch_102
        :pswitch_102
        :pswitch_102
        :pswitch_102
        :pswitch_102
        :pswitch_102
        :pswitch_102
        :pswitch_102
    .end packed-switch

    :pswitch_data_560
    .packed-switch 0x30
        :pswitch_45b
        :pswitch_453
        :pswitch_44b
        :pswitch_442
        :pswitch_439
        :pswitch_430
    .end packed-switch

    :pswitch_data_570
    .packed-switch 0x76
        :pswitch_427
        :pswitch_41e
        :pswitch_415
        :pswitch_40c
        :pswitch_403
        :pswitch_3fa
        :pswitch_3f1
        :pswitch_3e8
        :pswitch_3df
        :pswitch_3d6
    .end packed-switch
.end method

.method public final flush()V
    .registers 4

    invoke-super {p0}, Ls6/d;->flush()V

    const/4 v0, 0x0

    iput-object v0, p0, Ls6/c;->m:Ljava/util/List;

    iput-object v0, p0, Ls6/c;->n:Ljava/util/List;

    const/4 v1, 0x0

    iput v1, p0, Ls6/c;->p:I

    iget-object v2, p0, Ls6/c;->k:[Ls6/c$b;

    aget-object v1, v2, v1

    iput-object v1, p0, Ls6/c;->l:Ls6/c$b;

    invoke-virtual {p0}, Ls6/c;->h()V

    iput-object v0, p0, Ls6/c;->o:Ls6/c$c;

    return-void
.end method

.method public final g()Ljava/util/List;
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lr6/a;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/16 v3, 0x8

    if-ge v2, v3, :cond_f7

    move-object/from16 v3, p0

    iget-object v4, v3, Ls6/c;->k:[Ls6/c$b;

    aget-object v5, v4, v2

    iget-boolean v6, v5, Ls6/c$b;->c:Z

    if-eqz v6, :cond_f3

    iget-object v6, v5, Ls6/c$b;->a:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_27

    iget-object v5, v5, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v5}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    if-nez v5, :cond_27

    goto/16 :goto_f3

    :cond_27
    aget-object v4, v4, v2

    iget-boolean v5, v4, Ls6/c$b;->d:Z

    if-eqz v5, :cond_f3

    iget-object v5, v4, Ls6/c$b;->a:Ljava/util/ArrayList;

    iget-boolean v6, v4, Ls6/c$b;->c:Z

    if-eqz v6, :cond_ed

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_43

    iget-object v6, v4, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    if-nez v6, :cond_43

    goto/16 :goto_ed

    :cond_43
    new-instance v8, Landroid/text/SpannableStringBuilder;

    invoke-direct {v8}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v6, 0x0

    :goto_49
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v6, v7, :cond_60

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-virtual {v8, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const/16 v7, 0xa

    invoke-virtual {v8, v7}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_49

    :cond_60
    invoke-virtual {v4}, Ls6/c$b;->b()Landroid/text/SpannableString;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    iget v5, v4, Ls6/c$b;->l:I

    const/4 v6, 0x1

    const/4 v7, 0x2

    if-eqz v5, :cond_92

    if-eq v5, v6, :cond_8f

    if-eq v5, v7, :cond_8b

    const/4 v9, 0x3

    if-ne v5, v9, :cond_75

    goto :goto_92

    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected justification value: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v4, Ls6/c$b;->l:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8b
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_CENTER:Landroid/text/Layout$Alignment;

    :goto_8d
    move-object v9, v5

    goto :goto_95

    :cond_8f
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_OPPOSITE:Landroid/text/Layout$Alignment;

    goto :goto_8d

    :cond_92
    :goto_92
    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    goto :goto_8d

    :goto_95
    iget-boolean v5, v4, Ls6/c$b;->f:Z

    if-eqz v5, :cond_a4

    iget v5, v4, Ls6/c$b;->h:I

    int-to-float v5, v5

    const/high16 v10, 0x42c60000    # 99.0f

    div-float/2addr v5, v10

    iget v11, v4, Ls6/c$b;->g:I

    int-to-float v11, v11

    div-float/2addr v11, v10

    goto :goto_b1

    :cond_a4
    iget v5, v4, Ls6/c$b;->h:I

    int-to-float v5, v5

    const/high16 v10, 0x43510000    # 209.0f

    div-float/2addr v5, v10

    iget v10, v4, Ls6/c$b;->g:I

    int-to-float v10, v10

    const/high16 v11, 0x42940000    # 74.0f

    div-float v11, v10, v11

    :goto_b1
    const v10, 0x3f666666    # 0.9f

    mul-float v5, v5, v10

    const v12, 0x3d4ccccd    # 0.05f

    add-float/2addr v5, v12

    mul-float v11, v11, v10

    add-float v10, v11, v12

    iget v11, v4, Ls6/c$b;->i:I

    div-int/lit8 v12, v11, 0x3

    if-nez v12, :cond_c7

    move v12, v11

    const/4 v11, 0x0

    goto :goto_ce

    :cond_c7
    if-ne v12, v6, :cond_cc

    move v12, v11

    const/4 v11, 0x1

    goto :goto_ce

    :cond_cc
    move v12, v11

    const/4 v11, 0x2

    :goto_ce
    rem-int/lit8 v12, v12, 0x3

    if-nez v12, :cond_d4

    const/4 v13, 0x0

    goto :goto_d9

    :cond_d4
    if-ne v12, v6, :cond_d8

    const/4 v13, 0x1

    goto :goto_d9

    :cond_d8
    const/4 v13, 0x2

    :goto_d9
    iget v15, v4, Ls6/c$b;->o:I

    sget v7, Ls6/c$b;->x:I

    if-eq v15, v7, :cond_e1

    const/4 v14, 0x1

    goto :goto_e2

    :cond_e1
    const/4 v14, 0x0

    :goto_e2
    new-instance v7, Ls6/c$a;

    iget v4, v4, Ls6/c$b;->e:I

    move/from16 v16, v4

    move v12, v5

    invoke-direct/range {v7 .. v16}, Ls6/c$a;-><init>(Landroid/text/SpannableStringBuilder;Landroid/text/Layout$Alignment;FIFIZII)V

    goto :goto_ee

    :cond_ed
    :goto_ed
    const/4 v7, 0x0

    :goto_ee
    if-eqz v7, :cond_f3

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f3
    :goto_f3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    :cond_f7
    move-object/from16 v3, p0

    sget-object v2, Ls6/c$a;->c:Ls6/b;

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    :goto_107
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v1, v4, :cond_11b

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ls6/c$a;

    iget-object v4, v4, Ls6/c$a;->a:Lr6/a;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_107

    :cond_11b
    invoke-static {v2}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    const-string v0, "Cea708Decoder"

    return-object v0
.end method

.method public final h()V
    .registers 3

    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0x8

    if-ge v0, v1, :cond_f

    iget-object v1, p0, Ls6/c;->k:[Ls6/c$b;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Ls6/c$b;->d()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_f
    return-void
.end method

###### Class s6.c.a (s6.c$a)
.class public final Ls6/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final c:Ls6/b;


# instance fields
.field public final a:Lr6/a;

.field public final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ls6/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ls6/c$a;->c:Ls6/b;

    return-void
.end method

.method public constructor <init>(Landroid/text/SpannableStringBuilder;Landroid/text/Layout$Alignment;FIFIZII)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lr6/a$a;

    invoke-direct {v0}, Lr6/a$a;-><init>()V

    iput-object p1, v0, Lr6/a$a;->a:Ljava/lang/CharSequence;

    iput-object p2, v0, Lr6/a$a;->c:Landroid/text/Layout$Alignment;

    iput p3, v0, Lr6/a$a;->e:F

    const/4 p1, 0x0

    iput p1, v0, Lr6/a$a;->f:I

    iput p4, v0, Lr6/a$a;->g:I

    iput p5, v0, Lr6/a$a;->h:F

    iput p6, v0, Lr6/a$a;->i:I

    const p1, -0x800001

    iput p1, v0, Lr6/a$a;->l:F

    if-eqz p7, :cond_23

    iput p8, v0, Lr6/a$a;->o:I

    const/4 p1, 0x1

    iput-boolean p1, v0, Lr6/a$a;->n:Z

    :cond_23
    invoke-virtual {v0}, Lr6/a$a;->a()Lr6/a;

    move-result-object p1

    iput-object p1, p0, Ls6/c$a;->a:Lr6/a;

    iput p9, p0, Ls6/c$a;->b:I

    return-void
.end method

###### Class s6.c.b (s6.c$b)
.class public final Ls6/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final A:[I

.field public static final B:[Z

.field public static final C:[I

.field public static final D:[I

.field public static final E:[I

.field public static final F:[I

.field public static final w:I

.field public static final x:I

.field public static final y:[I

.field public static final z:[I


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public final b:Landroid/text/SpannableStringBuilder;

.field public c:Z

.field public d:Z

.field public e:I

.field public f:Z

.field public g:I

.field public h:I

.field public i:I

.field public j:I

.field public k:Z

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {v0, v0, v0, v1}, Ls6/c$b;->c(IIII)I

    move-result v0

    sput v0, Ls6/c$b;->w:I

    invoke-static {v1, v1, v1, v1}, Ls6/c$b;->c(IIII)I

    move-result v2

    sput v2, Ls6/c$b;->x:I

    const/4 v0, 0x3

    invoke-static {v1, v1, v1, v0}, Ls6/c$b;->c(IIII)I

    move-result v3

    const/4 v0, 0x7

    new-array v1, v0, [I

    fill-array-data v1, :array_54

    sput-object v1, Ls6/c$b;->y:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_66

    sput-object v1, Ls6/c$b;->z:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_78

    sput-object v1, Ls6/c$b;->A:[I

    new-array v1, v0, [Z

    fill-array-data v1, :array_8a

    sput-object v1, Ls6/c$b;->B:[Z

    move v4, v2

    move v5, v2

    move v6, v3

    move v7, v2

    move v8, v2

    filled-new-array/range {v2 .. v8}, [I

    move-result-object v1

    sput-object v1, Ls6/c$b;->C:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_92

    sput-object v1, Ls6/c$b;->D:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_a4

    sput-object v0, Ls6/c$b;->E:[I

    move v7, v3

    move v3, v2

    move v6, v2

    move v8, v7

    filled-new-array/range {v2 .. v8}, [I

    move-result-object v0

    sput-object v0, Ls6/c$b;->F:[I

    return-void

    :array_54
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x2
        0x0
    .end array-data

    :array_66
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x2
    .end array-data

    :array_78
    .array-data 4
        0x3
        0x3
        0x3
        0x3
        0x3
        0x3
        0x1
    .end array-data

    :array_8a
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x1t
        0x0t
    .end array-data

    :array_92
    .array-data 4
        0x0
        0x1
        0x2
        0x3
        0x4
        0x3
        0x4
    .end array-data

    :array_a4
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x3
        0x3
    .end array-data
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ls6/c$b;->a:Ljava/util/ArrayList;

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {p0}, Ls6/c$b;->d()V

    return-void
.end method

.method public static c(IIII)I
    .registers 8

    const/4 v0, 0x4

    invoke-static {p0, v0}, Ld7/a;->c(II)V

    invoke-static {p1, v0}, Ld7/a;->c(II)V

    invoke-static {p2, v0}, Ld7/a;->c(II)V

    invoke-static {p3, v0}, Ld7/a;->c(II)V

    const/4 v0, 0x1

    const/16 v1, 0xff

    const/4 v2, 0x0

    if-eqz p3, :cond_1b

    if-eq p3, v0, :cond_1b

    const/4 v3, 0x2

    if-eq p3, v3, :cond_20

    const/4 v3, 0x3

    if-eq p3, v3, :cond_1e

    :cond_1b
    const/16 p3, 0xff

    goto :goto_22

    :cond_1e
    const/4 p3, 0x0

    goto :goto_22

    :cond_20
    const/16 p3, 0x7f

    :goto_22
    if-le p0, v0, :cond_27

    const/16 p0, 0xff

    goto :goto_28

    :cond_27
    const/4 p0, 0x0

    :goto_28
    if-le p1, v0, :cond_2d

    const/16 p1, 0xff

    goto :goto_2e

    :cond_2d
    const/4 p1, 0x0

    :goto_2e
    if-le p2, v0, :cond_31

    goto :goto_32

    :cond_31
    const/4 v1, 0x0

    :goto_32
    invoke-static {p3, p0, p1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method public final a(C)V
    .registers 5

    const/16 v0, 0xa

    iget-object v1, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    if-ne p1, v0, :cond_45

    invoke-virtual {p0}, Ls6/c$b;->b()Landroid/text/SpannableString;

    move-result-object p1

    iget-object v0, p0, Ls6/c$b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->clear()V

    iget p1, p0, Ls6/c$b;->p:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-eq p1, v1, :cond_1a

    iput v2, p0, Ls6/c$b;->p:I

    :cond_1a
    iget p1, p0, Ls6/c$b;->q:I

    if-eq p1, v1, :cond_20

    iput v2, p0, Ls6/c$b;->q:I

    :cond_20
    iget p1, p0, Ls6/c$b;->r:I

    if-eq p1, v1, :cond_26

    iput v2, p0, Ls6/c$b;->r:I

    :cond_26
    iget p1, p0, Ls6/c$b;->t:I

    if-eq p1, v1, :cond_2c

    iput v2, p0, Ls6/c$b;->t:I

    :cond_2c
    :goto_2c
    iget-boolean p1, p0, Ls6/c$b;->k:Z

    if-eqz p1, :cond_38

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget v1, p0, Ls6/c$b;->j:I

    if-ge p1, v1, :cond_40

    :cond_38
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0xf

    if-lt p1, v1, :cond_44

    :cond_40
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_2c

    :cond_44
    return-void

    :cond_45
    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    return-void
.end method

.method public final b()Landroid/text/SpannableString;
    .registers 7

    new-instance v0, Landroid/text/SpannableStringBuilder;

    iget-object v1, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4d

    iget v2, p0, Ls6/c$b;->p:I

    const/16 v3, 0x21

    const/4 v4, -0x1

    if-eq v2, v4, :cond_1f

    new-instance v2, Landroid/text/style/StyleSpan;

    const/4 v5, 0x2

    invoke-direct {v2, v5}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v5, p0, Ls6/c$b;->p:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1f
    iget v2, p0, Ls6/c$b;->q:I

    if-eq v2, v4, :cond_2d

    new-instance v2, Landroid/text/style/UnderlineSpan;

    invoke-direct {v2}, Landroid/text/style/UnderlineSpan;-><init>()V

    iget v5, p0, Ls6/c$b;->q:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_2d
    iget v2, p0, Ls6/c$b;->r:I

    if-eq v2, v4, :cond_3d

    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    iget v5, p0, Ls6/c$b;->s:I

    invoke-direct {v2, v5}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget v5, p0, Ls6/c$b;->r:I

    invoke-virtual {v0, v2, v5, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_3d
    iget v2, p0, Ls6/c$b;->t:I

    if-eq v2, v4, :cond_4d

    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    iget v4, p0, Ls6/c$b;->u:I

    invoke-direct {v2, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iget v4, p0, Ls6/c$b;->t:I

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_4d
    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    return-object v1
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Ls6/c$b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    const/4 v0, -0x1

    iput v0, p0, Ls6/c$b;->p:I

    iput v0, p0, Ls6/c$b;->q:I

    iput v0, p0, Ls6/c$b;->r:I

    iput v0, p0, Ls6/c$b;->t:I

    const/4 v0, 0x0

    iput v0, p0, Ls6/c$b;->v:I

    iput-boolean v0, p0, Ls6/c$b;->c:Z

    iput-boolean v0, p0, Ls6/c$b;->d:Z

    const/4 v1, 0x4

    iput v1, p0, Ls6/c$b;->e:I

    iput-boolean v0, p0, Ls6/c$b;->f:Z

    iput v0, p0, Ls6/c$b;->g:I

    iput v0, p0, Ls6/c$b;->h:I

    iput v0, p0, Ls6/c$b;->i:I

    const/16 v1, 0xf

    iput v1, p0, Ls6/c$b;->j:I

    const/4 v1, 0x1

    iput-boolean v1, p0, Ls6/c$b;->k:Z

    iput v0, p0, Ls6/c$b;->l:I

    iput v0, p0, Ls6/c$b;->m:I

    iput v0, p0, Ls6/c$b;->n:I

    sget v0, Ls6/c$b;->x:I

    iput v0, p0, Ls6/c$b;->o:I

    sget v1, Ls6/c$b;->w:I

    iput v1, p0, Ls6/c$b;->s:I

    iput v0, p0, Ls6/c$b;->u:I

    return-void
.end method

.method public final e(ZZ)V
    .registers 8

    iget v0, p0, Ls6/c$b;->p:I

    const/16 v1, 0x21

    iget-object v2, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1d

    if-nez p1, :cond_25

    new-instance p1, Landroid/text/style/StyleSpan;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Landroid/text/style/StyleSpan;-><init>(I)V

    iget v0, p0, Ls6/c$b;->p:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v4

    invoke-virtual {v2, p1, v0, v4, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iput v3, p0, Ls6/c$b;->p:I

    goto :goto_25

    :cond_1d
    if-eqz p1, :cond_25

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    iput p1, p0, Ls6/c$b;->p:I

    :cond_25
    :goto_25
    iget p1, p0, Ls6/c$b;->q:I

    if-eq p1, v3, :cond_3c

    if-nez p2, :cond_44

    new-instance p1, Landroid/text/style/UnderlineSpan;

    invoke-direct {p1}, Landroid/text/style/UnderlineSpan;-><init>()V

    iget p2, p0, Ls6/c$b;->q:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    invoke-virtual {v2, p1, p2, v0, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    iput v3, p0, Ls6/c$b;->q:I

    return-void

    :cond_3c
    if-eqz p2, :cond_44

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    iput p1, p0, Ls6/c$b;->q:I

    :cond_44
    return-void
.end method

.method public final f(II)V
    .registers 9

    iget v0, p0, Ls6/c$b;->r:I

    const/16 v1, 0x21

    iget-object v2, p0, Ls6/c$b;->b:Landroid/text/SpannableStringBuilder;

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1d

    iget v0, p0, Ls6/c$b;->s:I

    if-eq v0, p1, :cond_1d

    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    iget v4, p0, Ls6/c$b;->s:I

    invoke-direct {v0, v4}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    iget v4, p0, Ls6/c$b;->r:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v2, v0, v4, v5, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_1d
    sget v0, Ls6/c$b;->w:I

    if-eq p1, v0, :cond_29

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    iput v0, p0, Ls6/c$b;->r:I

    iput p1, p0, Ls6/c$b;->s:I

    :cond_29
    iget p1, p0, Ls6/c$b;->t:I

    if-eq p1, v3, :cond_41

    iget p1, p0, Ls6/c$b;->u:I

    if-eq p1, p2, :cond_41

    new-instance p1, Landroid/text/style/BackgroundColorSpan;

    iget v0, p0, Ls6/c$b;->u:I

    invoke-direct {p1, v0}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    iget v0, p0, Ls6/c$b;->t:I

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v2, p1, v0, v3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    :cond_41
    sget p1, Ls6/c$b;->x:I

    if-eq p2, p1, :cond_4d

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p1

    iput p1, p0, Ls6/c$b;->t:I

    iput p2, p0, Ls6/c$b;->u:I

    :cond_4d
    return-void
.end method

###### Class s6.c.C0340c (s6.c$c)
.class public final Ls6/c$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:[B

.field public c:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ls6/c$c;->a:I

    mul-int/lit8 p2, p2, 0x2

    add-int/lit8 p2, p2, -0x1

    new-array p1, p2, [B

    iput-object p1, p0, Ls6/c$c;->b:[B

    const/4 p1, 0x0

    iput p1, p0, Ls6/c$c;->c:I

    return-void
.end method
