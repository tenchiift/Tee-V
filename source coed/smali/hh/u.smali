###### Class hh.u (hh.u)
.class public final synthetic Lhh/u;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lhh/u;->a:I

    iput-object p2, p0, Lhh/u;->b:Ljava/lang/Object;

    iput-object p3, p0, Lhh/u;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lhh/u;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    iget-object v4, p0, Lhh/u;->c:Ljava/lang/Object;

    iget-object v5, p0, Lhh/u;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_fe

    check-cast v5, Ljava/lang/String;

    check-cast v4, Ljava/util/HashMap;

    check-cast p1, Lag/z$a;

    const-wide v0, 0x3ca600000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p1, Lag/z$a;->b:Ljava/lang/Object;

    check-cast p1, Ljava/net/HttpCookie;

    invoke-virtual {p1}, Ljava/net/HttpCookie;->hasExpired()Z

    move-result v0

    if-nez v0, :cond_48

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3d

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getDomain()Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x3cb100000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v5, v0, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_48

    :cond_3d
    invoke-virtual {p1}, Ljava/net/HttpCookie;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/net/HttpCookie;->getValue()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_48
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_4b
    check-cast v5, Loh/s2$a;

    check-cast v4, Loh/s2;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0x7ba200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v5, Loh/s2$a;->h:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v0}, Loh/s2$a;->a(Landroid/view/View;)V

    invoke-virtual {v4, v1}, Loh/s2;->Y(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_67
    check-cast v5, Lkg/z0;

    check-cast v4, Lkg/k;

    check-cast p1, Lsh/h$c;

    iget-object v0, v5, Lkg/z0;->b:Lpc/l;

    const/4 v3, 0x0

    if-eqz v0, :cond_a1

    invoke-interface {v0, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_a1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_a2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_98

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v2, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_9c

    :cond_98
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_9c
    invoke-static {v6, v2, v0, v1}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_a2

    :cond_a1
    move-object v0, v3

    :cond_a2
    :goto_a2
    iput-object v0, p1, Lsh/h$c;->b:Ljava/lang/CharSequence;

    iget-object v0, v5, Lkg/z0;->h:Lkg/g3;

    sget-object v2, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    iget-object v0, v5, Lkg/z0;->d:Lpc/l;

    if-eqz v0, :cond_ba

    invoke-interface {v0, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    :cond_ba
    iput-object v3, p1, Lsh/h$c;->d:Ljava/lang/CharSequence;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_bf
    check-cast v5, Lhh/v$a;

    check-cast v4, Lhh/v$b;

    check-cast p1, Lah/m1;

    iget-object v0, v5, Lhh/v$a;->b:Ljava/lang/Object;

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v1, "epg"

    invoke-virtual {p1, v0, v1}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v4, Lhh/v$b;->b:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v0}, Lokhttp3/internal/Util;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v5, Lhh/v$a;->a:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "epgl"

    invoke-virtual {p1, v0, v1}, Lah/m1;->d(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_fe
    .packed-switch 0x0
        :pswitch_bf
        :pswitch_67
        :pswitch_4b
    .end packed-switch
.end method
