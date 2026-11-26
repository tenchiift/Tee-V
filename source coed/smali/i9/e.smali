###### Class i9.e (i9.e)
.class public final Li9/e;
.super Lk7/c;


# instance fields
.field public final synthetic a:Landroid/content/Context;

.field public final synthetic b:Landroid/text/TextPaint;

.field public final synthetic c:Lk7/c;

.field public final synthetic d:Li9/d;


# direct methods
.method public constructor <init>(Li9/d;Landroid/content/Context;Landroid/text/TextPaint;Lk7/c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Li9/e;->d:Li9/d;

    iput-object p2, p0, Li9/e;->a:Landroid/content/Context;

    iput-object p3, p0, Li9/e;->b:Landroid/text/TextPaint;

    iput-object p4, p0, Li9/e;->c:Lk7/c;

    return-void
.end method


# virtual methods
.method public final o(I)V
    .registers 3

    iget-object v0, p0, Li9/e;->c:Lk7/c;

    invoke-virtual {v0, p1}, Lk7/c;->o(I)V

    return-void
.end method

.method public final p(Landroid/graphics/Typeface;Z)V
    .registers 6

    iget-object v0, p0, Li9/e;->a:Landroid/content/Context;

    iget-object v1, p0, Li9/e;->b:Landroid/text/TextPaint;

    iget-object v2, p0, Li9/e;->d:Li9/d;

    invoke-virtual {v2, v0, v1, p1}, Li9/d;->f(Landroid/content/Context;Landroid/text/TextPaint;Landroid/graphics/Typeface;)V

    iget-object v0, p0, Li9/e;->c:Lk7/c;

    invoke-virtual {v0, p1, p2}, Lk7/c;->p(Landroid/graphics/Typeface;Z)V

    return-void
.end method
