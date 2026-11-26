###### Class ah.s4 (ah.s4)
.class public final synthetic Lah/s4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/s4;->a:I

    iput-object p1, p0, Lah/s4;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/s4;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x1

    iget-object v5, p0, Lah/s4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2c0

    check-cast v5, Lkotlin/jvm/internal/w;

    check-cast p1, Lorg/json/JSONArray;

    const-wide v0, 0x468000000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-lez p1, :cond_20

    iput-boolean v4, v5, Lkotlin/jvm/internal/w;->a:Z

    :cond_20
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_23
    check-cast v5, Landroid/app/Activity;

    check-cast p1, Lng/h;

    new-instance v0, Lsh/r;

    invoke-direct {v0, p1, v5}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {v0}, Lsh/r;->a()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_32
    check-cast v5, Lsh/j0;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0x7e7300000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, v5, Lsh/j0;->e:Z

    const v6, 0x7f04027b

    const v7, 0x7f04027c

    const/4 v8, -0x1

    if-eqz v0, :cond_130

    invoke-static {p1}, Lsh/j0;->o(Ljava/lang/Object;)Lkg/d3;

    move-result-object p1

    if-eqz p1, :cond_224

    iget p1, p1, Lkg/d3;->b:I

    iget-object v0, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_56

    goto :goto_57

    :cond_56
    move-object v0, v1

    :goto_57
    iget-object v0, v0, Lsh/w4;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    invoke-virtual {v0, p1, v4}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    const v0, 0x7f040088

    const v9, 0x7f040086

    const v10, 0x7f040087

    filled-new-array {v10, v0, v9, v7, v6}, [I

    move-result-object v0

    iget-object v6, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v6, :cond_72

    goto :goto_73

    :cond_72
    move-object v6, v1

    :goto_73
    iget-object v6, v6, Lsh/w4;->a:Landroid/app/Activity;

    invoke-virtual {v6, p1, v0}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-wide v6, 0x7deb00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    invoke-virtual {p1, v4, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v4

    const/4 v6, 0x2

    invoke-virtual {p1, v6, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    const/4 v6, 0x3

    invoke-virtual {p1, v6, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v6

    const/4 v7, 0x4

    invoke-virtual {p1, v7, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v7

    iget-object v8, v5, Lsh/j0;->j:Landroid/widget/TextView;

    if-nez v8, :cond_a7

    const-wide v8, 0x7e0700000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v8, v1

    :cond_a7
    invoke-virtual {v8, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, v5, Lsh/j0;->j:Landroid/widget/TextView;

    if-nez v0, :cond_b7

    const-wide v8, 0x7e1200000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_b7
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v5, Lsh/j0;->l:Landroid/widget/TextView;

    if-nez v0, :cond_c7

    const-wide v8, 0x7e1d00000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_c7
    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, v5, Lsh/j0;->l:Landroid/widget/TextView;

    if-nez v0, :cond_d7

    const-wide v8, 0x7e2800000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_d7
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v5, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v0, :cond_e7

    const-wide v8, 0x7e3300000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_e7
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, v5, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v0, :cond_f7

    const-wide v8, 0x7e4100000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_f7
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v5, Lsh/j0;->m:Landroid/widget/TextView;

    if-nez v0, :cond_107

    const-wide v7, 0x7e4f00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_107
    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, v5, Lsh/j0;->m:Landroid/widget/TextView;

    if-nez v0, :cond_117

    const-wide v7, 0x7e5b00000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v1

    :cond_117
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v5, Lsh/j0;->n:Landroid/widget/TextView;

    if-nez v0, :cond_127

    const-wide v4, 0x7e6700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_128

    :cond_127
    move-object v1, v0

    :goto_128
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto/16 :goto_224

    :cond_130
    iget-boolean v0, v5, Lsh/j0;->f:Z

    if-eqz v0, :cond_1ac

    sget-object v0, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkg/d3$a$a;

    if-nez p1, :cond_148

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_226

    :cond_148
    iget-object v0, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_14d

    goto :goto_14e

    :cond_14d
    move-object v0, v1

    :goto_14e
    iget-object v0, v0, Lsh/w4;->a:Landroid/app/Activity;

    iget p1, p1, Lkg/d3$a$a;->b:I

    filled-new-array {v7}, [I

    move-result-object v4

    invoke-virtual {v0, p1, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-wide v6, 0x7e7800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v2, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iget-object v2, v5, Lsh/j0;->j:Landroid/widget/TextView;

    if-nez v2, :cond_173

    const-wide v6, 0x7e9400000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_173
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v5, Lsh/j0;->l:Landroid/widget/TextView;

    if-nez v2, :cond_183

    const-wide v6, 0x7e9f00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_183
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v5, Lsh/j0;->m:Landroid/widget/TextView;

    if-nez v2, :cond_193

    const-wide v6, 0x7eaa00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_193
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v2, v5, Lsh/j0;->n:Landroid/widget/TextView;

    if-nez v2, :cond_1a3

    const-wide v4, 0x7eb600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1a4

    :cond_1a3
    move-object v1, v2

    :goto_1a4
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto/16 :goto_224

    :cond_1ac
    iget-boolean v0, v5, Lsh/j0;->g:Z

    if-eqz v0, :cond_1f6

    sget-object v0, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkg/d3$a$a;

    if-nez p1, :cond_1c3

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_226

    :cond_1c3
    iget-object v0, v5, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_1c8

    goto :goto_1c9

    :cond_1c8
    move-object v0, v1

    :goto_1c9
    iget-object v0, v0, Lsh/w4;->a:Landroid/app/Activity;

    iget p1, p1, Lkg/d3$a$a;->c:I

    filled-new-array {v6}, [I

    move-result-object v4

    invoke-virtual {v0, p1, v4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-wide v6, 0x7ec200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1, v2, v8}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iget-object v2, v5, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v2, :cond_1ee

    const-wide v4, 0x7ede00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1ef

    :cond_1ee
    move-object v1, v2

    :goto_1ef
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_224

    :cond_1f6
    iget-object v0, v5, Lsh/j0;->h:Lkg/g3;

    if-eqz v0, :cond_224

    sget-object v0, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkg/d3$a$a;

    if-nez p1, :cond_20d

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_226

    :cond_20d
    iget-object v0, v5, Lsh/j0;->k:Landroid/widget/TextView;

    if-nez v0, :cond_21a

    const-wide v4, 0x7eec00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_21b

    :cond_21a
    move-object v1, v0

    :goto_21b
    iget p1, p1, Lkg/d3$a$a;->d:I

    invoke-static {p1}, Lag/h0;->z(I)I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_224
    :goto_224
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_226
    return-object p1

    :pswitch_227
    check-cast v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v5, Lstudio/scillarium/ottnavigator/ui/views/PlayerLayerOverlayView;->j:Lnh/u;

    if-nez v0, :cond_230

    move-object v0, v1

    :cond_230
    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget v3, Lrh/k;->a:I

    invoke-static {p1}, Lrh/k;->b(Ljava/lang/String;)Lkg/e3;

    move-result-object v3

    if-nez v3, :cond_23b

    goto :goto_24c

    :cond_23b
    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    if-eqz v0, :cond_240

    move-object v1, v0

    :cond_240
    invoke-static {p1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->t(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, v3, p1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    move-result v2

    :goto_24c
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_251
    check-cast v5, Lng/c;

    check-cast p1, Lsh/h$c;

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v0

    iget-object v0, v0, Lah/r;->c:Ljava/lang/Boolean;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v4

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_268
    check-cast v5, Ljava/util/ArrayList;

    check-cast p1, Lng/e;

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_272
    check-cast v5, Lnh/o;

    check-cast p1, Lah/d1$a;

    iget-object v0, v5, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-interface {p1, v0}, Lah/d1$a;->b(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_27e
    check-cast v5, Ljava/util/LinkedList;

    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_28c
    check-cast v5, Lfh/f;

    check-cast p1, Lch/o$a;

    const-wide v6, 0x843d00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lch/o$a;->b:Ljava/lang/String;

    iget-boolean p1, p1, Lch/o$a;->a:Z

    if-eqz p1, :cond_29f

    move-object v1, v0

    :cond_29f
    invoke-virtual {v5, v1}, Lfh/f;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2a5
    check-cast v5, Ljh/a;

    check-cast p1, Ljh/j;

    iget v0, p1, Ljh/j;->f:I

    invoke-virtual {v5}, Ljh/a;->c()I

    move-result v1

    if-ne v0, v1, :cond_2ba

    iget p1, p1, Ljh/j;->e:I

    invoke-virtual {v5}, Ljh/a;->a()I

    move-result v0

    if-ne p1, v0, :cond_2ba

    const/4 v2, 0x1

    :cond_2ba
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_2c0
    .packed-switch 0x0
        :pswitch_2a5
        :pswitch_28c
        :pswitch_27e
        :pswitch_272
        :pswitch_268
        :pswitch_251
        :pswitch_227
        :pswitch_32
        :pswitch_23
    .end packed-switch
.end method
