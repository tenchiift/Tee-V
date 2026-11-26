###### Class n7.i (n7.i)
.class public final Ln7/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lo7/b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lo7/b;

    const-string v1, "WidgetUtil"

    invoke-direct {v0, v1}, Lo7/b;-><init>(Ljava/lang/String;)V

    sput-object v0, Ln7/i;->a:Lo7/b;

    return-void
.end method

.method public static a(Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;II)Landroid/graphics/drawable/Drawable;
    .registers 5

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-static {p2}, Lm0/a;->g(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V

    if-eqz p1, :cond_1c

    invoke-static {p1, p0}, Lj0/a;->c(ILandroid/content/Context;)Landroid/content/res/ColorStateList;

    move-result-object p0

    goto :goto_4a

    :cond_1c
    const p1, 0x106000b

    invoke-static {p1, p0}, Lj0/a;->b(ILandroid/content/Context;)I

    move-result p0

    const/16 p1, 0x80

    invoke-static {p0, p1}, Ll0/a;->i(II)I

    move-result p1

    filled-new-array {p0, p1}, [I

    move-result-object p0

    const/4 p1, 0x2

    new-array p1, p1, [[I

    const v0, 0x101009e

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p1, v1

    const v0, -0x101009e

    filled-new-array {v0}, [I

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    new-instance v0, Landroid/content/res/ColorStateList;

    invoke-direct {v0, p1, p0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    move-object p0, v0

    :goto_4a
    invoke-virtual {p2, p0}, Landroid/graphics/drawable/Drawable;->setTintList(Landroid/content/res/ColorStateList;)V

    return-object p2
.end method
