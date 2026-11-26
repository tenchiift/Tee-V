###### Class xg.j (xg.j)
.class public final Lxg/j;
.super Ljava/lang/Object;

# interfaces
.implements Lxg/f;


# static fields
.field public static final a:Lxc/g;

.field public static final b:Lxc/g;

.field public static final c:Lxc/g;

.field public static final d:Lxc/g;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lxc/g;

    const-string v1, "\\s+"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lxg/j;->a:Lxc/g;

    new-instance v0, Lxc/g;

    const-string v1, "<c\\.[^>]*>"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lxg/j;->b:Lxc/g;

    new-instance v0, Lxc/g;

    const-string v1, "<v ([^>]+)>"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lxg/j;->c:Lxc/g;

    new-instance v0, Lxc/g;

    const-string v1, "<ruby>.*?</ruby>"

    invoke-direct {v0, v1}, Lxc/g;-><init>(Ljava/lang/String;)V

    sput-object v0, Lxg/j;->d:Lxc/g;

    return-void
.end method

.method public static c(Ljava/lang/String;)J
    .registers 11

    const-string v0, ":"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-static {p0, v0, v1, v2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const-wide/16 v3, 0x3e8

    const-string v5, "0"

    const-string v6, "."

    const/4 v7, 0x1

    const/4 v8, 0x2

    if-eq v0, v8, :cond_81

    const/4 v9, 0x3

    if-eq v0, v9, :cond_20

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_20
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {p0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v1, v2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7, p0}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_4e

    invoke-static {p0}, Lxc/n;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4d

    goto :goto_4e

    :cond_4d
    move-object v5, p0

    :cond_4e
    :goto_4e
    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v0}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v6

    invoke-static {v1, v9}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v8

    add-long/2addr v8, v6

    invoke-static {v1, v2}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v6

    long-to-double v2, v3

    mul-double v6, v6, v2

    double-to-long v2, v6

    add-long/2addr v8, v2

    invoke-static {v1, v5}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    int-to-long v0, p0

    add-long/2addr v8, v0

    return-wide v8

    :cond_81
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v1, v2}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7, p0}, Ldc/s;->e0(ILjava/util/List;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_a9

    invoke-static {p0}, Lxc/n;->N(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_a8

    goto :goto_a9

    :cond_a8
    move-object v5, p0

    :cond_a9
    :goto_a9
    check-cast v2, Ljava/lang/String;

    invoke-static {v1, v0}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v6

    invoke-static {v1, v2}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    long-to-double v2, v3

    mul-double v8, v8, v2

    double-to-long v2, v8

    add-long/2addr v6, v2

    invoke-static {v1, v5}, Lag/h0;->A(ILjava/lang/String;)I

    move-result p0

    int-to-long v0, p0

    add-long/2addr v6, v0

    return-wide v6
.end method

.method public static d(Ljava/util/ArrayList;Lxg/j$a;)Ljava/util/List;
    .registers 14

    const/4 v4, 0x0

    const/16 v5, 0x3e

    const-string v1, "\n"

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v7

    new-instance v6, Lxg/e;

    const p0, 0x3f59999a    # 0.85f

    if-eqz p1, :cond_4e

    iget-object v0, p1, Lxg/j$a;->c:Ljava/lang/Float;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_4c

    :cond_1c
    iget-object v0, p1, Lxg/j$a;->d:Ljava/lang/Integer;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const v0, 0x3d4ccccd    # 0.05f

    const/high16 v1, 0x3f800000    # 1.0f

    if-gez p0, :cond_36

    iget-object p0, p1, Lxg/j$a;->d:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    int-to-float p0, p0

    mul-float p0, p0, v0

    add-float/2addr p0, v1

    goto :goto_3f

    :cond_36
    iget-object p0, p1, Lxg/j$a;->d:Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    int-to-float p0, p0

    mul-float p0, p0, v0

    :goto_3f
    const/4 v0, 0x0

    cmpg-float v2, p0, v0

    if-gez v2, :cond_46

    const/4 p0, 0x0

    goto :goto_4c

    :cond_46
    cmpl-float v0, p0, v1

    if-lez v0, :cond_4c

    const/high16 p0, 0x3f800000    # 1.0f

    :cond_4c
    :goto_4c
    move v8, p0

    goto :goto_51

    :cond_4e
    const v8, 0x3f59999a    # 0.85f

    :goto_51
    const/high16 p0, 0x3f000000    # 0.5f

    if-eqz p1, :cond_74

    iget-object v0, p1, Lxg/j$a;->a:Ljava/lang/Float;

    if-eqz v0, :cond_5e

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result p0

    goto :goto_72

    :cond_5e
    iget v0, p1, Lxg/j$a;->b:I

    const v1, 0x800003

    if-eq v0, v1, :cond_6f

    const v1, 0x800005

    if-eq v0, v1, :cond_6b

    goto :goto_72

    :cond_6b
    const p0, 0x3f666666    # 0.9f

    goto :goto_72

    :cond_6f
    const p0, 0x3dcccccd    # 0.1f

    :goto_72
    move v9, p0

    goto :goto_76

    :cond_74
    const/high16 v9, 0x3f000000    # 0.5f

    :goto_76
    if-eqz p1, :cond_7c

    iget p0, p1, Lxg/j$a;->b:I

    move v10, p0

    goto :goto_80

    :cond_7c
    const/16 p0, 0x11

    const/16 v10, 0x11

    :goto_80
    if-eqz p1, :cond_86

    iget-object p0, p1, Lxg/j$a;->d:Ljava/lang/Integer;

    :goto_84
    move-object v11, p0

    goto :goto_88

    :cond_86
    const/4 p0, 0x0

    goto :goto_84

    :goto_88
    invoke-direct/range {v6 .. v11}, Lxg/e;-><init>(Ljava/lang/CharSequence;FFILjava/lang/Integer;)V

    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a(Ljava/io/StringReader;Lxg/a;)V
    .registers 12

    new-instance v1, Lkotlin/jvm/internal/w;

    invoke-direct {v1}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v8, Lkotlin/jvm/internal/w;

    invoke-direct {v8}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Lkotlin/jvm/internal/z;

    invoke-direct {v6}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v0, Lxg/h;

    move-object v3, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v8}, Lxg/h;-><init>(Lkotlin/jvm/internal/w;Ljava/util/ArrayList;Lxg/j;Lkotlin/jvm/internal/a0;Lxg/a;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/w;)V

    invoke-static {p1, v0}, Lnc/f;->a(Ljava/io/Reader;Lpc/l;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_45

    iget-object p1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lxg/j$a;

    invoke-static {v2, p1}, Lxg/j;->d(Ljava/util/ArrayList;Lxg/j$a;)Ljava/util/List;

    move-result-object p1

    iget-wide v0, v6, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    iget-wide v0, v7, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v5, p2, v0, p1}, Lxg/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_45
    return-void
.end method

.method public final b(Ljava/util/List;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "WEBVTT"

    invoke-static {v0, v2, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_22

    goto :goto_6b

    :cond_22
    const-string v2, "-->"

    invoke-static {v0, v2, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_53

    const-string p1, "."

    invoke-static {v0, p1, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_6b

    const-string p1, "position:"

    invoke-static {v0, p1, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_6b

    const-string p1, "align:"

    invoke-static {v0, p1, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_6b

    const-string p1, "line:"

    invoke-static {v0, p1, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_6b

    const-string p1, "size:"

    invoke-static {v0, p1, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_6d

    goto :goto_6b

    :cond_53
    const-string v2, "NOTE"

    invoke-static {v0, v2, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_6b

    const-string v2, "STYLE"

    invoke-static {v0, v2, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_6b

    const-string v2, "::cue"

    invoke-static {v0, v2, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_6b
    :goto_6b
    const/4 p1, 0x1

    return p1

    :cond_6d
    return v1
.end method

###### Class xg.j.a (xg.j$a)
.class public final Lxg/j$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/Float;

.field public b:I

.field public c:Ljava/lang/Float;

.field public d:Ljava/lang/Integer;

.field public e:Ljava/lang/Float;

.field public f:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lxg/j$a;-><init>(I)V

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lxg/j$a;->a:Ljava/lang/Float;

    const/16 v0, 0x11

    iput v0, p0, Lxg/j$a;->b:I

    iput-object p1, p0, Lxg/j$a;->c:Ljava/lang/Float;

    iput-object p1, p0, Lxg/j$a;->d:Ljava/lang/Integer;

    iput-object p1, p0, Lxg/j$a;->e:Ljava/lang/Float;

    iput-object p1, p0, Lxg/j$a;->f:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lxg/j$a;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lxg/j$a;

    iget-object v1, p0, Lxg/j$a;->a:Ljava/lang/Float;

    iget-object v3, p1, Lxg/j$a;->a:Ljava/lang/Float;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget v1, p0, Lxg/j$a;->b:I

    iget v3, p1, Lxg/j$a;->b:I

    if-eq v1, v3, :cond_1e

    return v2

    :cond_1e
    iget-object v1, p0, Lxg/j$a;->c:Ljava/lang/Float;

    iget-object v3, p1, Lxg/j$a;->c:Ljava/lang/Float;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    return v2

    :cond_29
    iget-object v1, p0, Lxg/j$a;->d:Ljava/lang/Integer;

    iget-object v3, p1, Lxg/j$a;->d:Ljava/lang/Integer;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    return v2

    :cond_34
    iget-object v1, p0, Lxg/j$a;->e:Ljava/lang/Float;

    iget-object v3, p1, Lxg/j$a;->e:Ljava/lang/Float;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3f

    return v2

    :cond_3f
    iget-object v1, p0, Lxg/j$a;->f:Ljava/lang/String;

    iget-object p1, p1, Lxg/j$a;->f:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4a

    return v2

    :cond_4a
    return v0
.end method

.method public final hashCode()I
    .registers 4

    iget-object v0, p0, Lxg/j$a;->a:Ljava/lang/Float;

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v0, 0x0

    goto :goto_b

    :cond_7
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_b
    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lxg/j$a;->b:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lxg/j$a;->c:Ljava/lang/Float;

    if-nez v2, :cond_18

    const/4 v2, 0x0

    goto :goto_1c

    :cond_18
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1c
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lxg/j$a;->d:Ljava/lang/Integer;

    if-nez v2, :cond_25

    const/4 v2, 0x0

    goto :goto_29

    :cond_25
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_29
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lxg/j$a;->e:Ljava/lang/Float;

    if-nez v2, :cond_32

    const/4 v2, 0x0

    goto :goto_36

    :cond_32
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_36
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lxg/j$a;->f:Ljava/lang/String;

    if-nez v2, :cond_3e

    goto :goto_42

    :cond_3e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_42
    add-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lxg/j$a;->a:Ljava/lang/Float;

    iget v1, p0, Lxg/j$a;->b:I

    iget-object v2, p0, Lxg/j$a;->c:Ljava/lang/Float;

    iget-object v3, p0, Lxg/j$a;->d:Ljava/lang/Integer;

    iget-object v4, p0, Lxg/j$a;->e:Ljava/lang/Float;

    iget-object v5, p0, Lxg/j$a;->f:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "CueSettings(position="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", align="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", linePercent="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", lineNumber="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", size="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", vertical="

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class xg.h (xg.h)
.class public final synthetic Lxg/h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Lxg/a;

.field public final synthetic e:Lkotlin/jvm/internal/z;

.field public final synthetic f:Lkotlin/jvm/internal/z;

.field public final synthetic g:Lkotlin/jvm/internal/w;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Ljava/util/ArrayList;Lxg/j;Lkotlin/jvm/internal/a0;Lxg/a;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/w;)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxg/h;->a:Lkotlin/jvm/internal/w;

    iput-object p2, p0, Lxg/h;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Lxg/h;->c:Lkotlin/jvm/internal/a0;

    iput-object p5, p0, Lxg/h;->d:Lxg/a;

    iput-object p6, p0, Lxg/h;->e:Lkotlin/jvm/internal/z;

    iput-object p7, p0, Lxg/h;->f:Lkotlin/jvm/internal/z;

    iput-object p8, p0, Lxg/h;->g:Lkotlin/jvm/internal/w;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lxg/h;->a:Lkotlin/jvm/internal/w;

    iget-boolean v1, v0, Lkotlin/jvm/internal/w;->a:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_16

    const-string v1, "WEBVTT"

    invoke-static {p1, v1, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    iput-boolean v2, v0, Lkotlin/jvm/internal/w;->a:Z

    goto/16 :goto_24d

    :cond_16
    const-string v1, "NOTE"

    invoke-static {p1, v1, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_24d

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    iget-object v4, p0, Lxg/h;->b:Ljava/util/ArrayList;

    iget-object v5, p0, Lxg/h;->c:Lkotlin/jvm/internal/a0;

    iget-object v6, p0, Lxg/h;->e:Lkotlin/jvm/internal/z;

    iget-object v7, p0, Lxg/h;->f:Lkotlin/jvm/internal/z;

    iget-object v8, p0, Lxg/h;->g:Lkotlin/jvm/internal/w;

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    if-eqz v1, :cond_5d

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_50

    iget-object p1, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lxg/j$a;

    invoke-static {v4, p1}, Lxg/j;->d(Ljava/util/ArrayList;Lxg/j$a;)Ljava/util/List;

    move-result-object p1

    iget-wide v0, v6, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v1, v7, Lkotlin/jvm/internal/z;->a:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, p0, Lxg/h;->d:Lxg/a;

    invoke-virtual {v2, v0, v1, p1}, Lxg/a;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_50
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iput-object v11, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iput-boolean v3, v8, Lkotlin/jvm/internal/w;->a:Z

    iput-wide v9, v6, Lkotlin/jvm/internal/z;->a:J

    iput-wide v9, v7, Lkotlin/jvm/internal/z;->a:J

    goto/16 :goto_24d

    :cond_5d
    const-string v1, "-->"

    invoke-static {p1, v1, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v12

    if-eqz v12, :cond_1d3

    iput-boolean v3, v8, Lkotlin/jvm/internal/w;->a:Z

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-static {p1, v0, v3, v1}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x2

    if-lt v0, v4, :cond_24d

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxg/j;->c(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v6, Lkotlin/jvm/internal/z;->a:J

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lxg/j;->a:Lxc/g;

    invoke-virtual {v0, v4, p1}, Lxc/g;->c(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lxg/j;->c(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v7, Lkotlin/jvm/internal/z;->a:J

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v2, :cond_24d

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance v6, Lxg/j$a;

    invoke-direct {v6, v3}, Lxg/j$a;-><init>(I)V

    invoke-virtual {v0, v3, p1}, Lxc/g;->c(ILjava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c4
    :goto_c4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1cf

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v7, ":"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7, v3, v1}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v4, :cond_c4

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v8

    const/high16 v9, 0x42c80000    # 100.0f

    const-string v10, "%"

    sparse-switch v8, :sswitch_data_250

    goto :goto_c4

    :sswitch_f8
    const-string v8, "position"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_101

    goto :goto_c4

    :cond_101
    const-string v7, ","

    invoke-static {v0, v7}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v10}, Lxc/n;->S(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/k;->m(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_11b

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    div-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_11c

    :cond_11b
    move-object v0, v11

    :goto_11c
    iput-object v0, v6, Lxg/j$a;->a:Ljava/lang/Float;

    goto :goto_c4

    :sswitch_11f
    const-string v8, "align"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_128

    goto :goto_c4

    :cond_128
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v7

    sparse-switch v7, :sswitch_data_266

    goto :goto_165

    :sswitch_130
    const-string v7, "start"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14b

    goto :goto_165

    :sswitch_139
    const-string v7, "right"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_158

    goto :goto_165

    :sswitch_142
    const-string v7, "left"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14b

    goto :goto_165

    :cond_14b
    const v0, 0x800003

    goto :goto_167

    :sswitch_14f
    const-string v7, "end"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_158

    goto :goto_165

    :cond_158
    const v0, 0x800005

    goto :goto_167

    :sswitch_15c
    const-string v7, "middle"

    :goto_15e
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    goto :goto_165

    :sswitch_162
    const-string v7, "center"

    goto :goto_15e

    :goto_165
    const/16 v0, 0x11

    :goto_167
    iput v0, v6, Lxg/j$a;->b:I

    goto/16 :goto_c4

    :sswitch_16b
    const-string v8, "size"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_175

    goto/16 :goto_c4

    :cond_175
    invoke-static {v0, v10}, Lxc/n;->S(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/k;->m(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_189

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    div-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_18a

    :cond_189
    move-object v0, v11

    :goto_18a
    iput-object v0, v6, Lxg/j$a;->e:Ljava/lang/Float;

    goto/16 :goto_c4

    :sswitch_18e
    const-string v8, "line"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_198

    goto/16 :goto_c4

    :cond_198
    invoke-static {v0, v10, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v7

    if-eqz v7, :cond_1b7

    invoke-static {v0, v10}, Lxc/n;->S(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lxc/k;->m(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_1b2

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    div-float/2addr v0, v9

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_1b3

    :cond_1b2
    move-object v0, v11

    :goto_1b3
    iput-object v0, v6, Lxg/j$a;->c:Ljava/lang/Float;

    goto/16 :goto_c4

    :cond_1b7
    const/16 v7, 0xa

    invoke-static {v7, v0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, v6, Lxg/j$a;->d:Ljava/lang/Integer;

    goto/16 :goto_c4

    :sswitch_1c1
    const-string v8, "vertical"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1cb

    goto/16 :goto_c4

    :cond_1cb
    iput-object v0, v6, Lxg/j$a;->f:Ljava/lang/String;

    goto/16 :goto_c4

    :cond_1cf
    iput-object v6, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto/16 :goto_24d

    :cond_1d3
    invoke-static {p1, v1, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_1e0

    iget-boolean v1, v8, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v1, :cond_1e0

    iput-boolean v3, v8, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_24d

    :cond_1e0
    iget-boolean v1, v0, Lkotlin/jvm/internal/w;->a:Z

    if-nez v1, :cond_1e6

    iput-boolean v2, v0, Lkotlin/jvm/internal/w;->a:Z

    :cond_1e6
    iget-wide v0, v6, Lkotlin/jvm/internal/z;->a:J

    cmp-long v5, v0, v9

    if-gtz v5, :cond_206

    iget-wide v0, v7, Lkotlin/jvm/internal/z;->a:J

    cmp-long v5, v0, v9

    if-lez v5, :cond_1f3

    goto :goto_206

    :cond_1f3
    const-string v0, "STYLE"

    invoke-static {p1, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_24d

    const-string v0, "::cue"

    invoke-static {p1, v0, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_24d

    iput-boolean v2, v8, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_24d

    :cond_206
    :goto_206
    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lxg/j;->b:Lxc/g;

    iget-object v0, v0, Lxc/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "</c>"

    invoke-static {p1, v1, v0, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lxg/j;->c:Lxc/g;

    new-instance v2, Lxg/i;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Lxg/i;-><init>(I)V

    invoke-virtual {v1, p1, v2}, Lxc/g;->b(Ljava/lang/String;Lpc/l;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "</v>"

    invoke-static {p1, v1, v0, v3}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lxg/j;->d:Lxc/g;

    iget-object v1, v1, Lxc/g;->a:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_24d

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_24d
    :goto_24d
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :sswitch_data_250
    .sparse-switch
        -0x7643988a -> :sswitch_1c1
        0x32aff4 -> :sswitch_18e
        0x35e001 -> :sswitch_16b
        0x5899705 -> :sswitch_11f
        0x2c929929 -> :sswitch_f8
    .end sparse-switch

    :sswitch_data_266
    .sparse-switch
        -0x514d33ab -> :sswitch_162
        -0x4009266b -> :sswitch_15c
        0x188db -> :sswitch_14f
        0x32a007 -> :sswitch_142
        0x677c21c -> :sswitch_139
        0x68ac462 -> :sswitch_130
    .end sparse-switch
.end method
