###### Class sh.p (sh.p)
.class public final Lsh/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Lfg/c;

.field public final synthetic e:Lpc/p;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Landroid/app/Activity;Lpc/a;Lfg/c;Lpc/p;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/p;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Lsh/p;->b:Landroid/app/Activity;

    iput-object p3, p0, Lsh/p;->c:Lpc/a;

    iput-object p4, p0, Lsh/p;->d:Lfg/c;

    iput-object p5, p0, Lsh/p;->e:Lpc/p;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    const-string v0, "\n"

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, v1, Lsh/p;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2a

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v1, Lsh/p;->b:Landroid/app/Activity;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1301ef

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget-object v0, v1, Lsh/p;->c:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :catch_27
    move-exception v0

    goto/16 :goto_f1

    :cond_2a
    new-instance v3, Lsh/h;

    iget-object v4, v1, Lsh/p;->d:Lfg/c;

    invoke-virtual {v4}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x6

    invoke-direct {v3, v4, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v4, v1, Lsh/p;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_3d
    if-ge v6, v5, :cond_eb

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v21, v6, 0x1

    check-cast v7, Lng/h;

    sget-object v6, Lah/e2;->a:Lah/e2;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v6, Lah/e2;->e:Lah/i0;

    iget-object v8, v7, Lng/h;->a:Ljava/lang/String;

    invoke-static {v6, v8}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v6

    if-nez v6, :cond_59

    move/from16 v6, v21

    goto :goto_3d

    :cond_59
    move-object v8, v4

    invoke-virtual {v7}, Lng/h;->r()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v10

    invoke-static {v10, v11}, Lvh/j1;->c(J)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v11

    sget-boolean v13, Lvh/j1;->a:Z

    invoke-static {v11, v12, v13}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7}, Lng/h;->v()J

    move-result-wide v12

    sget-boolean v14, Lvh/j1;->a:Z

    invoke-static {v12, v13, v14}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7}, Lng/h;->u()J

    move-result-wide v13

    iget-object v15, v1, Lsh/p;->b:Landroid/app/Activity;

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-static {v13, v14, v15}, Lvh/j1;->d(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "-"

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "  "

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lsh/q;

    iget-object v11, v1, Lsh/p;->e:Lpc/p;

    invoke-direct {v10, v11, v7, v6}, Lsh/q;-><init>(Lpc/p;Lng/h;Lng/e;)V

    const v20, 0xfffc

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v11, v8

    const/4 v8, 0x0

    move v12, v5

    move-object v5, v9

    const/4 v9, 0x0

    move-object/from16 v19, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move v14, v12

    const/4 v12, 0x0

    move-object v15, v13

    const/4 v13, 0x0

    move/from16 v16, v14

    const/4 v14, 0x0

    move-object/from16 v17, v15

    const/4 v15, 0x0

    move/from16 v18, v16

    const/16 v16, 0x0

    move-object/from16 v22, v17

    const/16 v17, 0x0

    move/from16 v23, v18

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move/from16 v6, v21

    move-object/from16 v4, v22

    move/from16 v5, v23

    goto/16 :goto_3d

    :cond_eb
    iget-object v0, v1, Lsh/p;->b:Landroid/app/Activity;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_f0
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_f0} :catch_27

    return-void

    :goto_f1
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
