###### Class mg.h (mg.h)
.class public final Lmg/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Z

.field public final c:Z

.field public final d:Ljava/lang/String;

.field public final e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Lpc/a;I)V
    .registers 9

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    const/4 v0, 0x0

    goto :goto_9

    :cond_8
    const/4 v0, 0x1

    :goto_9
    and-int/lit8 v3, p4, 0x4

    if-eqz v3, :cond_e

    const/4 v1, 0x0

    :cond_e
    and-int/lit8 v2, p4, 0x8

    const/4 v3, 0x0

    if-eqz v2, :cond_14

    move-object p2, v3

    :cond_14
    and-int/lit8 p4, p4, 0x10

    if-eqz p4, :cond_19

    move-object p3, v3

    :cond_19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h;->a:Landroid/app/Activity;

    iput-boolean v0, p0, Lmg/h;->b:Z

    iput-boolean v1, p0, Lmg/h;->c:Z

    iput-object p2, p0, Lmg/h;->d:Ljava/lang/String;

    iput-object p3, p0, Lmg/h;->e:Lpc/a;

    return-void
.end method

.method public static final a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V
    .registers 13

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lah/z4;

    const/4 v0, 0x2

    invoke-direct {v4, v0, p4, p0}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v7, Lah/e2;->a:Lah/e2;

    new-instance v0, Lmg/g;

    move-object v5, p0

    move-object v1, p1

    move-object v3, p2

    move-object v6, p3

    move-object v2, p4

    invoke-direct/range {v0 .. v6}, Lmg/g;-><init>(Ljava/lang/String;Lmg/o;Ljava/lang/String;Lah/z4;Landroid/app/Activity;Lmg/h;)V

    invoke-static {v7, v0}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method


# virtual methods
.method public final b(Landroid/app/Activity;Lmg/n;)V
    .registers 13

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130047

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    const-wide/16 v4, 0x3e8

    long-to-double v4, v4

    mul-double v0, v0, v4

    double-to-long v0, v0

    new-instance v6, Lag/a0;

    invoke-direct {v6, v0, v1}, Lag/a0;-><init>(J)V

    new-instance v7, Lkg/b0;

    const/4 v0, 0x2

    invoke-direct {v7, p0, p1, p2, v0}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v8, Llh/u;

    const/4 v0, 0x1

    invoke-direct {v8, p1, p0, p2, v0}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v9, 0xc

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p1

    invoke-static/range {v2 .. v9}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    return-void
.end method

.method public final c(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lsh/x;)V
    .registers 7

    invoke-virtual {p4}, Lsh/x;->b()V

    if-eqz p3, :cond_33

    sget-object p4, Lag/g0;->c:Lcc/n;

    const/4 p4, -0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p4, Lmg/h$a;

    invoke-direct {p4, p0, p1, p3, p2}, Lmg/h$a;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    cmp-long p3, v0, p1

    if-gtz p3, :cond_27

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_27
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_33
    sget-boolean p2, Lvh/m1;->a:Z

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const/4 p2, 0x0

    const p3, 0x7f130195

    invoke-static {p3, p1, p2}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void
.end method

.method public final d(Landroid/app/Activity;Ljava/lang/String;Lsh/x;)V
    .registers 7

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lmg/h$g;

    invoke-direct {v2, p3, p2, p1, p0}, Lmg/h$g;-><init>(Lsh/x;Ljava/lang/String;Landroid/app/Activity;Lmg/h;)V

    const-wide/16 p1, 0x0

    cmp-long p3, v0, p1

    if-gtz p3, :cond_22

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_22
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final e()V
    .registers 6

    new-instance v0, Lsh/a3;

    iget-boolean v1, p0, Lmg/h;->b:Z

    if-eqz v1, :cond_14

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13011c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_21

    :cond_14
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13044a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_21
    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v1, Ljh/e;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Ljh/e;-><init>(Ljava/lang/Object;I)V

    iget-object v2, p0, Lmg/h;->a:Landroid/app/Activity;

    invoke-virtual {v0, v2, v4, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void
.end method

.method public final f(Z)V
    .registers 24

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130060

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lez v3, :cond_39

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_31

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v6, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_35

    :cond_31
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    :goto_35
    invoke-static {v3, v6, v2, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_39
    new-instance v3, Lah/u1;

    const/4 v6, 0x6

    invoke-direct {v3, v0, v6}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    const/4 v6, 0x4

    invoke-direct {v1, v2, v3, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v2, 0x7f1300b4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_74

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v7

    if-eqz v7, :cond_6c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-static {v6, v7}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    goto :goto_70

    :cond_6c
    invoke-static {v6}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v6

    :goto_70
    invoke-static {v3, v6, v2, v4}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_74
    new-instance v7, Lgg/a;

    const/16 v3, 0x35

    invoke-direct {v7, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/y0;

    const/4 v6, 0x7

    invoke-direct {v3, v0, v6}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffde

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v8, 0x1

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x7

    const/4 v6, 0x0

    const/4 v11, 0x1

    const/4 v8, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v13, 0x7

    const/4 v10, 0x0

    const/4 v14, 0x1

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x7

    const/4 v13, 0x0

    const/16 v19, 0x1

    const/4 v14, 0x0

    const/16 v20, 0x0

    const/4 v15, 0x0

    const/16 v21, 0x7

    const/16 v16, 0x0

    const/4 v0, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130332

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_db

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v5

    if-eqz v5, :cond_d2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v5

    invoke-static {v4, v5}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_d0
    const/4 v14, 0x1

    goto :goto_d7

    :cond_d2
    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    goto :goto_d0

    :goto_d7
    invoke-static {v3, v4, v2, v14}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_db
    new-instance v7, Lgg/a;

    const/16 v3, 0x34

    invoke-direct {v7, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lah/l5;

    const/4 v5, 0x7

    move-object/from16 v4, p0

    invoke-direct {v3, v4, v5}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffde

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v16, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v21, 0x7

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130336

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_137

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v6

    if-eqz v6, :cond_12e

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-static {v5, v6}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_12c
    const/4 v14, 0x1

    goto :goto_133

    :cond_12e
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    goto :goto_12c

    :goto_133
    invoke-static {v4, v5, v2, v14}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    :cond_137
    new-instance v7, Lgg/a;

    const/16 v4, 0x4b

    invoke-direct {v7, v4}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/a1;

    const/4 v10, 0x7

    move-object/from16 v6, p0

    invoke-direct {v5, v6, v10}, Lah/a1;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffde

    const v8, 0x7f130336

    const/4 v3, 0x0

    const/16 v9, 0x4b

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const v10, 0x7f130336

    const/4 v8, 0x0

    const/16 v11, 0x4b

    const/4 v9, 0x0

    const v12, 0x7f130336

    const/4 v10, 0x0

    const/16 v13, 0x4b

    const/4 v11, 0x0

    const v14, 0x7f130336

    const/4 v12, 0x0

    const/16 v15, 0x4b

    const/4 v13, 0x0

    const v16, 0x7f130336

    const/4 v14, 0x0

    const/16 v20, 0x4b

    const/4 v15, 0x0

    const v21, 0x7f130336

    const/16 v16, 0x0

    const v0, 0x7f130336

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_1ac

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_1a3

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_1a1
    const/4 v14, 0x1

    goto :goto_1a8

    :cond_1a3
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    goto :goto_1a1

    :goto_1a8
    invoke-static {v2, v3, v0, v14}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_1ac
    const v2, 0x7f1303ee

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, " + "

    invoke-static {v0, v3, v2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lgg/a;

    const/16 v15, 0x4b

    invoke-direct {v7, v15}, Lgg/a;-><init>(I)V

    new-instance v0, Lah/r2;

    const/4 v3, 0x5

    move-object/from16 v4, p0

    invoke-direct {v0, v4, v3}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v18, 0xffde

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v2, 0x7f130334

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lgg/a;

    const/16 v3, 0x49

    invoke-direct {v7, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Lmg/f;

    move/from16 v4, p1

    invoke-direct {v3, v0, v4}, Lmg/f;-><init>(Lmg/h;Z)V

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v2, v0, Lmg/h;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

###### Class mg.h.a (mg.h$a)
.class public final Lmg/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$a;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$a;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$a;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$a;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    iget-object v0, v1, Lmg/h$a;->d:Ljava/lang/String;

    iget-object v2, v1, Lmg/h$a;->c:Ljava/lang/String;

    iget-object v3, v1, Lmg/h$a;->b:Landroid/app/Activity;

    iget-object v4, v1, Lmg/h$a;->a:Lmg/h;

    :try_start_a
    new-instance v5, Lsh/h;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130465

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lmg/h;->e:Lpc/a;

    const/4 v8, 0x4

    invoke-direct {v5, v6, v7, v8}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1300b4

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v7, 0x35

    invoke-direct {v11, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lmg/h$b;

    invoke-direct {v7, v4, v3, v2, v0}, Lmg/h$b;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const v22, 0xffde

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f1304b6

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v8, 0x19

    invoke-direct {v11, v8}, Lgg/a;-><init>(I)V

    new-instance v8, Lmg/h$c;

    invoke-direct {v8, v4, v3, v2, v0}, Lmg/h$c;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const v22, 0xffde

    const v9, 0x7f1304b6

    const/4 v7, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    const v10, 0x7f1304b6

    const/4 v9, 0x0

    const v12, 0x7f1304b6

    const/4 v10, 0x0

    const v13, 0x7f1304b6

    const/4 v12, 0x0

    const v14, 0x7f1304b6

    const/4 v13, 0x0

    const v15, 0x7f1304b6

    const/4 v14, 0x0

    const v16, 0x7f1304b6

    const/4 v15, 0x0

    const v17, 0x7f1304b6

    const/16 v16, 0x0

    const v18, 0x7f1304b6

    const/16 v17, 0x0

    const v19, 0x7f1304b6

    const/16 v18, 0x0

    const v20, 0x7f1304b6

    const/16 v19, 0x0

    const v23, 0x7f1304b6

    const/16 v20, 0x0

    const v1, 0x7f1304b6

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f13033b

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " ("

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v1, 0x53

    invoke-direct {v11, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lmg/h$d;

    invoke-direct {v1, v4, v3, v2, v0}, Lmg/h$d;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const v22, 0xffde

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f130336

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v1, 0x48

    invoke-direct {v11, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lmg/h$e;

    invoke-direct {v1, v4, v3, v2, v0}, Lmg/h$e;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const v22, 0xffde

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f1303ee

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lgg/a;

    const/16 v1, 0x49

    invoke-direct {v11, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lmg/h$f;

    invoke-direct {v1, v4, v3, v2, v0}, Lmg/h$f;-><init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    const v22, 0xffde

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v1

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_15f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_15f} :catch_160

    return-void

    :catch_160
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class mg.h.b (mg.h$b)
.class public final Lmg/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$b;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$b;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$b;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$b;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lmg/o;

    const/16 v1, 0x78

    invoke-direct {v0, v1}, Lmg/o;-><init>(I)V

    iget-object v1, p0, Lmg/h$b;->d:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$b;->b:Landroid/app/Activity;

    iget-object v3, p0, Lmg/h$b;->c:Ljava/lang/String;

    iget-object v4, p0, Lmg/h$b;->a:Lmg/h;

    invoke-static {v2, v3, v1, v4, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.h.c (mg.h$c)
.class public final Lmg/h$c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$c;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$c;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$c;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$c;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lmg/o;

    const/16 v1, 0x7e

    invoke-direct {v0, v1}, Lmg/o;-><init>(I)V

    iget-object v1, p0, Lmg/h$c;->d:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$c;->b:Landroid/app/Activity;

    iget-object v3, p0, Lmg/h$c;->c:Ljava/lang/String;

    iget-object v4, p0, Lmg/h$c;->a:Lmg/h;

    invoke-static {v2, v3, v1, v4, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.h.d (mg.h$d)
.class public final Lmg/h$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$d;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$d;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$d;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$d;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lmg/o;

    const/16 v1, 0x76

    invoke-direct {v0, v1}, Lmg/o;-><init>(I)V

    iget-object v1, p0, Lmg/h$d;->d:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$d;->b:Landroid/app/Activity;

    iget-object v3, p0, Lmg/h$d;->c:Ljava/lang/String;

    iget-object v4, p0, Lmg/h$d;->a:Lmg/h;

    invoke-static {v2, v3, v1, v4, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.h.e (mg.h$e)
.class public final Lmg/h$e;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$e;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$e;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$e;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$e;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lmg/o;

    const/16 v1, 0x7d

    invoke-direct {v0, v1}, Lmg/o;-><init>(I)V

    iget-object v1, p0, Lmg/h$e;->d:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$e;->b:Landroid/app/Activity;

    iget-object v3, p0, Lmg/h$e;->c:Ljava/lang/String;

    iget-object v4, p0, Lmg/h$e;->a:Lmg/h;

    invoke-static {v2, v3, v1, v4, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.h.f (mg.h$f)
.class public final Lmg/h$f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lmg/h;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$f;->a:Lmg/h;

    iput-object p2, p0, Lmg/h$f;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/h$f;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/h$f;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lmg/o;

    const/16 v1, 0x7b

    invoke-direct {v0, v1}, Lmg/o;-><init>(I)V

    iget-object v1, p0, Lmg/h$f;->d:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$f;->b:Landroid/app/Activity;

    iget-object v3, p0, Lmg/h$f;->c:Ljava/lang/String;

    iget-object v4, p0, Lmg/h$f;->a:Lmg/h;

    invoke-static {v2, v3, v1, v4, v0}, Lmg/h;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.h.g (mg.h$g)
.class public final Lmg/h$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Lmg/h;


# direct methods
.method public constructor <init>(Lsh/x;Ljava/lang/String;Landroid/app/Activity;Lmg/h;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/h$g;->a:Lsh/x;

    iput-object p2, p0, Lmg/h$g;->b:Ljava/lang/String;

    iput-object p3, p0, Lmg/h$g;->c:Landroid/app/Activity;

    iput-object p4, p0, Lmg/h$g;->d:Lmg/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lmg/h$g;->a:Lsh/x;

    invoke-virtual {v1}, Lsh/x;->b()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_1f

    iget-object v1, p0, Lmg/h$g;->b:Ljava/lang/String;

    iget-object v2, p0, Lmg/h$g;->c:Landroid/app/Activity;

    const v3, 0x7f130195

    if-nez v1, :cond_21

    :try_start_f
    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :catch_1f
    move-exception v1

    goto :goto_6d

    :cond_21
    iget-object v4, p0, Lmg/h$g;->d:Lmg/h;

    iget-boolean v5, v4, Lmg/h;->b:Z

    if-eqz v5, :cond_3e

    new-instance v3, Lsh/b2;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130061

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v3, v4, v1, v5}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v3, v2}, Lsh/b2;->m(Landroid/app/Activity;)V

    return-void

    :cond_3e
    iget-boolean v4, v4, Lmg/h;->c:Z

    if-eqz v4, :cond_5d

    const-string v4, "200"

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5d

    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130021

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_5d
    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_6c} :catch_1f

    return-void

    :goto_6d
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class mg.f (mg.f)
.class public final synthetic Lmg/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Lmg/h;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/f;->a:Lmg/h;

    iput-boolean p2, p0, Lmg/f;->b:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 32

    move-object/from16 v0, p0

    iget-object v2, v0, Lmg/f;->a:Lmg/h;

    iget-boolean v1, v0, Lmg/f;->b:Z

    iget-object v3, v2, Lmg/h;->a:Landroid/app/Activity;

    new-instance v4, Lkotlin/jvm/internal/w;

    invoke-direct {v4}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v6, Lkotlin/jvm/internal/w;

    invoke-direct {v6}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/w;

    invoke-direct {v7}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v5, Lkotlin/jvm/internal/w;

    invoke-direct {v5}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v8, Lkotlin/jvm/internal/w;

    invoke-direct {v8}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v9, Lsh/h;

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f130060

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lmg/a;

    invoke-direct {v11, v2, v1}, Lmg/a;-><init>(Lmg/h;Z)V

    const/4 v12, 0x4

    invoke-direct {v9, v10, v11, v12}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v10, 0x7f1304b6

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v13, 0x1

    const/4 v14, 0x0

    if-lez v11, :cond_6c

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v14}, Ljava/lang/String;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v16

    if-eqz v16, :cond_64

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v14

    invoke-static {v15, v14}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    goto :goto_68

    :cond_64
    invoke-static {v15}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v14

    :goto_68
    invoke-static {v11, v14, v10, v13}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    :cond_6c
    iget-boolean v11, v4, Lkotlin/jvm/internal/w;->a:Z

    new-instance v14, Ljg/w;

    const/4 v15, 0x2

    invoke-direct {v14, v4, v15}, Ljg/w;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v11, Lah/r2;

    invoke-direct {v11, v4, v12}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    const v26, 0xfbfa

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v15, 0x1

    const/4 v13, 0x0

    move-object v12, v14

    const/16 v17, 0x4

    const/4 v14, 0x0

    const/16 v18, 0x1

    const/4 v15, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x4

    const/16 v17, 0x0

    const/16 v22, 0x1

    const/16 v18, 0x0

    const/16 v23, 0x0

    const/16 v19, 0x0

    const/16 v24, 0x4

    const/16 v21, 0x0

    const/16 v27, 0x1

    const/16 v22, 0x0

    const/16 v28, 0x0

    const/16 v23, 0x0

    const/16 v29, 0x4

    const/16 v24, 0x0

    const/4 v0, 0x0

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v10, 0x7f130336

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_e3

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v13

    if-eqz v13, :cond_da

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-static {v12, v13}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_d8
    const/4 v15, 0x1

    goto :goto_df

    :cond_da
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v12

    goto :goto_d8

    :goto_df
    invoke-static {v11, v12, v10, v15}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    :cond_e3
    iget-boolean v11, v6, Lkotlin/jvm/internal/w;->a:Z

    new-instance v12, Lah/c0;

    const/4 v13, 0x3

    invoke-direct {v12, v6, v13}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v11, Lah/d0;

    const/4 v13, 0x5

    invoke-direct {v11, v6, v13}, Lah/d0;-><init>(Ljava/lang/Object;I)V

    const v26, 0xfbfa

    move-object/from16 v25, v11

    const/4 v11, 0x0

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

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v10, 0x7f1303ee

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_144

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v13

    if-eqz v13, :cond_13b

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-static {v12, v13}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_139
    const/4 v15, 0x1

    goto :goto_140

    :cond_13b
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v12

    goto :goto_139

    :goto_140
    invoke-static {v11, v12, v10, v15}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    :cond_144
    iget-boolean v11, v7, Lkotlin/jvm/internal/w;->a:Z

    new-instance v12, Lgh/h;

    const/4 v13, 0x6

    invoke-direct {v12, v7, v13}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v11, Lah/f0;

    const/16 v14, 0x8

    invoke-direct {v11, v7, v14}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const v26, 0xfbfa

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/4 v14, 0x6

    const/4 v13, 0x0

    const/4 v15, 0x6

    const/4 v14, 0x0

    const/16 v16, 0x6

    const/4 v15, 0x0

    const/16 v17, 0x6

    const/16 v16, 0x0

    const/16 v18, 0x6

    const/16 v17, 0x0

    const/16 v19, 0x6

    const/16 v18, 0x0

    const/16 v21, 0x6

    const/16 v19, 0x0

    const/16 v22, 0x6

    const/16 v21, 0x0

    const/16 v23, 0x6

    const/16 v22, 0x0

    const/16 v24, 0x6

    const/16 v23, 0x0

    const/16 v28, 0x6

    const/16 v24, 0x0

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget v10, Ljg/a;->b:I

    const/16 v11, 0x80

    and-int/2addr v10, v11

    if-ne v10, v11, :cond_1f1

    const v10, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v11

    invoke-virtual {v11, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    if-lez v11, :cond_1c1

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/String;->charAt(I)C

    move-result v12

    invoke-static {v12}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v13

    if-eqz v13, :cond_1b8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v13

    invoke-static {v12, v13}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    :goto_1b6
    const/4 v15, 0x1

    goto :goto_1bd

    :cond_1b8
    invoke-static {v12}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v12

    goto :goto_1b6

    :goto_1bd
    invoke-static {v11, v12, v10, v15}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    :cond_1c1
    iget-boolean v11, v5, Lkotlin/jvm/internal/w;->a:Z

    new-instance v12, Lah/k4;

    const/4 v13, 0x4

    invoke-direct {v12, v5, v13}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v11, Lah/v2;

    const/4 v13, 0x6

    invoke-direct {v11, v5, v13}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    const v26, 0xfbfa

    move-object/from16 v25, v11

    const/4 v11, 0x0

    const/16 v30, 0x6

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

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_1f1
    if-eqz v1, :cond_22b

    const v1, 0x7f13004c

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget-boolean v1, v8, Lkotlin/jvm/internal/w;->a:Z

    new-instance v12, Lmg/c;

    invoke-direct {v12, v8, v0}, Lmg/c;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    new-instance v1, Lah/y0;

    const/4 v13, 0x6

    invoke-direct {v1, v8, v13}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    const v26, 0xfbfa

    const/4 v11, 0x0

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

    move-object/from16 v25, v1

    invoke-static/range {v9 .. v26}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_22b
    const v1, 0x7f1304b7

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_25e

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_255

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v0, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_253
    const/4 v15, 0x1

    goto :goto_25a

    :cond_255
    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    goto :goto_253

    :goto_25a
    invoke-static {v10, v0, v1, v15}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_25e
    move-object v10, v1

    new-instance v15, Lgg/a;

    const/16 v0, 0x4b

    invoke-direct {v15, v0}, Lgg/a;-><init>(I)V

    new-instance v1, Lmg/b;

    invoke-direct/range {v1 .. v8}, Lmg/b;-><init>(Lmg/h;Landroid/app/Activity;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;)V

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

    invoke-virtual {v9, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.a (mg.a)
.class public final synthetic Lmg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Z


# direct methods
.method public synthetic constructor <init>(Lmg/h;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/a;->a:Lmg/h;

    iput-boolean p2, p0, Lmg/a;->b:Z

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lmg/a;->a:Lmg/h;

    iget-boolean v1, p0, Lmg/a;->b:Z

    invoke-virtual {v0, v1}, Lmg/h;->f(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.b (mg.b)
.class public final synthetic Lmg/b;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Lmg/h;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Lkotlin/jvm/internal/w;

.field public final synthetic d:Lkotlin/jvm/internal/w;

.field public final synthetic e:Lkotlin/jvm/internal/w;

.field public final synthetic f:Lkotlin/jvm/internal/w;

.field public final synthetic g:Lkotlin/jvm/internal/w;


# direct methods
.method public synthetic constructor <init>(Lmg/h;Landroid/app/Activity;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/w;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/b;->a:Lmg/h;

    iput-object p2, p0, Lmg/b;->b:Landroid/app/Activity;

    iput-object p3, p0, Lmg/b;->c:Lkotlin/jvm/internal/w;

    iput-object p4, p0, Lmg/b;->d:Lkotlin/jvm/internal/w;

    iput-object p5, p0, Lmg/b;->e:Lkotlin/jvm/internal/w;

    iput-object p6, p0, Lmg/b;->f:Lkotlin/jvm/internal/w;

    iput-object p7, p0, Lmg/b;->g:Lkotlin/jvm/internal/w;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    new-instance v0, Lmg/n;

    iget-object v1, p0, Lmg/b;->c:Lkotlin/jvm/internal/w;

    iget-boolean v1, v1, Lkotlin/jvm/internal/w;->a:Z

    iget-object v2, p0, Lmg/b;->d:Lkotlin/jvm/internal/w;

    iget-boolean v2, v2, Lkotlin/jvm/internal/w;->a:Z

    iget-object v3, p0, Lmg/b;->e:Lkotlin/jvm/internal/w;

    iget-boolean v3, v3, Lkotlin/jvm/internal/w;->a:Z

    iget-object v4, p0, Lmg/b;->f:Lkotlin/jvm/internal/w;

    iget-boolean v4, v4, Lkotlin/jvm/internal/w;->a:Z

    iget-object v5, p0, Lmg/b;->g:Lkotlin/jvm/internal/w;

    iget-boolean v5, v5, Lkotlin/jvm/internal/w;->a:Z

    const/16 v6, 0x10

    invoke-direct/range {v0 .. v6}, Lmg/n;-><init>(ZZZZZI)V

    iget-object v1, p0, Lmg/b;->a:Lmg/h;

    iget-object v2, p0, Lmg/b;->b:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class mg.g (mg.g)
.class public final synthetic Lmg/g;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Lmg/o;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lah/z4;

.field public final synthetic e:Landroid/app/Activity;

.field public final synthetic f:Lmg/h;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lmg/o;Ljava/lang/String;Lah/z4;Landroid/app/Activity;Lmg/h;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/g;->a:Ljava/lang/String;

    iput-object p2, p0, Lmg/g;->b:Lmg/o;

    iput-object p3, p0, Lmg/g;->c:Ljava/lang/String;

    iput-object p4, p0, Lmg/g;->d:Lah/z4;

    iput-object p5, p0, Lmg/g;->e:Landroid/app/Activity;

    iput-object p6, p0, Lmg/g;->f:Lmg/h;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    new-instance v0, Lmg/r;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v3, p0, Lmg/g;->a:Ljava/lang/String;

    iget-object v6, p0, Lmg/g;->b:Lmg/o;

    iget-object v4, p0, Lmg/g;->c:Ljava/lang/String;

    invoke-virtual {v0, v3, v6, v4}, Lmg/r;->b(Ljava/lang/String;Lmg/o;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_5d

    const/4 v1, 0x2

    iget-object v2, p0, Lmg/g;->e:Landroid/app/Activity;

    if-eq v0, v1, :cond_2d

    const/4 v1, 0x3

    const/4 v3, 0x0

    if-eq v0, v1, :cond_25

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f130195

    :goto_21
    invoke-static {v0, v2, v3}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_62

    :cond_25
    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1303e6

    goto :goto_21

    :cond_2d
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    new-instance v1, Lmg/m;

    iget-object v5, p0, Lmg/g;->f:Lmg/h;

    invoke-direct/range {v1 .. v6}, Lmg/m;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lmg/h;Lmg/o;)V

    const-wide/16 v2, 0x0

    cmp-long v0, v7, v2

    if-gtz v0, :cond_51

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_62

    :cond_51
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v1, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_62

    :cond_5d
    iget-object v0, p0, Lmg/g;->d:Lah/z4;

    invoke-virtual {v0}, Lah/z4;->invoke()Ljava/lang/Object;

    :goto_62
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
