###### Class sh.s4 (sh.s4)
.class public final Lsh/s4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/speech/RecognitionListener;


# instance fields
.field public final synthetic a:Lsh/q4;


# direct methods
.method public constructor <init>(Lsh/q4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/s4;->a:Lsh/q4;

    return-void
.end method


# virtual methods
.method public final onBeginningOfSpeech()V
    .registers 2

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final onBufferReceived([B)V
    .registers 2

    sget-object p1, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final onEndOfSpeech()V
    .registers 2

    sget-object v0, Lag/g0;->c:Lcc/n;

    return-void
.end method

.method public final onError(I)V
    .registers 19

    move/from16 v0, p1

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/4 v1, 0x7

    move-object/from16 v2, p0

    iget-object v3, v2, Lsh/s4;->a:Lsh/q4;

    if-ne v0, v1, :cond_3b

    invoke-virtual {v3}, Lsh/q4;->e()V

    const/16 v0, 0x10

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v4, Lsh/s4$a;

    invoke-direct {v4, v3}, Lsh/s4$a;-><init>(Lsh/q4;)V

    const-wide/16 v5, 0x0

    cmp-long v3, v0, v5

    if-gtz v3, :cond_2f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2f
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_3b
    invoke-virtual {v3}, Lsh/q4;->e()V

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v3, Lsh/q4;->a:Landroid/app/Activity;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f130195

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v0, v6, :cond_62

    if-eq v0, v5, :cond_62

    const/4 v8, 0x6

    if-eq v0, v8, :cond_5f

    const/16 v8, 0x8

    if-eq v0, v8, :cond_5f

    move-object v8, v7

    goto :goto_64

    :cond_5f
    const-string v8, "recognizer"

    goto :goto_64

    :cond_62
    const-string v8, "network"

    :goto_64
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v9, 0x3

    new-array v9, v9, [Ljava/lang/Object;

    const/4 v10, 0x0

    aput-object v4, v9, v10

    aput-object v8, v9, v6

    aput-object v0, v9, v5

    invoke-static {v9}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v11

    const/4 v15, 0x0

    const/16 v16, 0x3e

    const-string v12, ". "

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v7}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget-object v0, v3, Lsh/q4;->c:Landroidx/appcompat/app/w;

    if-eqz v0, :cond_8b

    invoke-virtual {v0}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_8b
    return-void
.end method

.method public final onEvent(ILandroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public final onPartialResults(Landroid/os/Bundle;)V
    .registers 9

    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2c

    :cond_11
    iget-object v0, p0, Lsh/s4;->a:Lsh/q4;

    iget-object v0, v0, Lsh/q4;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    invoke-static {p1}, Ldc/s;->Z(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v5, 0x0

    const/16 v6, 0x3f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2c
    :goto_2c
    return-void
.end method

.method public final onReadyForSpeech(Landroid/os/Bundle;)V
    .registers 8

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lsh/s4;->a:Lsh/q4;

    iget-object v0, p1, Lsh/q4;->e:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_b
    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v0

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v2, 0x3

    new-array v3, v2, [F

    fill-array-data v3, :array_80

    invoke-static {v0, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    sget-object v3, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v4, v2, [F

    fill-array-data v4, :array_8a

    invoke-static {v1, v3, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v3

    sget-object v4, Landroid/view/View;->ALPHA:Landroid/util/Property;

    new-array v5, v2, [F

    fill-array-data v5, :array_94

    invoke-static {v3, v4, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v3

    new-instance v4, Landroid/animation/AnimatorSet;

    invoke-direct {v4}, Landroid/animation/AnimatorSet;-><init>()V

    new-array v2, v2, [Landroid/animation/Animator;

    const/4 v5, 0x0

    aput-object v0, v2, v5

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const/4 v1, 0x2

    aput-object v3, v2, v1

    invoke-virtual {v4, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const-wide/16 v1, 0x4b0

    invoke-virtual {v4, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v4, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Ln9/b;

    invoke-direct {v1, p1, v0}, Ln9/b;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v4}, Landroid/animation/AnimatorSet;->start()V

    iput-object v4, p1, Lsh/q4;->e:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    instance-of v0, p1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v0, :cond_75

    check-cast p1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_76

    :cond_75
    const/4 p1, 0x0

    :goto_76
    if-eqz p1, :cond_7e

    const v0, 0x6600cc00

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_7e
    return-void

    nop

    :array_80
    .array-data 4
        0x3f800000    # 1.0f
        0x3f933333    # 1.15f
        0x3f800000    # 1.0f
    .end array-data

    :array_8a
    .array-data 4
        0x3f800000    # 1.0f
        0x3f933333    # 1.15f
        0x3f800000    # 1.0f
    .end array-data

    :array_94
    .array-data 4
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
    .end array-data
.end method

.method public final onResults(Landroid/os/Bundle;)V
    .registers 9

    const-string v0, "results_recognition"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, p0, Lsh/s4;->a:Lsh/q4;

    if-eqz v1, :cond_4d

    iget-object v0, p1, Lsh/q4;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    const/4 v5, 0x0

    const/16 v6, 0x3f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v0, 0x20

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lsh/s4$b;

    invoke-direct {v0, p1, v1}, Lsh/s4$b;-><init>(Lsh/q4;Ljava/util/ArrayList;)V

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_42

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_4d

    :cond_42
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4d
    :goto_4d
    invoke-virtual {p1}, Lsh/q4;->e()V

    iget-object p1, p1, Lsh/q4;->c:Landroidx/appcompat/app/w;

    if-eqz p1, :cond_57

    invoke-virtual {p1}, Landroidx/appcompat/app/w;->dismiss()V

    :cond_57
    return-void
.end method

.method public final onRmsChanged(F)V
    .registers 4

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_8

    goto :goto_c

    :cond_8
    const/high16 v0, 0x41700000    # 15.0f

    div-float v0, p1, v0

    :goto_c
    const/high16 p1, 0x3f000000    # 0.5f

    cmpl-float v1, v0, p1

    if-lez v1, :cond_14

    const/high16 v0, 0x3f000000    # 0.5f

    :cond_14
    const/high16 p1, 0x3f800000    # 1.0f

    add-float/2addr v0, p1

    iget-object p1, p0, Lsh/s4;->a:Lsh/q4;

    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p1}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    return-void
.end method

###### Class sh.s4.a (sh.s4$a)
.class public final Lsh/s4$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/q4;


# direct methods
.method public constructor <init>(Lsh/q4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/s4$a;->a:Lsh/q4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/s4$a;->a:Lsh/q4;

    invoke-static {v0}, Lsh/q4;->b(Lsh/q4;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.s4.b (sh.s4$b)
.class public final Lsh/s4$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/q4;

.field public final synthetic b:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lsh/q4;Ljava/util/ArrayList;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/s4$b;->a:Lsh/q4;

    iput-object p2, p0, Lsh/s4$b;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/s4$b;->a:Lsh/q4;

    iget-object v0, v0, Lsh/q4;->b:Lpc/l;

    iget-object v1, p0, Lsh/s4$b;->b:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
