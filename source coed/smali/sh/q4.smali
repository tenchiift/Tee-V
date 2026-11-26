###### Class sh.q4 (sh.q4)
.class public final Lsh/q4;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public c:Landroidx/appcompat/app/w;

.field public final d:Lcc/n;

.field public e:Landroid/animation/AnimatorSet;

.field public final f:Lcc/n;

.field public final g:Lcc/n;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lpc/l;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/l<",
            "-",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/q4;->a:Landroid/app/Activity;

    iput-object p2, p0, Lsh/q4;->b:Lpc/l;

    sget-object p1, Lag/g0;->c:Lcc/n;

    const/16 p1, 0x14

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide p1

    new-instance v0, Lsh/q4$a;

    invoke-direct {v0, p0}, Lsh/q4$a;-><init>(Lsh/q4;)V

    const-wide/16 v1, 0x0

    cmp-long v3, p1, v1

    if-gtz v3, :cond_2a

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_35

    :cond_2a
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_35
    new-instance p1, Lah/q1;

    const/16 p2, 0xa

    invoke-direct {p1, p0, p2}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/q4;->d:Lcc/n;

    new-instance p1, Lgh/k;

    const/16 p2, 0xc

    invoke-direct {p1, p0, p2}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/q4;->f:Lcc/n;

    new-instance p1, Lah/m2;

    const/16 p2, 0x13

    invoke-direct {p1, p0, p2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lsh/q4;->g:Lcc/n;

    return-void
.end method

.method public static final a(Lsh/q4;)V
    .registers 10

    iget-object v0, p0, Lsh/q4;->a:Landroid/app/Activity;

    const-string v1, "android.permission.RECORD_AUDIO"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lvh/k;->a:Ljava/lang/Integer;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-static {v0, v1}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1c

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e1

    new-instance v1, Landroidx/appcompat/app/w;

    invoke-direct {v1, v0, v3}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    sget-object v2, Lkg/g3;->d4:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_3a

    const/4 v6, 0x2

    invoke-virtual {v2, v6}, Landroid/view/Window;->clearFlags(I)V

    :cond_3a
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_46

    const v6, 0x106000d

    invoke-virtual {v2, v6}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_46
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_51

    const/16 v6, 0x11

    invoke-virtual {v2, v6}, Landroid/view/Window;->setGravity(I)V

    :cond_51
    invoke-virtual {v1, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v1, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v0

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    sget-boolean v7, Lvh/m1;->a:Z

    const/16 v7, 0x40

    invoke-static {v7}, Lvh/m1;->m(I)I

    move-result v8

    iput v8, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sget-object v8, Lcc/r;->a:Lcc/r;

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lsh/q4;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v6, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/16 v4, 0x20

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v2, v0, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/w;->setContentView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_a7

    invoke-virtual {v0, v5, v5}, Landroid/view/Window;->setLayout(II)V

    :cond_a7
    new-instance v0, Lsh/o4;

    invoke-direct {v0, p0}, Lsh/o4;-><init>(Lsh/q4;)V

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    iput-object v1, p0, Lsh/q4;->c:Landroidx/appcompat/app/w;

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lsh/p4;

    invoke-direct {v2, p0}, Lsh/p4;-><init>(Lsh/q4;)V

    const-wide/16 v3, 0x0

    cmp-long p0, v0, v3

    if-gtz p0, :cond_d5

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_d5
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_e1
    new-array p0, v3, [Ljava/lang/String;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    const/16 v1, 0x3e7

    invoke-static {v0, p0, v1}, Lh0/a;->f(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public static final b(Lsh/q4;)V
    .registers 7

    invoke-virtual {p0}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v0

    new-instance v1, Lsh/s4;

    invoke-direct {v1, p0}, Lsh/s4;-><init>(Lsh/q4;)V

    invoke-virtual {v0, v1}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.speech.action.RECOGNIZE_SPEECH"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.speech.extra.LANGUAGE_MODEL"

    const-string v2, "free_form"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.speech.extra.PARTIAL_RESULTS"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    sget-object v1, Lag/g0;->c:Lcc/n;

    const/16 v1, 0xa0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    new-instance v3, Lsh/r4;

    invoke-direct {v3, p0, v0}, Lsh/r4;-><init>(Lsh/q4;Landroid/content/Intent;)V

    const-wide/16 v4, 0x0

    cmp-long p0, v1, v4

    if-gtz p0, :cond_43

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_43
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method


# virtual methods
.method public final c()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lsh/q4;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    return-object v0
.end method

.method public final d()Landroid/speech/SpeechRecognizer;
    .registers 2

    iget-object v0, p0, Lsh/q4;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/speech/SpeechRecognizer;

    return-object v0
.end method

.method public final e()V
    .registers 4

    iget-object v0, p0, Lsh/q4;->e:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_7
    const/4 v0, 0x0

    iput-object v0, p0, Lsh/q4;->e:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {p0}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {p0}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Lsh/q4;->c()Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_30

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_31

    :cond_30
    move-object v1, v0

    :goto_31
    if-eqz v1, :cond_39

    const v2, 0x44ffffff    # 2047.9999f

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    :cond_39
    invoke-virtual {p0}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->stopListening()V

    invoke-virtual {p0}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v1

    invoke-virtual {v1}, Landroid/speech/SpeechRecognizer;->cancel()V

    invoke-virtual {p0}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    return-void
.end method

###### Class sh.q4.a (sh.q4$a)
.class public final Lsh/q4$a;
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

    iput-object p1, p0, Lsh/q4$a;->a:Lsh/q4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/q4$a;->a:Lsh/q4;

    invoke-static {v0}, Lsh/q4;->a(Lsh/q4;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.o4 (sh.o4)
.class public final synthetic Lsh/o4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic a:Lsh/q4;


# direct methods
.method public synthetic constructor <init>(Lsh/q4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/o4;->a:Lsh/q4;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object p1, p0, Lsh/o4;->a:Lsh/q4;

    invoke-virtual {p1}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->stopListening()V

    invoke-virtual {p1}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object v0

    invoke-virtual {v0}, Landroid/speech/SpeechRecognizer;->cancel()V

    invoke-virtual {p1}, Lsh/q4;->d()Landroid/speech/SpeechRecognizer;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V

    return-void
.end method
