###### Class ah.x0 (ah.x0)
.class public final synthetic Lah/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/x0;->a:I

    iput-object p2, p0, Lah/x0;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/x0;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/x0;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_de

    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/util/JsonReader;

    iget-object v0, p0, Lah/x0;->c:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Ljava/lang/String;

    new-instance v2, Lkotlin/jvm/internal/a0;

    invoke-direct {v2}, Lkotlin/jvm/internal/a0;-><init>()V

    const-wide v0, 0xa600000000L

    sget-object v4, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/y;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v1, Lwh/u0;

    invoke-direct/range {v1 .. v6}, Lwh/u0;-><init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/y;Ljava/lang/String;)V

    invoke-static {v3, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    new-instance v0, Lwh/t0$d;

    iget-object v1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v2, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget v3, v5, Lkotlin/jvm/internal/y;->a:I

    invoke-direct {v0, v1, v2, v3}, Lwh/t0$d;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0

    :pswitch_46
    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/p3;

    iget-object v2, p0, Lah/x0;->c:Ljava/lang/Object;

    check-cast v2, Lcc/j;

    iget-object v0, v0, Lsh/p3;->q:Lsh/k3;

    iget-object v3, v0, Lsh/k3;->f:Ljava/lang/Object;

    iget v0, v0, Lsh/k3;->g:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmh/p;

    if-eqz v0, :cond_63

    invoke-virtual {v0, v2, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    :cond_63
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_66
    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    check-cast v0, Landroid/app/Activity;

    iget-object v1, p0, Lah/x0;->c:Ljava/lang/Object;

    check-cast v1, Ljh/j;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    const/16 v3, 0x10

    invoke-static {v2, v0, v1, v3}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_7d
    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    check-cast v0, Loh/b0;

    iget-object v2, p0, Lah/x0;->c:Ljava/lang/Object;

    check-cast v2, Landroid/app/Activity;

    new-instance v3, Loh/b0;

    iget-object v0, v0, Loh/b0;->e:Lpc/a;

    invoke-direct {v3, v0, v1, v1}, Loh/b0;-><init>(Lpc/a;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v3, v2}, Loh/b0;->q(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_92
    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    check-cast v0, Lkg/z0;

    iget-object v2, p0, Lah/x0;->c:Ljava/lang/Object;

    check-cast v2, Lstudio/scillarium/ottnavigator/c;

    sget-object v3, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_a6
    iget-object v0, p0, Lah/x0;->b:Ljava/lang/Object;

    check-cast v0, Lng/h;

    iget-object v1, p0, Lah/x0;->c:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    sget-object v2, Lnh/a0;->a:Ljava/util/ArrayList;

    if-eqz v0, :cond_db

    iget-object v0, v0, Lng/h;->k:Lfg/c;

    if-nez v0, :cond_b7

    goto :goto_db

    :cond_b7
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    new-instance v1, Lnh/a0$a;

    invoke-direct {v1, v0, v3, v4}, Lnh/a0$a;-><init>(Lfg/c;J)V

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lnh/a0;->a:Ljava/util/ArrayList;

    const/16 v1, 0x9

    invoke-static {v0, v1}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    sput-object v2, Lnh/a0;->a:Ljava/util/ArrayList;

    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_db
    :goto_db
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_a6
        :pswitch_92
        :pswitch_7d
        :pswitch_66
        :pswitch_46
    .end packed-switch
.end method

###### Class wh.u0 (wh.u0)
.class public final synthetic Lwh/u0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Lkotlin/jvm/internal/y;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/y;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lwh/u0;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lwh/u0;->b:Landroid/util/JsonReader;

    iput-object p3, p0, Lwh/u0;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lwh/u0;->d:Lkotlin/jvm/internal/y;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x7a00000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xd1b

    iget-object v3, p0, Lwh/u0;->b:Landroid/util/JsonReader;

    if-eq v0, v1, :cond_57

    const v1, 0x337a8b

    if-eq v0, v1, :cond_3a

    const v1, 0x36ebbd

    if-eq v0, v1, :cond_21

    goto :goto_66

    :cond_21
    const-wide v0, 0x8900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    goto :goto_66

    :cond_31
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iget-object v0, p0, Lwh/u0;->d:Lkotlin/jvm/internal/y;

    iput p1, v0, Lkotlin/jvm/internal/y;->a:I

    goto :goto_84

    :cond_3a
    const-wide v0, 0x8100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4a

    goto :goto_66

    :cond_4a
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lwh/u0;->c:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_84

    :cond_57
    const-wide v0, 0x8600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_74

    :goto_66
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x9e00000000L

    invoke-static {v0, v1}, Lxa/j;->a(J)V

    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_84

    :cond_74
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v0, 0x8e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lwh/u0;->a:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :goto_84
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
