###### Class jh.c0 (jh.c0)
.class public final Ljh/c0;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lkg/f3;->a:Lcg/z;

    sget-object v0, Lkg/f3;->r:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljh/c0;->a:Ljava/lang/String;

    sget-object v0, Lkg/f3;->s:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    iput-boolean v0, p0, Ljh/c0;->b:Z

    return-void
.end method


# virtual methods
.method public final a(Ljh/j;Ljava/util/List;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;)",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    sget-boolean v0, Lkg/a;->a:Z

    iget-object v0, p0, Ljh/c0;->a:Ljava/lang/String;

    new-instance v1, Ljava/util/TreeSet;

    new-instance v2, Ljh/c0$a;

    invoke-direct {v2, p1, p0, v0}, Ljh/c0$a;-><init>(Ljh/j;Ljh/c0;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/util/TreeSet;-><init>(Ljava/util/Comparator;)V

    check-cast p2, Ljava/util/Collection;

    invoke-virtual {v1, p2}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

###### Class jh.c0.a (jh.c0$a)
.class public final Ljh/c0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljh/j;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljh/c0;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljh/j;Ljh/c0;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Ljh/c0$a;->a:Ljh/c0;

    iput-object p3, p0, Ljh/c0$a;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 10

    check-cast p1, Ljh/j;

    check-cast p2, Ljh/j;

    sget-boolean v0, Lkg/a;->a:Z

    iget-object v0, p0, Ljh/c0$a;->a:Ljh/c0;

    iget-boolean v0, v0, Ljh/c0;->b:Z

    const/4 v1, 0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_2b

    invoke-virtual {p1}, Ljh/j;->h()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p2}, Ljh/j;->h()Z

    move-result v0

    if-nez v0, :cond_1d

    const/4 v0, -0x1

    goto :goto_2c

    :cond_1d
    invoke-virtual {p1}, Ljh/j;->h()Z

    move-result v0

    if-nez v0, :cond_2b

    invoke-virtual {p2}, Ljh/j;->h()Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v0, 0x1

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    :goto_2c
    if-nez v0, :cond_3f

    iget v4, p1, Ljh/j;->e:I

    if-eqz v4, :cond_38

    iget v5, p2, Ljh/j;->e:I

    if-nez v5, :cond_38

    const/4 v0, -0x1

    goto :goto_3f

    :cond_38
    if-nez v4, :cond_3f

    iget v4, p2, Ljh/j;->e:I

    if-eqz v4, :cond_3f

    const/4 v0, 0x1

    :cond_3f
    :goto_3f
    const v4, 0x7fffffff

    if-nez v0, :cond_6c

    iget-object v5, p1, Ljh/j;->b:Lng/j;

    iget-object v5, v5, Lng/j;->b:Ljava/lang/Integer;

    if-nez v5, :cond_50

    iget-object v6, p2, Ljh/j;->b:Lng/j;

    iget-object v6, v6, Lng/j;->b:Ljava/lang/Integer;

    if-eqz v6, :cond_6c

    :cond_50
    if-eqz v5, :cond_57

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_5a

    :cond_57
    const v0, 0x7fffffff

    :goto_5a
    iget-object v5, p2, Ljh/j;->b:Lng/j;

    iget-object v5, v5, Lng/j;->b:Ljava/lang/Integer;

    if-eqz v5, :cond_65

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    goto :goto_68

    :cond_65
    const v5, 0x7fffffff

    :goto_68
    invoke-static {v0, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    :cond_6c
    if-nez v0, :cond_8a

    iget v0, p1, Ljh/j;->q:I

    const/4 v5, 0x2

    if-eq v0, v1, :cond_7b

    if-eq v0, v5, :cond_79

    const v0, 0x7fffffff

    goto :goto_7c

    :cond_79
    const/4 v0, 0x2

    goto :goto_7c

    :cond_7b
    const/4 v0, 0x1

    :goto_7c
    iget v6, p2, Ljh/j;->q:I

    if-eq v6, v1, :cond_85

    if-eq v6, v5, :cond_83

    goto :goto_86

    :cond_83
    const/4 v4, 0x2

    goto :goto_86

    :cond_85
    const/4 v4, 0x1

    :goto_86
    invoke-static {v0, v4}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    :cond_8a
    if-nez v0, :cond_139

    iget-object v0, p0, Ljh/c0$a;->b:Ljava/lang/String;

    if-eqz v0, :cond_ad

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_182

    goto :goto_ad

    :sswitch_98
    const-string v4, "year"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a1

    goto :goto_ad

    :cond_a1
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->f:I

    if-nez v0, :cond_b0

    iget-object v4, p2, Ljh/j;->c:Lfg/c;

    iget v4, v4, Lfg/c;->f:I

    if-nez v4, :cond_b0

    :cond_ad
    :goto_ad
    const/4 v1, 0x0

    goto/16 :goto_138

    :cond_b0
    if-nez v0, :cond_b4

    goto/16 :goto_138

    :cond_b4
    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->f:I

    if-nez v1, :cond_bd

    :goto_ba
    const/4 v1, -0x1

    goto/16 :goto_138

    :cond_bd
    sub-int/2addr v1, v0

    goto/16 :goto_138

    :sswitch_c0
    const-string v1, "rate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c9

    goto :goto_ad

    :cond_c9
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-wide v0, v0, Lfg/c;->q:D

    iget-object v3, p2, Ljh/j;->c:Lfg/c;

    iget-wide v3, v3, Lfg/c;->q:D

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Double;->compare(DD)I

    move-result v0

    :goto_d5
    mul-int/lit8 v1, v0, -0x1

    goto :goto_138

    :sswitch_d8
    const-string v4, "prov"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e1

    goto :goto_ad

    :cond_e1
    iget v0, p1, Ljh/j;->r:I

    if-nez v0, :cond_ea

    iget v4, p2, Ljh/j;->r:I

    if-nez v4, :cond_ea

    goto :goto_ad

    :cond_ea
    if-nez v0, :cond_ed

    goto :goto_138

    :cond_ed
    iget v1, p2, Ljh/j;->r:I

    if-nez v1, :cond_f2

    goto :goto_ba

    :cond_f2
    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v1

    goto :goto_138

    :sswitch_f7
    const-string v1, "upl"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_100

    goto :goto_ad

    :cond_100
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->r:I

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->r:I

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result v0

    goto :goto_d5

    :sswitch_10d
    const-string v1, "cba"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_116

    goto :goto_ad

    :cond_116
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_d5

    :sswitch_123
    const-string v1, "abc"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12c

    goto :goto_ad

    :cond_12c
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    :goto_138
    move v0, v1

    :cond_139
    if-nez v0, :cond_147

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    :cond_147
    if-nez v0, :cond_152

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->j:I

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->j:I

    sub-int/2addr v0, v1

    :cond_152
    if-nez v0, :cond_15d

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->k:I

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->k:I

    sub-int/2addr v0, v1

    :cond_15d
    if-nez v0, :cond_168

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v0, v0, Lfg/c;->m:I

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget v1, v1, Lfg/c;->m:I

    sub-int/2addr v0, v1

    :cond_168
    if-nez v0, :cond_180

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->l:Ljava/lang/String;

    const-string v0, ""

    if-nez p1, :cond_173

    move-object p1, v0

    :cond_173
    iget-object p2, p2, Ljh/j;->c:Lfg/c;

    iget-object p2, p2, Lfg/c;->l:Ljava/lang/String;

    if-nez p2, :cond_17a

    goto :goto_17b

    :cond_17a
    move-object v0, p2

    :goto_17b
    invoke-virtual {p1, v0}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_180
    return v0

    nop

    :sswitch_data_182
    .sparse-switch
        0x17862 -> :sswitch_123
        0x17fe2 -> :sswitch_10d
        0x1c531 -> :sswitch_f7
        0x34a369 -> :sswitch_d8
        0x354ce0 -> :sswitch_c0
        0x38883d -> :sswitch_98
    .end sparse-switch
.end method
