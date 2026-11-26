###### Class e2.b (e2.b)
.class public final Le2/b;
.super Landroid/graphics/drawable/Animatable2$AnimationCallback;


# instance fields
.field public final synthetic a:Le2/c;


# direct methods
.method public constructor <init>(Le2/c;)V
    .registers 2

    iput-object p1, p0, Le2/b;->a:Le2/c;

    invoke-direct {p0}, Landroid/graphics/drawable/Animatable2$AnimationCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Le2/b;->a:Le2/c;

    invoke-virtual {v0, p1}, Le2/c;->a(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/graphics/drawable/Drawable;)V
    .registers 3

    iget-object v0, p0, Le2/b;->a:Le2/c;

    invoke-virtual {v0, p1}, Le2/c;->b(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
