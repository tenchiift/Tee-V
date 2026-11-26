###### Class v5.g (v5.g)
.class public final Lv5/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(I)V
    .registers 3

    sget-object v0, Lq9/r;->b:Lq9/r$b;

    sget-object v0, Lq9/l0;->e:Lq9/l0;

    invoke-direct {p0, p1, v0}, Lv5/g;-><init>(ILjava/util/List;)V

    return-void
.end method

.method public constructor <init>(ILjava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv5/g;->a:I

    iput-object p2, p0, Lv5/g;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(ILv5/d0$b;)Lv5/d0;
    .registers 7

    iget-object v0, p2, Lv5/d0$b;->a:Ljava/lang/String;

    const/4 v1, 0x2

    if-eq p1, v1, :cond_122

    const/4 v2, 0x3

    if-eq p1, v2, :cond_117

    const/4 v2, 0x4

    if-eq p1, v2, :cond_117

    const/16 v3, 0x15

    if-eq p1, v3, :cond_10c

    const/16 v3, 0x1b

    if-eq p1, v3, :cond_e5

    const/16 v2, 0x24

    if-eq p1, v2, :cond_d1

    const/16 v2, 0x59

    if-eq p1, v2, :cond_c4

    const/16 v2, 0x8a

    if-eq p1, v2, :cond_b9

    const/16 v2, 0xac

    if-eq p1, v2, :cond_ae

    const/16 v2, 0x101

    if-eq p1, v2, :cond_a1

    const/16 v2, 0x81

    if-eq p1, v2, :cond_96

    const/16 v2, 0x82

    if-eq p1, v2, :cond_8d

    const/16 v2, 0x86

    if-eq p1, v2, :cond_77

    const/16 v2, 0x87

    if-eq p1, v2, :cond_96

    packed-switch p1, :pswitch_data_136

    goto/16 :goto_eb

    :pswitch_3c
    invoke-virtual {p0, v1}, Lv5/g;->c(I)Z

    move-result p1

    if-eqz p1, :cond_44

    goto/16 :goto_eb

    :cond_44
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/p;

    invoke-direct {p2, v0}, Lv5/p;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :pswitch_4f
    new-instance p1, Lv5/t;

    new-instance v0, Lv5/l;

    new-instance v1, Lv5/e0;

    invoke-virtual {p0, p2}, Lv5/g;->b(Lv5/d0$b;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Lv5/e0;-><init>(Ljava/util/List;)V

    invoke-direct {v0, v1}, Lv5/l;-><init>(Lv5/e0;)V

    invoke-direct {p1, v0}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :pswitch_63
    invoke-virtual {p0, v1}, Lv5/g;->c(I)Z

    move-result p1

    if-eqz p1, :cond_6b

    goto/16 :goto_eb

    :cond_6b
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/f;

    const/4 v1, 0x0

    invoke-direct {p2, v1, v0}, Lv5/f;-><init>(ZLjava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_77
    const/16 p1, 0x10

    invoke-virtual {p0, p1}, Lv5/g;->c(I)Z

    move-result p1

    if-eqz p1, :cond_80

    goto :goto_eb

    :cond_80
    new-instance p1, Lv5/y;

    new-instance p2, Lv5/s;

    const-string v0, "application/x-scte35"

    invoke-direct {p2, v0}, Lv5/s;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/y;-><init>(Lv5/x;)V

    return-object p1

    :cond_8d
    const/16 p1, 0x40

    invoke-virtual {p0, p1}, Lv5/g;->c(I)Z

    move-result p1

    if-nez p1, :cond_b9

    goto :goto_eb

    :cond_96
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/b;

    invoke-direct {p2, v0}, Lv5/b;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_a1
    new-instance p1, Lv5/y;

    new-instance p2, Lv5/s;

    const-string v0, "application/vnd.dvb.ait"

    invoke-direct {p2, v0}, Lv5/s;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/y;-><init>(Lv5/x;)V

    return-object p1

    :cond_ae
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/d;

    invoke-direct {p2, v0}, Lv5/d;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_b9
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/h;

    invoke-direct {p2, v0}, Lv5/h;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_c4
    new-instance p1, Lv5/t;

    new-instance v0, Lv5/i;

    iget-object p2, p2, Lv5/d0$b;->b:Ljava/util/List;

    invoke-direct {v0, p2}, Lv5/i;-><init>(Ljava/util/List;)V

    invoke-direct {p1, v0}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_d1
    new-instance p1, Lv5/t;

    new-instance v0, Lv5/n;

    new-instance v1, Lv5/z;

    invoke-virtual {p0, p2}, Lv5/g;->b(Lv5/d0$b;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Lv5/z;-><init>(Ljava/util/List;)V

    invoke-direct {v0, v1}, Lv5/n;-><init>(Lv5/z;)V

    invoke-direct {p1, v0}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_e5
    invoke-virtual {p0, v2}, Lv5/g;->c(I)Z

    move-result p1

    if-eqz p1, :cond_ed

    :goto_eb
    const/4 p1, 0x0

    return-object p1

    :cond_ed
    new-instance p1, Lv5/t;

    new-instance v0, Lv5/m;

    new-instance v1, Lv5/z;

    invoke-virtual {p0, p2}, Lv5/g;->b(Lv5/d0$b;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Lv5/z;-><init>(Ljava/util/List;)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lv5/g;->c(I)Z

    move-result p2

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Lv5/g;->c(I)Z

    move-result v2

    invoke-direct {v0, v1, p2, v2}, Lv5/m;-><init>(Lv5/z;ZZ)V

    invoke-direct {p1, v0}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_10c
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/o;

    invoke-direct {p2}, Lv5/o;-><init>()V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_117
    new-instance p1, Lv5/t;

    new-instance p2, Lv5/q;

    invoke-direct {p2, v0}, Lv5/q;-><init>(Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :cond_122
    new-instance p1, Lv5/t;

    new-instance v0, Lv5/k;

    new-instance v1, Lv5/e0;

    invoke-virtual {p0, p2}, Lv5/g;->b(Lv5/d0$b;)Ljava/util/List;

    move-result-object p2

    invoke-direct {v1, p2}, Lv5/e0;-><init>(Ljava/util/List;)V

    invoke-direct {v0, v1}, Lv5/k;-><init>(Lv5/e0;)V

    invoke-direct {p1, v0}, Lv5/t;-><init>(Lv5/j;)V

    return-object p1

    :pswitch_data_136
    .packed-switch 0xf
        :pswitch_63
        :pswitch_4f
        :pswitch_3c
    .end packed-switch
.end method

.method public final b(Lv5/d0$b;)Ljava/util/List;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lv5/d0$b;",
            ")",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation

    const/16 v0, 0x20

    invoke-virtual {p0, v0}, Lv5/g;->c(I)Z

    move-result v0

    iget-object v1, p0, Lv5/g;->b:Ljava/util/List;

    if-eqz v0, :cond_b

    return-object v1

    :cond_b
    new-instance v0, Ld7/x;

    iget-object p1, p1, Lv5/d0$b;->c:[B

    invoke-direct {v0, p1}, Ld7/x;-><init>([B)V

    :goto_12
    invoke-virtual {v0}, Ld7/x;->a()I

    move-result p1

    if-lez p1, :cond_8d

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result p1

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v2

    iget v3, v0, Ld7/x;->b:I

    add-int/2addr v3, v2

    const/16 v2, 0x86

    if-ne p1, v2, :cond_89

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v1

    and-int/lit8 v1, v1, 0x1f

    const/4 v2, 0x0

    const/4 v4, 0x0

    :goto_34
    if-ge v4, v1, :cond_88

    const/4 v5, 0x3

    sget-object v6, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v5, v6}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v6

    and-int/lit16 v7, v6, 0x80

    const/4 v8, 0x1

    if-eqz v7, :cond_48

    const/4 v7, 0x1

    goto :goto_49

    :cond_48
    const/4 v7, 0x0

    :goto_49
    if-eqz v7, :cond_50

    and-int/lit8 v6, v6, 0x3f

    const-string v9, "application/cea-708"

    goto :goto_53

    :cond_50
    const-string v9, "application/cea-608"

    const/4 v6, 0x1

    :goto_53
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v10

    int-to-byte v10, v10

    invoke-virtual {v0, v8}, Ld7/x;->B(I)V

    if-eqz v7, :cond_6f

    and-int/lit8 v7, v10, 0x40

    if-eqz v7, :cond_66

    new-array v7, v8, [B

    aput-byte v8, v7, v2

    goto :goto_6a

    :cond_66
    new-array v7, v8, [B

    aput-byte v2, v7, v2

    :goto_6a
    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    goto :goto_70

    :cond_6f
    const/4 v7, 0x0

    :goto_70
    new-instance v8, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v8}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v9, v8, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v5, v8, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iput v6, v8, Lcom/google/android/exoplayer2/Format$b;->C:I

    iput-object v7, v8, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v5, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v5, v8}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_34

    :cond_88
    move-object v1, p1

    :cond_89
    invoke-virtual {v0, v3}, Ld7/x;->A(I)V

    goto :goto_12

    :cond_8d
    return-object v1
.end method

.method public final c(I)Z
    .registers 3

    iget v0, p0, Lv5/g;->a:I

    and-int/2addr p1, v0

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    return p1

    :cond_7
    const/4 p1, 0x0

    return p1
.end method
