###### Class androidx.appcompat.widget.s (androidx.appcompat.widget.s)
.class public final Landroidx/appcompat/widget/s;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/widget/TextView;

.field public b:Landroidx/appcompat/widget/o0;

.field public c:Landroidx/appcompat/widget/o0;

.field public d:Landroidx/appcompat/widget/o0;

.field public e:Landroidx/appcompat/widget/o0;

.field public f:Landroidx/appcompat/widget/o0;

.field public g:Landroidx/appcompat/widget/o0;

.field public h:Landroidx/appcompat/widget/o0;

.field public final i:Landroidx/appcompat/widget/u;

.field public j:I

.field public k:I

.field public l:Landroid/graphics/Typeface;

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/widget/TextView;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/s;->j:I

    const/4 v0, -0x1

    iput v0, p0, Landroidx/appcompat/widget/s;->k:I

    iput-object p1, p0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    new-instance v0, Landroidx/appcompat/widget/u;

    invoke-direct {v0, p1}, Landroidx/appcompat/widget/u;-><init>(Landroid/widget/TextView;)V

    iput-object v0, p0, Landroidx/appcompat/widget/s;->i:Landroidx/appcompat/widget/u;

    return-void
.end method

.method public static c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;
    .registers 4

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    invoke-virtual {v0, p2, p0}, Landroidx/appcompat/widget/h0;->i(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_17

    monitor-exit p1

    if-eqz p0, :cond_15

    new-instance p1, Landroidx/appcompat/widget/o0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x1

    iput-boolean p2, p1, Landroidx/appcompat/widget/o0;->d:Z

    iput-object p0, p1, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    return-object p1

    :cond_15
    const/4 p0, 0x0

    return-object p0

    :catchall_17
    move-exception p0

    :try_start_18
    monitor-exit p1
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p0
.end method

.method public static h(Landroid/view/inputmethod/EditorInfo;Landroid/view/inputmethod/InputConnection;Landroid/widget/TextView;)V
    .registers 13

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_c2

    if-eqz p1, :cond_c2

    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-lt v0, v1, :cond_12

    invoke-static {p0, p1}, Lv0/a$a;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    return-void

    :cond_12
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-lt v0, v1, :cond_1b

    invoke-static {p0, p1}, Lv0/a$a;->a(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;)V

    return-void

    :cond_1b
    iget p2, p0, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    iget v0, p0, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    if-le p2, v0, :cond_23

    move v1, v0

    goto :goto_24

    :cond_23
    move v1, p2

    :goto_24
    if-le p2, v0, :cond_27

    goto :goto_28

    :cond_27
    move p2, v0

    :goto_28
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ltz v1, :cond_bf

    if-le p2, v0, :cond_34

    goto/16 :goto_bf

    :cond_34
    iget v4, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 v4, v4, 0xfff

    const/16 v5, 0x81

    if-eq v4, v5, :cond_bb

    const/16 v5, 0xe1

    if-eq v4, v5, :cond_bb

    const/16 v5, 0x12

    if-ne v4, v5, :cond_46

    goto/16 :goto_bb

    :cond_46
    const/16 v3, 0x800

    if-gt v0, v3, :cond_4e

    invoke-static {p0, p1, v1, p2}, Lv0/a;->c(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    return-void

    :cond_4e
    sub-int v0, p2, v1

    const/16 v3, 0x400

    if-le v0, v3, :cond_56

    const/4 v3, 0x0

    goto :goto_57

    :cond_56
    move v3, v0

    :goto_57
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v4

    sub-int/2addr v4, p2

    rsub-int v5, v3, 0x800

    const-wide v6, 0x3fe999999999999aL    # 0.8

    int-to-double v8, v5

    mul-double v8, v8, v6

    double-to-int v6, v8

    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    sub-int v6, v5, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4

    sub-int/2addr v5, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    sub-int/2addr v1, v5

    invoke-interface {p1, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isLowSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_85

    add-int/lit8 v1, v1, 0x1

    add-int/lit8 v5, v5, -0x1

    :cond_85
    add-int v6, p2, v4

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    invoke-interface {p1, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v6

    if-eqz v6, :cond_95

    add-int/lit8 v4, v4, -0x1

    :cond_95
    add-int v6, v5, v3

    add-int v8, v6, v4

    if-eq v3, v0, :cond_b2

    add-int v0, v1, v5

    invoke-interface {p1, v1, v0}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    add-int/2addr v4, p2

    invoke-interface {p1, p2, v4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    const/4 p2, 0x2

    new-array p2, p2, [Ljava/lang/CharSequence;

    aput-object v0, p2, v2

    aput-object p1, p2, v7

    invoke-static {p2}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    goto :goto_b7

    :cond_b2
    add-int/2addr v8, v1

    invoke-interface {p1, v1, v8}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    :goto_b7
    invoke-static {p0, p1, v5, v6}, Lv0/a;->c(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    return-void

    :cond_bb
    :goto_bb
    invoke-static {p0, v3, v2, v2}, Lv0/a;->c(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    return-void

    :cond_bf
    :goto_bf
    invoke-static {p0, v3, v2, v2}, Lv0/a;->c(Landroid/view/inputmethod/EditorInfo;Ljava/lang/CharSequence;II)V

    :cond_c2
    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V
    .registers 4

    if-eqz p1, :cond_d

    if-eqz p2, :cond_d

    iget-object v0, p0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v0

    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/f;->e(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;[I)V

    :cond_d
    return-void
.end method

.method public final b()V
    .registers 7

    iget-object v0, p0, Landroidx/appcompat/widget/s;->b:Landroidx/appcompat/widget/o0;

    const/4 v1, 0x2

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    if-nez v0, :cond_14

    iget-object v0, p0, Landroidx/appcompat/widget/s;->c:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_14

    iget-object v0, p0, Landroidx/appcompat/widget/s;->d:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_14

    iget-object v0, p0, Landroidx/appcompat/widget/s;->e:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_36

    :cond_14
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v4, v0, v2

    iget-object v5, p0, Landroidx/appcompat/widget/s;->b:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v4, v5}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    const/4 v4, 0x1

    aget-object v4, v0, v4

    iget-object v5, p0, Landroidx/appcompat/widget/s;->c:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v4, v5}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    aget-object v4, v0, v1

    iget-object v5, p0, Landroidx/appcompat/widget/s;->d:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v4, v5}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    const/4 v4, 0x3

    aget-object v0, v0, v4

    iget-object v4, p0, Landroidx/appcompat/widget/s;->e:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v0, v4}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    :cond_36
    iget-object v0, p0, Landroidx/appcompat/widget/s;->f:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_40

    iget-object v0, p0, Landroidx/appcompat/widget/s;->g:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_3f

    goto :goto_40

    :cond_3f
    return-void

    :cond_40
    :goto_40
    invoke-virtual {v3}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v0

    aget-object v2, v0, v2

    iget-object v3, p0, Landroidx/appcompat/widget/s;->f:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v2, v3}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    aget-object v0, v0, v1

    iget-object v1, p0, Landroidx/appcompat/widget/s;->g:Landroidx/appcompat/widget/o0;

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/widget/s;->a(Landroid/graphics/drawable/Drawable;Landroidx/appcompat/widget/o0;)V

    return-void
.end method

.method public final d()Landroid/content/res/ColorStateList;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final e()Landroid/graphics/PorterDuff$Mode;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method public final f(Landroid/util/AttributeSet;I)V
    .registers 32
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move/from16 v6, p2

    iget-object v1, v0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {}, Landroidx/appcompat/widget/f;->a()Landroidx/appcompat/widget/f;

    move-result-object v8

    sget-object v3, Li/a;->h:[I

    invoke-static {v7, v4, v3, v6}, Landroidx/appcompat/widget/q0;->e(Landroid/content/Context;Landroid/util/AttributeSet;[II)Landroidx/appcompat/widget/q0;

    move-result-object v9

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v5, v9, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    invoke-static/range {v1 .. v6}, Lt0/i0;->p(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    move-object v10, v1

    iget-object v1, v9, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    const/4 v11, 0x0

    const/4 v12, -0x1

    invoke-virtual {v1, v11, v12}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const/4 v13, 0x3

    invoke-virtual {v1, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {v1, v13, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-static {v7, v8, v3}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v3

    iput-object v3, v0, Landroidx/appcompat/widget/s;->b:Landroidx/appcompat/widget/o0;

    :cond_39
    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_4a

    invoke-virtual {v1, v14, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-static {v7, v8, v3}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v3

    iput-object v3, v0, Landroidx/appcompat/widget/s;->c:Landroidx/appcompat/widget/o0;

    :cond_4a
    const/4 v15, 0x4

    invoke-virtual {v1, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_5b

    invoke-virtual {v1, v15, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-static {v7, v8, v3}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v3

    iput-object v3, v0, Landroidx/appcompat/widget/s;->d:Landroidx/appcompat/widget/o0;

    :cond_5b
    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_6c

    invoke-virtual {v1, v3, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    invoke-static {v7, v8, v5}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v5

    iput-object v5, v0, Landroidx/appcompat/widget/s;->e:Landroidx/appcompat/widget/o0;

    :cond_6c
    const/4 v5, 0x5

    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v16

    if-eqz v16, :cond_7d

    invoke-virtual {v1, v5, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    invoke-static {v7, v8, v3}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v3

    iput-object v3, v0, Landroidx/appcompat/widget/s;->f:Landroidx/appcompat/widget/o0;

    :cond_7d
    const/4 v3, 0x6

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v17

    if-eqz v17, :cond_8e

    invoke-virtual {v1, v3, v11}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    invoke-static {v7, v8, v1}, Landroidx/appcompat/widget/s;->c(Landroid/content/Context;Landroidx/appcompat/widget/f;I)Landroidx/appcompat/widget/o0;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/widget/s;->g:Landroidx/appcompat/widget/o0;

    :cond_8e
    invoke-virtual {v9}, Landroidx/appcompat/widget/q0;->f()V

    invoke-virtual {v10}, Landroid/widget/TextView;->getTransformationMethod()Landroid/text/method/TransformationMethod;

    move-result-object v1

    instance-of v1, v1, Landroid/text/method/PasswordTransformationMethod;

    const/16 v3, 0x17

    sget-object v14, Li/a;->w:[I

    const/16 v9, 0xe

    if-eq v2, v12, :cond_11d

    new-instance v5, Landroidx/appcompat/widget/q0;

    invoke-virtual {v7, v2, v14}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object v2

    invoke-direct {v5, v7, v2}, Landroidx/appcompat/widget/q0;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    if-nez v1, :cond_b9

    invoke-virtual {v2, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v23

    if-eqz v23, :cond_b9

    invoke-virtual {v2, v9, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v23

    move/from16 v24, v23

    const/16 v23, 0x1

    goto :goto_bd

    :cond_b9
    const/16 v23, 0x0

    const/16 v24, 0x0

    :goto_bd
    invoke-virtual {v0, v7, v5}, Landroidx/appcompat/widget/s;->n(Landroid/content/Context;Landroidx/appcompat/widget/q0;)V

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v12, v3, :cond_f2

    invoke-virtual {v2, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v25

    if-eqz v25, :cond_cf

    invoke-virtual {v5, v13}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v25

    goto :goto_d1

    :cond_cf
    const/16 v25, 0x0

    :goto_d1
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v26

    if-eqz v26, :cond_dd

    invoke-virtual {v5, v15}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v26

    :goto_db
    const/4 v15, 0x5

    goto :goto_e0

    :cond_dd
    const/16 v26, 0x0

    goto :goto_db

    :goto_e0
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v20

    if-eqz v20, :cond_ed

    invoke-virtual {v5, v15}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v27

    const/16 v15, 0xf

    goto :goto_f9

    :cond_ed
    const/16 v15, 0xf

    :goto_ef
    const/16 v27, 0x0

    goto :goto_f9

    :cond_f2
    const/16 v15, 0xf

    const/16 v25, 0x0

    const/16 v26, 0x0

    goto :goto_ef

    :goto_f9
    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v22

    if-eqz v22, :cond_106

    invoke-virtual {v2, v15}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v28

    :goto_103
    const/16 v15, 0x1a

    goto :goto_109

    :cond_106
    const/16 v28, 0x0

    goto :goto_103

    :goto_109
    if-lt v12, v15, :cond_118

    const/16 v12, 0xd

    invoke-virtual {v2, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v15

    if-eqz v15, :cond_118

    invoke-virtual {v2, v12}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_119

    :cond_118
    const/4 v2, 0x0

    :goto_119
    invoke-virtual {v5}, Landroidx/appcompat/widget/q0;->f()V

    goto :goto_12a

    :cond_11d
    const/4 v2, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    :goto_12a
    new-instance v5, Landroidx/appcompat/widget/q0;

    invoke-virtual {v7, v4, v14, v6, v11}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v12

    invoke-direct {v5, v7, v12}, Landroidx/appcompat/widget/q0;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    if-nez v1, :cond_141

    invoke-virtual {v12, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v14

    if-eqz v14, :cond_141

    invoke-virtual {v12, v9, v11}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v24

    const/16 v23, 0x1

    :cond_141
    move/from16 v9, v24

    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v14, v3, :cond_167

    invoke-virtual {v12, v13}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_151

    invoke-virtual {v5, v13}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v25

    :cond_151
    const/4 v3, 0x4

    invoke-virtual {v12, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v15

    if-eqz v15, :cond_15c

    invoke-virtual {v5, v3}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v26

    :cond_15c
    const/4 v15, 0x5

    invoke-virtual {v12, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_167

    invoke-virtual {v5, v15}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v27

    :cond_167
    move-object/from16 v3, v25

    move-object/from16 v15, v26

    move-object/from16 v13, v27

    const/16 v11, 0xf

    invoke-virtual {v12, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v25

    if-eqz v25, :cond_179

    invoke-virtual {v12, v11}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v28

    :cond_179
    move/from16 v19, v1

    move-object/from16 v11, v28

    const/16 v1, 0x1a

    if-lt v14, v1, :cond_18e

    const/16 v1, 0xd

    invoke-virtual {v12, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v21

    if-eqz v21, :cond_190

    invoke-virtual {v12, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_190

    :cond_18e
    const/16 v1, 0xd

    :cond_190
    :goto_190
    const/16 v1, 0x1c

    if-lt v14, v1, :cond_1a9

    const/4 v1, 0x0

    invoke-virtual {v12, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v24

    if-eqz v24, :cond_1a9

    move-object/from16 v26, v8

    const/4 v8, -0x1

    invoke-virtual {v12, v1, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v12

    if-nez v12, :cond_1ab

    const/4 v8, 0x0

    invoke-virtual {v10, v1, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    goto :goto_1ab

    :cond_1a9
    move-object/from16 v26, v8

    :cond_1ab
    :goto_1ab
    invoke-virtual {v0, v7, v5}, Landroidx/appcompat/widget/s;->n(Landroid/content/Context;Landroidx/appcompat/widget/q0;)V

    invoke-virtual {v5}, Landroidx/appcompat/widget/q0;->f()V

    if-eqz v3, :cond_1b6

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1b6
    if-eqz v15, :cond_1bb

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1bb
    if-eqz v13, :cond_1c0

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    :cond_1c0
    if-nez v19, :cond_1c7

    if-eqz v23, :cond_1c7

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setAllCaps(Z)V

    :cond_1c7
    iget-object v1, v0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    if-eqz v1, :cond_1d9

    iget v3, v0, Landroidx/appcompat/widget/s;->k:I

    const/4 v8, -0x1

    if-ne v3, v8, :cond_1d6

    iget v3, v0, Landroidx/appcompat/widget/s;->j:I

    invoke-virtual {v10, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    goto :goto_1d9

    :cond_1d6
    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_1d9
    :goto_1d9
    if-eqz v2, :cond_1de

    invoke-static {v10, v2}, Landroidx/appcompat/widget/s$d;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    :cond_1de
    const/16 v8, 0x18

    if-eqz v11, :cond_1eb

    if-lt v14, v8, :cond_1ed

    invoke-static {v11}, Landroidx/appcompat/widget/s$c;->a(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object v1

    invoke-static {v10, v1}, Landroidx/appcompat/widget/s$c;->b(Landroid/widget/TextView;Landroid/os/LocaleList;)V

    :cond_1eb
    const/4 v9, 0x0

    goto :goto_1fd

    :cond_1ed
    const-string v1, ","

    invoke-virtual {v11, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v9, 0x0

    aget-object v1, v1, v9

    invoke-static {v1}, Landroidx/appcompat/widget/s$b;->a(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v10, v1}, Landroid/widget/TextView;->setTextLocale(Ljava/util/Locale;)V

    :goto_1fd
    iget-object v11, v0, Landroidx/appcompat/widget/s;->i:Landroidx/appcompat/widget/u;

    iget-object v12, v11, Landroidx/appcompat/widget/u;->j:Landroid/content/Context;

    sget-object v3, Li/a;->i:[I

    invoke-virtual {v12, v4, v3, v6, v9}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v5

    iget-object v1, v11, Landroidx/appcompat/widget/u;->i:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v8, 0x5

    const/16 v13, 0xd

    const/4 v14, 0x6

    const/4 v15, 0x2

    invoke-static/range {v1 .. v6}, Lt0/i0;->p(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;I)V

    invoke-virtual {v5, v8}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_221

    invoke-virtual {v5, v8, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, v11, Landroidx/appcompat/widget/u;->a:I

    :cond_221
    const/4 v1, 0x4

    invoke-virtual {v5, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    const/high16 v6, -0x40800000    # -1.0f

    if-eqz v2, :cond_22f

    invoke-virtual {v5, v1, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    goto :goto_231

    :cond_22f
    const/high16 v1, -0x40800000    # -1.0f

    :goto_231
    invoke-virtual {v5, v15}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_23d

    invoke-virtual {v5, v15, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    :goto_23b
    const/4 v9, 0x1

    goto :goto_240

    :cond_23d
    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_23b

    :goto_240
    invoke-virtual {v5, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v17

    if-eqz v17, :cond_24c

    invoke-virtual {v5, v9, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v17

    :goto_24a
    const/4 v9, 0x3

    goto :goto_24f

    :cond_24c
    const/high16 v17, -0x40800000    # -1.0f

    goto :goto_24a

    :goto_24f
    invoke-virtual {v5, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v19

    const/high16 p2, -0x40800000    # -1.0f

    if-eqz v19, :cond_289

    const/4 v6, 0x0

    invoke-virtual {v5, v9, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v8

    if-lez v8, :cond_289

    invoke-virtual {v5}, Landroid/content/res/TypedArray;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/TypedArray;->length()I

    move-result v8

    new-array v9, v8, [I

    if-lez v8, :cond_286

    const/4 v14, 0x0

    :goto_26f
    if-ge v14, v8, :cond_27d

    const/4 v13, -0x1

    invoke-virtual {v6, v14, v13}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v23

    aput v23, v9, v14

    add-int/lit8 v14, v14, 0x1

    const/16 v13, 0xd

    goto :goto_26f

    :cond_27d
    invoke-static {v9}, Landroidx/appcompat/widget/u;->b([I)[I

    move-result-object v8

    iput-object v8, v11, Landroidx/appcompat/widget/u;->f:[I

    invoke-virtual {v11}, Landroidx/appcompat/widget/u;->i()Z

    :cond_286
    invoke-virtual {v6}, Landroid/content/res/TypedArray;->recycle()V

    :cond_289
    invoke-virtual {v5}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v11}, Landroidx/appcompat/widget/u;->j()Z

    move-result v5

    if-eqz v5, :cond_2c6

    iget v5, v11, Landroidx/appcompat/widget/u;->a:I

    const/4 v9, 0x1

    if-ne v5, v9, :cond_2c9

    iget-boolean v5, v11, Landroidx/appcompat/widget/u;->g:Z

    if-nez v5, :cond_2c2

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    cmpl-float v6, v2, p2

    if-nez v6, :cond_2ad

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v15, v2, v5}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v2

    :cond_2ad
    cmpl-float v6, v17, p2

    if-nez v6, :cond_2b7

    const/high16 v6, 0x42e00000    # 112.0f

    invoke-static {v15, v6, v5}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v17

    :cond_2b7
    move/from16 v5, v17

    cmpl-float v6, v1, p2

    if-nez v6, :cond_2bf

    const/high16 v1, 0x3f800000    # 1.0f

    :cond_2bf
    invoke-virtual {v11, v2, v5, v1}, Landroidx/appcompat/widget/u;->k(FFF)V

    :cond_2c2
    invoke-virtual {v11}, Landroidx/appcompat/widget/u;->h()Z

    goto :goto_2c9

    :cond_2c6
    const/4 v1, 0x0

    iput v1, v11, Landroidx/appcompat/widget/u;->a:I

    :cond_2c9
    :goto_2c9
    sget-boolean v1, Landroidx/appcompat/widget/c1;->c:Z

    if-eqz v1, :cond_2fa

    iget v1, v11, Landroidx/appcompat/widget/u;->a:I

    if-eqz v1, :cond_2fa

    iget-object v1, v11, Landroidx/appcompat/widget/u;->f:[I

    array-length v2, v1

    if-lez v2, :cond_2fa

    invoke-static {v10}, Landroidx/appcompat/widget/s$d;->a(Landroid/widget/TextView;)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v2, p2

    if-eqz v2, :cond_2f6

    iget v1, v11, Landroidx/appcompat/widget/u;->d:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, v11, Landroidx/appcompat/widget/u;->e:F

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    iget v5, v11, Landroidx/appcompat/widget/u;->c:F

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v10, v1, v2, v5, v6}, Landroidx/appcompat/widget/s$d;->b(Landroid/widget/TextView;IIII)V

    goto :goto_2fa

    :cond_2f6
    const/4 v6, 0x0

    invoke-static {v10, v1, v6}, Landroidx/appcompat/widget/s$d;->c(Landroid/widget/TextView;[II)V

    :cond_2fa
    :goto_2fa
    invoke-virtual {v7, v4, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const/16 v2, 0x8

    const/4 v8, -0x1

    invoke-virtual {v1, v2, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    move-object/from16 v3, v26

    if-eq v2, v8, :cond_310

    invoke-virtual {v3, v2, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    :goto_30d
    const/16 v13, 0xd

    goto :goto_312

    :cond_310
    const/4 v5, 0x0

    goto :goto_30d

    :goto_312
    invoke-virtual {v1, v13, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    if-eq v2, v8, :cond_31d

    invoke-virtual {v3, v2, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    goto :goto_31e

    :cond_31d
    const/4 v2, 0x0

    :goto_31e
    const/16 v4, 0x9

    invoke-virtual {v1, v4, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    if-eq v4, v8, :cond_32c

    invoke-virtual {v3, v4, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    :goto_32a
    const/4 v14, 0x6

    goto :goto_32e

    :cond_32c
    const/4 v4, 0x0

    goto :goto_32a

    :goto_32e
    invoke-virtual {v1, v14, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    if-eq v6, v8, :cond_339

    invoke-virtual {v3, v6, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    goto :goto_33a

    :cond_339
    const/4 v6, 0x0

    :goto_33a
    const/16 v9, 0xa

    invoke-virtual {v1, v9, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v9

    if-eq v9, v8, :cond_347

    invoke-virtual {v3, v9, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    goto :goto_348

    :cond_347
    const/4 v9, 0x0

    :goto_348
    const/4 v11, 0x7

    invoke-virtual {v1, v11, v8}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v11

    if-eq v11, v8, :cond_354

    invoke-virtual {v3, v11, v7}, Landroidx/appcompat/widget/f;->b(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    goto :goto_355

    :cond_354
    const/4 v3, 0x0

    :goto_355
    if-nez v9, :cond_3a5

    if-eqz v3, :cond_35a

    goto :goto_3a5

    :cond_35a
    if-nez v5, :cond_362

    if-nez v2, :cond_362

    if-nez v4, :cond_362

    if-eqz v6, :cond_3c6

    :cond_362
    invoke-virtual {v10}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v3

    const/16 v24, 0x0

    aget-object v8, v3, v24

    if-nez v8, :cond_370

    aget-object v9, v3, v15

    if-eqz v9, :cond_373

    :cond_370
    const/16 v22, 0x3

    goto :goto_393

    :cond_373
    invoke-virtual {v10}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v5, :cond_37a

    goto :goto_37c

    :cond_37a
    aget-object v5, v3, v24

    :goto_37c
    if-eqz v2, :cond_37f

    goto :goto_383

    :cond_37f
    const/16 v18, 0x1

    aget-object v2, v3, v18

    :goto_383
    if-eqz v4, :cond_386

    goto :goto_388

    :cond_386
    aget-object v4, v3, v15

    :goto_388
    if-eqz v6, :cond_38b

    goto :goto_38f

    :cond_38b
    const/16 v22, 0x3

    aget-object v6, v3, v22

    :goto_38f
    invoke-virtual {v10, v5, v2, v4, v6}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_3c6

    :goto_393
    if-eqz v2, :cond_396

    goto :goto_39a

    :cond_396
    const/16 v18, 0x1

    aget-object v2, v3, v18

    :goto_39a
    if-eqz v6, :cond_39d

    goto :goto_39f

    :cond_39d
    aget-object v6, v3, v22

    :goto_39f
    aget-object v3, v3, v15

    invoke-virtual {v10, v8, v2, v3, v6}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_3c6

    :cond_3a5
    :goto_3a5
    invoke-virtual {v10}, Landroid/widget/TextView;->getCompoundDrawablesRelative()[Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v9, :cond_3ac

    goto :goto_3b0

    :cond_3ac
    const/16 v24, 0x0

    aget-object v9, v4, v24

    :goto_3b0
    if-eqz v2, :cond_3b3

    goto :goto_3b7

    :cond_3b3
    const/16 v18, 0x1

    aget-object v2, v4, v18

    :goto_3b7
    if-eqz v3, :cond_3ba

    goto :goto_3bc

    :cond_3ba
    aget-object v3, v4, v15

    :goto_3bc
    if-eqz v6, :cond_3bf

    goto :goto_3c3

    :cond_3bf
    const/16 v22, 0x3

    aget-object v6, v4, v22

    :goto_3c3
    invoke-virtual {v10, v9, v2, v3, v6}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :cond_3c6
    :goto_3c6
    const/16 v2, 0xb

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_3fa

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_3e2

    const/4 v6, 0x0

    invoke-virtual {v1, v2, v6}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eqz v3, :cond_3e2

    invoke-static {v3, v7}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object v3

    if-eqz v3, :cond_3e2

    goto :goto_3e6

    :cond_3e2
    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    :goto_3e6
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v2, v4, :cond_3f0

    invoke-static {v10, v3}, Lw0/f$a;->d(Landroid/widget/TextView;Landroid/content/res/ColorStateList;)V

    goto :goto_3fa

    :cond_3f0
    instance-of v2, v10, Lw0/i;

    if-eqz v2, :cond_3fa

    move-object v2, v10

    check-cast v2, Lw0/i;

    invoke-interface {v2, v3}, Lw0/i;->setSupportCompoundDrawablesTintList(Landroid/content/res/ColorStateList;)V

    :cond_3fa
    :goto_3fa
    const/16 v2, 0xc

    invoke-virtual {v1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_420

    const/4 v8, -0x1

    invoke-virtual {v1, v2, v8}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroidx/appcompat/widget/b0;->c(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;

    move-result-object v2

    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_416

    invoke-static {v10, v2}, Lw0/f$a;->e(Landroid/widget/TextView;Landroid/graphics/PorterDuff$Mode;)V

    goto :goto_420

    :cond_416
    instance-of v3, v10, Lw0/i;

    if-eqz v3, :cond_420

    move-object v3, v10

    check-cast v3, Lw0/i;

    invoke-interface {v3, v2}, Lw0/i;->setSupportCompoundDrawablesTintMode(Landroid/graphics/PorterDuff$Mode;)V

    :cond_420
    :goto_420
    const/4 v8, -0x1

    const/16 v15, 0xf

    invoke-virtual {v1, v15, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    const/16 v3, 0x12

    invoke-virtual {v1, v3, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    const/16 v4, 0x13

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_453

    invoke-virtual {v1, v4}, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;

    move-result-object v5

    if-eqz v5, :cond_44b

    iget v6, v5, Landroid/util/TypedValue;->type:I

    const/4 v15, 0x5

    if-ne v6, v15, :cond_44b

    iget v4, v5, Landroid/util/TypedValue;->data:I

    and-int/lit8 v8, v4, 0xf

    invoke-static {v4}, Landroid/util/TypedValue;->complexToFloat(I)F

    move-result v4

    move v5, v8

    const/4 v8, -0x1

    goto :goto_457

    :cond_44b
    const/4 v8, -0x1

    invoke-virtual {v1, v4, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v4

    int-to-float v4, v4

    :goto_451
    const/4 v5, -0x1

    goto :goto_457

    :cond_453
    const/4 v8, -0x1

    const/high16 v4, -0x40800000    # -1.0f

    goto :goto_451

    :goto_457
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eq v2, v8, :cond_45f

    invoke-static {v10, v2}, Lw0/f;->b(Landroid/widget/TextView;I)V

    :cond_45f
    if-eq v3, v8, :cond_464

    invoke-static {v10, v3}, Lw0/f;->c(Landroid/widget/TextView;I)V

    :cond_464
    cmpl-float v1, v4, p2

    if-eqz v1, :cond_48c

    if-ne v5, v8, :cond_46f

    float-to-int v1, v4

    invoke-static {v10, v1}, Lw0/f;->d(Landroid/widget/TextView;I)V

    return-void

    :cond_46f
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x22

    if-lt v1, v2, :cond_479

    invoke-static {v10, v5, v4}, Lw0/f$d;->a(Landroid/widget/TextView;IF)V

    return-void

    :cond_479
    invoke-virtual {v10}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-static {v5, v4, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v10, v1}, Lw0/f;->d(Landroid/widget/TextView;I)V

    :cond_48c
    return-void
.end method

.method public final g(ILandroid/content/Context;)V
    .registers 9

    new-instance v0, Landroidx/appcompat/widget/q0;

    sget-object v1, Li/a;->w:[I

    invoke-virtual {p2, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-direct {v0, p2, p1}, Landroidx/appcompat/widget/q0;-><init>(Landroid/content/Context;Landroid/content/res/TypedArray;)V

    const/16 v1, 0xe

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    if-eqz v2, :cond_1d

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    :cond_1d
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-ge v1, v2, :cond_53

    const/4 v2, 0x3

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    if-eqz v2, :cond_33

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    :cond_33
    const/4 v2, 0x5

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_43

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    if-eqz v2, :cond_43

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setLinkTextColor(Landroid/content/res/ColorStateList;)V

    :cond_43
    const/4 v2, 0x4

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v5

    if-eqz v5, :cond_53

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/q0;->a(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    if-eqz v2, :cond_53

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setHintTextColor(Landroid/content/res/ColorStateList;)V

    :cond_53
    invoke-virtual {p1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_64

    const/4 v2, -0x1

    invoke-virtual {p1, v3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v2

    if-nez v2, :cond_64

    const/4 v2, 0x0

    invoke-virtual {v4, v3, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_64
    invoke-virtual {p0, p2, v0}, Landroidx/appcompat/widget/s;->n(Landroid/content/Context;Landroidx/appcompat/widget/q0;)V

    const/16 p2, 0x1a

    if-lt v1, p2, :cond_7c

    const/16 p2, 0xd

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_7c

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7c

    invoke-static {v4, p1}, Landroidx/appcompat/widget/s$d;->d(Landroid/widget/TextView;Ljava/lang/String;)Z

    :cond_7c
    invoke-virtual {v0}, Landroidx/appcompat/widget/q0;->f()V

    iget-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    if-eqz p1, :cond_88

    iget p2, p0, Landroidx/appcompat/widget/s;->j:I

    invoke-virtual {v4, p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_88
    return-void
.end method

.method public final i(IIII)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Landroidx/appcompat/widget/s;->i:Landroidx/appcompat/widget/u;

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->j()Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v1, v0, Landroidx/appcompat/widget/u;->j:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    int-to-float p1, p1

    invoke-static {p4, p1, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    int-to-float p2, p2

    invoke-static {p4, p2, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p2

    int-to-float p3, p3

    invoke-static {p4, p3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p3

    invoke-virtual {v0, p1, p2, p3}, Landroidx/appcompat/widget/u;->k(FFF)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->h()Z

    move-result p1

    if-eqz p1, :cond_2d

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->a()V

    :cond_2d
    return-void
.end method

.method public final j([II)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    iget-object v0, p0, Landroidx/appcompat/widget/s;->i:Landroidx/appcompat/widget/u;

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->j()Z

    move-result v1

    if-eqz v1, :cond_61

    array-length v1, p1

    const/4 v2, 0x0

    if-lez v1, :cond_56

    new-array v3, v1, [I

    if-nez p2, :cond_15

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    goto :goto_31

    :cond_15
    iget-object v4, v0, Landroidx/appcompat/widget/u;->j:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    :goto_1f
    if-ge v2, v1, :cond_31

    aget v5, p1, v2

    int-to-float v5, v5

    invoke-static {p2, v5, v4}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    aput v5, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_31
    :goto_31
    invoke-static {v3}, Landroidx/appcompat/widget/u;->b([I)[I

    move-result-object p2

    iput-object p2, v0, Landroidx/appcompat/widget/u;->f:[I

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->i()Z

    move-result p2

    if-eqz p2, :cond_3e

    goto :goto_58

    :cond_3e
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "None of the preset sizes is valid: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_56
    iput-boolean v2, v0, Landroidx/appcompat/widget/u;->g:Z

    :goto_58
    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->h()Z

    move-result p1

    if-eqz p1, :cond_61

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->a()V

    :cond_61
    return-void
.end method

.method public final k(I)V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/widget/s;->i:Landroidx/appcompat/widget/u;

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->j()Z

    move-result v1

    if-eqz v1, :cond_50

    if-eqz p1, :cond_3f

    const/4 v1, 0x1

    if-ne p1, v1, :cond_33

    iget-object p1, v0, Landroidx/appcompat/widget/u;->j:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    const/high16 v1, 0x41400000    # 12.0f

    const/4 v2, 0x2

    invoke-static {v2, v1, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    const/high16 v3, 0x42e00000    # 112.0f

    invoke-static {v2, v3, p1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, p1, v2}, Landroidx/appcompat/widget/u;->k(FFF)V

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->h()Z

    move-result p1

    if-eqz p1, :cond_50

    invoke-virtual {v0}, Landroidx/appcompat/widget/u;->a()V

    return-void

    :cond_33
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unknown auto-size text type: "

    invoke-static {p1, v1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3f
    const/4 p1, 0x0

    iput p1, v0, Landroidx/appcompat/widget/u;->a:I

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, v0, Landroidx/appcompat/widget/u;->d:F

    iput v1, v0, Landroidx/appcompat/widget/u;->e:F

    iput v1, v0, Landroidx/appcompat/widget/u;->c:F

    new-array v1, p1, [I

    iput-object v1, v0, Landroidx/appcompat/widget/u;->f:[I

    iput-boolean p1, v0, Landroidx/appcompat/widget/u;->b:Z

    :cond_50
    return-void
.end method

.method public final l(Landroid/content/res/ColorStateList;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/appcompat/widget/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    iput-object p1, v0, Landroidx/appcompat/widget/o0;->a:Landroid/content/res/ColorStateList;

    if-eqz p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    iput-boolean p1, v0, Landroidx/appcompat/widget/o0;->d:Z

    iput-object v0, p0, Landroidx/appcompat/widget/s;->b:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->c:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->d:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->e:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->f:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->g:Landroidx/appcompat/widget/o0;

    return-void
.end method

.method public final m(Landroid/graphics/PorterDuff$Mode;)V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    if-nez v0, :cond_b

    new-instance v0, Landroidx/appcompat/widget/o0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/widget/s;->h:Landroidx/appcompat/widget/o0;

    iput-object p1, v0, Landroidx/appcompat/widget/o0;->b:Landroid/graphics/PorterDuff$Mode;

    if-eqz p1, :cond_13

    const/4 p1, 0x1

    goto :goto_14

    :cond_13
    const/4 p1, 0x0

    :goto_14
    iput-boolean p1, v0, Landroidx/appcompat/widget/o0;->c:Z

    iput-object v0, p0, Landroidx/appcompat/widget/s;->b:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->c:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->d:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->e:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->f:Landroidx/appcompat/widget/o0;

    iput-object v0, p0, Landroidx/appcompat/widget/s;->g:Landroidx/appcompat/widget/o0;

    return-void
.end method

.method public final n(Landroid/content/Context;Landroidx/appcompat/widget/q0;)V
    .registers 14

    iget v0, p0, Landroidx/appcompat/widget/s;->j:I

    iget-object v1, p2, Landroidx/appcompat/widget/q0;->b:Landroid/content/res/TypedArray;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Landroidx/appcompat/widget/s;->j:I

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v3, -0x1

    const/16 v4, 0x1c

    if-lt v0, v4, :cond_21

    const/16 v5, 0xb

    invoke-virtual {v1, v5, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v5

    iput v5, p0, Landroidx/appcompat/widget/s;->k:I

    if-eq v5, v3, :cond_21

    iget v5, p0, Landroidx/appcompat/widget/s;->j:I

    and-int/2addr v5, v2

    iput v5, p0, Landroidx/appcompat/widget/s;->j:I

    :cond_21
    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-nez v6, :cond_58

    invoke-virtual {v1, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_34

    goto :goto_58

    :cond_34
    invoke-virtual {v1, v9}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p1

    if-eqz p1, :cond_d6

    iput-boolean v8, p0, Landroidx/appcompat/widget/s;->m:Z

    invoke-virtual {v1, v9, v9}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    if-eq p1, v9, :cond_53

    if-eq p1, v2, :cond_4e

    const/4 p2, 0x3

    if-eq p1, p2, :cond_49

    goto/16 :goto_d6

    :cond_49
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    return-void

    :cond_4e
    sget-object p1, Landroid/graphics/Typeface;->SERIF:Landroid/graphics/Typeface;

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    return-void

    :cond_53
    sget-object p1, Landroid/graphics/Typeface;->SANS_SERIF:Landroid/graphics/Typeface;

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    return-void

    :cond_58
    :goto_58
    const/4 v6, 0x0

    iput-object v6, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    invoke-virtual {v1, v7}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v6

    if-eqz v6, :cond_63

    const/16 v5, 0xc

    :cond_63
    iget v6, p0, Landroidx/appcompat/widget/s;->k:I

    iget v7, p0, Landroidx/appcompat/widget/s;->j:I

    invoke-virtual {p1}, Landroid/content/Context;->isRestricted()Z

    move-result p1

    if-nez p1, :cond_a9

    new-instance p1, Ljava/lang/ref/WeakReference;

    iget-object v10, p0, Landroidx/appcompat/widget/s;->a:Landroid/widget/TextView;

    invoke-direct {p1, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v10, Landroidx/appcompat/widget/s$a;

    invoke-direct {v10, p0, v6, v7, p1}, Landroidx/appcompat/widget/s$a;-><init>(Landroidx/appcompat/widget/s;IILjava/lang/ref/WeakReference;)V

    :try_start_79
    iget p1, p0, Landroidx/appcompat/widget/s;->j:I

    invoke-virtual {p2, v5, p1, v10}, Landroidx/appcompat/widget/q0;->d(IILandroidx/appcompat/widget/s$a;)Landroid/graphics/Typeface;

    move-result-object p1

    if-eqz p1, :cond_a0

    if-lt v0, v4, :cond_9e

    iget p2, p0, Landroidx/appcompat/widget/s;->k:I

    if-eq p2, v3, :cond_9e

    invoke-static {p1, v8}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iget p2, p0, Landroidx/appcompat/widget/s;->k:I

    iget v0, p0, Landroidx/appcompat/widget/s;->j:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_94

    const/4 v0, 0x1

    goto :goto_95

    :cond_94
    const/4 v0, 0x0

    :goto_95
    invoke-static {p1, p2, v0}, Landroidx/appcompat/widget/s$e;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    goto :goto_a0

    :catch_9c
    nop

    goto :goto_a9

    :cond_9e
    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    :cond_a0
    :goto_a0
    iget-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    if-nez p1, :cond_a6

    const/4 p1, 0x1

    goto :goto_a7

    :cond_a6
    const/4 p1, 0x0

    :goto_a7
    iput-boolean p1, p0, Landroidx/appcompat/widget/s;->m:Z
    :try_end_a9
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_79 .. :try_end_a9} :catch_9c
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_79 .. :try_end_a9} :catch_9c

    :cond_a9
    :goto_a9
    iget-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    if-nez p1, :cond_d6

    invoke-virtual {v1, v5}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d6

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p2, v4, :cond_ce

    iget p2, p0, Landroidx/appcompat/widget/s;->k:I

    if-eq p2, v3, :cond_ce

    invoke-static {p1, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    iget p2, p0, Landroidx/appcompat/widget/s;->k:I

    iget v0, p0, Landroidx/appcompat/widget/s;->j:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_c7

    const/4 v8, 0x1

    :cond_c7
    invoke-static {p1, p2, v8}, Landroidx/appcompat/widget/s$e;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    goto :goto_d6

    :cond_ce
    iget p2, p0, Landroidx/appcompat/widget/s;->j:I

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    :cond_d6
    :goto_d6
    return-void
.end method

###### Class androidx.appcompat.widget.s.a (androidx.appcompat.widget.s$a)
.class public final Landroidx/appcompat/widget/s$a;
.super Lk0/h$d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/ref/WeakReference;

.field public final synthetic d:Landroidx/appcompat/widget/s;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/s;IILjava/lang/ref/WeakReference;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/s$a;->d:Landroidx/appcompat/widget/s;

    iput p2, p0, Landroidx/appcompat/widget/s$a;->a:I

    iput p3, p0, Landroidx/appcompat/widget/s$a;->b:I

    iput-object p4, p0, Landroidx/appcompat/widget/s$a;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final b(I)V
    .registers 2

    return-void
.end method

.method public final c(Landroid/graphics/Typeface;)V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_18

    const/4 v0, -0x1

    iget v1, p0, Landroidx/appcompat/widget/s$a;->a:I

    if-eq v1, v0, :cond_18

    iget v0, p0, Landroidx/appcompat/widget/s$a;->b:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    invoke-static {p1, v1, v0}, Landroidx/appcompat/widget/s$e;->a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p1

    :cond_18
    iget-object v0, p0, Landroidx/appcompat/widget/s$a;->d:Landroidx/appcompat/widget/s;

    iget-boolean v1, v0, Landroidx/appcompat/widget/s;->m:Z

    if-eqz v1, :cond_40

    iput-object p1, v0, Landroidx/appcompat/widget/s;->l:Landroid/graphics/Typeface;

    iget-object v1, p0, Landroidx/appcompat/widget/s$a;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    if-eqz v1, :cond_40

    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_3b

    iget v0, v0, Landroidx/appcompat/widget/s;->j:I

    new-instance v2, Landroidx/appcompat/widget/t;

    invoke-direct {v2, v1, p1, v0}, Landroidx/appcompat/widget/t;-><init>(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3b
    iget v0, v0, Landroidx/appcompat/widget/s;->j:I

    invoke-virtual {v1, p1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    :cond_40
    return-void
.end method

###### Class androidx.appcompat.widget.s.b (androidx.appcompat.widget.s$b)
.class public final Landroidx/appcompat/widget/s$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Ljava/util/Locale;
    .registers 1

    invoke-static {p0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object p0

    return-object p0
.end method

###### Class androidx.appcompat.widget.s.c (androidx.appcompat.widget.s$c)
.class public final Landroidx/appcompat/widget/s$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Landroid/os/LocaleList;
    .registers 1

    invoke-static {p0}, Landroid/os/LocaleList;->forLanguageTags(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p0

    return-object p0
.end method

.method public static b(Landroid/widget/TextView;Landroid/os/LocaleList;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextLocales(Landroid/os/LocaleList;)V

    return-void
.end method

###### Class androidx.appcompat.widget.s.d (androidx.appcompat.widget.s$d)
.class public final Landroidx/appcompat/widget/s$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "d"
.end annotation


# direct methods
.method public static a(Landroid/widget/TextView;)I
    .registers 1

    invoke-virtual {p0}, Landroid/widget/TextView;->getAutoSizeStepGranularity()I

    move-result p0

    return p0
.end method

.method public static b(Landroid/widget/TextView;IIII)V
    .registers 5

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-void
.end method

.method public static c(Landroid/widget/TextView;[II)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithPresetSizes([II)V

    return-void
.end method

.method public static d(Landroid/widget/TextView;Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setFontVariationSettings(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

###### Class androidx.appcompat.widget.s.e (androidx.appcompat.widget.s$e)
.class public final Landroidx/appcompat/widget/s$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# direct methods
.method public static a(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;
    .registers 3

    invoke-static {p0, p1, p2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object p0

    return-object p0
.end method
