###### Class ch.g (ch.g)
.class public final synthetic Lch/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/g;->a:I

    iput-object p1, p0, Lch/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lch/g;->a:I

    packed-switch v0, :pswitch_data_17c

    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x3dde00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v2, v0, Lkotlin/jvm/internal/y;->a:I

    const/4 v3, 0x0

    if-lez v2, :cond_30

    const-wide v4, 0x3de000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v3}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_30

    iget p1, v0, Lkotlin/jvm/internal/y;->a:I

    add-int/lit8 p1, p1, -0x1

    iput p1, v0, Lkotlin/jvm/internal/y;->a:I

    const/4 v3, 0x1

    :cond_30
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_35
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Luh/g;

    check-cast p1, Lng/h;

    iget-object v0, v0, Luh/g;->b:Luh/i;

    iget-object v0, v0, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-static {v0, p1, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_48
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_57

    goto :goto_58

    :cond_57
    const/4 p1, 0x0

    :goto_58
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_5f
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Lxc/e;

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1}, Lxc/e;->a()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "#EXT-X-DISCONTINUITY"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_8b
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Loh/d4;

    check-cast p1, Ljh/j;

    iget-object v1, v0, Loh/d4;->p0:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_c4

    iget-object v1, p1, Ljh/j;->b:Lng/j;

    sget-object v3, Lng/j;->f:Lng/j;

    if-eq v1, v3, :cond_ae

    sget-object v3, Lng/j;->d:Lng/j;

    if-eq v1, v3, :cond_ae

    sget-object v3, Lng/j;->e:Lng/j;

    if-ne v1, v3, :cond_c4

    :cond_ae
    iget-object v1, v0, Loh/d4;->i0:Lmh/p;

    if-eqz v1, :cond_b8

    invoke-virtual {v1, p1, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljh/j;

    :cond_b8
    iget-object p1, v0, Loh/d4;->h0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_bd

    goto :goto_be

    :cond_bd
    move-object v2, p1

    :goto_be
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_d7

    :cond_c4
    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_c9

    move-object v1, v2

    :cond_c9
    invoke-virtual {v1, p1, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object p1, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez p1, :cond_d1

    goto :goto_d2

    :cond_d1
    move-object v2, p1

    :goto_d2
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_d7
    return-object p1

    :pswitch_d8
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Loh/s2;

    check-cast p1, Ljava/lang/String;

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x6e9600000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v0, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_f5

    const-wide v0, 0x6e9900000000L    # 6.00800668296E-310

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x0

    :cond_f5
    iget-object v0, v0, Loh/s2$a;->b:Landroid/widget/TextView;

    const-wide v1, 0x6e9b00000000L

    invoke-static {v1, v2, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_106
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    check-cast p1, Ljava/io/OutputStream;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_11c
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    check-cast p1, Landroid/app/Activity;

    invoke-static {v0}, Lstudio/scillarium/ottnavigator/c;->d0(Lstudio/scillarium/ottnavigator/c;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_128
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseIntArray;

    check-cast p1, Lng/e;

    iget p1, p1, Lng/e;->m:I

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13d
    iget-object v0, p0, Lch/g;->b:Ljava/lang/Object;

    check-cast v0, Lvh/t0;

    check-cast p1, Ljava/util/Map;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x848800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x848a00000000L    # 7.19993171874517E-310

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_178

    const-wide v3, 0x848d00000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Lvh/t0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_178
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_17c
    .packed-switch 0x0
        :pswitch_13d
        :pswitch_128
        :pswitch_11c
        :pswitch_106
        :pswitch_d8
        :pswitch_8b
        :pswitch_5f
        :pswitch_48
        :pswitch_35
    .end packed-switch
.end method
