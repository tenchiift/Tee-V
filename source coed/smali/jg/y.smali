###### Class jg.y (jg.y)
.class public final synthetic Ljg/y;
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

    iput p5, p0, Ljg/y;->a:I

    iput-object p1, p0, Ljg/y;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljg/y;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljg/y;->d:Ljava/lang/Object;

    iput-object p4, p0, Ljg/y;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 28

    move-object/from16 v0, p0

    iget v1, v0, Ljg/y;->a:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    iget-object v4, v0, Ljg/y;->e:Ljava/lang/Object;

    iget-object v5, v0, Ljg/y;->d:Ljava/lang/Object;

    iget-object v6, v0, Ljg/y;->c:Ljava/lang/Object;

    iget-object v7, v0, Ljg/y;->b:Ljava/lang/Object;

    const/4 v8, 0x1

    packed-switch v1, :pswitch_data_188

    move-object v10, v7

    check-cast v10, Landroid/app/Activity;

    move-object v11, v6

    check-cast v11, Lng/c;

    move-object v12, v5

    check-cast v12, Lpc/a;

    move-object v13, v4

    check-cast v13, Lpc/l;

    new-instance v9, Loh/c;

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v14}, Loh/c;-><init>(Landroid/app/Activity;Ljava/io/Serializable;Lpc/a;Ljava/lang/Object;I)V

    sget-object v1, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v1, v8}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_59

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-eqz v1, :cond_59

    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-static {v2}, Lah/x3;->c(I)Z

    move-result v1

    if-eqz v1, :cond_59

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v1, Lng/a;

    invoke-direct {v1, v9, v8}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v10, v2, v8, v1}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_5c

    :cond_59
    invoke-virtual {v9}, Loh/c;->invoke()Ljava/lang/Object;

    :goto_5c
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_5f
    check-cast v7, Lkg/i3;

    check-cast v6, Ljava/lang/String;

    check-cast v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    check-cast v4, Ljava/lang/String;

    if-nez v5, :cond_6e

    new-instance v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    invoke-direct {v5, v4, v3, v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    :cond_6e
    new-instance v9, Lsh/h;

    new-instance v1, Lah/i4;

    const/4 v3, 0x6

    invoke-direct {v1, v7, v3}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x4

    invoke-direct {v9, v6, v1, v3}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v4, 0x7f130154

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    new-instance v15, Lgg/a;

    const/16 v1, 0x4a

    invoke-direct {v15, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lah/b5;

    invoke-direct {v1, v3, v5, v7}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xffde

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v1

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130424

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget-object v1, v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v1, Lah/t2;

    invoke-direct {v1, v2, v5, v7}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v26, 0xfbfe

    const/4 v15, 0x0

    move-object/from16 v25, v1

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f130423

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget-object v1, v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v1, Lah/l4;

    invoke-direct {v1, v8, v5, v7}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v25, v1

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v1, 0x7f13047b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Lsh/h;->i(Ljava/lang/String;)V

    new-instance v1, Luc/f;

    const/16 v2, 0xa

    invoke-direct {v1, v8, v2, v8}, Luc/d;-><init>(III)V

    invoke-virtual {v1}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_110
    move-object v2, v1

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_157

    move-object v2, v1

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    iget-object v3, v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    if-nez v3, :cond_127

    goto :goto_12f

    :cond_127
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v3, v2, :cond_12f

    const/4 v3, 0x1

    goto :goto_130

    :cond_12f
    :goto_12f
    const/4 v3, 0x0

    :goto_130
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v3, Lkg/h3;

    invoke-direct {v3, v5, v2, v7}, Lkg/h3;-><init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;ILkg/i3;)V

    const v26, 0xfbfe

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_110

    :cond_157
    iget-object v1, v7, Lkg/i3;->a:Landroid/app/Activity;

    invoke-virtual {v9, v1}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15f
    check-cast v7, Lstudio/scillarium/ottnavigator/c$c;

    check-cast v6, Lstudio/scillarium/ottnavigator/c$a;

    check-cast v5, Lstudio/scillarium/ottnavigator/c$b;

    check-cast v4, Landroidx/fragment/app/FragmentActivity;

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v7, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    if-eqz v1, :cond_175

    invoke-virtual {v1}, Landroid/view/View;->isInTouchMode()Z

    move-result v1

    if-ne v1, v8, :cond_175

    sput-boolean v8, Lvh/m1;->e:Z

    :cond_175
    iget-object v1, v6, Lstudio/scillarium/ottnavigator/c$a;->a:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c;->j0:Ljava/util/EnumMap;

    invoke-virtual {v1, v5}, Ljava/util/EnumMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lpc/l;

    if-eqz v1, :cond_186

    invoke-interface {v1, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcc/r;->a:Lcc/r;

    :cond_186
    return-object v3

    nop

    :pswitch_data_188
    .packed-switch 0x0
        :pswitch_15f
        :pswitch_5f
    .end packed-switch
.end method

###### Class kg.h3 (kg.h3)
.class public final synthetic Lkg/h3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

.field public final synthetic b:I

.field public final synthetic c:Lkg/i3;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;ILkg/i3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/h3;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    iput p2, p0, Lkg/h3;->b:I

    iput-object p3, p0, Lkg/h3;->c:Lkg/i3;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lkg/h3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lkg/h3;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    iput-object v0, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    iget-object v0, p0, Lkg/h3;->c:Lkg/i3;

    invoke-virtual {v0, v1}, Lkg/i3;->b(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;)V

    invoke-virtual {v0}, Lkg/i3;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
