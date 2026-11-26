###### Class sh.c4 (sh.c4)
.class public final Lsh/c4;
.super Lsh/d;


# instance fields
.field public final e:Lng/c;

.field public final f:Lng/e;

.field public final g:Ljava/lang/Object;

.field public final h:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Lng/c;",
            "Lng/e;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lpc/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/q<",
            "Lng/c;",
            "Lng/e;",
            "Lng/h;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Z

.field public l:Z


# direct methods
.method public constructor <init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V
    .registers 11

    and-int/lit8 v0, p8, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_b

    move-object p2, v1

    :cond_b
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_14

    if-nez p2, :cond_13

    move-object p3, p1

    goto :goto_14

    :cond_13
    move-object p3, p2

    :cond_14
    :goto_14
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_19

    move-object p5, v1

    :cond_19
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_1e

    move-object p6, v1

    :cond_1e
    and-int/lit16 p8, p8, 0x80

    if-eqz p8, :cond_23

    const/4 p7, 0x1

    :cond_23
    const/16 p8, 0xe

    invoke-direct {p0, p8}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/c4;->e:Lng/c;

    iput-object p2, p0, Lsh/c4;->f:Lng/e;

    iput-object p3, p0, Lsh/c4;->g:Ljava/lang/Object;

    iput-object p4, p0, Lsh/c4;->h:Lpc/p;

    iput-object p5, p0, Lsh/c4;->i:Lpc/q;

    iput-object p6, p0, Lsh/c4;->j:Lpc/a;

    iput-boolean p7, p0, Lsh/c4;->k:Z

    return-void
.end method


# virtual methods
.method public final f(Lkg/e3;)Z
    .registers 4

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_17

    const/4 v1, 0x2

    if-eq p1, v1, :cond_17

    const/4 v1, 0x3

    if-eq p1, v1, :cond_17

    const/16 v1, 0x1b

    if-eq p1, v1, :cond_17

    const/16 v1, 0x2a

    if-eq p1, v1, :cond_17

    const/4 p1, 0x0

    return p1

    :cond_17
    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d0183

    return v0
.end method

.method public final i()V
    .registers 2

    iget-boolean v0, p0, Lsh/c4;->l:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lsh/c4;->j:Lpc/a;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_b
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 15

    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    const v2, 0x7f0a0ba4

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    const-string v0, "player"

    const-string v2, "select"

    invoke-static {v0, v2}, Log/b0;->k(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_20

    goto :goto_21

    :cond_20
    move-object v0, v1

    :goto_21
    invoke-virtual {v0}, Lsh/w4;->show()V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_29

    goto :goto_2a

    :cond_29
    move-object v0, v1

    :goto_2a
    const v2, 0x7f0a0a25

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_3c

    new-instance v3, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;

    const/4 v5, 0x5

    invoke-direct {v3, p0, v5}, Lcom/applovin/impl/mediation/debugger/ui/testmode/c;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3c
    invoke-static {v1}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_52

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_47

    move-object v1, v0

    :cond_47
    invoke-virtual {v1, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_52

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_52
    new-instance v2, Lsh/p3;

    new-instance v9, Lah/g1;

    const/4 v0, 0x1

    invoke-direct {v9, p0, v0}, Lah/g1;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lsh/b4;

    invoke-direct {v10, p0}, Lsh/b4;-><init>(Lsh/c4;)V

    new-instance v11, Lah/v2;

    const/16 v0, 0xc

    invoke-direct {v11, p0, v0}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const/4 v5, 0x1

    iget-object v6, p0, Lsh/c4;->e:Lng/c;

    iget-object v7, p0, Lsh/c4;->f:Lng/e;

    iget-object v8, p0, Lsh/c4;->g:Ljava/lang/Object;

    iget-boolean v12, p0, Lsh/c4;->k:Z

    move-object v3, p1

    invoke-direct/range {v2 .. v12}, Lsh/p3;-><init>(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;ZLng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/r;Lah/v2;Z)V

    return-void
.end method

###### Class sh.b4 (sh.b4)
.class public final synthetic Lsh/b4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/r;


# instance fields
.field public final synthetic a:Lsh/c4;


# direct methods
.method public synthetic constructor <init>(Lsh/c4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b4;->a:Lsh/c4;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    check-cast p3, Lng/h;

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p4, p0, Lsh/b4;->a:Lsh/c4;

    iget-object v0, p4, Lsh/c4;->i:Lpc/q;

    if-nez v0, :cond_14

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_14
    const/4 v1, 0x1

    iput-boolean v1, p4, Lsh/c4;->l:Z

    iget-object p4, p4, Lsh/d;->b:Lsh/w4;

    if-eqz p4, :cond_1c

    goto :goto_1d

    :cond_1c
    const/4 p4, 0x0

    :goto_1d
    invoke-virtual {p4}, Landroid/app/Dialog;->dismiss()V

    invoke-interface {v0, p1, p2, p3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
