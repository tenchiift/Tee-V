###### Class cg.b (cg.b)
.class public final synthetic Lcg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lcg/b;->a:I

    iput-object p1, p0, Lcg/b;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcg/b;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcg/b;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lcg/b;->a:I

    const/4 v1, 0x0

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x0

    iget-object v4, p0, Lcg/b;->d:Ljava/lang/Object;

    iget-object v5, p0, Lcg/b;->c:Ljava/lang/Object;

    iget-object v6, p0, Lcg/b;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_1d8

    check-cast v6, Ljava/util/LinkedHashMap;

    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Lvg/c1;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x3e6500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v6, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lng/e;

    if-nez p1, :cond_2d

    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_4b

    :cond_2d
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lvg/b1;

    invoke-direct {v1, v4, p1, v5, v0}, Lvg/b1;-><init>(Lvg/c1;Lng/e;Landroid/util/JsonReader;Ljava/util/ArrayList;)V

    invoke-static {v5, v1}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_49

    iget-object v1, v4, Lvg/c1;->c:Lhh/n;

    invoke-virtual {v1, v0, p1}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    :cond_49
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_4b
    return-object p1

    :pswitch_4c
    check-cast v6, Lvg/f;

    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x4d7500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1e4

    goto/16 :goto_ed

    :sswitch_65
    const-wide v0, 0x4d8800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_76

    goto/16 :goto_ed

    :cond_76
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Lvg/x;->m:Ljava/lang/Integer;

    goto/16 :goto_f7

    :sswitch_82
    const-wide v0, 0x4d9100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92

    goto :goto_ed

    :cond_92
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x4da300000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5f

    invoke-static {v1, v4, v0}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_"

    invoke-static {p1, v1, v0}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/f;->u:Ljava/lang/String;

    goto :goto_f7

    :sswitch_ae
    const-wide v0, 0x4d9f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_be

    goto :goto_ed

    :cond_be
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v5}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iput-boolean p1, v6, Lvg/f;->y:Z

    goto :goto_f7

    :sswitch_c7
    const-wide v0, 0x4d8000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d7

    goto :goto_ed

    :cond_d7
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/f;->w:Ljava/lang/String;

    goto :goto_f7

    :sswitch_de
    const-wide v0, 0x4d7900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f1

    :goto_ed
    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_f7

    :cond_f1
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/f;->x:Ljava/lang/String;

    :goto_f7
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_fa
    check-cast v6, Llh/t;

    check-cast v4, Lsh/h;

    check-cast p1, Lsh/h$c;

    iget-object v0, v6, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, v5}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    iget-object p1, v6, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result p1

    iget-object v0, v6, Llh/t;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v4, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_12e

    goto :goto_12f

    :cond_12e
    move-object v3, v0

    :goto_12f
    iget-object v0, v3, Lsh/h$f;->c:Landroid/widget/TextView;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_138

    goto :goto_13a

    :cond_138
    const/16 v1, 0x8

    :goto_13a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_143
    check-cast v6, Lkg/z0;

    check-cast v5, Lkg/k;

    check-cast v4, Lkg/z0;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    iget-object v1, v6, Lkg/z0;->h:Lkg/g3;

    invoke-static {v0, v1, p1}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object p1, v1, Lkg/g3;->a:Ljava/lang/String;

    invoke-static {p1}, Log/b0;->h(Ljava/lang/String;)V

    iget-object p1, v6, Lkg/z0;->o:Lpc/l;

    if-eqz p1, :cond_162

    invoke-interface {p1, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_162
    invoke-static {v5, v4, v6, v3}, Lkg/v0;->e(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_168
    check-cast v6, Lcg/l;

    check-cast v5, Lcom/unity3d/services/core/configuration/b;

    check-cast v4, Landroid/util/JsonWriter;

    check-cast p1, Ljava/lang/String;

    const-string v0, "PS"

    :try_start_172
    invoke-static {v6, p1}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v2
    :try_end_176
    .catch Ljava/lang/Exception; {:try_start_172 .. :try_end_176} :catch_17d

    iget-object v7, v6, Lcg/l;->a:Ljava/lang/String;

    if-nez v2, :cond_17f

    :try_start_17a
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_1d6

    :catch_17d
    move-exception p1

    goto :goto_1d1

    :cond_17f
    invoke-virtual {v5, v6, v2}, Lcom/unity3d/services/core/configuration/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_188

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_1d6

    :cond_188
    instance-of v5, v2, Lcg/w;

    if-eqz v5, :cond_19f

    check-cast v2, Lcg/w;

    invoke-virtual {v2}, Lcg/w;->a()[B

    move-result-object v2

    invoke-static {v2, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a8

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_1d6

    :cond_19f
    instance-of v1, v2, Ljava/lang/String;

    if-eqz v1, :cond_1a7

    move-object v1, v2

    check-cast v1, Ljava/lang/String;

    goto :goto_1a8

    :cond_1a7
    move-object v1, v3

    :cond_1a8
    :goto_1a8
    if-nez v1, :cond_1ad

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_1d6

    :cond_1ad
    const-string v2, "<none>"

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1b6

    goto :goto_1ca

    :cond_1b6
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_1ca
    invoke-virtual {v4, v7}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    invoke-virtual {v4, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;
    :try_end_1d0
    .catch Ljava/lang/Exception; {:try_start_17a .. :try_end_1d0} :catch_17d

    goto :goto_1d4

    :goto_1d1
    invoke-static {p1, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_1d4
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_1d6
    return-object p1

    nop

    :pswitch_data_1d8
    .packed-switch 0x0
        :pswitch_168
        :pswitch_143
        :pswitch_fa
        :pswitch_4c
    .end packed-switch

    :sswitch_data_1e4
    .sparse-switch
        -0x35fdd0bd -> :sswitch_de
        -0x301acbba -> :sswitch_c7
        0x1c8cb -> :sswitch_ae
        0x3994d43d -> :sswitch_82
        0x66d9d3b1 -> :sswitch_65
    .end sparse-switch
.end method

###### Class vg.b1 (vg.b1)
.class public final synthetic Lvg/b1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lvg/c1;

.field public final synthetic b:Lng/e;

.field public final synthetic c:Landroid/util/JsonReader;

.field public final synthetic d:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Lvg/c1;Lng/e;Landroid/util/JsonReader;Ljava/util/ArrayList;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/b1;->a:Lvg/c1;

    iput-object p2, p0, Lvg/b1;->b:Lng/e;

    iput-object p3, p0, Lvg/b1;->c:Landroid/util/JsonReader;

    iput-object p4, p0, Lvg/b1;->d:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lvg/b1;->b:Lng/e;

    iget-object v1, p0, Lvg/b1;->c:Landroid/util/JsonReader;

    invoke-static {v0, v1}, Lvg/c1;->c(Lng/e;Landroid/util/JsonReader;)Lfg/c;

    move-result-object v1

    if-eqz v1, :cond_25

    iget-object v2, p0, Lvg/b1;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v3, 0x3e8

    if-lt v1, v3, :cond_25

    iget-object v1, p0, Lvg/b1;->a:Lvg/c1;

    iget-object v1, v1, Lvg/c1;->c:Lhh/n;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v1, v3, v0}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_25
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
