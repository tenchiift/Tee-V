###### Class com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity (com.google.android.gms.cast.framework.media.widget.ExpandedControllerActivity)
.class public abstract Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;
.super Landroidx/appcompat/app/AppCompatActivity;


# static fields
.field public static final synthetic V:I


# instance fields
.field public A:I

.field public B:Landroid/widget/TextView;

.field public C:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

.field public D:Landroid/widget/ImageView;

.field public E:Landroid/widget/ImageView;

.field public F:[I

.field public final G:[Landroid/widget/ImageView;

.field public H:Landroid/view/View;

.field public I:Landroid/view/View;

.field public J:Landroid/widget/ImageView;

.field public K:Landroid/widget/TextView;

.field public L:Landroid/widget/TextView;

.field public M:Landroid/widget/TextView;

.field public N:Landroid/widget/TextView;

.field public O:Ll7/b;

.field public P:Lm7/b;

.field public Q:Lj7/g;

.field public R:Z

.field public S:Z

.field public T:Ljava/util/Timer;

.field public U:Ljava/lang/String;

.field public final h:Lag/l;

.field public final i:Ln7/h;

.field public j:I

.field public k:I

.field public l:I

.field public m:I

.field public n:I

.field public o:I

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:I

.field public u:I

.field public v:I

.field public w:I

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    new-instance v0, Lag/l;

    invoke-direct {v0, p0}, Lag/l;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->h:Lag/l;

    new-instance v0, Ln7/h;

    invoke-direct {v0, p0}, Ln7/h;-><init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->i:Ln7/h;

    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->G:[Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final k()Lk7/d;
    .registers 3

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->Q:Lj7/g;

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lj7/f;->c()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lj7/c;->i()Lk7/d;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method public final l(Landroid/view/View;IILm7/b;)V
    .registers 11

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroid/widget/ImageView;

    const p1, 0x7f0a0437

    if-ne p3, p1, :cond_11

    const/4 p1, 0x4

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_11
    const p1, 0x7f0a043a

    const-string p2, "Must be called from the main thread."

    if-ne p3, p1, :cond_56

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->m:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    sget-object p1, Lcom/google/android/gms/internal/cast/c2;->n:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    new-instance p1, Lm7/d;

    invoke-direct {p1, p4}, Lm7/d;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/google/android/gms/internal/cast/s;

    iget-object v2, p4, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-direct/range {v0 .. v5}, Lcom/google/android/gms/internal/cast/s;-><init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p4, v1, v0}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_56
    const p1, 0x7f0a043d

    if-ne p3, p1, :cond_90

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->n:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f1300a0

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/f;

    invoke-direct {p1, p4}, Lm7/f;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/v;

    invoke-direct {p1, v1}, Lcom/google/android/gms/internal/cast/v;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_90
    const p1, 0x7f0a043c

    if-ne p3, p1, :cond_ca

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->o:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f13009f

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/e;

    invoke-direct {p1, p4}, Lm7/e;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/u;

    invoke-direct {p1, v1}, Lcom/google/android/gms/internal/cast/u;-><init>(Landroid/widget/ImageView;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_ca
    const p1, 0x7f0a043b

    if-ne p3, p1, :cond_106

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->p:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f13009d

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/h;

    invoke-direct {p1, p4}, Lm7/h;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/t;

    iget-object p2, p4, Lm7/b;->e:Lbg/g;

    invoke-direct {p1, v1, p2}, Lcom/google/android/gms/internal/cast/t;-><init>(Landroid/widget/ImageView;Lbg/g;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_106
    const p1, 0x7f0a0438

    if-ne p3, p1, :cond_142

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->q:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f13008f

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/g;

    invoke-direct {p1, p4}, Lm7/g;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/l;

    iget-object p2, p4, Lm7/b;->e:Lbg/g;

    invoke-direct {p1, v1, p2}, Lcom/google/android/gms/internal/cast/l;-><init>(Landroid/widget/ImageView;Lbg/g;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_142
    const p1, 0x7f0a0439

    if-ne p3, p1, :cond_170

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->r:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/c;

    invoke-direct {p1, p4}, Lm7/c;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/r;

    iget-object p2, p4, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-direct {p1, v1, p2}, Lcom/google/android/gms/internal/cast/r;-><init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    return-void

    :cond_170
    const p1, 0x7f0a0435

    if-ne p3, p1, :cond_19d

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {v1, p1}, Landroid/view/View;->setBackgroundResource(I)V

    iget p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    iget p3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->s:I

    invoke-static {p0, p1, p3}, Ln7/i;->a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance p1, Lm7/i;

    invoke-direct {p1, p4}, Lm7/i;-><init>(Lm7/b;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/google/android/gms/internal/cast/k;

    iget-object p2, p4, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-direct {p1, v1, p2}, Lcom/google/android/gms/internal/cast/k;-><init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    invoke-virtual {p4, v1, p1}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    :cond_19d
    return-void
.end method

.method public final m(Lk7/d;)V
    .registers 12

    iget-boolean v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->R:Z

    if-nez v0, :cond_93

    invoke-virtual {p1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v0

    if-eqz v0, :cond_93

    invoke-virtual {p1}, Lk7/d;->k()Z

    move-result v1

    if-eqz v1, :cond_12

    goto/16 :goto_93

    :cond_12
    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->N:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Lcom/google/android/gms/cast/MediaStatus;->f()Lcom/google/android/gms/cast/AdBreakClipInfo;

    move-result-object v0

    if-eqz v0, :cond_93

    iget-wide v0, v0, Lcom/google/android/gms/cast/AdBreakClipInfo;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_93

    iget-boolean v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->S:Z

    const/4 v3, 0x1

    if-nez v2, :cond_46

    new-instance v5, Ln7/g;

    invoke-direct {v5, p0, p1}, Ln7/g;-><init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;Lk7/d;)V

    new-instance v4, Ljava/util/Timer;

    invoke-direct {v4}, Ljava/util/Timer;-><init>()V

    iput-object v4, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->T:Ljava/util/Timer;

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x1f4

    invoke-virtual/range {v4 .. v9}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    iput-boolean v3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->S:Z

    :cond_46
    invoke-virtual {p1}, Lk7/d;->c()J

    move-result-wide v4

    sub-long/2addr v0, v4

    long-to-float p1, v0

    const/4 v0, 0x0

    const/4 v1, 0x0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_68

    iget-boolean p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->S:Z

    if-eqz p1, :cond_5d

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->T:Ljava/util/Timer;

    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    iput-boolean v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->S:Z

    :cond_5d
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    invoke-virtual {p1, v3}, Landroid/view/View;->setClickable(Z)V

    return-void

    :cond_68
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->N:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->N:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr p1, v4

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int p1, v4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v1

    const p1, 0x7f13008c

    invoke-virtual {v2, p1, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setClickable(Z)V

    :cond_93
    :goto_93
    return-void
.end method

.method public final n()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->Q:Lj7/g;

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    if-eqz v0, :cond_30

    const-string v1, "Must be called from the main thread."

    invoke-static {v1}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v0, Lj7/c;->j:Lcom/google/android/gms/cast/CastDevice;

    if-eqz v0, :cond_30

    iget-object v0, v0, Lcom/google/android/gms/cast/CastDevice;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_30

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->B:Landroid/widget/TextView;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const v0, 0x7f13007f

    invoke-virtual {v2, v0, v3}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_30
    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->B:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final o()V
    .registers 8

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k()Lk7/d;

    move-result-object v0

    if-eqz v0, :cond_68

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v1

    if-eqz v1, :cond_68

    invoke-virtual {v0}, Lk7/d;->f()Lcom/google/android/gms/cast/MediaInfo;

    move-result-object v0

    if-eqz v0, :cond_68

    iget-object v0, v0, Lcom/google/android/gms/cast/MediaInfo;->d:Lcom/google/android/gms/cast/MediaMetadata;

    if-eqz v0, :cond_68

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->j()Landroidx/appcompat/app/a;

    move-result-object v1

    if-eqz v1, :cond_68

    const-string v2, "com.google.android.gms.cast.metadata.TITLE"

    invoke-virtual {v0, v2}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/a;->q(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/google/android/gms/cast/MediaMetadata;->b:Landroid/os/Bundle;

    const-string v3, "com.google.android.gms.cast.metadata.SUBTITLE"

    invoke-virtual {v2, v3}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_61

    iget v4, v0, Lcom/google/android/gms/cast/MediaMetadata;->c:I

    const/4 v5, 0x1

    if-eq v4, v5, :cond_5f

    const/4 v5, 0x2

    if-eq v4, v5, :cond_5c

    const/4 v5, 0x3

    const-string v6, "com.google.android.gms.cast.metadata.ARTIST"

    if-eq v4, v5, :cond_42

    const/4 v2, 0x4

    if-eq v4, v2, :cond_40

    goto :goto_61

    :cond_40
    :goto_40
    move-object v3, v6

    goto :goto_61

    :cond_42
    invoke-virtual {v2, v6}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_49

    goto :goto_40

    :cond_49
    const-string v4, "com.google.android.gms.cast.metadata.ALBUM_ARTIST"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_53

    :goto_51
    move-object v3, v4

    goto :goto_61

    :cond_53
    const-string v4, "com.google.android.gms.cast.metadata.COMPOSER"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_61

    goto :goto_51

    :cond_5c
    const-string v3, "com.google.android.gms.cast.metadata.SERIES_TITLE"

    goto :goto_61

    :cond_5f
    const-string v3, "com.google.android.gms.cast.metadata.STUDIO"

    :cond_61
    :goto_61
    invoke-virtual {v0, v3}, Lcom/google/android/gms/cast/MediaMetadata;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroidx/appcompat/app/a;->p(Ljava/lang/String;)V

    :cond_68
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 15

    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object p1

    invoke-virtual {p1}, Lj7/b;->b()Lj7/g;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->Q:Lj7/g;

    invoke-virtual {p1}, Lj7/g;->c()Lj7/c;

    move-result-object p1

    if-nez p1, :cond_16

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_16
    new-instance p1, Lm7/b;

    invoke-direct {p1, p0}, Lm7/b;-><init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    const-string v0, "Must be called from the main thread."

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->i:Ln7/h;

    iput-object v1, p1, Lm7/b;->f:Lk7/d$b;

    const p1, 0x7f0d0028

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->setContentView(I)V

    const p1, 0x7f04051a

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->j:I

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const p1, 0x7f0400d9

    const v2, 0x7f14012a

    const/4 v3, 0x0

    sget-object v4, Lj7/e;->a:[I

    invoke-virtual {p0, v3, v4, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 v2, 0x7

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->x:I

    const/16 v2, 0x10

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k:I

    const/16 v2, 0xf

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l:I

    const/16 v2, 0x1a

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->m:I

    const/16 v2, 0x19

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->n:I

    const/16 v2, 0x18

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->o:I

    const/16 v2, 0x11

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->p:I

    const/16 v2, 0xc

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->q:I

    const/16 v2, 0xe

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->r:I

    const/16 v2, 0x8

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->s:I

    const/16 v2, 0x9

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    const/4 v4, 0x4

    if-eqz v2, :cond_d8

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->length()I

    move-result v5

    if-ne v5, v4, :cond_d2

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->length()I

    move-result v5

    new-array v5, v5, [I

    iput-object v5, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    const/4 v5, 0x0

    :goto_bd
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_ce

    iget-object v6, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    invoke-virtual {v2, v5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_bd

    :cond_ce
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    goto :goto_e1

    :cond_d2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    :cond_d8
    const v2, 0x7f0a0437

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    :goto_e1
    const/16 v2, 0xb

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->w:I

    invoke-virtual {p1, v4, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    iput v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->t:I

    const/4 v2, 0x3

    invoke-virtual {p1, v2, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    iput v5, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->u:I

    const/4 v5, 0x6

    invoke-virtual {p1, v5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    iput v5, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->v:I

    const/4 v5, 0x5

    invoke-virtual {p1, v5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v5

    iput v5, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->y:I

    const/4 v5, 0x1

    invoke-virtual {p1, v5, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->z:I

    const/4 v6, 0x2

    invoke-virtual {p1, v6, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    iput v7, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->A:I

    const/16 v7, 0xa

    invoke-virtual {p1, v7, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v7

    if-eqz v7, :cond_140

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->U:Ljava/lang/String;

    :cond_140
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    const p1, 0x7f0a0770

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iget-object v7, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    const v8, 0x7f0a0235

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    iput-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->D:Landroid/widget/ImageView;

    const v8, 0x7f0a02d4

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ImageView;

    iput-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    const v8, 0x7f0a0236

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    new-instance v9, Landroid/util/DisplayMetrics;

    invoke-direct {v9}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v10

    invoke-interface {v10}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget-object v10, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->D:Landroid/widget/ImageView;

    new-instance v11, Lcom/google/android/gms/cast/framework/media/ImageHints;

    iget v12, v9, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-direct {v11, v4, v12, v9}, Lcom/google/android/gms/cast/framework/media/ImageHints;-><init>(III)V

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v4, v7, Lm7/b;->e:Lbg/g;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance v9, Lcom/google/android/gms/internal/cast/n;

    iget-object v12, v7, Lm7/b;->a:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    invoke-direct {v9, v10, v12, v11, v8}, Lcom/google/android/gms/internal/cast/n;-><init>(Landroid/widget/ImageView;Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;Lcom/google/android/gms/cast/framework/media/ImageHints;Landroid/view/View;)V

    invoke-virtual {v7, v10, v9}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    const v8, 0x7f0a1134

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    iput-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->B:Landroid/widget/TextView;

    const v8, 0x7f0a0bb2

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/ProgressBar;

    invoke-virtual {v8}, Landroid/widget/ProgressBar;->getIndeterminateDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    iget v10, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->w:I

    if-eqz v10, :cond_1b7

    sget-object v11, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v9, v10, v11}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    :cond_1b7
    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    new-instance v9, Lcom/google/android/gms/internal/cast/p;

    invoke-direct {v9, v8}, Lcom/google/android/gms/internal/cast/p;-><init>(Landroid/widget/ProgressBar;)V

    invoke-virtual {v7, v8, v9}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    const v8, 0x7f0a112d

    invoke-virtual {p1, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    const v9, 0x7f0a0711

    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    const v10, 0x7f0a0ffc

    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/SeekBar;

    const v10, 0x7f0a0444

    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    iput-object v10, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->C:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    sget-object v11, Lcom/google/android/gms/internal/cast/c2;->o:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {v11}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    new-instance v11, Lcd/h0;

    invoke-direct {v11, v7}, Lcd/h0;-><init>(Ljava/lang/Object;)V

    iput-object v11, v10, Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;->f:Lcd/h0;

    new-instance v11, Lcom/google/android/gms/internal/cast/j;

    invoke-direct {v11, v10, v4}, Lcom/google/android/gms/internal/cast/j;-><init>(Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;Lbg/g;)V

    invoke-virtual {v7, v10, v11}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    new-instance v10, Lcom/google/android/gms/internal/cast/z;

    invoke-direct {v10, v8, v4}, Lcom/google/android/gms/internal/cast/z;-><init>(Landroid/widget/TextView;Lbg/g;)V

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v7, v8, v10}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    new-instance v8, Lcom/google/android/gms/internal/cast/x;

    invoke-direct {v8, v9, v4}, Lcom/google/android/gms/internal/cast/x;-><init>(Landroid/widget/TextView;Lbg/g;)V

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v7, v9, v8}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    const v4, 0x7f0a0bae

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iget-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    new-instance v9, Lcom/google/android/gms/internal/cast/y;

    iget-object v10, v8, Lm7/b;->e:Lbg/g;

    invoke-direct {v9, v4, v10}, Lcom/google/android/gms/internal/cast/y;-><init>(Landroid/view/View;Lbg/g;)V

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v8, v4, v9}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    const v4, 0x7f0a122d

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RelativeLayout;

    new-instance v8, Lcom/google/android/gms/internal/cast/a0;

    iget-object v9, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->C:Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;

    iget-object v10, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    iget-object v10, v10, Lm7/b;->e:Lbg/g;

    invoke-direct {v8, v4, v9, v10}, Lcom/google/android/gms/internal/cast/a0;-><init>(Landroid/widget/RelativeLayout;Lcom/google/android/gms/cast/framework/media/widget/CastSeekBar;Lbg/g;)V

    iget-object v9, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v9, v4, v8}, Lm7/b;->s(Landroid/view/View;Lm7/a;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    iget-object v0, v0, Lm7/b;->d:Ljava/util/HashSet;

    invoke-virtual {v0, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const v0, 0x7f0a0399

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageView;

    iget-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->G:[Landroid/widget/ImageView;

    aput-object v4, v8, v1

    const v4, 0x7f0a039a

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/ImageView;

    aput-object v9, v8, v5

    const v9, 0x7f0a039b

    invoke-virtual {p1, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/ImageView;

    aput-object v10, v8, v6

    const v10, 0x7f0a039c

    invoke-virtual {p1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/ImageView;

    aput-object v11, v8, v2

    iget-object v8, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    aget v1, v8, v1

    invoke-virtual {p0, p1, v0, v1, v7}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l(Landroid/view/View;IILm7/b;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    aget v0, v0, v5

    invoke-virtual {p0, p1, v4, v0, v7}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l(Landroid/view/View;IILm7/b;)V

    const v0, 0x7f0a039f

    const v1, 0x7f0a043a

    invoke-virtual {p0, p1, v0, v1, v7}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l(Landroid/view/View;IILm7/b;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    aget v0, v0, v6

    invoke-virtual {p0, p1, v9, v0, v7}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l(Landroid/view/View;IILm7/b;)V

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->F:[I

    aget v0, v0, v2

    invoke-virtual {p0, p1, v10, v0, v7}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->l(Landroid/view/View;IILm7/b;)V

    const p1, 0x7f0a0091

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    const v0, 0x7f0a0094

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->J:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    const v0, 0x7f0a008e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->I:Landroid/view/View;

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    const v0, 0x7f0a0096

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->L:Landroid/widget/TextView;

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->v:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->L:Landroid/widget/TextView;

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->t:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    const v0, 0x7f0a0095

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->K:Landroid/widget/TextView;

    const p1, 0x7f0a0099

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->N:Landroid/widget/TextView;

    const p1, 0x7f0a0098

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    new-instance v0, Ln7/f;

    invoke-direct {v0, p0}, Ln7/f;-><init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0a1228

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->i()Landroidx/appcompat/app/k;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v2, v1, Landroid/app/Activity;

    if-nez v2, :cond_31d

    goto :goto_351

    :cond_31d
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    instance-of v4, v2, Landroidx/appcompat/app/c0;

    if-nez v4, :cond_3b8

    iput-object v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->p:Ln/f;

    if-eqz v2, :cond_32d

    invoke-virtual {v2}, Landroidx/appcompat/app/a;->h()V

    :cond_32d
    iput-object v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz p1, :cond_34a

    new-instance v2, Landroidx/appcompat/app/z;

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    iget-object v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    invoke-direct {v2, p1, v1, v3}, Landroidx/appcompat/app/z;-><init>(Landroidx/appcompat/widget/Toolbar;Ljava/lang/CharSequence;Landroid/view/Window$Callback;)V

    iput-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object v2, v2, Landroidx/appcompat/app/z;->c:Landroidx/appcompat/app/z$e;

    iput-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b:Landroidx/appcompat/app/AppCompatDelegateImpl$b;

    invoke-virtual {p1, v5}, Landroidx/appcompat/widget/Toolbar;->setBackInvokedCallbackEnabled(Z)V

    goto :goto_34e

    :cond_34a
    iget-object p1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iput-object v3, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b:Landroidx/appcompat/app/AppCompatDelegateImpl$b;

    :goto_34e
    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->g()V

    :goto_351
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->j()Landroidx/appcompat/app/a;

    move-result-object p1

    if-eqz p1, :cond_35d

    invoke-virtual {p1, v5}, Landroidx/appcompat/app/a;->m(Z)V

    invoke-virtual {p1}, Landroidx/appcompat/app/a;->n()V

    :cond_35d
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->n()V

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->o()V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->K:Landroid/widget/TextView;

    if-eqz p1, :cond_38e

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->A:I

    if-eqz v0, :cond_38e

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_377

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->z:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_380

    :cond_377
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->z:I

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    :goto_380
    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->K:Landroid/widget/TextView;

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->u:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->K:Landroid/widget/TextView;

    iget v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->A:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    :cond_38e
    new-instance p1, Ll7/b;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/google/android/gms/cast/framework/media/ImageHints;

    iget-object v2, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->J:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->J:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v2, v3}, Lcom/google/android/gms/cast/framework/media/ImageHints;-><init>(III)V

    invoke-direct {p1, v0, v1}, Ll7/b;-><init>(Landroid/content/Context;Lcom/google/android/gms/cast/framework/media/ImageHints;)V

    iput-object p1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->O:Ll7/b;

    new-instance v0, Ln7/e;

    invoke-direct {v0, p0}, Ln7/e;-><init>(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;)V

    iput-object v0, p1, Ll7/b;->e:Ll7/a;

    sget-object p1, Lcom/google/android/gms/internal/cast/c2;->d:Lcom/google/android/gms/internal/cast/c2;

    invoke-static {p1}, Lcom/google/android/gms/internal/cast/c3;->a(Lcom/google/android/gms/internal/cast/c2;)V

    return-void

    :cond_3b8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "This Activity already has an action bar supplied by the window decor. Do not request Window.FEATURE_SUPPORT_ACTION_BAR and set windowActionBar to false in your theme to use a Toolbar instead."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final onDestroy()V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->O:Ll7/b;

    invoke-virtual {v0}, Ll7/b;->b()V

    const/4 v1, 0x0

    iput-object v1, v0, Ll7/b;->e:Ll7/a;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    if-eqz v0, :cond_2c

    const-string v2, "Must be called from the main thread."

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    iput-object v1, v0, Lm7/b;->f:Lk7/d$b;

    iget-object v0, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->P:Lm7/b;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lt7/g;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Lm7/b;->q()V

    iget-object v2, v0, Lm7/b;->c:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->clear()V

    iget-object v2, v0, Lm7/b;->b:Lj7/g;

    if-eqz v2, :cond_2a

    invoke-virtual {v2, v0}, Lj7/g;->e(Lj7/h;)V

    :cond_2a
    iput-object v1, v0, Lm7/b;->f:Lk7/d$b;

    :cond_2c
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3
    .param p1    # Landroid/view/MenuItem;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result p1

    const v0, 0x102002c

    if-ne p1, v0, :cond_c

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_c
    const/4 p1, 0x1

    return p1
.end method

.method public final onPause()V
    .registers 3

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    invoke-virtual {v0}, Lj7/b;->b()Lj7/g;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->h:Lag/l;

    invoke-virtual {v0, v1}, Lj7/g;->e(Lj7/h;)V

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    return-void
.end method

.method public final onResume()V
    .registers 7

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    invoke-virtual {v0}, Lj7/b;->b()Lj7/g;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->h:Lag/l;

    invoke-virtual {v0, v1}, Lj7/g;->a(Lj7/h;)V

    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0

    invoke-virtual {v0}, Lj7/b;->b()Lj7/g;

    move-result-object v0

    invoke-virtual {v0}, Lj7/g;->c()Lj7/c;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Lj7/f;->c()Z

    move-result v3

    if-nez v3, :cond_4d

    const-string v3, "Must be called from the main thread."

    invoke-static {v3}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v0, v0, Lj7/f;->a:Lj7/s;

    if-eqz v0, :cond_47

    :try_start_2c
    invoke-interface {v0}, Lj7/s;->m()Z

    move-result v0
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_2c .. :try_end_30} :catch_31

    goto :goto_48

    :catch_31
    sget-object v0, Lj7/f;->b:Lo7/b;

    const-class v3, Lj7/s;

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const-string v5, "isConnecting"

    aput-object v5, v4, v2

    aput-object v3, v4, v1

    const-string v3, "Unable to call %s on %s."

    invoke-virtual {v0, v3, v4}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_47
    const/4 v0, 0x0

    :goto_48
    if-nez v0, :cond_4d

    :cond_4a
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    :cond_4d
    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k()Lk7/d;

    move-result-object v0

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Lk7/d;->j()Z

    move-result v0

    if-nez v0, :cond_5a

    goto :goto_5b

    :cond_5a
    const/4 v1, 0x0

    :cond_5b
    :goto_5b
    iput-boolean v1, p0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->R:Z

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->n()V

    invoke-virtual {p0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->p()V

    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_22

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    xor-int/lit16 p1, p1, 0x1006

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/app/Activity;->setImmersive(Z)V

    :cond_22
    return-void
.end method

.method public final p()V
    .registers 20
    .annotation build Landroid/annotation/TargetApi;
        value = 0x17
    .end annotation

    move-object/from16 v0, p0

    invoke-virtual {v0}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->k()Lk7/d;

    move-result-object v1

    if-nez v1, :cond_9

    goto :goto_f

    :cond_9
    invoke-virtual {v1}, Lk7/d;->g()Lcom/google/android/gms/cast/MediaStatus;

    move-result-object v2

    if-nez v2, :cond_10

    :goto_f
    return-void

    :cond_10
    iget-boolean v3, v2, Lcom/google/android/gms/cast/MediaStatus;->r:Z

    const/4 v4, 0x0

    const/16 v5, 0x8

    if-eqz v3, :cond_14a

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/4 v6, 0x0

    if-ne v3, v5, :cond_c8

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->D:Landroid/widget/ImageView;

    invoke-virtual {v3}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_c8

    instance-of v7, v3, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v7, :cond_c8

    check-cast v3, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_c8

    sget-object v7, Ln7/i;->a:Lo7/b;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x3

    new-array v11, v10, [Ljava/lang/Object;

    aput-object v3, v11, v6

    const/4 v12, 0x1

    aput-object v8, v11, v12

    const/4 v8, 0x2

    aput-object v9, v11, v8

    const-string v9, "Begin blurring bitmap %s, original width = %d, original height = %d."

    invoke-virtual {v7, v9, v11}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    const/high16 v11, 0x3e800000    # 0.25f

    mul-float v9, v9, v11

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, v11

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v11

    invoke-static {v3, v9, v11, v6}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v13

    invoke-static {v9, v11, v13}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v13

    invoke-static {v0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object v14

    invoke-static {v14, v3}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object v15

    const/16 v16, 0x2

    invoke-virtual {v15}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v8

    invoke-static {v14, v8}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v8

    const/16 v17, 0x1

    invoke-virtual {v15}, Landroid/renderscript/Allocation;->getElement()Landroid/renderscript/Element;

    move-result-object v12

    invoke-static {v14, v12}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object v12

    invoke-virtual {v12, v15}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    const/high16 v15, 0x40f00000    # 7.5f

    invoke-virtual {v12, v15}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    invoke-virtual {v12, v8}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    invoke-virtual {v8, v13}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V

    invoke-virtual {v14}, Landroid/renderscript/RenderScript;->destroy()V

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v3, v10, v6

    aput-object v8, v10, v17

    aput-object v9, v10, v16

    const-string v3, "End blurring bitmap %s, original width = %d, original height = %d."

    invoke-virtual {v7, v3, v10}, Lo7/b;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    if-eqz v13, :cond_c8

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v3, v13}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_c8
    invoke-virtual {v2}, Lcom/google/android/gms/cast/MediaStatus;->f()Lcom/google/android/gms/cast/AdBreakClipInfo;

    move-result-object v2

    if-eqz v2, :cond_d8

    iget-object v4, v2, Lcom/google/android/gms/cast/AdBreakClipInfo;->b:Ljava/lang/String;

    iget-object v2, v2, Lcom/google/android/gms/cast/AdBreakClipInfo;->i:Ljava/lang/String;

    move-object/from16 v18, v4

    move-object v4, v2

    move-object/from16 v2, v18

    goto :goto_d9

    :cond_d8
    move-object v2, v4

    :goto_d9
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ee

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->O:Ll7/b;

    invoke-virtual {v4, v3}, Ll7/b;->a(Landroid/net/Uri;)V

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->I:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_116

    :cond_ee
    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->U:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_107

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->U:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->O:Ll7/b;

    invoke-virtual {v4, v3}, Ll7/b;->a(Landroid/net/Uri;)V

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->I:Landroid/view/View;

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_116

    :cond_107
    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->K:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->I:Landroid/view/View;

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->J:Landroid/widget/ImageView;

    invoke-virtual {v3, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_116
    iget-object v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->L:Landroid/widget/TextView;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_129

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f13007e

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_129
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x17

    if-lt v2, v3, :cond_13a

    iget-object v2, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->L:Landroid/widget/TextView;

    iget v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->y:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextAppearance(I)V

    goto :goto_141

    :cond_13a
    iget-object v2, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->L:Landroid/widget/TextView;

    iget v3, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->y:I

    invoke-virtual {v2, v0, v3}, Landroid/widget/TextView;->setTextAppearance(Landroid/content/Context;I)V

    :goto_141
    iget-object v2, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    invoke-virtual {v2, v6}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->m(Lk7/d;)V

    return-void

    :cond_14a
    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->N:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->M:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->H:Landroid/view/View;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, v0, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->E:Landroid/widget/ImageView;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method
