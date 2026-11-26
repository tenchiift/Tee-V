###### Class androidx.appcompat.app.m (androidx.appcompat.app.m)
.class public final Landroidx/appcompat/app/m;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/t;
.implements Lcom/google/android/gms/tasks/OnFailureListener;
.implements Lcom/google/android/gms/tasks/OnSuccessListener;
.implements Lz3/b$a;


# instance fields
.field public final a:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;Lt0/x0;)Lt0/x0;
    .registers 21

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    invoke-virtual {v1}, Lt0/x0;->d()I

    move-result v2

    move-object/from16 v3, p0

    iget-object v4, v3, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    check-cast v4, Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v5, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-virtual {v1}, Lt0/x0;->d()I

    move-result v6

    iget-object v7, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v8, 0x1d

    if-eqz v7, :cond_167

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v7, v7, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v7, :cond_167

    iget-object v7, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup$MarginLayoutParams;

    iget-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v11}, Landroid/view/View;->isShown()Z

    move-result v11

    const/4 v12, 0x1

    if-eqz v11, :cond_151

    iget-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->d0:Landroid/graphics/Rect;

    if-nez v11, :cond_45

    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    iput-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->d0:Landroid/graphics/Rect;

    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11}, Landroid/graphics/Rect;-><init>()V

    iput-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->e0:Landroid/graphics/Rect;

    :cond_45
    iget-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->d0:Landroid/graphics/Rect;

    iget-object v13, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->e0:Landroid/graphics/Rect;

    invoke-virtual {v1}, Lt0/x0;->b()I

    move-result v14

    invoke-virtual {v1}, Lt0/x0;->d()I

    move-result v15

    const/16 v16, 0x0

    invoke-virtual {v1}, Lt0/x0;->c()I

    move-result v10

    invoke-virtual {v1}, Lt0/x0;->a()I

    move-result v9

    invoke-virtual {v11, v14, v15, v10, v9}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v9, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v10, v8, :cond_6a

    sget-boolean v10, Landroidx/appcompat/widget/c1;->a:Z

    invoke-static {v9, v11, v13}, Landroidx/appcompat/widget/c1$a;->a(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V

    goto :goto_9f

    :cond_6a
    sget-boolean v10, Landroidx/appcompat/widget/c1;->a:Z

    const/4 v14, 0x2

    if-nez v10, :cond_90

    sput-boolean v12, Landroidx/appcompat/widget/c1;->a:Z

    :try_start_71
    const-class v10, Landroid/view/View;

    const-string v15, "computeFitSystemWindows"

    new-array v8, v14, [Ljava/lang/Class;

    const-class v17, Landroid/graphics/Rect;

    aput-object v17, v8, v16

    aput-object v17, v8, v12

    invoke-virtual {v10, v15, v8}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    sput-object v8, Landroidx/appcompat/widget/c1;->b:Ljava/lang/reflect/Method;

    invoke-virtual {v8}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result v8

    if-nez v8, :cond_90

    sget-object v8, Landroidx/appcompat/widget/c1;->b:Ljava/lang/reflect/Method;

    invoke-virtual {v8, v12}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_8e
    .catch Ljava/lang/NoSuchMethodException; {:try_start_71 .. :try_end_8e} :catch_8f

    goto :goto_90

    :catch_8f
    nop

    :cond_90
    :goto_90
    sget-object v8, Landroidx/appcompat/widget/c1;->b:Ljava/lang/reflect/Method;

    if-eqz v8, :cond_9f

    :try_start_94
    new-array v10, v14, [Ljava/lang/Object;

    aput-object v11, v10, v16

    aput-object v13, v10, v12

    invoke-virtual {v8, v9, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9d
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_9d} :catch_9e

    goto :goto_9f

    :catch_9e
    nop

    :cond_9f
    :goto_9f
    iget v8, v11, Landroid/graphics/Rect;->top:I

    iget v9, v11, Landroid/graphics/Rect;->left:I

    iget v10, v11, Landroid/graphics/Rect;->right:I

    iget-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    invoke-static {v11}, Lt0/i0;->i(Landroid/view/View;)Lt0/x0;

    move-result-object v11

    if-nez v11, :cond_af

    const/4 v13, 0x0

    goto :goto_b3

    :cond_af
    invoke-virtual {v11}, Lt0/x0;->b()I

    move-result v13

    :goto_b3
    if-nez v11, :cond_b7

    const/4 v11, 0x0

    goto :goto_bb

    :cond_b7
    invoke-virtual {v11}, Lt0/x0;->c()I

    move-result v11

    :goto_bb
    iget v14, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v14, v8, :cond_ca

    iget v14, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v14, v9, :cond_ca

    iget v14, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v14, v10, :cond_c8

    goto :goto_ca

    :cond_c8
    const/4 v9, 0x0

    goto :goto_d1

    :cond_ca
    :goto_ca
    iput v8, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iput v9, v7, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v10, v7, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    const/4 v9, 0x1

    :goto_d1
    if-lez v8, :cond_f9

    iget-object v8, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    if-nez v8, :cond_f9

    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v8, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    const/16 v10, 0x8

    invoke-virtual {v8, v10}, Landroid/view/View;->setVisibility(I)V

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    iget v14, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/16 v15, 0x33

    const/4 v10, -0x1

    invoke-direct {v8, v10, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v13, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iget-object v11, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    iget-object v13, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    invoke-virtual {v11, v13, v10, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_11c

    :cond_f9
    iget-object v8, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    if-eqz v8, :cond_11c

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v10, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget v14, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-ne v10, v14, :cond_111

    iget v10, v8, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v10, v13, :cond_111

    iget v10, v8, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-eq v10, v11, :cond_11c

    :cond_111
    iput v14, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iput v13, v8, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iput v11, v8, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    iget-object v10, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    invoke-virtual {v10, v8}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11c
    :goto_11c
    iget-object v8, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    if-eqz v8, :cond_121

    goto :goto_122

    :cond_121
    const/4 v12, 0x0

    :goto_122
    if-eqz v12, :cond_146

    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_146

    iget-object v8, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getWindowSystemUiVisibility()I

    move-result v10

    and-int/lit16 v10, v10, 0x2000

    if-eqz v10, :cond_13c

    const v10, 0x7f060006

    invoke-static {v10, v5}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v5

    goto :goto_143

    :cond_13c
    const v10, 0x7f060005

    invoke-static {v10, v5}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result v5

    :goto_143
    invoke-virtual {v8, v5}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_146
    iget-boolean v5, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->I:Z

    if-nez v5, :cond_14d

    if-eqz v12, :cond_14d

    const/4 v6, 0x0

    :cond_14d
    move v8, v12

    const/4 v5, 0x0

    move v12, v9

    goto :goto_15f

    :cond_151
    const/16 v16, 0x0

    iget v5, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    if-eqz v5, :cond_15c

    const/4 v5, 0x0

    iput v5, v7, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    const/4 v8, 0x0

    goto :goto_15f

    :cond_15c
    const/4 v5, 0x0

    const/4 v8, 0x0

    const/4 v12, 0x0

    :goto_15f
    if-eqz v12, :cond_169

    iget-object v9, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v9, v7}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_169

    :cond_167
    const/4 v5, 0x0

    const/4 v8, 0x0

    :cond_169
    :goto_169
    iget-object v4, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->D:Landroid/view/View;

    if-eqz v4, :cond_176

    if-eqz v8, :cond_171

    const/4 v9, 0x0

    goto :goto_173

    :cond_171
    const/16 v9, 0x8

    :goto_173
    invoke-virtual {v4, v9}, Landroid/view/View;->setVisibility(I)V

    :cond_176
    if-eq v2, v6, :cond_1be

    invoke-virtual {v1}, Lt0/x0;->b()I

    move-result v2

    invoke-virtual {v1}, Lt0/x0;->c()I

    move-result v4

    invoke-virtual {v1}, Lt0/x0;->a()I

    move-result v5

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v8, 0x22

    if-lt v7, v8, :cond_190

    new-instance v7, Lt0/x0$f;

    invoke-direct {v7, v1}, Lt0/x0$f;-><init>(Lt0/x0;)V

    goto :goto_1b3

    :cond_190
    const/16 v8, 0x1f

    if-lt v7, v8, :cond_19a

    new-instance v7, Lt0/x0$e;

    invoke-direct {v7, v1}, Lt0/x0$e;-><init>(Lt0/x0;)V

    goto :goto_1b3

    :cond_19a
    const/16 v8, 0x1e

    if-lt v7, v8, :cond_1a4

    new-instance v7, Lt0/x0$d;

    invoke-direct {v7, v1}, Lt0/x0$d;-><init>(Lt0/x0;)V

    goto :goto_1b3

    :cond_1a4
    const/16 v8, 0x1d

    if-lt v7, v8, :cond_1ae

    new-instance v7, Lt0/x0$c;

    invoke-direct {v7, v1}, Lt0/x0$c;-><init>(Lt0/x0;)V

    goto :goto_1b3

    :cond_1ae
    new-instance v7, Lt0/x0$b;

    invoke-direct {v7, v1}, Lt0/x0$b;-><init>(Lt0/x0;)V

    :goto_1b3
    invoke-static {v2, v6, v4, v5}, Ll0/b;->c(IIII)Ll0/b;

    move-result-object v1

    invoke-virtual {v7, v1}, Lt0/x0$g;->g(Ll0/b;)V

    invoke-virtual {v7}, Lt0/x0$g;->b()Lt0/x0;

    move-result-object v1

    :cond_1be
    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-virtual {v1}, Lt0/x0;->f()Landroid/view/WindowInsets;

    move-result-object v2

    if-eqz v2, :cond_1d4

    invoke-static {v0, v2}, Lt0/i0$c;->b(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/view/WindowInsets;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d4

    invoke-static {v0, v4}, Lt0/x0;->g(Landroid/view/View;Landroid/view/WindowInsets;)Lt0/x0;

    move-result-object v1

    :cond_1d4
    return-object v1
.end method

.method public execute()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    check-cast v0, Ly3/c;

    invoke-interface {v0}, Ly3/c;->e()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .registers 8

    iget-object v0, p0, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/internal/cast/i;

    sget-object v1, Lcom/google/android/gms/internal/cast/i;->f:Lo7/b;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    iget-object v4, v1, Lo7/b;->a:Ljava/lang/String;

    const-string v5, "Error storing session"

    invoke-virtual {v1, v5, v3}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object p1, v0, Lcom/google/android/gms/internal/cast/i;->d:Lcom/google/android/gms/internal/cast/l5;

    if-eqz p1, :cond_1b

    invoke-virtual {p1, v2}, Lcom/google/android/gms/internal/cast/k5;->cancel(Z)Z

    :cond_1b
    return-void
.end method

.method public onSuccess(Ljava/lang/Object;)V
    .registers 16

    iget-object v0, p0, Landroidx/appcompat/app/m;->a:Ljava/lang/Object;

    check-cast v0, Lj7/b;

    check-cast p1, Landroid/os/Bundle;

    const-string v1, "com.google.android.gms.cast.FLAG_CLIENT_SESSION_ANALYTICS_ENABLED"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "com.google.android.gms.cast.FLAG_CLIENT_FEATURE_USAGE_ANALYTICS_ENABLED"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v1, :cond_18

    if-eqz v2, :cond_fd

    const/4 v2, 0x1

    :cond_18
    iget-object v4, v0, Lj7/b;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v5, v0, Lj7/b;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".client_cast_analytics_data"

    invoke-static {v5, v6}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lj7/b;->a:Landroid/content/Context;

    invoke-static {v6}, Ls3/k;->b(Landroid/content/Context;)V

    invoke-static {}, Ls3/k;->a()Ls3/k;

    move-result-object v6

    sget-object v7, Lq3/a;->e:Lq3/a;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v7, :cond_46

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lq3/a;->d:Ljava/util/Set;

    invoke-static {v8}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v8

    goto :goto_51

    :cond_46
    const-string v8, "proto"

    new-instance v9, Lp3/b;

    invoke-direct {v9, v8}, Lp3/b;-><init>(Ljava/lang/String;)V

    invoke-static {v9}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v8

    :goto_51
    sget-object v9, Lp3/c;->a:Lp3/c;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "cct"

    iget-object v11, v7, Lq3/a;->a:Ljava/lang/String;

    iget-object v7, v7, Lq3/a;->b:Ljava/lang/String;

    if-nez v7, :cond_62

    if-nez v11, :cond_62

    const/4 v7, 0x0

    goto :goto_78

    :cond_62
    const-string v12, "\\"

    if-nez v7, :cond_68

    const-string v7, ""

    :cond_68
    const-string v13, "1$"

    invoke-static {v13, v11, v12, v7}, La9/a;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "UTF-8"

    invoke-static {v11}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    :goto_78
    new-instance v11, Ls3/c;

    invoke-direct {v11, v10, v7, v9}, Ls3/c;-><init>(Ljava/lang/String;[BLp3/c;)V

    const-string v7, "proto"

    new-instance v9, Lp3/b;

    invoke-direct {v9, v7}, Lp3/b;-><init>(Ljava/lang/String;)V

    invoke-interface {v8, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    const/4 v10, 0x0

    if-eqz v7, :cond_fe

    new-instance v7, Ls3/j;

    invoke-direct {v7, v11, v9, v6}, Ls3/j;-><init>(Ls3/c;Lp3/b;Ls3/k;)V

    const-string v6, "com.google.android.gms.cast.FLAG_FIRELOG_UPLOAD_MODE"

    invoke-virtual {p1, v6}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v8

    iget-object p1, v0, Lj7/b;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v5, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    new-instance v5, Lcom/google/android/gms/internal/cast/j0;

    invoke-direct {v5, p1, v7, v8, v9}, Lcom/google/android/gms/internal/cast/j0;-><init>(Landroid/content/SharedPreferences;Ls3/j;J)V

    if-eqz v1, :cond_df

    iget-object v1, v0, Lj7/b;->a:Landroid/content/Context;

    new-instance v6, Lo7/z;

    invoke-direct {v6, v1}, Lo7/z;-><init>(Landroid/content/Context;)V

    const-string v1, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_ERROR"

    const-string v7, "com.google.android.gms.cast.DICTIONARY_CAST_STATUS_CODES_TO_APP_SESSION_CHANGE_REASON"

    filled-new-array {v1, v7}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/google/android/gms/common/api/internal/m;->a()Lcom/google/android/gms/common/api/internal/m$a;

    move-result-object v7

    new-instance v8, Lff/c;

    invoke-direct {v8, v6, v1}, Lff/c;-><init>(Lo7/z;[Ljava/lang/String;)V

    iput-object v8, v7, Lcom/google/android/gms/common/api/internal/m$a;->a:Lcom/google/android/gms/common/api/internal/l;

    new-array v1, v3, [Lcom/google/android/gms/common/Feature;

    sget-object v3, Li7/m;->c:Lcom/google/android/gms/common/Feature;

    aput-object v3, v1, v10

    iput-object v1, v7, Lcom/google/android/gms/common/api/internal/m$a;->c:[Lcom/google/android/gms/common/Feature;

    iput-boolean v10, v7, Lcom/google/android/gms/common/api/internal/m$a;->b:Z

    const/16 v1, 0x20ea

    iput v1, v7, Lcom/google/android/gms/common/api/internal/m$a;->d:I

    invoke-virtual {v7}, Lcom/google/android/gms/common/api/internal/m$a;->a()Lcom/google/android/gms/common/api/internal/r0;

    move-result-object v1

    invoke-virtual {v6, v10, v1}, Lr7/c;->c(ILcom/google/android/gms/common/api/internal/r0;)Lcom/google/android/gms/tasks/Task;

    move-result-object v1

    new-instance v3, Lj7/b0;

    invoke-direct {v3, v0, v5, p1}, Lj7/b0;-><init>(Lj7/b;Lcom/google/android/gms/internal/cast/j0;Landroid/content/SharedPreferences;)V

    invoke-virtual {v1, v3}, Lcom/google/android/gms/tasks/Task;->addOnSuccessListener(Lcom/google/android/gms/tasks/OnSuccessListener;)Lcom/google/android/gms/tasks/Task;

    :cond_df
    if-eqz v2, :cond_fd

    sget-object v0, Lcom/google/android/gms/internal/cast/c3;->i:Lo7/b;

    const-class v0, Lcom/google/android/gms/internal/cast/c3;

    monitor-enter v0

    :try_start_e6
    sget-object v1, Lcom/google/android/gms/internal/cast/c3;->k:Lcom/google/android/gms/internal/cast/c3;

    if-nez v1, :cond_f4

    new-instance v1, Lcom/google/android/gms/internal/cast/c3;

    invoke-direct {v1, p1, v5, v4}, Lcom/google/android/gms/internal/cast/c3;-><init>(Landroid/content/SharedPreferences;Lcom/google/android/gms/internal/cast/j0;Ljava/lang/String;)V

    sput-object v1, Lcom/google/android/gms/internal/cast/c3;->k:Lcom/google/android/gms/internal/cast/c3;
    :try_end_f1
    .catchall {:try_start_e6 .. :try_end_f1} :catchall_f2

    goto :goto_f4

    :catchall_f2
    move-exception p1

    goto :goto_fb

    :cond_f4
    :goto_f4
    monitor-exit v0

    sget-object p1, Lcom/google/android/gms/internal/cast/c2;->g:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    return-void

    :goto_fb
    :try_start_fb
    monitor-exit v0
    :try_end_fc
    .catchall {:try_start_fb .. :try_end_fc} :catchall_f2

    throw p1

    :cond_fd
    return-void

    :cond_fe
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "%s is not supported byt this factory. Supported encodings are: %s."

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v9, v1, v10

    aput-object v8, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class j7.b0 (j7.b0)
.class public final synthetic Lj7/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/gms/tasks/OnSuccessListener;


# instance fields
.field public final synthetic a:Lj7/b;

.field public final synthetic b:Lcom/google/android/gms/internal/cast/j0;

.field public final synthetic c:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lj7/b;Lcom/google/android/gms/internal/cast/j0;Landroid/content/SharedPreferences;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj7/b0;->a:Lj7/b;

    iput-object p2, p0, Lj7/b0;->b:Lcom/google/android/gms/internal/cast/j0;

    iput-object p3, p0, Lj7/b0;->c:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final onSuccess(Ljava/lang/Object;)V
    .registers 7

    check-cast p1, Landroid/os/Bundle;

    iget-object v0, p0, Lj7/b0;->a:Lj7/b;

    iget-object v1, v0, Lj7/b;->c:Lj7/g;

    invoke-static {v1}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v0, v0, Lj7/b;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/google/android/gms/internal/cast/z1;

    iget-object v3, p0, Lj7/b0;->c:Landroid/content/SharedPreferences;

    iget-object v4, p0, Lj7/b0;->b:Lcom/google/android/gms/internal/cast/j0;

    invoke-direct {v2, v3, v4, p1, v0}, Lcom/google/android/gms/internal/cast/z1;-><init>(Landroid/content/SharedPreferences;Lcom/google/android/gms/internal/cast/j0;Landroid/os/Bundle;Ljava/lang/String;)V

    new-instance p1, Lbb/a;

    invoke-direct {p1, v2}, Lbb/a;-><init>(Lcom/google/android/gms/internal/cast/z1;)V

    invoke-virtual {v1, p1}, Lj7/g;->a(Lj7/h;)V

    return-void
.end method
