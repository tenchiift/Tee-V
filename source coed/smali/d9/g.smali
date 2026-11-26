###### Class d9.g (d9.g)
.class public final Ld9/g;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/text/TextPaint;

.field public final b:Ld9/g$a;

.field public c:F

.field public d:F

.field public e:Z

.field public final f:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ld9/g$b;",
            ">;"
        }
    .end annotation
.end field

.field public g:Li9/d;


# direct methods
.method public constructor <init>(Ld9/g$b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Ld9/g;->a:Landroid/text/TextPaint;

    new-instance v0, Ld9/g$a;

    invoke-direct {v0, p0}, Ld9/g$a;-><init>(Ld9/g;)V

    iput-object v0, p0, Ld9/g;->b:Ld9/g$a;

    iput-boolean v1, p0, Ld9/g;->e:Z

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)F
    .registers 3

    iget-boolean v0, p0, Ld9/g;->e:Z

    if-nez v0, :cond_7

    iget p1, p0, Ld9/g;->c:F

    return p1

    :cond_7
    invoke-virtual {p0, p1}, Ld9/g;->b(Ljava/lang/String;)V

    iget p1, p0, Ld9/g;->c:F

    return p1
.end method

.method public final b(Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    iget-object v1, p0, Ld9/g;->a:Landroid/text/TextPaint;

    const/4 v2, 0x0

    if-nez p1, :cond_8

    const/4 v3, 0x0

    goto :goto_10

    :cond_8
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v1, p1, v0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v3

    :goto_10
    iput v3, p0, Ld9/g;->c:F

    if-nez p1, :cond_15

    goto :goto_1f

    :cond_15
    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    :goto_1f
    iput v2, p0, Ld9/g;->d:F

    iput-boolean v0, p0, Ld9/g;->e:Z

    return-void
.end method

.method public final c(Li9/d;Landroid/content/Context;)V
    .registers 6

    iget-object v0, p0, Ld9/g;->g:Li9/d;

    if-eq v0, p1, :cond_39

    iput-object p1, p0, Ld9/g;->g:Li9/d;

    if-eqz p1, :cond_25

    iget-object v0, p0, Ld9/g;->a:Landroid/text/TextPaint;

    iget-object v1, p0, Ld9/g;->b:Ld9/g$a;

    invoke-virtual {p1, p2, v0, v1}, Li9/d;->e(Landroid/content/Context;Landroid/text/TextPaint;Lk7/c;)V

    iget-object v2, p0, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ld9/g$b;

    if-eqz v2, :cond_1f

    invoke-interface {v2}, Ld9/g$b;->getState()[I

    move-result-object v2

    iput-object v2, v0, Landroid/text/TextPaint;->drawableState:[I

    :cond_1f
    invoke-virtual {p1, p2, v0, v1}, Li9/d;->d(Landroid/content/Context;Landroid/text/TextPaint;Lk7/c;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Ld9/g;->e:Z

    :cond_25
    iget-object p1, p0, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld9/g$b;

    if-eqz p1, :cond_39

    invoke-interface {p1}, Ld9/g$b;->a()V

    invoke-interface {p1}, Ld9/g$b;->getState()[I

    move-result-object p2

    invoke-interface {p1, p2}, Ld9/g$b;->onStateChange([I)Z

    :cond_39
    return-void
.end method

###### Class d9.g.a (d9.g$a)
.class public final Ld9/g$a;
.super Lk7/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ld9/g;


# direct methods
.method public constructor <init>(Ld9/g;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld9/g$a;->a:Ld9/g;

    return-void
.end method


# virtual methods
.method public final o(I)V
    .registers 3

    const/4 p1, 0x1

    iget-object v0, p0, Ld9/g$a;->a:Ld9/g;

    iput-boolean p1, v0, Ld9/g;->e:Z

    iget-object p1, v0, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld9/g$b;

    if-eqz p1, :cond_12

    invoke-interface {p1}, Ld9/g$b;->a()V

    :cond_12
    return-void
.end method

.method public final p(Landroid/graphics/Typeface;Z)V
    .registers 3

    if-eqz p2, :cond_3

    goto :goto_15

    :cond_3
    const/4 p1, 0x1

    iget-object p2, p0, Ld9/g$a;->a:Ld9/g;

    iput-boolean p1, p2, Ld9/g;->e:Z

    iget-object p1, p2, Ld9/g;->f:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ld9/g$b;

    if-eqz p1, :cond_15

    invoke-interface {p1}, Ld9/g$b;->a()V

    :cond_15
    :goto_15
    return-void
.end method

###### Class d9.g.b (d9.g$b)
.class public interface abstract Ld9/g$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract getState()[I
.end method

.method public abstract onStateChange([I)Z
.end method
