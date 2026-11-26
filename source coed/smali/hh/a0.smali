###### Class hh.a0 (hh.a0)
.class public final synthetic Lhh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lhh/a0;->a:I

    iput-object p1, p0, Lhh/a0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lhh/a0;->a:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_5c

    iget-object v0, p0, Lhh/a0;->b:Ljava/lang/Object;

    check-cast v0, Lah/a1;

    check-cast p1, Ljava/lang/String;

    sget-object v1, Lwh/a;->a:Lwh/t0;

    invoke-static {p1}, Lwh/t0$c;->a(Ljava/lang/String;)Lwh/t0;

    move-result-object p1

    invoke-static {p1}, Lwh/a;->d(Lwh/t0;)V

    invoke-virtual {v0}, Lah/a1;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1c
    iget-object v0, p0, Lhh/a0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/r2;

    iget-object v0, v0, Lsh/r2;->h:Lsh/r2$c;

    iget-object v0, v0, Lsh/r2$c;->h:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v0, :cond_2b

    const/16 v1, 0xe

    invoke-static {v0, p1, v2, v1}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->b(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;Ljava/lang/Object;Lpc/a;I)V

    :cond_2b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2e
    iget-object v0, p0, Lhh/a0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/q1;

    check-cast p1, Log/i0;

    iget-object p1, v0, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz p1, :cond_3d

    move-object v2, p1

    :cond_3d
    invoke-virtual {v2, v1}, Log/i0;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_43
    iget-object v0, p0, Lhh/a0;->b:Ljava/lang/Object;

    check-cast v0, Lsh/a;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lsh/a;->p(Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_4f
    iget-object v0, p0, Lhh/a0;->b:Ljava/lang/Object;

    check-cast v0, Lag/a0;

    check-cast p1, Lfg/c;

    if-eqz v0, :cond_5b

    invoke-static {p1, v2, v0, v1}, Lfg/c;->b(Lfg/c;Ljava/lang/String;Lag/a0;I)Lfg/c;

    move-result-object p1

    :cond_5b
    return-object p1

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_4f
        :pswitch_43
        :pswitch_2e
        :pswitch_1c
    .end packed-switch
.end method
