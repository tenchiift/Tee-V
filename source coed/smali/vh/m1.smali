###### Class vh.m1 (vh.m1)
.class public final Lvh/m1;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static final b:Lcc/n;

.field public static final c:I

.field public static final d:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static e:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lbg/c;

    const/16 v1, 0x11

    invoke-direct {v0, v1}, Lbg/c;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lvh/m1;->b:Lcc/n;

    const/16 v0, 0x133

    sput v0, Lvh/m1;->c:I

    new-instance v0, Landroid/util/LruCache;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    sput-object v0, Lvh/m1;->d:Landroid/util/LruCache;

    return-void
.end method

.method public static A(Landroid/app/Activity;)V
    .registers 24

    move-object/from16 v0, p0

    invoke-static {}, Lvh/m1;->n()Z

    move-result v1

    if-nez v1, :cond_9

    return-void

    :cond_9
    sget-boolean v1, Lkg/a;->c:Z

    const/4 v2, 0x0

    if-nez v1, :cond_11

    move-object v1, v2

    goto/16 :goto_85

    :cond_11
    sget-object v1, Lvh/z;->b:Ljava/lang/String;

    if-eqz v1, :cond_16

    goto :goto_45

    :cond_16
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-static {v1}, Ls1/a;->a(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    sget-object v3, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const-string v4, "ui-lang"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_34

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v3

    :cond_34
    sget-object v4, Lkg/g3;->m1:Lkg/g3;

    iget-object v4, v4, Lkg/g3;->a:Ljava/lang/String;

    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_43

    move-object v1, v3

    :cond_43
    sput-object v1, Lvh/z;->b:Ljava/lang/String;

    :goto_45
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/16 v4, 0xc43

    if-eq v3, v4, :cond_78

    const/16 v4, 0xe43

    if-eq v3, v4, :cond_6f

    const/16 v4, 0xe7e

    if-eq v3, v4, :cond_63

    const/16 v4, 0xe96

    if-eq v3, v4, :cond_5a

    goto :goto_80

    :cond_5a
    const-string v3, "uk"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_83

    goto :goto_80

    :cond_63
    const-string v3, "tr"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6c

    goto :goto_80

    :cond_6c
    const-string v1, "ottnav_tr"

    goto :goto_85

    :cond_6f
    const-string v3, "ru"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_83

    goto :goto_80

    :cond_78
    const-string v3, "be"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_83

    :goto_80
    const-string v1, "ottnav_global"

    goto :goto_85

    :cond_83
    const-string v1, "ottnavigator"

    :goto_85
    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f13043c

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    invoke-direct {v3, v4, v2, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lkg/a;->d:Ljava/lang/String;

    const/16 v4, 0xe

    const/4 v5, 0x1

    if-eqz v2, :cond_df

    const v2, 0x7f1301fe

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v9, Lgg/a;

    invoke-direct {v9, v4}, Lgg/a;-><init>(I)V

    new-instance v6, Loh/l;

    invoke-direct {v6, v0, v5}, Loh/l;-><init>(Landroid/app/Activity;I)V

    const v20, 0xffde

    const/4 v7, 0x1

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v10, 0x1

    const/4 v8, 0x0

    const/4 v11, 0x1

    const/4 v10, 0x0

    const/4 v12, 0x1

    const/4 v11, 0x0

    const/4 v13, 0x1

    const/4 v12, 0x0

    const/4 v14, 0x1

    const/4 v13, 0x0

    const/4 v15, 0x1

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/4 v15, 0x0

    const/16 v17, 0x1

    const/16 v16, 0x0

    const/16 v18, 0x1

    const/16 v17, 0x0

    const/16 v21, 0x1

    const/16 v18, 0x0

    move-object v4, v2

    const/4 v2, 0x1

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_e0

    :cond_df
    const/4 v2, 0x1

    :goto_e0
    sget-object v4, Lkg/a;->b:Ljava/lang/String;

    const/4 v5, 0x0

    if-eqz v4, :cond_1bb

    const v4, 0x7f13043e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_116

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    invoke-static {v7}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v8

    if-eqz v8, :cond_10e

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-static {v7, v8}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    goto :goto_112

    :cond_10e
    invoke-static {v7}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v7

    :goto_112
    invoke-static {v6, v7, v4, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    :cond_116
    invoke-virtual {v3, v4}, Lsh/h;->i(Ljava/lang/String;)V

    const v4, 0x7f130443

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v6, 0xf

    invoke-direct {v9, v6}, Lgg/a;-><init>(I)V

    new-instance v6, Lah/m2;

    const/16 v7, 0x16

    invoke-direct {v6, v0, v7}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    const v20, 0xffde

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v17, 0x0

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/4 v2, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f130440

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v5, 0x10

    invoke-direct {v9, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lkg/n;

    const/4 v6, 0x2

    invoke-direct {v5, v0, v6}, Lkg/n;-><init>(Landroid/app/Activity;I)V

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f13043f

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v5, 0x11

    invoke-direct {v9, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/u1;

    const/16 v6, 0xe

    invoke-direct {v5, v0, v6}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v4, 0x7f13043d

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v5, 0x12

    invoke-direct {v9, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/y0;

    const/16 v6, 0xf

    invoke-direct {v5, v0, v6}, Lah/y0;-><init>(Ljava/lang/Object;I)V

    move-object/from16 v19, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1bc

    :cond_1bb
    const/4 v2, 0x0

    :goto_1bc
    if-eqz v1, :cond_225

    const v4, 0x7f1302df

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_1f1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v6

    if-eqz v6, :cond_1e8

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-static {v2, v6}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    :goto_1e6
    const/4 v7, 0x1

    goto :goto_1ed

    :cond_1e8
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    goto :goto_1e6

    :goto_1ed
    invoke-static {v5, v2, v4, v7}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    :cond_1f1
    invoke-virtual {v3, v4}, Lsh/h;->i(Ljava/lang/String;)V

    const v2, 0x7f130442

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Lgg/a;

    const/16 v2, 0x13

    invoke-direct {v9, v2}, Lgg/a;-><init>(I)V

    new-instance v2, Lah/l4;

    const/16 v5, 0x9

    invoke-direct {v2, v5, v1, v0}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xffde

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

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v2

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_225
    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V
    .registers 6

    if-nez p0, :cond_30

    sget-object p0, Lag/g0;->c:Lcc/n;

    const/4 p0, -0x1

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p0, Lvh/m1$c;

    invoke-direct {p0, p1}, Lvh/m1$c;-><init>(Ljava/lang/String;)V

    const-wide/16 p1, 0x0

    cmp-long v2, v0, p1

    if-gtz v2, :cond_24

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_24
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_30
    :try_start_30
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_45

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object p0

    invoke-static {p0, p1, p2}, Lvh/m1;->C(Landroid/view/View;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_45} :catch_46

    :cond_45
    return-void

    :catch_46
    move-exception p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

.method public static C(Landroid/view/View;Ljava/lang/String;Ljava/lang/Number;)V
    .registers 13

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object v0

    iget v0, v0, Lag/c;->a:I

    if-lez v0, :cond_165

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_139

    const/4 v0, 0x0

    if-nez p2, :cond_2c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v2, 0x32

    if-ge p2, v2, :cond_2a

    const/4 p2, -0x1

    goto :goto_30

    :cond_2a
    const/4 p2, 0x0

    goto :goto_30

    :cond_2c
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    :goto_30
    sget-object v2, Lcom/google/android/material/snackbar/Snackbar;->B:[I

    const/4 v2, 0x0

    move-object v3, p0

    move-object v4, v2

    :cond_35
    instance-of v5, v3, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    if-eqz v5, :cond_3c

    check-cast v3, Landroid/view/ViewGroup;

    goto :goto_5e

    :cond_3c
    instance-of v5, v3, Landroid/widget/FrameLayout;

    if-eqz v5, :cond_4f

    invoke-virtual {v3}, Landroid/view/View;->getId()I

    move-result v4

    const v5, 0x1020002

    if-ne v4, v5, :cond_4c

    check-cast v3, Landroid/view/ViewGroup;

    goto :goto_5e

    :cond_4c
    move-object v4, v3

    check-cast v4, Landroid/view/ViewGroup;

    :cond_4f
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v5, v3, Landroid/view/View;

    if-eqz v5, :cond_5a

    check-cast v3, Landroid/view/View;

    goto :goto_5b

    :cond_5a
    move-object v3, v2

    :goto_5b
    if-nez v3, :cond_35

    move-object v3, v4

    :goto_5e
    if-eqz v3, :cond_131

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v5

    sget-object v6, Lcom/google/android/material/snackbar/Snackbar;->B:[I

    invoke-virtual {v4, v6}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    const/4 v8, 0x1

    invoke-virtual {v6, v8, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v7, v1, :cond_82

    if-eq v9, v1, :cond_82

    const v1, 0x7f0d0158

    goto :goto_85

    :cond_82
    const v1, 0x7f0d0075

    :goto_85
    invoke-virtual {v5, v1, v3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    new-instance v5, Lcom/google/android/material/snackbar/Snackbar;

    invoke-direct {v5, v4, v3, v1, v1}, Lcom/google/android/material/snackbar/Snackbar;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/google/android/material/snackbar/SnackbarContentLayout;Lcom/google/android/material/snackbar/SnackbarContentLayout;)V

    iget-object v1, v5, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->i:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/snackbar/SnackbarContentLayout;

    invoke-virtual {v1}, Lcom/google/android/material/snackbar/SnackbarContentLayout;->getMessageView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iput p2, v5, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->k:I

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object p1

    invoke-virtual {p1}, Lag/c;->a()Landroid/app/Activity;

    move-result-object p1

    if-eqz p1, :cond_b2

    goto :goto_b6

    :cond_b2
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    :goto_b6
    const p0, 0x7f040086

    invoke-static {p0, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    iget-object p1, v5, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->i:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;

    invoke-virtual {p1, p0}, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    invoke-static {}, Lcom/google/android/material/snackbar/g;->b()Lcom/google/android/material/snackbar/g;

    move-result-object p0

    invoke-virtual {v5}, Lcom/google/android/material/snackbar/Snackbar;->h()I

    move-result p1

    iget-object p2, v5, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->t:Lcom/google/android/material/snackbar/BaseTransientBottomBar$e;

    iget-object v1, p0, Lcom/google/android/material/snackbar/g;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_d3
    invoke-virtual {p0, p2}, Lcom/google/android/material/snackbar/g;->c(Lcom/google/android/material/snackbar/g$b;)Z

    move-result v3

    if-eqz v3, :cond_eb

    iget-object p2, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    iput p1, p2, Lcom/google/android/material/snackbar/g$c;->b:I

    iget-object p1, p0, Lcom/google/android/material/snackbar/g;->b:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    invoke-virtual {p0, p1}, Lcom/google/android/material/snackbar/g;->f(Lcom/google/android/material/snackbar/g$c;)V

    monitor-exit v1

    return-void

    :catchall_e9
    move-exception p0

    goto :goto_12f

    :cond_eb
    iget-object v3, p0, Lcom/google/android/material/snackbar/g;->d:Lcom/google/android/material/snackbar/g$c;

    if-eqz v3, :cond_f8

    iget-object v3, v3, Lcom/google/android/material/snackbar/g$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p2, :cond_f8

    const/4 v0, 0x1

    :cond_f8
    if-eqz v0, :cond_ff

    iget-object p2, p0, Lcom/google/android/material/snackbar/g;->d:Lcom/google/android/material/snackbar/g$c;

    iput p1, p2, Lcom/google/android/material/snackbar/g$c;->b:I

    goto :goto_106

    :cond_ff
    new-instance v0, Lcom/google/android/material/snackbar/g$c;

    invoke-direct {v0, p1, p2}, Lcom/google/android/material/snackbar/g$c;-><init>(ILcom/google/android/material/snackbar/BaseTransientBottomBar$e;)V

    iput-object v0, p0, Lcom/google/android/material/snackbar/g;->d:Lcom/google/android/material/snackbar/g$c;

    :goto_106
    iget-object p1, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    if-eqz p1, :cond_113

    const/4 p2, 0x4

    invoke-virtual {p0, p1, p2}, Lcom/google/android/material/snackbar/g;->a(Lcom/google/android/material/snackbar/g$c;I)Z

    move-result p1

    if-eqz p1, :cond_113

    monitor-exit v1

    return-void

    :cond_113
    iput-object v2, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    iget-object p1, p0, Lcom/google/android/material/snackbar/g;->d:Lcom/google/android/material/snackbar/g$c;

    if-eqz p1, :cond_12d

    iput-object p1, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    iput-object v2, p0, Lcom/google/android/material/snackbar/g;->d:Lcom/google/android/material/snackbar/g$c;

    iget-object p1, p1, Lcom/google/android/material/snackbar/g$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/snackbar/g$b;

    if-eqz p1, :cond_12b

    invoke-interface {p1}, Lcom/google/android/material/snackbar/g$b;->show()V

    goto :goto_12d

    :cond_12b
    iput-object v2, p0, Lcom/google/android/material/snackbar/g;->c:Lcom/google/android/material/snackbar/g$c;

    :cond_12d
    :goto_12d
    monitor-exit v1

    return-void

    :goto_12f
    monitor-exit v1
    :try_end_130
    .catchall {:try_start_d3 .. :try_end_130} :catchall_e9

    throw p0

    :cond_131
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "No suitable parent found from the given view. Please provide a valid view."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_139
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p2, Lvh/m1$b;

    invoke-direct {p2, p0, p1}, Lvh/m1$b;-><init>(Landroid/view/View;Ljava/lang/String;)V

    const-wide/16 p0, 0x0

    cmp-long v2, v0, p0

    if-gtz v2, :cond_15a

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_15a
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_165
    return-void
.end method

.method public static synthetic D(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void
.end method

.method public static varargs a([Landroid/view/View;)V
    .registers 7

    array-length v0, p0

    if-nez v0, :cond_4

    goto :goto_58

    :cond_4
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v0, :cond_11

    aget-object v3, p0, v2

    if-eqz v3, :cond_e

    goto :goto_12

    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_11
    const/4 v3, 0x0

    :goto_12
    if-nez v3, :cond_15

    goto :goto_58

    :cond_15
    invoke-static {v3}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_58

    :cond_1c
    sget-object v0, Lkg/f3;->B:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->d()I

    move-result v0

    if-eqz v0, :cond_40

    const/4 v2, 0x1

    if-eq v0, v2, :cond_28

    goto :goto_58

    :cond_28
    array-length v0, p0

    :goto_29
    if-ge v1, v0, :cond_58

    aget-object v2, p0, v1

    if-eqz v2, :cond_3d

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f020005

    invoke-static {v4, v5}, Landroid/animation/AnimatorInflater;->loadStateListAnimator(Landroid/content/Context;I)Landroid/animation/StateListAnimator;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    :cond_3d
    add-int/lit8 v1, v1, 0x1

    goto :goto_29

    :cond_40
    array-length v0, p0

    :goto_41
    if-ge v1, v0, :cond_58

    aget-object v2, p0, v1

    if-eqz v2, :cond_55

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f020006

    invoke-static {v4, v5}, Landroid/animation/AnimatorInflater;->loadStateListAnimator(Landroid/content/Context;I)Landroid/animation/StateListAnimator;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    :cond_55
    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    :cond_58
    :goto_58
    return-void
.end method

.method public static b(Landroid/view/Window;)V
    .registers 11

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean v0, Lkg/v0$a;->p:Z

    if-eqz v0, :cond_87

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_10

    goto/16 :goto_87

    :cond_10
    sget-object v0, Lkg/g3;->v1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-nez v1, :cond_1b

    goto :goto_87

    :cond_1b
    if-eqz p0, :cond_87

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_87

    const v2, 0x1020002

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_2d

    goto :goto_87

    :cond_2d
    if-gez v1, :cond_7a

    invoke-virtual {p0}, Landroid/view/Window;->getContext()Landroid/content/Context;

    move-result-object p0

    instance-of v2, p0, Landroid/app/Activity;

    if-eqz v2, :cond_3a

    check-cast p0, Landroid/app/Activity;

    goto :goto_3b

    :cond_3a
    const/4 p0, 0x0

    :goto_3b
    if-nez p0, :cond_3e

    goto :goto_87

    :cond_3e
    invoke-static {p0}, Lvh/m1;->v(Landroid/app/Activity;)Lcc/j;

    move-result-object p0

    iget-object v2, p0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iget-object p0, p0, Lcc/j;->b:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    mul-int v3, v3, v2

    int-to-double v2, v3

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    const/4 v6, 0x2

    int-to-double v6, v6

    div-double/2addr v2, v6

    double-to-int v2, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    mul-int v1, v1, p0

    int-to-double v8, v1

    div-double/2addr v8, v4

    div-double/2addr v8, v6

    double-to-int p0, v8

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    if-ne v1, v2, :cond_76

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    if-eq v1, p0, :cond_87

    :cond_76
    invoke-virtual {v0, v2, p0, v2, p0}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_7a
    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result p0

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    if-eq v1, p0, :cond_87

    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/view/View;->setPadding(IIII)V

    :cond_87
    :goto_87
    return-void
.end method

.method public static c(ILandroid/content/Context;)I
    .registers 5

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_13
    filled-new-array {p0}, [I

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v0
.end method

.method public static d(ILandroid/content/Context;)F
    .registers 5

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v1, Lvh/m1;->d:Landroid/util/LruCache;

    invoke-virtual {v1, v0}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    int-to-float p0, p0

    return p0

    :cond_14
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget v0, v0, Landroid/util/TypedValue;->data:I

    filled-new-array {p0}, [I

    move-result-object v2

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p0, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    int-to-float p0, v0

    return p0
.end method

.method public static e(Ljava/lang/Integer;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-nez p0, :cond_9

    const-string p0, ""

    return-object p0

    :cond_9
    const/16 v0, 0x3e7

    if-le p0, v0, :cond_10

    const-string p0, "999+"

    return-object p0

    :cond_10
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static f(Lng/e;)Ljava/lang/String;
    .registers 2

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lah/v1;->h(Lng/e;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u2606 "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1b
    invoke-virtual {p0}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static g(Lng/c;Lng/e;)Ljava/lang/String;
    .registers 4

    invoke-static {}, Lvh/m1;->z()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {p1}, Lvh/m1;->f(Lng/e;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->i:Lah/v1;

    const/4 v1, 0x4

    invoke-static {v0, p1, p0, v1}, Lah/v1;->j(Lah/v1;Lng/e;Lng/c;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    if-gt v1, p0, :cond_23

    const/16 v1, 0x2710

    if-ge p0, v1, :cond_23

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    :goto_24
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-static {p1}, Lvh/m1;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    const-string v0, ". "

    invoke-static {p0, v0, p1}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_35
    invoke-static {p1}, Lvh/m1;->f(Lng/e;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static h(Z)I
    .registers 2

    const/4 v0, 0x1

    if-ne p0, v0, :cond_6

    sget p0, Lvh/m1;->c:I

    return p0

    :cond_6
    if-nez p0, :cond_b

    const/16 p0, 0x12f

    return p0

    :cond_b
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method

.method public static i(Landroid/app/Activity;Lpc/a;Lpc/l;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130477

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    invoke-direct {v3, v4, v1, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v4, 0x7f130147

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x414

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v6, Loh/d1;

    invoke-direct {v6, v0, v1, v2, v5}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v20, 0xffbe

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/4 v4, 0x3

    invoke-static {v1, v4}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_5e
    :goto_5e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_77

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lng/c;

    iget-object v6, v6, Lng/c;->a:Log/i;

    invoke-virtual {v6}, Log/i;->k()Z

    move-result v6

    if-nez v6, :cond_5e

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5e

    :cond_77
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v4}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_85
    if-ge v6, v5, :cond_ac

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Lng/c;

    invoke-virtual {v7}, Lng/c;->p()Lah/r;

    move-result-object v8

    iget-object v8, v8, Lah/r;->g:Ljava/lang/String;

    if-eqz v8, :cond_a1

    iget-object v9, v7, Lng/c;->b:Ljava/lang/String;

    const-string v10, " / "

    invoke-static {v8, v10, v9}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_a3

    :cond_a1
    iget-object v8, v7, Lng/c;->b:Ljava/lang/String;

    :cond_a3
    new-instance v9, Lcc/j;

    invoke-direct {v9, v8, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_85

    :cond_ac
    new-instance v4, Loh/j2;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Loh/j2;-><init>(I)V

    invoke-static {v1, v4}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_bc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_fc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v5, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lng/c;

    iget-object v6, v4, Lng/c;->a:Log/i;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v6, v6, Log/i;->b:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    new-instance v6, Lah/z3;

    const/16 v7, 0xf

    invoke-direct {v6, v7, v2, v4}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v20, 0xff9e

    move-object v4, v5

    const/4 v5, 0x0

    move-object/from16 v19, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_bc

    :cond_fc
    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static j(Landroid/app/Activity;)Landroid/view/Display;
    .registers 3

    sget-boolean v0, Lvh/m1;->a:Z

    if-nez v0, :cond_12

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_12

    :try_start_a
    invoke-virtual {p0}, Landroid/app/Activity;->getDisplay()Landroid/view/Display;

    move-result-object p0
    :try_end_e
    .catchall {:try_start_a .. :try_end_e} :catchall_f

    return-object p0

    :catchall_f
    const/4 v0, 0x1

    sput-boolean v0, Lvh/m1;->a:Z

    :cond_12
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    return-object p0
.end method

.method public static k(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 7

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-nez v0, :cond_28

    sget-object v0, Lkg/a;->b:Ljava/lang/String;

    if-nez v0, :cond_9

    goto :goto_28

    :cond_9
    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130441

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v1, Lag/e;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p1, p0}, Lag/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, p0, v4, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    :cond_28
    :goto_28
    return-void
.end method

.method public static l(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    if-nez p0, :cond_3

    goto :goto_19

    :cond_3
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_a

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_a
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_19

    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lvh/m1;->l(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    return-object p0

    :cond_19
    :goto_19
    const/4 p0, 0x0

    return-object p0
.end method

.method public static m(I)I
    .registers 3

    if-gtz p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    int-to-float p0, p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-float p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static n()Z
    .registers 1

    sget-object v0, Lkg/a;->b:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    sget-boolean v0, Lkg/a;->c:Z

    if-eqz v0, :cond_b

    :goto_9
    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method public static o(Landroid/app/Activity;)Lstudio/scillarium/ottnavigator/c;
    .registers 3

    instance-of v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    check-cast p0, Lstudio/scillarium/ottnavigator/MainActivity;

    goto :goto_9

    :cond_8
    move-object p0, v1

    :goto_9
    if-eqz p0, :cond_10

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object p0

    return-object p0

    :cond_10
    return-object v1
.end method

.method public static p(Landroid/view/View;)Z
    .registers 3

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    sget-boolean v0, Lkg/v0$a;->p:Z

    const/4 v1, 0x1

    if-nez v0, :cond_8

    goto :goto_15

    :cond_8
    sget-boolean v0, Lvh/m1;->e:Z

    if-eqz v0, :cond_d

    goto :goto_15

    :cond_d
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_16

    :goto_15
    return v1

    :cond_16
    if-eqz p0, :cond_21

    invoke-virtual {p0}, Landroid/view/View;->isInTouchMode()Z

    move-result p0

    if-ne p0, v1, :cond_21

    sput-boolean v1, Lvh/m1;->e:Z

    return v1

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method public static q(Landroid/view/View;)Z
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_28

    :cond_7
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-ne v1, v2, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    if-ne p0, v0, :cond_28

    const/4 p0, 0x1

    return p0

    :cond_28
    :goto_28
    const/4 p0, 0x0

    return p0
.end method

.method public static r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;
    .registers 29

    move/from16 v0, p6

    const-wide v1, 0x3fe999999999999aL    # 0.8

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    and-int/lit8 v2, v0, 0x2

    const-string v3, " "

    if-eqz v2, :cond_13

    move-object v5, v3

    goto :goto_15

    :cond_13
    move-object/from16 v5, p1

    :goto_15
    and-int/lit8 v2, v0, 0x20

    const/4 v4, 0x0

    if-eqz v2, :cond_1c

    move-object v2, v4

    goto :goto_1e

    :cond_1c
    move-object/from16 v2, p4

    :goto_1e
    and-int/lit8 v6, v0, 0x40

    if-eqz v6, :cond_23

    move-object v1, v4

    :cond_23
    and-int/lit16 v0, v0, 0x80

    const/4 v4, 0x1

    const/4 v10, 0x0

    if-eqz v0, :cond_32

    new-instance v0, Luc/f;

    const v6, 0x7fffffff

    invoke-direct {v0, v10, v6, v4}, Luc/d;-><init>(III)V

    goto :goto_34

    :cond_32
    move-object/from16 v0, p5

    :goto_34
    iget v11, v0, Luc/d;->b:I

    iget v0, v0, Luc/d;->a:I

    if-eqz p0, :cond_fa

    invoke-interface/range {p0 .. p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_42

    goto/16 :goto_fa

    :cond_42
    invoke-virtual/range {p0 .. p0}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/16 v12, 0x21

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    if-ne v6, v4, :cond_99

    if-ltz v11, :cond_92

    if-gtz v0, :cond_92

    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-static/range {p0 .. p0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    new-instance v15, Llh/w;

    if-eqz v2, :cond_73

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    move-wide/from16 v18, v2

    goto :goto_75

    :cond_73
    move-wide/from16 v18, v13

    :goto_75
    if-eqz v1, :cond_7b

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    :cond_7b
    move/from16 v17, p2

    move/from16 v16, p3

    move-wide/from16 v20, v13

    invoke-direct/range {v15 .. v21}, Llh/w;-><init>(IIDD)V

    invoke-static/range {p0 .. p0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, v15, v10, v1, v12}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v0

    :cond_92
    invoke-static/range {p0 .. p0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    return-object v0

    :cond_99
    new-instance v15, Landroid/text/SpannableStringBuilder;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v4, p0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v16, v5

    invoke-direct {v15, v3}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    invoke-interface/range {p0 .. p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    const/4 v3, 0x0

    :goto_b0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f9

    add-int/lit8 v18, v10, 0x1

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v19, v4

    check-cast v19, Ljava/lang/String;

    if-gt v10, v11, :cond_ea

    if-gt v0, v10, :cond_ea

    move v10, v3

    new-instance v3, Llh/w;

    if-eqz v2, :cond_cf

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    move-wide v6, v4

    goto :goto_d0

    :cond_cf
    move-wide v6, v13

    :goto_d0
    if-eqz v1, :cond_dc

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    move-wide v8, v4

    :goto_d7
    move/from16 v5, p2

    move/from16 v4, p3

    goto :goto_de

    :cond_dc
    move-wide v8, v13

    goto :goto_d7

    :goto_de
    invoke-direct/range {v3 .. v9}, Llh/w;-><init>(IIDD)V

    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v10

    invoke-virtual {v15, v3, v10, v4, v12}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_eb

    :cond_ea
    move v10, v3

    :goto_eb
    invoke-virtual/range {v19 .. v19}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v3

    add-int v3, v4, v10

    move/from16 v10, v18

    goto :goto_b0

    :cond_f9
    return-object v15

    :cond_fa
    :goto_fa
    const-string v0, ""

    return-object v0
.end method

.method public static s(I)I
    .registers 1

    packed-switch p0, :pswitch_data_1c

    const/16 p0, 0xc

    return p0

    :pswitch_6
    const/16 p0, 0xb

    return p0

    :pswitch_9
    const/16 p0, 0xa

    return p0

    :pswitch_c
    const/16 p0, 0x9

    return p0

    :pswitch_f
    const/16 p0, 0x8

    return p0

    :pswitch_12
    const/4 p0, 0x7

    return p0

    :pswitch_14
    const/4 p0, 0x6

    return p0

    :pswitch_16
    const/4 p0, 0x5

    return p0

    :pswitch_18
    const/4 p0, 0x4

    return p0

    :pswitch_1a
    const/4 p0, 0x3

    return p0

    :pswitch_data_1c
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method public static t(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 4

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_5

    goto :goto_9

    :cond_5
    sget-object v0, Lkg/a;->d:Ljava/lang/String;

    if-nez v0, :cond_a

    :goto_9
    return-void

    :cond_a
    if-eqz p1, :cond_12

    const-string v1, "#"

    invoke-static {v0, v1, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_12
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-static {p1, p0}, Lvh/m1;->u(Landroid/net/Uri;Landroid/app/Activity;)V

    return-void
.end method

.method public static u(Landroid/net/Uri;Landroid/app/Activity;)V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v1

    if-eqz v1, :cond_17

    new-instance v1, Lsh/b2;

    invoke-virtual {p0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v0, v2, v3}, Lsh/b2;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v1, p1}, Lsh/b2;->m(Landroid/app/Activity;)V

    return-void

    :cond_17
    new-instance v1, Ls/e$e;

    invoke-direct {v1}, Ls/e$e;-><init>()V

    iget-object v2, v1, Ls/e$e;->a:Landroid/content/Intent;

    const-string v3, "android.support.customtabs.extra.ENABLE_URLBAR_HIDING"

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {v1}, Ls/e$e;->a()Ls/e;

    move-result-object v1

    iget-object v2, v1, Ls/e;->a:Landroid/content/Intent;

    invoke-virtual {v2, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v1, v1, Ls/e;->b:Landroid/os/Bundle;

    invoke-virtual {p1, v2, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V
    :try_end_32
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1 .. :try_end_32} :catch_33

    return-void

    :catch_33
    :try_start_33
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {p1, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_40
    .catch Landroid/content/ActivityNotFoundException; {:try_start_33 .. :try_end_40} :catch_41

    goto :goto_46

    :catch_41
    const-string p0, "No browser available"

    invoke-static {p1, p0, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_46
    return-void
.end method

.method public static v(Landroid/app/Activity;)Lcc/j;
    .registers 3

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-static {p0}, Lvh/m1;->j(Landroid/app/Activity;)Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p0, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v1
.end method

.method public static w(Lstudio/scillarium/icon/IconView;I)V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f04027c

    invoke-static {v1, v0}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v1

    new-instance v2, Ltd/a;

    invoke-direct {v2, v0}, Ltd/a;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v2, p1}, Ltd/a;->c(Ljava/lang/Integer;)V

    invoke-virtual {v2, v1}, Ltd/a;->b(I)V

    invoke-virtual {v2}, Ltd/a;->a()Ltd/a$a;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static x(Landroid/widget/ListView;I)V
    .registers 4

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    if-lez p1, :cond_14

    const/16 v0, 0x28

    invoke-static {v0}, Lvh/m1;->m(I)I

    move-result v0

    const/4 v1, 0x3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    mul-int v0, v0, v1

    :cond_14
    invoke-virtual {p0, p1, v0}, Landroid/widget/AbsListView;->setSelectionFromTop(II)V

    return-void
.end method

.method public static y(Landroid/app/Activity;)Z
    .registers 2

    instance-of v0, p0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-nez v0, :cond_9

    instance-of p0, p0, Lstudio/scillarium/ottnavigator/EditProviderActivity;

    if-nez p0, :cond_9

    goto :goto_11

    :cond_9
    sget-boolean p0, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    invoke-static {}, Lstudio/scillarium/ottnavigator/MainActivity$a;->a()Z

    move-result p0

    if-nez p0, :cond_13

    :goto_11
    const/4 p0, 0x0

    return p0

    :cond_13
    sget-boolean p0, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    return p0
.end method

.method public static z()Z
    .registers 4

    sget-object v0, Lkg/g3;->p3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    const/4 v2, -0x1

    if-eq v0, v2, :cond_32

    if-eq v0, v1, :cond_31

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->a0:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lkg/g3$a;->n(Lkg/g3$a;Ljava/lang/String;)Lvh/c0$b;

    move-result-object v0

    sget-object v2, Lvh/c0$b;->d:Lvh/c0$b;

    if-ne v0, v2, :cond_1e

    goto :goto_31

    :cond_1e
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_32

    const/4 v0, 0x0

    invoke-static {v0}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_32

    :cond_31
    :goto_31
    return v1

    :cond_32
    const/4 v0, 0x0

    return v0
.end method

###### Class vh.m1.a (vh.m1$a)
.class public final Lvh/m1$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z


# virtual methods
.method public final a(ILandroid/view/KeyEvent;)Z
    .registers 5

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_3a

    sget-object v0, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    sget-object v0, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    sget-object v0, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3a

    :cond_2a
    iget-boolean p1, p0, Lvh/m1$a;->a:Z

    if-nez p1, :cond_3a

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    const/4 p2, 0x1

    if-lez p1, :cond_38

    sget-object p1, Lag/g0;->c:Lcc/n;

    return p2

    :cond_38
    iput-boolean p2, p0, Lvh/m1$a;->a:Z

    :cond_3a
    const/4 p1, 0x0

    return p1
.end method

###### Class vh.m1.b (vh.m1$b)
.class public final Lvh/m1$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/m1$b;->a:Landroid/view/View;

    iput-object p2, p0, Lvh/m1$b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, p0, Lvh/m1$b;->a:Landroid/view/View;

    iget-object v2, p0, Lvh/m1$b;->b:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lvh/m1;->C(Landroid/view/View;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class vh.m1.c (vh.m1$c)
.class public final Lvh/m1$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/m1$c;->a:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    iget-object v1, p0, Lvh/m1$c;->a:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
