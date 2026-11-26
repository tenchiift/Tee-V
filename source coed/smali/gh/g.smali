###### Class gh.g (gh.g)
.class public final synthetic Lgh/g;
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

    iput p1, p0, Lgh/g;->a:I

    iput-object p2, p0, Lgh/g;->b:Ljava/lang/Object;

    iput-object p3, p0, Lgh/g;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lgh/g;->a:I

    iget-object v1, p0, Lgh/g;->c:Ljava/lang/Object;

    iget-object v2, p0, Lgh/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_18c

    check-cast v2, Lfg/c;

    check-cast v1, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x29f600000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v3, Lwg/a;->d:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v4, 0x3e8

    if-eqz v3, :cond_32

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    int-to-long v0, p1

    mul-long v0, v0, v4

    iput-wide v0, v2, Lfg/c;->g:J

    goto/16 :goto_eb

    :cond_32
    sget-object v3, Lwg/a;->e:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_49

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    int-to-long v0, p1

    mul-long v0, v0, v4

    iput-wide v0, v2, Lfg/c;->h:J

    goto/16 :goto_eb

    :cond_49
    sget-object v3, Lwg/a;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_65

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x29fa00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v2, Lfg/c;->a:Ljava/lang/String;

    goto/16 :goto_eb

    :cond_65
    sget-object v0, Lwg/a;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_7f

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7c

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_7c
    iput-object v3, v2, Lfg/c;->b:Ljava/lang/String;

    goto :goto_eb

    :cond_7f
    sget-object v0, Lwg/a;->h:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a2

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9f

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9f

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    :cond_9f
    iput-object v3, v2, Lfg/c;->e:Ljava/util/List;

    goto :goto_eb

    :cond_a2
    sget-object v0, Lwg/a;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c5

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c2

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_c2

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    :cond_c2
    iput-object v3, v2, Lfg/c;->d:Ljava/util/List;

    goto :goto_eb

    :cond_c5
    sget-object v0, Lwg/a;->j:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_e8

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e5

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_e5

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ldc/l;->F([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    :cond_e5
    iput-object v3, v2, Lfg/c;->c:Ljava/util/List;

    goto :goto_eb

    :cond_e8
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_eb
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_ee
    check-cast v2, Lng/e;

    check-cast v1, Lpc/a;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, v2, Lng/e;->c:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_125

    invoke-virtual {v2}, Lng/e;->q()Lah/m1;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v0, Lah/m1;->b:Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lag/g0;->c:Lcc/n;

    iget-object v0, v0, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v0}, Lah/v1$a;->a()V

    if-eqz p1, :cond_120

    iput-object p1, v2, Lng/e;->c:Ljava/lang/String;

    :cond_120
    if-eqz v1, :cond_125

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_125
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_128
    check-cast v2, Ljava/util/ArrayList;

    check-cast v1, Ljava/util/ArrayList;

    check-cast p1, Lng/e;

    iget-object v0, p1, Lng/e;->c:Ljava/lang/String;

    const/16 v3, 0x20

    invoke-static {v0, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-nez v0, :cond_139

    goto :goto_185

    :cond_139
    iget-object p1, p1, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_142

    goto :goto_14a

    :cond_142
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    :goto_14a
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_152

    goto :goto_168

    :cond_152
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x0

    :cond_157
    if-ge v4, v0, :cond_168

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    invoke-static {p1, v5, v3}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_157

    goto :goto_186

    :cond_168
    :goto_168
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16f

    goto :goto_185

    :cond_16f
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x0

    :cond_174
    if-ge v2, v0, :cond_185

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    check-cast v4, Ljava/lang/String;

    invoke-static {p1, v4, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_174

    goto :goto_186

    :cond_185
    :goto_185
    const/4 v3, 0x1

    :goto_186
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_18c
    .packed-switch 0x0
        :pswitch_128
        :pswitch_ee
    .end packed-switch
.end method
