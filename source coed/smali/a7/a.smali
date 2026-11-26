###### Class a7.a (a7.a)
.class public final La7/a;
.super Lr6/b;


# instance fields
.field public final b:Ld7/x;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "Mp4WebvttDecoder"

    invoke-direct {p0, v0}, Lr6/b;-><init>(Ljava/lang/String;)V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, La7/a;->b:Ld7/x;

    return-void
.end method


# virtual methods
.method public final b(IZ[B)Lr6/d;
    .registers 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lr6/f;
        }
    .end annotation

    iget-object p2, p0, La7/a;->b:Ld7/x;

    invoke-virtual {p2, p1, p3}, Ld7/x;->y(I[B)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    :goto_a
    invoke-virtual {p2}, Ld7/x;->a()I

    move-result p3

    if-lez p3, :cond_a6

    invoke-virtual {p2}, Ld7/x;->a()I

    move-result p3

    const/16 v0, 0x8

    if-lt p3, v0, :cond_9e

    invoke-virtual {p2}, Ld7/x;->d()I

    move-result p3

    invoke-virtual {p2}, Ld7/x;->d()I

    move-result v1

    const v2, 0x76747463

    if-ne v1, v2, :cond_97

    add-int/lit8 p3, p3, -0x8

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    :cond_2a
    :goto_2a
    if-lez p3, :cond_74

    if-lt p3, v0, :cond_6c

    invoke-virtual {p2}, Ld7/x;->d()I

    move-result v4

    invoke-virtual {p2}, Ld7/x;->d()I

    move-result v5

    add-int/lit8 p3, p3, -0x8

    sub-int/2addr v4, v0

    iget-object v6, p2, Ld7/x;->a:[B

    iget v7, p2, Ld7/x;->b:I

    sget v8, Ld7/j0;->a:I

    new-instance v8, Ljava/lang/String;

    sget-object v9, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-direct {v8, v6, v7, v4, v9}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {p2, v4}, Ld7/x;->B(I)V

    sub-int/2addr p3, v4

    const v4, 0x73747467

    if-ne v5, v4, :cond_5c

    new-instance v3, La7/g$d;

    invoke-direct {v3}, La7/g$d;-><init>()V

    invoke-static {v8, v3}, La7/g;->e(Ljava/lang/String;La7/g$d;)V

    invoke-virtual {v3}, La7/g$d;->a()Lr6/a$a;

    move-result-object v3

    goto :goto_2a

    :cond_5c
    const v4, 0x7061796c

    if-ne v5, v4, :cond_2a

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-static {v1, v2, v4}, La7/g;->f(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)Landroid/text/SpannedString;

    move-result-object v2

    goto :goto_2a

    :cond_6c
    new-instance p1, Lr6/f;

    const-string p2, "Incomplete vtt cue box header found."

    invoke-direct {p1, p2}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_74
    if-nez v2, :cond_78

    const-string v2, ""

    :cond_78
    if-eqz v3, :cond_81

    iput-object v2, v3, Lr6/a$a;->a:Ljava/lang/CharSequence;

    invoke-virtual {v3}, Lr6/a$a;->a()Lr6/a;

    move-result-object p3

    goto :goto_92

    :cond_81
    sget-object p3, La7/g;->a:Ljava/util/regex/Pattern;

    new-instance p3, La7/g$d;

    invoke-direct {p3}, La7/g$d;-><init>()V

    iput-object v2, p3, La7/g$d;->c:Ljava/lang/CharSequence;

    invoke-virtual {p3}, La7/g$d;->a()Lr6/a$a;

    move-result-object p3

    invoke-virtual {p3}, Lr6/a$a;->a()Lr6/a;

    move-result-object p3

    :goto_92
    invoke-virtual {p1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_a

    :cond_97
    add-int/lit8 p3, p3, -0x8

    invoke-virtual {p2, p3}, Ld7/x;->B(I)V

    goto/16 :goto_a

    :cond_9e
    new-instance p1, Lr6/f;

    const-string p2, "Incomplete Mp4Webvtt Top Level box header found."

    invoke-direct {p1, p2}, Lf5/f;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a6
    new-instance p2, La7/b;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p2, La7/b;->a:Ljava/lang/Object;

    return-object p2
.end method
