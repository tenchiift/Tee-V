###### Class kg.r0 (kg.r0)
.class public final synthetic Lkg/r0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lkg/r0;->a:I

    iput-object p1, p0, Lkg/r0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/r0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/r0;->d:Ljava/lang/Object;

    iput-object p4, p0, Lkg/r0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    iget v0, p0, Lkg/r0;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Lkg/r0;->e:Ljava/lang/Object;

    iget-object v3, p0, Lkg/r0;->d:Ljava/lang/Object;

    iget-object v4, p0, Lkg/r0;->c:Ljava/lang/Object;

    iget-object v5, p0, Lkg/r0;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_f2

    check-cast v5, Lvg/c1;

    check-cast v4, Lng/e;

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Ljava/util/ArrayList;

    invoke-static {v4, v3}, Lvg/c1;->c(Lng/e;Landroid/util/JsonReader;)Lfg/c;

    move-result-object v0

    if-eqz v0, :cond_33

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_33

    iget-object v0, v5, Lvg/c1;->c:Lhh/n;

    invoke-static {v2}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    :cond_33
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_36
    check-cast v5, Landroid/util/JsonReader;

    move-object v0, v4

    check-cast v0, Ljava/util/ArrayList;

    check-cast v3, Lvg/f;

    move-object v7, v2

    check-cast v7, Ljava/util/HashMap;

    new-instance v6, Lng/e;

    invoke-direct {v6}, Lng/e;-><init>()V

    new-instance v4, Lkotlin/jvm/internal/w;

    invoke-direct {v4}, Lkotlin/jvm/internal/w;-><init>()V

    sget-object v2, Lag/k;->a:Lcc/n;

    new-instance v2, Lvg/e;

    move-object v10, v5

    move-object v5, v3

    move-object v3, v10

    invoke-direct/range {v2 .. v7}, Lvg/e;-><init>(Landroid/util/JsonReader;Lkotlin/jvm/internal/w;Lvg/f;Lng/e;Ljava/util/HashMap;)V

    invoke-static {v3, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-boolean v2, v4, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v2, :cond_63

    sget-object v2, Lkg/g3;->X2:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->l(Z)Z

    move-result v2

    if-nez v2, :cond_6d

    :cond_63
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v6, Lng/e;->p:I

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6d
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_70
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Llh/f;

    check-cast v3, Lcc/n;

    check-cast v2, Lpc/a;

    new-instance v0, Llh/t;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f130135

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v7, 0x733000000000L

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Lkg/c2;

    const/16 v8, 0x1a

    invoke-direct {v7, v8}, Lkg/c2;-><init>(I)V

    invoke-direct {v0, v5, v6, v4, v7}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_b1
    :goto_b1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_d0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/e;

    invoke-virtual {v6}, Lng/e;->q()Lah/m1;

    move-result-object v6

    iget-object v6, v6, Lah/m1;->g:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b1

    :cond_d0
    new-instance v3, Llh/o;

    invoke-direct {v3, v2, v1}, Llh/o;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4, v3}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_db
    check-cast v5, Lkg/k;

    check-cast v4, Lkg/z0;

    check-cast v3, Lkg/z0;

    check-cast v2, Lkg/z0;

    new-instance v0, Ljh/w;

    invoke-direct {v0, v5, v3, v2, v1}, Ljh/w;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v0, v5, Lkg/k;->j:Lpc/a;

    iget-object v0, v4, Lkg/z0;->p:Lpc/l;

    invoke-interface {v0, v5}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_f2
    .packed-switch 0x0
        :pswitch_db
        :pswitch_70
        :pswitch_36
    .end packed-switch
.end method

###### Class vg.e (vg.e)
.class public final synthetic Lvg/e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/util/JsonReader;

.field public final synthetic b:Lkotlin/jvm/internal/w;

.field public final synthetic c:Lvg/f;

.field public final synthetic d:Lng/e;

.field public final synthetic e:Ljava/util/HashMap;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Lkotlin/jvm/internal/w;Lvg/f;Lng/e;Ljava/util/HashMap;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/e;->a:Landroid/util/JsonReader;

    iput-object p2, p0, Lvg/e;->b:Lkotlin/jvm/internal/w;

    iput-object p3, p0, Lvg/e;->c:Lvg/f;

    iput-object p4, p0, Lvg/e;->d:Lng/e;

    iput-object p5, p0, Lvg/e;->e:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x4db400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Lvg/e;->a:Landroid/util/JsonReader;

    iget-object v3, p0, Lvg/e;->b:Lkotlin/jvm/internal/w;

    iget-object v4, p0, Lvg/e;->c:Lvg/f;

    iget-object v5, p0, Lvg/e;->d:Lng/e;

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v0, :sswitch_data_16e

    goto/16 :goto_130

    :sswitch_1f
    const-wide v4, 0x4dd000000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_30

    goto/16 :goto_130

    :cond_30
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v1}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iput-boolean p1, v3, Lkotlin/jvm/internal/w;->a:Z

    goto/16 :goto_16b

    :sswitch_3a
    const-wide v4, 0x4de900000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4b

    goto/16 :goto_130

    :cond_4b
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v1}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    xor-int/2addr p1, v7

    iput-boolean p1, v3, Lkotlin/jvm/internal/w;->a:Z

    goto/16 :goto_16b

    :sswitch_56
    const-wide v3, 0x4dbd00000000L    # 4.2229838236E-310

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_67

    goto/16 :goto_130

    :cond_67
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lng/e;->h:Ljava/lang/String;

    goto/16 :goto_16b

    :sswitch_6f
    const-wide v3, 0x4de000000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_80

    goto/16 :goto_130

    :cond_80
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Lfh/g$b;->g:Lfh/g$b;

    invoke-static {v0, p1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    iget-object v0, p0, Lvg/e;->e:Ljava/util/HashMap;

    invoke-static {p1, v0}, Log/m;->D(Ljava/util/Map;Ljava/util/Map;)Lng/c;

    move-result-object p1

    iput-object p1, v5, Lng/e;->f:Lng/c;

    goto/16 :goto_16b

    :sswitch_94
    const-wide v3, 0x4db800000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a5

    goto/16 :goto_130

    :cond_a5
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, v6, p1}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, v5, Lng/e;->c:Ljava/lang/String;

    goto/16 :goto_16b

    :sswitch_b0
    const-wide v3, 0x4dc300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c1

    goto/16 :goto_130

    :cond_c1
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lng/e;->e:Ljava/lang/String;

    goto/16 :goto_16b

    :sswitch_c9
    const-wide v3, 0x4dfc00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d9

    goto :goto_130

    :cond_d9
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    goto/16 :goto_16b

    :sswitch_de
    const-wide v3, 0x4dd600000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ee

    goto :goto_130

    :cond_ee
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Lng/e;->g:Ljava/lang/String;

    goto/16 :goto_16b

    :sswitch_f6
    const-wide v8, 0x4dc800000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_106

    goto :goto_130

    :cond_106
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    if-ne p1, v7, :cond_16b

    iput-boolean v7, v4, Lvg/x;->f:Z

    iput-boolean v7, v5, Lng/e;->k:Z

    sget-object p1, Lfh/a;->i:Lfh/a$j;

    iget-object p1, p1, Lfh/a;->a:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "c"

    invoke-virtual {v5, v0, p1}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_16b

    :sswitch_121
    const-wide v8, 0x4def00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_134

    :goto_130
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_16b

    :cond_134
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    if-lez p1, :cond_13f

    move-object v6, v0

    :cond_13f
    if-eqz v6, :cond_16b

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result p1

    iput-boolean v7, v4, Lvg/x;->f:Z

    iget-object v0, v4, Lvg/x;->g:Ljava/lang/Double;

    if-eqz v0, :cond_150

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    goto :goto_152

    :cond_150
    const-wide/16 v0, 0x0

    :goto_152
    int-to-double v2, p1

    const-wide/high16 v6, 0x4038000000000000L    # 24.0

    mul-double v2, v2, v6

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, v4, Lvg/x;->g:Ljava/lang/Double;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    iput-wide v0, v5, Lng/e;->l:J

    :cond_16b
    :goto_16b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :sswitch_data_16e
    .sparse-switch
        -0x64670e4c -> :sswitch_121
        -0x2c971f3e -> :sswitch_f6
        -0x1c5a27e2 -> :sswitch_de
        0x1c56f -> :sswitch_c9
        0x32c5ab -> :sswitch_b0
        0x337a8b -> :sswitch_94
        0x302bcfe -> :sswitch_6f
        0x5899650 -> :sswitch_56
        0x5fd5c31 -> :sswitch_3a
        0x5fd5d86 -> :sswitch_1f
    .end sparse-switch
.end method
