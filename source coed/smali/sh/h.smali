###### Class sh.h (sh.h)
.class public final Lsh/h;
.super Ljava/lang/Object;


# instance fields
.field public a:Ljava/lang/String;

.field public b:Z

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lsh/h$c;",
            ">;"
        }
    .end annotation
.end field

.field public d:Lsh/h4;

.field public final e:Ljava/util/ArrayList;

.field public f:Ljava/lang/String;

.field public g:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Lsh/h$c;",
            ">;"
        }
    .end annotation
.end field

.field public h:Landroid/app/Activity;

.field public final i:Lcc/n;

.field public final j:Lvh/m1$a;

.field public k:Lcc/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcc/j<",
            "Lgg/a;",
            "+",
            "Lpc/a<",
            "Lcc/r;",
            ">;>;"
        }
    .end annotation
.end field

.field public l:J

.field public m:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public n:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public o:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public p:Lsh/h$f;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-direct {p0, v0, v0, v1}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lpc/a;I)V
    .registers 6

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p3, 0x2

    if-eqz v0, :cond_b

    move-object p2, v1

    :cond_b
    and-int/lit8 p3, p3, 0x4

    if-eqz p3, :cond_11

    const/4 p3, 0x0

    goto :goto_12

    :cond_11
    const/4 p3, 0x1

    :goto_12
    invoke-direct {p0, p1, p3, p2}, Lsh/h;-><init>(Ljava/lang/String;ZLpc/a;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ZLpc/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lsh/h;->b:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lsh/h;->c:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lsh/h;->e:Ljava/util/ArrayList;

    const-string p1, " "

    iput-object p1, p0, Lsh/h;->f:Ljava/lang/String;

    new-instance p1, Lah/p1;

    const/16 p2, 0xc

    invoke-direct {p1, p0, p2}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/h;->i:Lcc/n;

    new-instance p1, Lvh/m1$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h;->j:Lvh/m1$a;

    iput-object p3, p0, Lsh/h;->m:Lpc/a;

    return-void
.end method

.method public static final a(Lsh/h;Landroid/app/Activity;Lsh/h$c;)V
    .registers 6

    iget-boolean v0, p2, Lsh/h$c;->q:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    goto :goto_c

    :cond_6
    iget-object v0, p2, Lsh/h$c;->g:Lpc/l;

    if-eqz v0, :cond_b

    goto :goto_c

    :cond_b
    const/4 v1, 0x1

    :goto_c
    if-eqz v1, :cond_11

    invoke-virtual {p0}, Lsh/h;->f()V

    :cond_11
    iget-boolean p0, p2, Lsh/h$c;->e:Z

    if-eqz p0, :cond_3c

    const-wide v0, 0x180a00000000L

    sget-object p0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p0, Lkg/v0;->d:Lwh/n0;

    if-eqz p0, :cond_27

    invoke-virtual {p0, p1}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_27
    sget-object p0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object p0

    invoke-virtual {p0}, Ldh/j;->b()I

    sget-object p0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean p0, Lvh/m1;->a:Z

    const p0, 0x7f1301de

    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_3c
    if-eqz v1, :cond_6c

    sget-object p0, Lag/g0;->c:Lcc/n;

    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide p0

    new-instance v0, Lsh/k;

    invoke-direct {v0, p2}, Lsh/k;-><init>(Lsh/h$c;)V

    const-wide/16 v1, 0x0

    cmp-long p2, p0, v1

    if-gtz p2, :cond_60

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_60
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/Handler;

    invoke-virtual {p2, v0, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_6c
    iget-object p0, p2, Lsh/h$c;->f:Lo7/t;

    if-eqz p0, :cond_73

    invoke-virtual {p0}, Lo7/t;->c()V

    :cond_73
    return-void
.end method

.method public static d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V
    .registers 35

    move/from16 v0, p17

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    and-int/lit8 v2, v0, 0x2

    if-eqz v2, :cond_a

    const/4 v2, 0x0

    goto :goto_c

    :cond_a
    move-object/from16 v2, p2

    :goto_c
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_12

    const/4 v4, 0x0

    goto :goto_14

    :cond_12
    move-object/from16 v4, p3

    :goto_14
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_1a

    const/4 v5, 0x0

    goto :goto_1c

    :cond_1a
    move/from16 v5, p4

    :goto_1c
    and-int/lit8 v7, v0, 0x10

    if-eqz v7, :cond_22

    const/4 v7, 0x0

    goto :goto_24

    :cond_22
    move/from16 v7, p5

    :goto_24
    and-int/lit8 v8, v0, 0x20

    if-eqz v8, :cond_2a

    const/4 v8, 0x0

    goto :goto_2c

    :cond_2a
    move-object/from16 v8, p6

    :goto_2c
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_32

    const/4 v9, 0x0

    goto :goto_34

    :cond_32
    move-object/from16 v9, p7

    :goto_34
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_3a

    const/4 v10, 0x0

    goto :goto_3c

    :cond_3a
    move-object/from16 v10, p8

    :goto_3c
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_42

    const/4 v11, 0x0

    goto :goto_44

    :cond_42
    move-object/from16 v11, p9

    :goto_44
    and-int/lit16 v12, v0, 0x200

    if-eqz v12, :cond_4a

    const/4 v12, 0x0

    goto :goto_4c

    :cond_4a
    move-object/from16 v12, p10

    :goto_4c
    and-int/lit16 v13, v0, 0x400

    if-eqz v13, :cond_52

    const/4 v13, 0x0

    goto :goto_54

    :cond_52
    move-object/from16 v13, p11

    :goto_54
    and-int/lit16 v14, v0, 0x800

    if-eqz v14, :cond_5a

    const/4 v14, 0x0

    goto :goto_5c

    :cond_5a
    move/from16 v14, p12

    :goto_5c
    and-int/lit16 v15, v0, 0x1000

    if-eqz v15, :cond_62

    const/4 v15, 0x0

    goto :goto_64

    :cond_62
    move-object/from16 v15, p13

    :goto_64
    and-int/lit16 v3, v0, 0x2000

    if-eqz v3, :cond_69

    const/4 v1, 0x0

    :cond_69
    and-int/lit16 v3, v0, 0x4000

    if-eqz v3, :cond_6f

    const/4 v3, 0x0

    goto :goto_71

    :cond_6f
    move-object/from16 v3, p14

    :goto_71
    const v16, 0x8000

    and-int v0, v0, v16

    if-eqz v0, :cond_7a

    const/4 v0, 0x1

    goto :goto_7c

    :cond_7a
    move/from16 v0, p15

    :goto_7c
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_83

    sget-boolean v16, Lkg/a;->a:Z

    :cond_83
    new-instance v6, Lsh/h$c;

    invoke-direct {v6}, Lsh/h$c;-><init>()V

    move-object/from16 p4, v1

    move-object/from16 v1, p1

    iput-object v1, v6, Lsh/h$c;->b:Ljava/lang/CharSequence;

    iput-object v2, v6, Lsh/h$c;->d:Ljava/lang/CharSequence;

    new-instance v1, Lo7/t;

    move-object/from16 v2, p16

    invoke-direct {v1, v2}, Lo7/t;-><init>(Ljava/lang/Object;)V

    iput-object v1, v6, Lsh/h$c;->f:Lo7/t;

    iput-object v4, v6, Lsh/h$c;->g:Lpc/l;

    iput-boolean v5, v6, Lsh/h$c;->h:Z

    iput-object v8, v6, Lsh/h$c;->c:Lgg/a;

    if-nez v13, :cond_a3

    const/4 v1, 0x1

    goto :goto_b4

    :cond_a3
    const/4 v1, 0x1

    iput-boolean v1, v6, Lsh/h$c;->i:Z

    sget-boolean v2, Lvh/m1;->a:Z

    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    invoke-static {v2}, Lvh/m1;->h(Z)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    :goto_b4
    iput-object v9, v6, Lsh/h$c;->j:Ljava/lang/Integer;

    iput-object v10, v6, Lsh/h$c;->k:Lgg/a;

    iput-object v11, v6, Lsh/h$c;->l:Ljava/lang/Integer;

    iput-object v12, v6, Lsh/h$c;->m:Ljava/lang/Integer;

    iput-boolean v14, v6, Lsh/h$c;->n:Z

    iput-object v15, v6, Lsh/h$c;->p:Lpc/a;

    if-eqz p4, :cond_c7

    invoke-virtual/range {p4 .. p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_d7

    :cond_c7
    if-eqz v7, :cond_d6

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-nez v2, :cond_d6

    goto :goto_d7

    :cond_d6
    const/4 v1, 0x0

    :goto_d7
    iput-boolean v1, v6, Lsh/h$c;->e:Z

    iput-object v3, v6, Lsh/h$c;->o:Lag/a0;

    iput-boolean v0, v6, Lsh/h$c;->q:Z

    move-object/from16 v0, p0

    iget-object v0, v0, Lsh/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V
    .registers 6

    and-int/lit8 v0, p3, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_b

    move-object p2, v1

    :cond_b
    iget-object p0, p0, Lsh/h;->e:Ljava/util/ArrayList;

    if-eqz p1, :cond_13

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_13
    if-eqz p2, :cond_2b

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-nez p1, :cond_1e

    const-string p1, ""

    goto :goto_28

    :cond_1e
    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_28
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2b
    return-void
.end method


# virtual methods
.method public final b()V
    .registers 13

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    iput-wide v0, p0, Lsh/h;->l:J

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    const/4 v1, 0x0

    if-nez v0, :cond_11

    move-object v0, v1

    :cond_11
    iget-object v0, v0, Lsh/h$f;->a:Landroid/view/View;

    new-instance v2, Lsh/e;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lsh/e;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/h;->a:Ljava/lang/String;

    const/16 v2, 0x8

    if-eqz v0, :cond_37

    iget-object v4, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v4, :cond_27

    move-object v4, v1

    :cond_27
    iget-object v4, v4, Lsh/h$f;->b:Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_31

    move-object v0, v1

    :cond_31
    iget-object v0, v0, Lsh/h$f;->b:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_41

    :cond_37
    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_3c

    move-object v0, v1

    :cond_3c
    iget-object v0, v0, Lsh/h$f;->b:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_41
    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_46

    move-object v0, v1

    :cond_46
    iget-object v0, v0, Lsh/h$f;->c:Landroid/widget/TextView;

    iget-object v4, p0, Lsh/h;->e:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_52

    const/4 v5, 0x0

    goto :goto_54

    :cond_52
    const/16 v5, 0x8

    :goto_54
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_5c

    move-object v0, v1

    :cond_5c
    iget-object v0, v0, Lsh/h$f;->c:Landroid/widget/TextView;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    const/4 v11, 0x1

    if-eqz v5, :cond_69

    const-string v4, ""

    goto/16 :goto_fb

    :cond_69
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ne v5, v11, :cond_77

    invoke-static {v4}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/CharSequence;

    goto/16 :goto_fb

    :cond_77
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/16 v6, 0xa

    if-le v5, v6, :cond_8c

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const-string v5, "; "

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_fb

    :cond_8c
    sget-boolean v5, Lvh/m1;->a:Z

    iget-object v5, p0, Lsh/h;->h:Landroid/app/Activity;

    if-nez v5, :cond_93

    move-object v5, v1

    :cond_93
    invoke-static {v5}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v5

    if-eqz v5, :cond_a5

    iget-object v5, p0, Lsh/h;->f:Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_fb

    :cond_a5
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_ac

    goto :goto_cf

    :cond_ac
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :cond_b1
    if-ge v6, v5, :cond_cf

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/16 v8, 0x19

    if-le v7, v8, :cond_b1

    iget-object v5, p0, Lsh/h;->f:Ljava/lang/String;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_fb

    :cond_cf
    :goto_cf
    sget-boolean v5, Lvh/m1;->a:Z

    iget-object v5, p0, Lsh/h;->f:Ljava/lang/String;

    iget-object v6, p0, Lsh/h;->h:Landroid/app/Activity;

    if-nez v6, :cond_d8

    move-object v6, v1

    :cond_d8
    const v7, 0x7f04027c

    invoke-static {v7, v6}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v6

    iget-object v7, p0, Lsh/h;->h:Landroid/app/Activity;

    if-nez v7, :cond_e4

    move-object v7, v1

    :cond_e4
    const v8, 0x7f040086

    invoke-static {v8, v7}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v7

    const-wide v8, 0x3fe3333333333333L    # 0.6

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x90

    invoke-static/range {v4 .. v10}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object v4

    :goto_fb
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/h;->g:Lmh/p;

    if-nez v0, :cond_103

    move-object v0, v1

    :cond_103
    iget-object v4, p0, Lsh/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Lmh/p;->i(Ljava/util/List;)V

    iget-object v0, p0, Lsh/h;->g:Lmh/p;

    if-nez v0, :cond_10d

    move-object v0, v1

    :cond_10d
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :cond_112
    if-ge v6, v5, :cond_122

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    move-object v8, v7

    check-cast v8, Lsh/h$c;

    iget-boolean v8, v8, Lsh/h$c;->n:Z

    if-eqz v8, :cond_112

    goto :goto_123

    :cond_122
    move-object v7, v1

    :goto_123
    check-cast v7, Lsh/h$c;

    if-nez v7, :cond_12e

    invoke-static {v4}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lsh/h$c;

    :cond_12e
    invoke-virtual {v0, v7, v1}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v0, p0, Lsh/h;->a:Ljava/lang/String;

    if-nez v0, :cond_144

    iget-boolean v0, p0, Lsh/h;->b:Z

    if-eqz v0, :cond_144

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_13e

    move-object v0, v1

    :cond_13e
    iget-object v0, v0, Lsh/h$f;->e:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_16d

    :cond_144
    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_149

    move-object v0, v1

    :cond_149
    iget-object v0, v0, Lsh/h$f;->e:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_153

    move-object v0, v1

    :cond_153
    iget-object v0, v0, Lsh/h$f;->e:Landroid/view/View;

    new-instance v4, Loh/m2;

    const/4 v5, 0x2

    invoke-direct {v4, p0, v5}, Loh/m2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_163

    move-object v0, v1

    :cond_163
    iget-object v0, v0, Lsh/h$f;->e:Landroid/view/View;

    new-instance v4, Loh/w2;

    invoke-direct {v4, p0, v11}, Loh/w2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :goto_16d
    iget-object v0, p0, Lsh/h;->p:Lsh/h$f;

    if-nez v0, :cond_172

    goto :goto_173

    :cond_172
    move-object v1, v0

    :goto_173
    iget-object v0, v1, Lsh/h$f;->f:Lstudio/scillarium/icon/IconView;

    if-eqz v0, :cond_191

    iget-object v1, p0, Lsh/h;->k:Lcc/j;

    if-nez v1, :cond_17f

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_17f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Lgg/a;

    invoke-virtual {v0, v2}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    new-instance v2, Lsh/f;

    invoke-direct {v2, p0, v1}, Lsh/f;-><init>(Lsh/h;Lcc/j;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_191
    return-void
.end method

.method public final c()V
    .registers 7

    iget-object v0, p0, Lsh/h;->m:Lpc/a;

    if-nez v0, :cond_c

    iget-object v0, p0, Lsh/h;->n:Lpc/a;

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lsh/h;->f()V

    return-void

    :cond_c
    iget-object v0, p0, Lsh/h;->n:Lpc/a;

    if-eqz v0, :cond_20

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_20

    invoke-virtual {p0}, Lsh/h;->f()V

    return-void

    :cond_20
    iget-object v0, p0, Lsh/h;->m:Lpc/a;

    if-eqz v0, :cond_55

    invoke-virtual {p0}, Lsh/h;->f()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lsh/h$h;

    invoke-direct {v2, p0}, Lsh/h$h;-><init>(Lsh/h;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_4a

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_4a
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_55
    return-void
.end method

.method public final e()V
    .registers 5

    iget-object v0, p0, Lsh/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lsh/h;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lsh/h;->g:Lmh/p;

    const/4 v1, 0x0

    if-nez v0, :cond_10

    move-object v0, v1

    :cond_10
    iget-object v2, v0, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v2}, Ljava/util/List;->clear()V

    iget-object v0, v0, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v3}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeRemoved(II)V

    iput-object v1, p0, Lsh/h;->k:Lcc/j;

    iput-object v1, p0, Lsh/h;->m:Lpc/a;

    iput-object v1, p0, Lsh/h;->n:Lpc/a;

    iput-object v1, p0, Lsh/h;->o:Lpc/a;

    return-void
.end method

.method public final f()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Lsh/h;->d:Lsh/h4;

    if-eqz v0, :cond_f

    iget-object v0, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_9

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_f} :catch_10

    :cond_f
    return-void

    :catch_10
    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final g(Landroid/app/Activity;)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InflateParams"
        }
    .end annotation

    const/16 v0, 0x78

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lsh/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a7

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_19
    :goto_19
    if-ge v5, v3, :cond_2c

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    move-object v7, v6

    check-cast v7, Lsh/h$c;

    iget-object v7, v7, Lsh/h$c;->a:Ljava/lang/CharSequence;

    if-eqz v7, :cond_19

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_2c
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_3a
    if-ge v6, v5, :cond_50

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lsh/h$c;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3a

    :cond_50
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a7

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    :cond_5f
    :goto_5f
    if-ge v4, v5, :cond_89

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v4, v4, 0x1

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    add-int/lit8 v7, v6, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_81

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ne v6, v7, :cond_5f

    :cond_81
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_5f

    :cond_89
    invoke-static {v2}, Ldc/s;->p0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_93
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_93

    :cond_a7
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b8

    invoke-virtual {p0}, Lsh/h;->f()V

    iget-object p1, p0, Lsh/h;->o:Lpc/a;

    if-eqz p1, :cond_b7

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_b7
    return-void

    :cond_b8
    iput-object p1, p0, Lsh/h;->h:Landroid/app/Activity;

    iget-object v1, p0, Lsh/h;->d:Lsh/h4;

    const/4 v2, 0x0

    if-eqz v1, :cond_da

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Ldh/h;

    const/16 v3, 0xc

    invoke-direct {p1, p0, v3}, Ldh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1, p1}, Lvh/e;->a(JLpc/a;)V

    invoke-virtual {p0}, Lsh/h;->b()V

    iget-object p1, p0, Lsh/h;->g:Lmh/p;

    if-nez p1, :cond_d5

    goto :goto_d6

    :cond_d5
    move-object v2, p1

    :goto_d6
    invoke-virtual {v2}, Lmh/p;->e()V

    return-void

    :cond_da
    new-instance v1, Lsh/h4;

    iget-boolean v3, p0, Lsh/h;->b:Z

    new-instance v4, Ldh/i;

    const/16 v5, 0xa

    invoke-direct {v4, p0, v5}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v1, v3, v4}, Lsh/h4;-><init>(ZLdh/i;)V

    iput-object v1, p0, Lsh/h;->d:Lsh/h4;

    invoke-virtual {v1, p1}, Lsh/h4;->m(Landroid/app/Activity;)V

    iget-object p1, p0, Lsh/h;->d:Lsh/h4;

    iget-object p1, p1, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_f4

    goto :goto_f5

    :cond_f4
    move-object p1, v2

    :goto_f5
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_ff

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    :cond_ff
    move-object v3, v2

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    iget-boolean v7, p0, Lsh/h;->b:Z

    xor-int/lit8 v6, v7, 0x1

    const/16 v8, 0xc

    invoke-static/range {v3 .. v8}, Lvh/e;->c(Landroid/view/View;JZZI)V

    return-void
.end method

.method public final i(Ljava/lang/String;)V
    .registers 3

    new-instance v0, Lsh/h$c;

    invoke-direct {v0}, Lsh/h$c;-><init>()V

    iput-object p1, v0, Lsh/h$c;->a:Ljava/lang/CharSequence;

    iget-object p1, p0, Lsh/h;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

###### Class sh.h.a (sh.h$a)
.class public final Lsh/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V
    .registers 44

    and-int/lit8 v0, p7, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v0, v1

    goto :goto_9

    :cond_7
    move-object/from16 v0, p2

    :goto_9
    and-int/lit8 v2, p7, 0x8

    if-eqz v2, :cond_10

    move-object/from16 v17, v1

    goto :goto_12

    :cond_10
    move-object/from16 v17, p3

    :goto_12
    and-int/lit8 v2, p7, 0x10

    if-eqz v2, :cond_19

    move-object/from16 v32, v1

    goto :goto_1b

    :cond_19
    move-object/from16 v32, p4

    :goto_1b
    and-int/lit8 v2, p7, 0x20

    if-eqz v2, :cond_21

    move-object v2, v1

    goto :goto_23

    :cond_21
    move-object/from16 v2, p5

    :goto_23
    new-instance v3, Lsh/h;

    const/4 v4, 0x6

    move-object/from16 v5, p1

    invoke-direct {v3, v5, v1, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v4, 0x1

    iput-boolean v4, v3, Lsh/h;->b:Z

    iput-object v2, v3, Lsh/h;->m:Lpc/a;

    const/4 v4, 0x2

    invoke-static {v3, v0, v1, v4}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130535

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v0, 0x14

    invoke-direct {v9, v0}, Lgg/a;-><init>(I)V

    const/16 v18, 0x0

    const v20, 0xbfde

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v19, p6

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v18, v3

    const v0, 0x7f13039e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    new-instance v0, Lgg/a;

    const/16 v1, 0x57

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lsh/g;

    invoke-direct {v1, v2}, Lsh/g;-><init>(Lpc/a;)V

    const v35, 0xbfde

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    move-object/from16 v24, v0

    move-object/from16 v34, v1

    invoke-static/range {v18 .. v35}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v0, p0

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class sh.h.b (sh.h$b)
.class public final Lsh/h$b;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final b:Landroid/view/View;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/widget/TextView;

.field public final e:Lstudio/scillarium/icon/IconView;

.field public final f:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final g:Lstudio/scillarium/icon/IconView;

.field public final h:Landroid/widget/TextView;

.field public final i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a0c34

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsh/h$b;->b:Landroid/view/View;

    const v0, 0x7f0a0323

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/h$b;->c:Landroid/widget/TextView;

    const v0, 0x7f0a0321

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/h$b;->d:Landroid/widget/TextView;

    const v0, 0x7f0a031d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/icon/IconView;

    iput-object v0, p0, Lsh/h$b;->e:Lstudio/scillarium/icon/IconView;

    const v0, 0x7f0a031e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Lsh/h$b;->f:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a031f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/icon/IconView;

    iput-object v0, p0, Lsh/h$b;->g:Lstudio/scillarium/icon/IconView;

    const v0, 0x7f0a031c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/h$b;->h:Landroid/widget/TextView;

    const v0, 0x7f0a0320

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object p1, p0, Lsh/h$b;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    return-void
.end method

###### Class sh.h.c (sh.h$c)
.class public final Lsh/h$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public a:Ljava/lang/CharSequence;

.field public b:Ljava/lang/CharSequence;

.field public c:Lgg/a;

.field public d:Ljava/lang/CharSequence;

.field public e:Z

.field public f:Lo7/t;

.field public g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "-",
            "Lsh/h$c;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public h:Z

.field public i:Z

.field public j:Ljava/lang/Integer;

.field public k:Lgg/a;

.field public l:Ljava/lang/Integer;

.field public m:Ljava/lang/Integer;

.field public n:Z

.field public o:Lag/a0;

.field public p:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public q:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lsh/h$c;->q:Z

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lsh/h$c;->i:Z

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->h(Z)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lsh/h$c;->j:Ljava/lang/Integer;

    return-void
.end method

###### Class sh.h.d (sh.h$d)
.class public final Lsh/h$d;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation


# instance fields
.field public a:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Lsh/h$c;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public final synthetic c:Lsh/h;


# direct methods
.method public constructor <init>(Lsh/h;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$d;->c:Lsh/h;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 9

    iget-object p1, p0, Lsh/h$d;->c:Lsh/h;

    iget-object v0, p1, Lsh/h;->j:Lvh/m1$a;

    invoke-virtual {v0, p2, p3}, Lvh/m1$a;->a(ILandroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    goto/16 :goto_aa

    :cond_d
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v2, 0x16

    const/16 v3, 0x15

    const/4 v4, 0x0

    if-nez v0, :cond_ae

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Integer;

    aput-object v0, v3, v4

    aput-object v2, v3, v1

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_aa

    iput-boolean v1, p0, Lsh/h$d;->b:Z

    return v1

    :cond_3e
    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9e

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p3

    if-lez p3, :cond_9e

    iget-object p3, p0, Lsh/h$d;->a:Lmh/p;

    const/4 v2, 0x0

    if-eqz p3, :cond_56

    goto :goto_57

    :cond_56
    move-object p3, v2

    :goto_57
    invoke-virtual {p3}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lsh/h$c;

    if-eqz p3, :cond_61

    iget-object v2, p3, Lsh/h$c;->p:Lpc/a;

    :cond_61
    if-eqz v2, :cond_df

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_df

    invoke-virtual {p1}, Lsh/h;->f()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lsh/h$d$a;

    invoke-direct {v0, p3}, Lsh/h$d$a;-><init>(Lsh/h$c;)V

    const-wide/16 v2, 0x0

    cmp-long p3, p1, v2

    if-gtz p3, :cond_92

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v1

    :cond_92
    sget-object p3, Lag/g0;->c:Lcc/n;

    invoke-virtual {p3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/os/Handler;

    invoke-virtual {p3, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1

    :cond_9e
    sget-object p1, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ab

    :cond_aa
    :goto_aa
    return v1

    :cond_ab
    iput-boolean v4, p0, Lsh/h$d;->b:Z

    return v4

    :cond_ae
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p3

    if-eq p3, v1, :cond_b5

    goto :goto_df

    :cond_b5
    iget-boolean p3, p0, Lsh/h$d;->b:Z

    if-eqz p3, :cond_c3

    if-ne p2, v3, :cond_c3

    iget-boolean v0, p1, Lsh/h;->b:Z

    if-nez v0, :cond_c3

    invoke-virtual {p1}, Lsh/h;->c()V

    return v1

    :cond_c3
    if-eqz p3, :cond_cf

    if-ne p2, v2, :cond_cf

    iget-boolean p3, p1, Lsh/h;->b:Z

    if-eqz p3, :cond_cf

    invoke-virtual {p1}, Lsh/h;->c()V

    return v1

    :cond_cf
    sget-object p3, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_df

    invoke-virtual {p1}, Lsh/h;->c()V

    return v1

    :cond_df
    :goto_df
    return v4
.end method

###### Class sh.h.d.a (sh.h$d$a)
.class public final Lsh/h$d$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h$c;


# direct methods
.method public constructor <init>(Lsh/h$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$d$a;->a:Lsh/h$c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h$d$a;->a:Lsh/h$c;

    iget-object v0, v0, Lsh/h$c;->p:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    goto :goto_d

    :cond_c
    return-void

    :goto_d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.h.e (sh.h$e)
.class public final Lsh/h$e;
.super Ljava/lang/Object;

# interfaces
.implements Lmh/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lmh/b<",
        "Lsh/h$b;",
        "Lsh/h$c;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lsh/h;


# direct methods
.method public constructor <init>(Lsh/h;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$e;->a:Lsh/h;

    return-void
.end method


# virtual methods
.method public final bridge synthetic a(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 3

    check-cast p1, Lsh/h$b;

    check-cast p2, Lsh/h$c;

    invoke-virtual {p0, p1, p2}, Lsh/h$e;->e(Lsh/h$b;Lsh/h$c;)V

    return-void
.end method

.method public final b()I
    .registers 2

    const v0, 0x7f0d0023

    return v0
.end method

.method public final c(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$d0;
    .registers 3

    new-instance v0, Lsh/h$b;

    invoke-direct {v0, p1}, Lsh/h$b;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method public final bridge synthetic d(Landroidx/recyclerview/widget/RecyclerView$d0;)V
    .registers 2

    check-cast p1, Lsh/h$b;

    return-void
.end method

.method public final e(Lsh/h$b;Lsh/h$c;)V
    .registers 16

    iget-object v1, p0, Lsh/h$e;->a:Lsh/h;

    iget-object v0, v1, Lsh/h;->i:Lcc/n;

    iget-object v2, p2, Lsh/h$c;->m:Ljava/lang/Integer;

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object v3, p1, Lsh/h$b;->b:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_11
    iget-object v2, p2, Lsh/h$c;->a:Ljava/lang/CharSequence;

    const/16 v6, 0x8

    const/4 v7, 0x0

    if-eqz v2, :cond_4c

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v2, p1, Lsh/h$b;->c:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p2, Lsh/h$c;->a:Ljava/lang/CharSequence;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p1, Lsh/h$b;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/h$b;->e:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/h$b;->f:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/h$b;->g:Lstudio/scillarium/icon/IconView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p1, Lsh/h$b;->h:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    goto/16 :goto_135

    :cond_4c
    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v3, p1, Lsh/h$b;->d:Landroid/widget/TextView;

    iget-object v4, p1, Lsh/h$b;->h:Landroid/widget/TextView;

    iget-object v5, p1, Lsh/h$b;->g:Lstudio/scillarium/icon/IconView;

    iget-object v8, p1, Lsh/h$b;->f:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v9, p1, Lsh/h$b;->e:Lstudio/scillarium/icon/IconView;

    const/4 v10, 0x1

    invoke-virtual {v2, v10}, Landroid/view/View;->setEnabled(Z)V

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v2, v10}, Landroid/view/View;->setFocusable(Z)V

    iget-object v2, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    invoke-virtual {v2, v10}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    iget-object v2, p1, Lsh/h$b;->c:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v2, p2, Lsh/h$c;->h:Z

    if-eqz v2, :cond_83

    iget-object v2, p2, Lsh/h$c;->b:Ljava/lang/CharSequence;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u2713 "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_85

    :cond_83
    iget-object v2, p2, Lsh/h$c;->b:Ljava/lang/CharSequence;

    :goto_85
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v2, p2, Lsh/h$c;->e:Z

    if-eqz v2, :cond_8e

    const/4 v10, 0x2

    goto :goto_a3

    :cond_8e
    iget-boolean v2, p2, Lsh/h$c;->i:Z

    if-eqz v2, :cond_a2

    iget-object v2, p2, Lsh/h$c;->j:Ljava/lang/Integer;

    sget v3, Lvh/m1;->c:I

    if-nez v2, :cond_99

    goto :goto_a0

    :cond_99
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, v3, :cond_a0

    goto :goto_a3

    :cond_a0
    :goto_a0
    const/4 v10, 0x3

    goto :goto_a3

    :cond_a2
    const/4 v10, 0x0

    :goto_a3
    iget-boolean v2, p2, Lsh/h$c;->e:Z

    if-eqz v2, :cond_af

    new-instance v2, Lgg/a;

    const/16 v3, 0x15

    invoke-direct {v2, v3}, Lgg/a;-><init>(I)V

    goto :goto_b1

    :cond_af
    iget-object v2, p2, Lsh/h$c;->c:Lgg/a;

    :goto_b1
    if-nez v2, :cond_b7

    invoke-virtual {v9, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d9

    :cond_b7
    invoke-virtual {v9, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p2, Lsh/h$c;->l:Ljava/lang/Integer;

    if-eqz v3, :cond_c3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_d3

    :cond_c3
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    invoke-interface {v3, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    :goto_d3
    invoke-virtual {v9, v3}, Landroid/widget/ImageView;->setColorFilter(I)V

    invoke-virtual {v9, v2}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    :goto_d9
    iget-object v2, p2, Lsh/h$c;->j:Ljava/lang/Integer;

    if-nez v2, :cond_e1

    invoke-virtual {v8, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_105

    :cond_e1
    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p2, Lsh/h$c;->l:Ljava/lang/Integer;

    if-eqz v2, :cond_ed

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_fd

    :cond_ed
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_fd
    invoke-virtual {v8, v0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    iget-object v0, p2, Lsh/h$c;->j:Ljava/lang/Integer;

    invoke-virtual {v8, v0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    :goto_105
    iget-object v0, p2, Lsh/h$c;->k:Lgg/a;

    if-nez v0, :cond_10d

    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_115

    :cond_10d
    invoke-virtual {v5, v7}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p2, Lsh/h$c;->k:Lgg/a;

    invoke-virtual {v5, v0}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    :goto_115
    iget-boolean v0, p2, Lsh/h$c;->e:Z

    if-eqz v0, :cond_127

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1301de

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_129

    :cond_127
    iget-object v0, p2, Lsh/h$c;->d:Ljava/lang/CharSequence;

    :goto_129
    if-nez v0, :cond_12f

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_135

    :cond_12f
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    :goto_135
    iget-object v8, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    iget-object v9, p1, Lsh/h$b;->i:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    new-instance v0, Lsh/i;

    move-object v3, p2

    move-object v4, p0

    move-object v5, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lsh/i;-><init>(Lsh/h;Lsh/h$c;Lsh/h$c;Lsh/h$e;Lsh/h$b;)V

    move-object v3, v2

    move-object v2, v5

    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v2, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance p2, Lsh/j;

    invoke-direct {p2, v3, v1}, Lsh/j;-><init>(Lsh/h$c;Lsh/h;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v4, v3, Lsh/h$c;->o:Lag/a0;

    if-nez v4, :cond_159

    invoke-virtual {v9, v6}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_159
    invoke-virtual {v9, v7}, Landroid/view/View;->setVisibility(I)V

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr p1, v5

    iget-wide v5, v1, Lsh/h;->l:J

    sub-long/2addr p1, v5

    long-to-float p1, p1

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float p1, p1, p2

    iget-wide v5, v4, Lag/a0;->a:J

    long-to-float p2, v5

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v9, p1}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->a(Ljava/lang/Number;)V

    const/16 p1, 0x32

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lsh/h$e$a;

    move-object v5, v3

    move-object v7, v2

    move-object v6, p0

    invoke-direct/range {v0 .. v7}, Lsh/h$e$a;-><init>(Lsh/h;Lsh/h$b;Lsh/h$c;Lag/a0;Lsh/h$c;Lsh/h$e;Lsh/h$b;)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_19c

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_19c
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class sh.h.e.a (sh.h$e$a)
.class public final Lsh/h$e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h;

.field public final synthetic b:Lsh/h$b;

.field public final synthetic c:Lsh/h$c;

.field public final synthetic d:Lag/a0;

.field public final synthetic e:Lsh/h$c;

.field public final synthetic f:Lsh/h$e;

.field public final synthetic g:Lsh/h$b;


# direct methods
.method public constructor <init>(Lsh/h;Lsh/h$b;Lsh/h$c;Lag/a0;Lsh/h$c;Lsh/h$e;Lsh/h$b;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$e$a;->a:Lsh/h;

    iput-object p2, p0, Lsh/h$e$a;->b:Lsh/h$b;

    iput-object p3, p0, Lsh/h$e$a;->c:Lsh/h$c;

    iput-object p4, p0, Lsh/h$e$a;->d:Lag/a0;

    iput-object p5, p0, Lsh/h$e$a;->e:Lsh/h$c;

    iput-object p6, p0, Lsh/h$e$a;->f:Lsh/h$e;

    iput-object p7, p0, Lsh/h$e$a;->g:Lsh/h$b;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Lsh/h$e$a;->c:Lsh/h$c;

    iget-object v1, p0, Lsh/h$e$a;->a:Lsh/h;

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, v1, Lsh/h;->d:Lsh/h4;

    if-eqz v3, :cond_50

    iget-object v3, v3, Lsh/d;->b:Lsh/w4;

    if-eqz v3, :cond_e

    goto :goto_f

    :cond_e
    move-object v3, v2

    :goto_f
    if-eqz v3, :cond_50

    invoke-virtual {v3}, Landroid/app/Dialog;->isShowing()Z

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_50

    iget-object v3, p0, Lsh/h$e$a;->b:Lsh/h$b;

    iget-object v3, v3, Lsh/h$b;->d:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    iget-object v4, v0, Lsh/h$c;->b:Ljava/lang/CharSequence;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_50

    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    iget-wide v5, v1, Lsh/h;->l:J

    sub-long/2addr v3, v5

    iget-object v5, p0, Lsh/h$e$a;->d:Lag/a0;

    iget-wide v5, v5, Lag/a0;->a:J

    cmp-long v7, v3, v5

    if-lez v7, :cond_49

    iget-object v0, v1, Lsh/h;->h:Landroid/app/Activity;

    if-nez v0, :cond_41

    move-object v0, v2

    :cond_41
    iget-object v3, p0, Lsh/h$e$a;->e:Lsh/h$c;

    invoke-static {v1, v0, v3}, Lsh/h;->a(Lsh/h;Landroid/app/Activity;Lsh/h$c;)V

    return-void

    :catch_47
    move-exception v0

    goto :goto_51

    :cond_49
    iget-object v1, p0, Lsh/h$e$a;->f:Lsh/h$e;

    iget-object v3, p0, Lsh/h$e$a;->g:Lsh/h$b;

    invoke-virtual {v1, v3, v0}, Lsh/h$e;->e(Lsh/h$b;Lsh/h$c;)V
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_50} :catch_47

    :cond_50
    return-void

    :goto_51
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.h.e.b (sh.h$e$b)
.class public final Lsh/h$e$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h$c;


# direct methods
.method public constructor <init>(Lsh/h$c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$e$b;->a:Lsh/h$c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h$e$b;->a:Lsh/h$c;

    iget-object v0, v0, Lsh/h$c;->p:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    goto :goto_d

    :cond_c
    return-void

    :goto_d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.i (sh.i)
.class public final synthetic Lsh/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/h;

.field public final synthetic b:Lsh/h$c;

.field public final synthetic c:Lsh/h$c;

.field public final synthetic d:Lsh/h$e;

.field public final synthetic e:Lsh/h$b;


# direct methods
.method public synthetic constructor <init>(Lsh/h;Lsh/h$c;Lsh/h$c;Lsh/h$e;Lsh/h$b;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/i;->a:Lsh/h;

    iput-object p2, p0, Lsh/i;->b:Lsh/h$c;

    iput-object p3, p0, Lsh/i;->c:Lsh/h$c;

    iput-object p4, p0, Lsh/i;->d:Lsh/h$e;

    iput-object p5, p0, Lsh/i;->e:Lsh/h$b;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object p1, p0, Lsh/i;->d:Lsh/h$e;

    iget-object v0, p0, Lsh/i;->e:Lsh/h$b;

    iget-object v1, p0, Lsh/i;->a:Lsh/h;

    iget-object v2, v1, Lsh/h;->h:Landroid/app/Activity;

    const/4 v3, 0x0

    if-nez v2, :cond_c

    move-object v2, v3

    :cond_c
    iget-object v4, p0, Lsh/i;->b:Lsh/h$c;

    invoke-static {v1, v2, v4}, Lsh/h;->a(Lsh/h;Landroid/app/Activity;Lsh/h$c;)V

    iget-object v1, p0, Lsh/i;->c:Lsh/h$c;

    iget-object v2, v1, Lsh/h$c;->g:Lpc/l;

    if-eqz v2, :cond_22

    :try_start_17
    invoke-interface {v2, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Lsh/h$e;->e(Lsh/h$b;Lsh/h$c;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1d} :catch_1e

    return-void

    :catch_1e
    move-exception p1

    invoke-static {p1, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_22
    return-void
.end method

###### Class sh.j (sh.j)
.class public final synthetic Lsh/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lsh/h$c;

.field public final synthetic b:Lsh/h;


# direct methods
.method public synthetic constructor <init>(Lsh/h$c;Lsh/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/j;->a:Lsh/h$c;

    iput-object p2, p0, Lsh/j;->b:Lsh/h;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 7

    iget-object p1, p0, Lsh/j;->a:Lsh/h$c;

    iget-object v0, p1, Lsh/h$c;->p:Lpc/a;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lsh/j;->b:Lsh/h;

    invoke-virtual {v0}, Lsh/h;->f()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lsh/h$e$b;

    invoke-direct {v2, p1}, Lsh/h$e$b;-><init>(Lsh/h$c;)V

    const-wide/16 v3, 0x0

    cmp-long p1, v0, v3

    if-gtz p1, :cond_2d

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_38

    :cond_2d
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_38
    const/4 p1, 0x1

    return p1

    :cond_3a
    const/4 p1, 0x0

    return p1
.end method

###### Class sh.h.f (sh.h$f)
.class public final Lsh/h$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "f"
.end annotation


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/widget/TextView;

.field public final d:Landroid/view/View;

.field public final e:Landroid/view/View;

.field public final f:Lstudio/scillarium/icon/IconView;

.field public final g:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Lsh/h;Lsh/w4;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lsh/w4;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a04ec

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsh/h$f;->a:Landroid/view/View;

    const v0, 0x7f0a0324

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/h$f;->b:Landroid/widget/TextView;

    const v0, 0x7f0a0322

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lsh/h$f;->c:Landroid/widget/TextView;

    const v0, 0x7f0a031a

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsh/h$f;->d:Landroid/view/View;

    const v0, 0x7f0a022f

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lsh/h$f;->e:Landroid/view/View;

    const v1, 0x7f0a0776

    invoke-virtual {p2, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/icon/IconView;

    iput-object v1, p0, Lsh/h$f;->f:Lstudio/scillarium/icon/IconView;

    const v2, 0x7f0a031b

    invoke-virtual {p2, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    move-object v3, p2

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v3, p0, Lsh/h$f;->g:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v4, Lsh/h$e;

    invoke-direct {v4, p1}, Lsh/h$e;-><init>(Lsh/h;)V

    new-instance v6, Lsh/h$d;

    invoke-direct {v6, p1}, Lsh/h$d;-><init>(Lsh/h;)V

    new-instance v2, Lmh/p;

    new-instance v9, Lkg/e2;

    const/16 p2, 0x1c

    invoke-direct {v9, p2}, Lkg/e2;-><init>(I)V

    const/4 v11, 0x0

    const/16 v12, 0x6b4

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v2, p1, Lsh/h;->g:Lmh/p;

    iput-object v2, v6, Lsh/h$d;->a:Lmh/p;

    sget-boolean p1, Lkg/a;->a:Z

    sget-boolean p1, Lvh/m1;->a:Z

    const/4 p1, 0x1

    new-array p2, p1, [Landroid/view/View;

    const/4 v2, 0x0

    aput-object v0, p2, v2

    invoke-static {p2}, Lvh/m1;->a([Landroid/view/View;)V

    if-eqz v1, :cond_82

    new-array p1, p1, [Landroid/view/View;

    aput-object v1, p1, v2

    invoke-static {p1}, Lvh/m1;->a([Landroid/view/View;)V

    :cond_82
    return-void
.end method

###### Class sh.h.g (sh.h$g)
.class public final Lsh/h$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lcc/j;


# direct methods
.method public constructor <init>(Lcc/j;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$g;->a:Lcc/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h$g;->a:Lcc/j;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    check-cast v0, Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.h.RunnableC0344h (sh.h$h)
.class public final Lsh/h$h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h;


# direct methods
.method public constructor <init>(Lsh/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$h;->a:Lsh/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/h$h;->a:Lsh/h;

    iget-object v0, v0, Lsh/h;->m:Lpc/a;

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    goto :goto_d

    :cond_c
    return-void

    :goto_d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.h.i (sh.h$i)
.class public final Lsh/h$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/h;


# direct methods
.method public constructor <init>(Lsh/h;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/h$i;->a:Lsh/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lsh/h$i;->a:Lsh/h;

    iget-object v1, v1, Lsh/h;->g:Lmh/p;

    if-nez v1, :cond_8

    move-object v1, v0

    :cond_8
    invoke-virtual {v1}, Lmh/p;->e()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.f (sh.f)
.class public final synthetic Lsh/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/h;

.field public final synthetic b:Lcc/j;


# direct methods
.method public synthetic constructor <init>(Lsh/h;Lcc/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/f;->a:Lsh/h;

    iput-object p2, p0, Lsh/f;->b:Lcc/j;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object p1, p0, Lsh/f;->a:Lsh/h;

    invoke-virtual {p1}, Lsh/h;->f()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Lsh/h$g;

    iget-object v2, p0, Lsh/f;->b:Lcc/j;

    invoke-direct {p1, v2}, Lsh/h$g;-><init>(Lcc/j;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_29

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_29
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
