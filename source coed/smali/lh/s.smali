###### Class lh.s (lh.s)
.class public final synthetic Llh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Llh/s;->a:I

    iput-object p1, p0, Llh/s;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Llh/s;->a:I

    packed-switch v0, :pswitch_data_8c

    iget-object v0, p0, Llh/s;->b:Ljava/lang/Object;

    check-cast v0, Lxg/c;

    check-cast p1, Lxg/c$a;

    invoke-virtual {v0}, Lxg/c;->c()Ljava/util/List;

    move-result-object v0

    iget-object p1, p1, Lxg/c$a;->c:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_1c

    :goto_17
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_20

    :cond_1c
    const p1, 0x7fffffff

    goto :goto_17

    :goto_20
    return-object p1

    :pswitch_21
    iget-object v0, p0, Llh/s;->b:Ljava/lang/Object;

    check-cast v0, Lxc/f$b;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iget-object v0, v0, Lxc/f$b;->a:Lxc/f;

    iget-object v0, v0, Lxc/f;->a:Ljava/util/regex/Matcher;

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->start(I)I

    move-result v1

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->end(I)I

    move-result v2

    invoke-static {v1, v2}, Luc/j;->w(II)Luc/f;

    move-result-object v1

    iget v2, v1, Luc/d;->a:I

    if-ltz v2, :cond_49

    new-instance v2, Lxc/d;

    invoke-virtual {v0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1, v1}, Lxc/d;-><init>(Ljava/lang/String;Luc/f;)V

    goto :goto_4a

    :cond_49
    const/4 v2, 0x0

    :goto_4a
    return-object v2

    :pswitch_4b
    iget-object v0, p0, Llh/s;->b:Ljava/lang/Object;

    check-cast v0, Lpc/l;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    invoke-interface {v0, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_5e
    iget-object v0, p0, Llh/s;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Lcc/j;

    iget-object p1, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le p1, v0, :cond_74

    const/4 p1, 0x1

    goto :goto_75

    :cond_74
    const/4 p1, 0x0

    :goto_75
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_7a
    iget-object v0, p0, Llh/s;->b:Ljava/lang/Object;

    check-cast v0, Llh/t;

    iget-object v0, v0, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_7a
        :pswitch_5e
        :pswitch_4b
        :pswitch_21
    .end packed-switch
.end method
