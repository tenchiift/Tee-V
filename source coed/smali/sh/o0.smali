###### Class sh.o0 (sh.o0)
.class public final Lsh/o0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lnh/u;

.field public final b:I

.field public final c:Lng/c;

.field public final d:Lng/c;

.field public final e:Lng/e;


# direct methods
.method public constructor <init>(Lnh/u;ILng/c;Lng/e;I)V
    .registers 9

    and-int/lit8 v0, p5, 0x2

    if-eqz v0, :cond_5

    const/4 p2, 0x1

    :cond_5
    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    iget-object v0, p1, Lnh/u;->e:Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/Bread;->G()Lng/c;

    move-result-object v0

    goto :goto_14

    :cond_13
    move-object v0, v1

    :goto_14
    and-int/lit8 v2, p5, 0x8

    if-eqz v2, :cond_19

    move-object p3, v0

    :cond_19
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_1e

    move-object p4, v1

    :cond_1e
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o0;->a:Lnh/u;

    iput p2, p0, Lsh/o0;->b:I

    iput-object v0, p0, Lsh/o0;->c:Lng/c;

    iput-object p3, p0, Lsh/o0;->d:Lng/c;

    iput-object p4, p0, Lsh/o0;->e:Lng/e;

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;)V
    .registers 15

    sget-object v0, Lkg/g3;->y3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    sget-object v0, Lkg/f3;->S:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    const/4 v3, 0x0

    if-eqz v0, :cond_32

    sget-object v4, Lag/g0;->c:Lcc/n;

    iget-object v4, p0, Lsh/o0;->a:Lnh/u;

    iget-object v4, v4, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v4, :cond_25

    invoke-virtual {v4, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_25
    iget-object v2, p0, Lsh/o0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v2, :cond_2e

    goto :goto_2f

    :cond_2e
    move-object v2, v3

    :goto_2f
    invoke-virtual {v2, v1}, Log/i0;->z(Z)V

    :cond_32
    new-instance v4, Lsh/c4;

    iget-object v2, p0, Lsh/o0;->d:Lng/c;

    if-nez v2, :cond_44

    iget-object v2, p0, Lsh/o0;->e:Lng/e;

    if-eqz v2, :cond_3f

    iget-object v2, v2, Lng/e;->f:Lng/c;

    goto :goto_40

    :cond_3f
    move-object v2, v3

    :goto_40
    if-nez v2, :cond_44

    iget-object v2, p0, Lsh/o0;->c:Lng/c;

    :cond_44
    move-object v5, v2

    iget-object v2, p0, Lsh/o0;->e:Lng/e;

    if-nez v2, :cond_54

    iget v6, p0, Lsh/o0;->b:I

    if-ne v6, v1, :cond_4f

    :goto_4d
    move-object v6, v3

    goto :goto_55

    :cond_4f
    iget-object v3, p0, Lsh/o0;->a:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    goto :goto_4d

    :cond_54
    move-object v6, v2

    :goto_55
    iget v3, p0, Lsh/o0;->b:I

    if-ne v3, v1, :cond_61

    if-nez v2, :cond_5f

    iget-object v2, p0, Lsh/o0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->b:Lng/e;

    :cond_5f
    :goto_5f
    move-object v7, v2

    goto :goto_7b

    :cond_61
    iget-object v2, p0, Lsh/o0;->a:Lnh/u;

    iget-object v2, v2, Lnh/u;->d:Lng/h;

    if-nez v2, :cond_5f

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lah/e2;->e:Lah/i0;

    iget-object v2, p0, Lsh/o0;->a:Lnh/u;

    iget-object v8, v2, Lnh/u;->b:Lng/e;

    const-wide/16 v10, 0x0

    const/4 v12, 0x6

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Lah/i0;->u(Lah/i0;Lng/e;ZJI)Lng/h;

    move-result-object v2

    goto :goto_5f

    :goto_7b
    new-instance v8, Lsh/l0;

    invoke-direct {v8, v0, p0}, Lsh/l0;-><init>(ZLsh/o0;)V

    new-instance v9, Lsh/m0;

    invoke-direct {v9, v0, p0}, Lsh/m0;-><init>(ZLsh/o0;)V

    new-instance v10, Lsh/n0;

    invoke-direct {v10, v0, p0}, Lsh/n0;-><init>(ZLsh/o0;)V

    xor-int/lit8 v11, v0, 0x1

    const/4 v12, 0x4

    invoke-direct/range {v4 .. v12}, Lsh/c4;-><init>(Lng/c;Lng/e;Ljava/lang/Object;Lpc/p;Lpc/q;Lsh/n0;ZI)V

    invoke-virtual {v4, p1}, Lsh/c4;->m(Landroid/app/Activity;)V

    return-void
.end method

###### Class sh.l0 (sh.l0)
.class public final synthetic Lsh/l0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lsh/o0;


# direct methods
.method public synthetic constructor <init>(ZLsh/o0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lsh/l0;->a:Z

    iput-object p2, p0, Lsh/l0;->b:Lsh/o0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 30

    move-object/from16 v0, p0

    iget-object v1, v0, Lsh/l0;->b:Lsh/o0;

    iget-object v2, v1, Lsh/o0;->a:Lnh/u;

    move-object/from16 v3, p1

    check-cast v3, Lng/c;

    move-object/from16 v7, p2

    check-cast v7, Lng/e;

    iget-boolean v4, v0, Lsh/l0;->a:Z

    if-eqz v4, :cond_1d

    iget-object v4, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v4, :cond_1d

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_1d
    invoke-virtual {v2}, Lnh/u;->g()Z

    move-result v4

    move v5, v4

    iget-object v4, v2, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-eqz v5, :cond_31

    iget-object v5, v2, Lnh/u;->b:Lng/e;

    invoke-virtual {v5, v7}, Lng/e;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_31

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :cond_31
    const-string v5, "live_channel"

    iget-object v6, v7, Lng/e;->c:Ljava/lang/String;

    invoke-static {v5, v6}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v5, v4, Lstudio/scillarium/ottnavigator/PlayerActivity;->A:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Llh/v;

    invoke-virtual {v6}, Llh/v;->c()Z

    move-result v6

    const/4 v8, 0x0

    if-eqz v6, :cond_d2

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    new-instance v9, Lsh/h;

    iget-object v6, v7, Lng/e;->c:Ljava/lang/String;

    const/4 v10, 0x6

    invoke-direct {v9, v6, v8, v10}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v8, 0x7f13041d

    invoke-virtual {v6, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v2, v2, Lnh/u;->b:Lng/e;

    iget-object v11, v2, Lng/e;->c:Ljava/lang/String;

    new-instance v2, Lkg/q0;

    const/4 v8, 0x4

    invoke-direct {v2, v1, v7, v3, v8}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v26, 0xfffc

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v2

    move-object v10, v6

    const/4 v2, 0x6

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f130410

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Llh/v;

    invoke-virtual {v3}, Llh/v;->b()Lng/e;

    move-result-object v3

    if-eqz v3, :cond_a8

    iget-object v3, v3, Lng/e;->c:Ljava/lang/String;

    if-nez v3, :cond_a6

    goto :goto_a8

    :cond_a6
    :goto_a6
    move-object v11, v3

    goto :goto_ab

    :cond_a8
    :goto_a8
    const-string v3, ""

    goto :goto_a6

    :goto_ab
    new-instance v3, Llh/r;

    invoke-direct {v3, v2, v1, v7}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xfffc

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v9, v4}, Lsh/h;->g(Landroid/app/Activity;)V

    goto :goto_f8

    :cond_d2
    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Lstudio/scillarium/ottnavigator/PlayerActivity;->w(Z)V

    if-nez v3, :cond_da

    iget-object v3, v7, Lng/e;->f:Lng/c;

    :cond_da
    move-object v1, v8

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v3, :cond_e2

    iget-object v1, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_e8

    :cond_e2
    iget-object v2, v7, Lng/e;->f:Lng/c;

    if-eqz v2, :cond_e8

    iget-object v1, v2, Lng/c;->c:Ljava/lang/String;

    :cond_e8
    :goto_e8
    iget-object v2, v7, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v1, v2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v13, 0x70

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v4 .. v13}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    :goto_f8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class sh.m0 (sh.m0)
.class public final synthetic Lsh/m0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/q;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lsh/o0;


# direct methods
.method public synthetic constructor <init>(ZLsh/o0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lsh/m0;->a:Z

    iput-object p2, p0, Lsh/m0;->b:Lsh/o0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    iget-object v0, p0, Lsh/m0;->b:Lsh/o0;

    iget-object v0, v0, Lsh/o0;->a:Lnh/u;

    check-cast p1, Lng/c;

    move-object v4, p2

    check-cast v4, Lng/e;

    move-object v3, p3

    check-cast v3, Lng/h;

    iget-boolean p2, p0, Lsh/m0;->a:Z

    if-eqz p2, :cond_1b

    iget-object p2, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object p2, p2, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz p2, :cond_1b

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    :cond_1b
    const-string p2, "archive_channel"

    iget-object p3, v4, Lng/e;->c:Ljava/lang/String;

    invoke-static {p2, p3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "archive_show"

    invoke-virtual {v3}, Lng/h;->k()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Log/b0;->m(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    if-nez p1, :cond_31

    iget-object p1, v4, Lng/e;->f:Lng/c;

    :cond_31
    new-instance v5, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz p1, :cond_38

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_40

    :cond_38
    iget-object p1, v4, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_3f

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_40

    :cond_3f
    const/4 p1, 0x0

    :goto_40
    iget-object p2, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v5, p1, p2}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/16 v10, 0x70

    const/4 v2, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v10}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method

###### Class sh.n0 (sh.n0)
.class public final synthetic Lsh/n0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Z

.field public final synthetic b:Lsh/o0;


# direct methods
.method public synthetic constructor <init>(ZLsh/o0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lsh/n0;->a:Z

    iput-object p2, p0, Lsh/n0;->b:Lsh/o0;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget-boolean v0, p0, Lsh/n0;->a:Z

    iget-object v1, p0, Lsh/n0;->b:Lsh/o0;

    if-eqz v0, :cond_23

    sget-object v0, Lag/g0;->c:Lcc/n;

    iget-object v0, v1, Lsh/o0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->w:Landroid/view/View;

    if-eqz v0, :cond_15

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    iget-object v0, v1, Lsh/o0;->a:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->s:Log/i0;

    if-eqz v0, :cond_1e

    goto :goto_1f

    :cond_1e
    const/4 v0, 0x0

    :goto_1f
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Log/i0;->z(Z)V

    :cond_23
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
