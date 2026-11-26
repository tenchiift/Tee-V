###### Class androidx.appcompat.app.AppCompatDelegateImpl (androidx.appcompat.app.AppCompatDelegateImpl)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl;
.super Landroidx/appcompat/app/k;

# interfaces
.implements Landroidx/appcompat/view/menu/h$a;
.implements Landroid/view/LayoutInflater$Factory2;


# static fields
.field public static final i0:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final j0:[I

.field public static final k0:Z


# instance fields
.field public A:Z

.field public B:Landroid/view/ViewGroup;

.field public C:Landroid/widget/TextView;

.field public D:Landroid/view/View;

.field public E:Z

.field public F:Z

.field public G:Z

.field public H:Z

.field public I:Z

.field public J:Z

.field public K:Z

.field public L:Z

.field public M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

.field public N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

.field public O:Z

.field public P:Z

.field public Q:Z

.field public R:Z

.field public S:Landroid/content/res/Configuration;

.field public final T:I

.field public U:I

.field public V:I

.field public W:Z

.field public X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

.field public Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

.field public Z:Z

.field public a0:I

.field public final b0:Landroidx/appcompat/app/AppCompatDelegateImpl$a;

.field public c0:Z

.field public d0:Landroid/graphics/Rect;

.field public e0:Landroid/graphics/Rect;

.field public f0:Landroidx/appcompat/app/x;

.field public g0:Landroid/window/OnBackInvokedDispatcher;

.field public h0:Landroid/window/OnBackInvokedCallback;

.field public final j:Ljava/lang/Object;

.field public final k:Landroid/content/Context;

.field public l:Landroid/view/Window;

.field public m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

.field public final n:Ljava/lang/Object;

.field public o:Landroidx/appcompat/app/a;

.field public p:Ln/f;

.field public q:Ljava/lang/CharSequence;

.field public r:Landroidx/appcompat/widget/v;

.field public s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

.field public t:Landroidx/appcompat/app/AppCompatDelegateImpl$n;

.field public u:Ln/a;

.field public v:Landroidx/appcompat/widget/ActionBarContextView;

.field public w:Landroid/widget/PopupWindow;

.field public x:Landroidx/appcompat/app/o;

.field public y:Lt0/p0;

.field public final z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lv/g;

    invoke-direct {v0}, Lv/g;-><init>()V

    sput-object v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->i0:Lv/g;

    const v0, 0x1010054

    filled-new-array {v0}, [I

    move-result-object v0

    sput-object v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j0:[I

    const-string v0, "robolectric"

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k0:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/Window;Landroidx/appcompat/app/j;Ljava/lang/Object;)V
    .registers 8

    invoke-direct {p0}, Landroidx/appcompat/app/k;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->z:Z

    const/16 v1, -0x64

    iput v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    new-instance v2, Landroidx/appcompat/app/AppCompatDelegateImpl$a;

    invoke-direct {v2, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$a;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    iput-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->b0:Landroidx/appcompat/app/AppCompatDelegateImpl$a;

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    iput-object p3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->n:Ljava/lang/Object;

    iput-object p4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of p3, p4, Landroid/app/Dialog;

    if-eqz p3, :cond_3f

    :goto_1e
    if-eqz p1, :cond_33

    instance-of p3, p1, Landroidx/appcompat/app/AppCompatActivity;

    if-eqz p3, :cond_28

    move-object v0, p1

    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    goto :goto_33

    :cond_28
    instance-of p3, p1, Landroid/content/ContextWrapper;

    if-eqz p3, :cond_33

    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    goto :goto_1e

    :cond_33
    :goto_33
    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->i()Landroidx/appcompat/app/k;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    iput p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    :cond_3f
    iget p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    if-ne p1, v1, :cond_6a

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    sget-object p3, Landroidx/appcompat/app/AppCompatDelegateImpl;->i0:Lv/g;

    invoke-virtual {p3, p1}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    if-eqz p1, :cond_6a

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6a
    if-eqz p2, :cond_6f

    invoke-virtual {p0, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->s(Landroid/view/Window;)V

    :cond_6f
    invoke-static {}, Landroidx/appcompat/widget/f;->d()V

    return-void
.end method

.method public static D(Landroid/content/res/Configuration;)Lp0/f;
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_b

    invoke-static {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$f;->b(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object p0

    return-object p0

    :cond_b
    iget-object p0, p0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-static {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$e;->b(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lp0/f;->b(Ljava/lang/String;)Lp0/f;

    move-result-object p0

    return-object p0
.end method

.method public static t(Landroid/content/Context;)Lp0/f;
    .registers 6

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_7

    goto :goto_b

    :cond_7
    sget-object v1, Landroidx/appcompat/app/k;->c:Lp0/f;

    if-nez v1, :cond_d

    :goto_b
    const/4 p0, 0x0

    return-object p0

    :cond_d
    iget-object v1, v1, Lp0/f;->a:Lp0/h;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    invoke-static {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->D(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object p0

    const/16 v2, 0x18

    const/4 v3, 0x0

    if-lt v0, v2, :cond_6f

    invoke-interface {v1}, Lp0/h;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2d

    sget-object v0, Lp0/f;->b:Lp0/f;

    goto :goto_84

    :cond_2d
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    :goto_32
    invoke-interface {v1}, Lp0/h;->size()I

    move-result v2

    iget-object v4, p0, Lp0/f;->a:Lp0/h;

    invoke-interface {v4}, Lp0/h;->size()I

    move-result v4

    add-int/2addr v4, v2

    if-ge v3, v4, :cond_5e

    invoke-interface {v1}, Lp0/h;->size()I

    move-result v2

    if-ge v3, v2, :cond_4a

    invoke-interface {v1, v3}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v2

    goto :goto_56

    :cond_4a
    invoke-interface {v1}, Lp0/h;->size()I

    move-result v2

    sub-int v2, v3, v2

    iget-object v4, p0, Lp0/f;->a:Lp0/h;

    invoke-interface {v4, v2}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v2

    :goto_56
    if-eqz v2, :cond_5b

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_5b
    add-int/lit8 v3, v3, 0x1

    goto :goto_32

    :cond_5e
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v1

    new-array v1, v1, [Ljava/util/Locale;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/util/Locale;

    invoke-static {v0}, Lp0/f;->a([Ljava/util/Locale;)Lp0/f;

    move-result-object v0

    goto :goto_84

    :cond_6f
    invoke-interface {v1}, Lp0/h;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_78

    sget-object v0, Lp0/f;->b:Lp0/f;

    goto :goto_84

    :cond_78
    invoke-interface {v1, v3}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$e;->b(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lp0/f;->b(Ljava/lang/String;)Lp0/f;

    move-result-object v0

    :goto_84
    iget-object v1, v0, Lp0/f;->a:Lp0/h;

    invoke-interface {v1}, Lp0/h;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8d

    return-object p0

    :cond_8d
    return-object v0
.end method

.method public static x(Landroid/content/Context;ILp0/f;Landroid/content/res/Configuration;Z)Landroid/content/res/Configuration;
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eq p1, v0, :cond_1f

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1c

    if-eqz p4, :cond_b

    const/4 p0, 0x0

    goto :goto_21

    :cond_b
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    goto :goto_21

    :cond_1c
    const/16 p0, 0x20

    goto :goto_21

    :cond_1f
    const/16 p0, 0x10

    :goto_21
    new-instance p1, Landroid/content/res/Configuration;

    invoke-direct {p1}, Landroid/content/res/Configuration;-><init>()V

    const/4 p4, 0x0

    iput p4, p1, Landroid/content/res/Configuration;->fontScale:F

    if-eqz p3, :cond_2e

    invoke-virtual {p1, p3}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    :cond_2e
    iget p3, p1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p3, p3, -0x31

    or-int/2addr p0, p3

    iput p0, p1, Landroid/content/res/Configuration;->uiMode:I

    if-eqz p2, :cond_51

    iget-object p0, p2, Lp0/f;->a:Lp0/h;

    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p4, 0x18

    if-lt p3, p4, :cond_43

    invoke-static {p1, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl$f;->d(Landroid/content/res/Configuration;Lp0/f;)V

    return-object p1

    :cond_43
    invoke-interface {p0, v1}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    invoke-interface {p0, v1}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/res/Configuration;->setLayoutDirection(Ljava/util/Locale;)V

    :cond_51
    return-object p1
.end method


# virtual methods
.method public final A()V
    .registers 12

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->A:Z

    if-nez v0, :cond_278

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    sget-object v1, Li/a;->j:[I

    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v3, 0x75

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_26d

    const/16 v4, 0x7e

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    const/16 v6, 0x6c

    const/4 v7, 0x1

    if-eqz v4, :cond_24

    invoke-virtual {p0, v7}, Landroidx/appcompat/app/AppCompatDelegateImpl;->m(I)Z

    goto :goto_2d

    :cond_24
    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    if-eqz v3, :cond_2d

    invoke-virtual {p0, v6}, Landroidx/appcompat/app/AppCompatDelegateImpl;->m(I)Z

    :cond_2d
    :goto_2d
    const/16 v3, 0x76

    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    const/16 v4, 0x6d

    if-eqz v3, :cond_3a

    invoke-virtual {p0, v4}, Landroidx/appcompat/app/AppCompatDelegateImpl;->m(I)Z

    :cond_3a
    const/16 v3, 0x77

    invoke-virtual {v2, v3, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    if-eqz v3, :cond_47

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Landroidx/appcompat/app/AppCompatDelegateImpl;->m(I)Z

    :cond_47
    invoke-virtual {v2, v5, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->J:Z

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->B()V

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->K:Z

    const/4 v8, 0x0

    if-nez v3, :cond_d5

    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->J:Z

    if-eqz v3, :cond_74

    const v3, 0x7f0d000c

    invoke-virtual {v2, v3, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    iput-boolean v5, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->H:Z

    iput-boolean v5, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    goto/16 :goto_ec

    :cond_74
    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    if-eqz v2, :cond_d3

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v9, 0x7f04000b

    invoke-virtual {v3, v9, v2, v7}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v3, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz v3, :cond_93

    new-instance v3, Ln/c;

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-direct {v3, v0, v2}, Ln/c;-><init>(Landroid/content/Context;I)V

    goto :goto_94

    :cond_93
    move-object v3, v0

    :goto_94
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const v3, 0x7f0d0017

    invoke-virtual {v2, v3, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    const v3, 0x7f0a0627

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/v;

    iput-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    iget-object v9, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v9}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v9

    invoke-interface {v3, v9}, Landroidx/appcompat/widget/v;->setWindowCallback(Landroid/view/Window$Callback;)V

    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->H:Z

    if-eqz v3, :cond_be

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {v3, v4}, Landroidx/appcompat/widget/v;->h(I)V

    :cond_be
    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->E:Z

    if-eqz v3, :cond_c8

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    const/4 v4, 0x2

    invoke-interface {v3, v4}, Landroidx/appcompat/widget/v;->h(I)V

    :cond_c8
    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->F:Z

    if-eqz v3, :cond_ec

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    const/4 v4, 0x5

    invoke-interface {v3, v4}, Landroidx/appcompat/widget/v;->h(I)V

    goto :goto_ec

    :cond_d3
    move-object v2, v8

    goto :goto_ec

    :cond_d5
    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->I:Z

    if-eqz v3, :cond_e3

    const v3, 0x7f0d0016

    invoke-virtual {v2, v3, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    goto :goto_ec

    :cond_e3
    const v3, 0x7f0d0015

    invoke-virtual {v2, v3, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    :cond_ec
    :goto_ec
    if-eqz v2, :cond_22a

    new-instance v3, Landroidx/appcompat/app/m;

    invoke-direct {v3, p0}, Landroidx/appcompat/app/m;-><init>(Ljava/lang/Object;)V

    sget-object v4, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v2, v3}, Lt0/i0$d;->l(Landroid/view/View;Lt0/t;)V

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-nez v3, :cond_107

    const v3, 0x7f0a121a

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->C:Landroid/widget/TextView;

    :cond_107
    sget-boolean v3, Landroidx/appcompat/widget/c1;->a:Z

    :try_start_109
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "makeOptionalFitsSystemWindows"

    invoke-virtual {v3, v4, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z

    move-result v4

    if-nez v4, :cond_11f

    invoke-virtual {v3, v7}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    goto :goto_11f

    :catch_11d
    nop

    goto :goto_122

    :cond_11f
    :goto_11f
    invoke-virtual {v3, v2, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_122
    .catch Ljava/lang/NoSuchMethodException; {:try_start_109 .. :try_end_122} :catch_11d
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_109 .. :try_end_122} :catch_11d
    .catch Ljava/lang/IllegalAccessException; {:try_start_109 .. :try_end_122} :catch_11d

    :goto_122
    const v3, 0x7f0a0079

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    const v9, 0x1020002

    invoke-virtual {v4, v9}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    if-eqz v4, :cond_159

    :goto_138
    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    if-lez v10, :cond_149

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->removeViewAt(I)V

    invoke-virtual {v3, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_138

    :cond_149
    const/4 v10, -0x1

    invoke-virtual {v4, v10}, Landroid/view/View;->setId(I)V

    invoke-virtual {v3, v9}, Landroid/view/View;->setId(I)V

    instance-of v10, v4, Landroid/widget/FrameLayout;

    if-eqz v10, :cond_159

    check-cast v4, Landroid/widget/FrameLayout;

    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_159
    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v4, v2}, Landroid/view/Window;->setContentView(Landroid/view/View;)V

    new-instance v4, Landroidx/appcompat/app/n;

    invoke-direct {v4, p0}, Landroidx/appcompat/app/n;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    invoke-virtual {v3, v4}, Landroidx/appcompat/widget/ContentFrameLayout;->setAttachListener(Landroidx/appcompat/widget/ContentFrameLayout$a;)V

    iput-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v3, v2, Landroid/app/Activity;

    if-eqz v3, :cond_175

    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_177

    :cond_175
    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->q:Ljava/lang/CharSequence;

    :goto_177
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_194

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v3, :cond_185

    invoke-interface {v3, v2}, Landroidx/appcompat/widget/v;->setWindowTitle(Ljava/lang/CharSequence;)V

    goto :goto_194

    :cond_185
    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v3, :cond_18d

    invoke-virtual {v3, v2}, Landroidx/appcompat/app/a;->r(Ljava/lang/CharSequence;)V

    goto :goto_194

    :cond_18d
    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->C:Landroid/widget/TextView;

    if-eqz v3, :cond_194

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_194
    :goto_194
    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    invoke-virtual {v2, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/appcompat/widget/ContentFrameLayout;

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getPaddingTop()I

    move-result v8

    invoke-virtual {v3}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {v3}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    iget-object v10, v2, Landroidx/appcompat/widget/ContentFrameLayout;->g:Landroid/graphics/Rect;

    invoke-virtual {v10, v4, v8, v9, v3}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v2}, Landroid/view/View;->isLaidOut()Z

    move-result v3

    if-eqz v3, :cond_1c0

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    :cond_1c0
    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/16 v1, 0x7c

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v1, 0x7d

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getMinWidthMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    const/16 v1, 0x7a

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_1e5

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_1e5
    const/16 v1, 0x7b

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_1f4

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedWidthMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_1f4
    const/16 v1, 0x78

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_203

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMajor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_203
    const/16 v1, 0x79

    invoke-virtual {v0, v1}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v3

    if-eqz v3, :cond_212

    invoke-virtual {v2}, Landroidx/appcompat/widget/ContentFrameLayout;->getFixedHeightMinor()Landroid/util/TypedValue;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    :cond_212
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    iput-boolean v7, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->A:Z

    invoke-virtual {p0, v5}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v1, :cond_278

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-nez v0, :cond_278

    invoke-virtual {p0, v6}, Landroidx/appcompat/app/AppCompatDelegateImpl;->G(I)V

    goto :goto_278

    :cond_22a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AppCompat does not support the current theme features: { windowActionBar: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionBarOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->H:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", android:windowIsFloating: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->J:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowActionModeOverlay: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->I:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", windowNoTitle: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->K:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " }"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_26d
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You need to use a Theme.AppCompat theme (or descendant) with this activity."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_278
    :goto_278
    return-void
.end method

.method public final B()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    if-nez v0, :cond_13

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_13

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->s(Landroid/view/Window;)V

    :cond_13
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    if-eqz v0, :cond_18

    return-void

    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "We have not been given a Window"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final C(Landroid/content/Context;)Landroidx/appcompat/app/AppCompatDelegateImpl$k;
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    if-nez v0, :cond_24

    new-instance v0, Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    sget-object v1, Landroidx/appcompat/app/b0;->d:Landroidx/appcompat/app/b0;

    if-nez v1, :cond_1d

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Landroidx/appcompat/app/b0;

    const-string v2, "location"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/LocationManager;

    invoke-direct {v1, p1, v2}, Landroidx/appcompat/app/b0;-><init>(Landroid/content/Context;Landroid/location/LocationManager;)V

    sput-object v1, Landroidx/appcompat/app/b0;->d:Landroidx/appcompat/app/b0;

    :cond_1d
    sget-object p1, Landroidx/appcompat/app/b0;->d:Landroidx/appcompat/app/b0;

    invoke-direct {v0, p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$l;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroidx/appcompat/app/b0;)V

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    :cond_24
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    return-object p1
.end method

.method public final E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    array-length v2, v0

    if-gt v2, p1, :cond_15

    :cond_8
    add-int/lit8 v2, p1, 0x1

    new-array v2, v2, [Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz v0, :cond_12

    array-length v3, v0

    invoke-static {v0, v1, v2, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_12
    iput-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-object v0, v2

    :cond_15
    aget-object v2, v0, p1

    if-nez v2, :cond_24

    new-instance v2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput p1, v2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    iput-boolean v1, v2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    aput-object v2, v0, p1

    :cond_24
    return-object v2
.end method

.method public final F()V
    .registers 4

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    if-eqz v0, :cond_34

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_c

    goto :goto_34

    :cond_c
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_1e

    new-instance v1, Landroidx/appcompat/app/c0;

    check-cast v0, Landroid/app/Activity;

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->H:Z

    invoke-direct {v1, v0, v2}, Landroidx/appcompat/app/c0;-><init>(Landroid/app/Activity;Z)V

    iput-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    goto :goto_2b

    :cond_1e
    instance-of v1, v0, Landroid/app/Dialog;

    if-eqz v1, :cond_2b

    new-instance v1, Landroidx/appcompat/app/c0;

    check-cast v0, Landroid/app/Dialog;

    invoke-direct {v1, v0}, Landroidx/appcompat/app/c0;-><init>(Landroid/app/Dialog;)V

    iput-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    :cond_2b
    :goto_2b
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_34

    iget-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->c0:Z

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/a;->l(Z)V

    :cond_34
    :goto_34
    return-void
.end method

.method public final G(I)V
    .registers 4

    iget v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    or-int/2addr p1, v0

    iput p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    iget-boolean p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Z:Z

    if-nez p1, :cond_1b

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    sget-object v0, Lt0/i0;->a:Ljava/util/WeakHashMap;

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->b0:Landroidx/appcompat/app/AppCompatDelegateImpl$a;

    invoke-virtual {p1, v0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    iput-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Z:Z

    :cond_1b
    return-void
.end method

.method public final H(ILandroid/content/Context;)I
    .registers 5

    const/16 v0, -0x64

    const/4 v1, -0x1

    if-eq p1, v0, :cond_4e

    if-eq p1, v1, :cond_4d

    if-eqz p1, :cond_2c

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4d

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4d

    const/4 v0, 0x3

    if-ne p1, v0, :cond_24

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    if-nez p1, :cond_1d

    new-instance p1, Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    invoke-direct {p1, p0, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl$j;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroid/content/Context;)V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    :cond_1d
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$j;->c()I

    move-result p1

    return p1

    :cond_24
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unknown value set for night mode. Please use one of the MODE_NIGHT values from AppCompatDelegate."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2c
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_45

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "uimode"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/UiModeManager;

    invoke-virtual {p1}, Landroid/app/UiModeManager;->getNightMode()I

    move-result p1

    if-nez p1, :cond_45

    goto :goto_4e

    :cond_45
    invoke-virtual {p0, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->C(Landroid/content/Context;)Landroidx/appcompat/app/AppCompatDelegateImpl$k;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->c()I

    move-result p1

    :cond_4d
    return p1

    :cond_4e
    :goto_4e
    return v1
.end method

.method public final I()Z
    .registers 6

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->O:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->O:Z

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v2

    iget-boolean v3, v2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_14

    if-nez v0, :cond_29

    invoke-virtual {p0, v2, v4}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    return v4

    :cond_14
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Ln/a;->c()V

    return v4

    :cond_1c
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_2a

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->b()Z

    move-result v0

    if-eqz v0, :cond_2a

    :cond_29
    return v4

    :cond_2a
    return v1
.end method

.method public final J(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-boolean v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    iget v3, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    if-nez v2, :cond_1d8

    iget-boolean v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-eqz v2, :cond_10

    goto/16 :goto_1d8

    :cond_10
    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    if-nez v3, :cond_25

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v4, v4, 0xf

    const/4 v5, 0x4

    if-ne v4, v5, :cond_25

    goto/16 :goto_1d8

    :cond_25
    iget-object v4, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v4}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v4

    const/4 v5, 0x1

    if-eqz v4, :cond_3a

    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-interface {v4, v3, v6}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    move-result v4

    if-nez v4, :cond_3a

    invoke-virtual {v0, v1, v5}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    return-void

    :cond_3a
    const-string v4, "window"

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/WindowManager;

    if-nez v4, :cond_46

    goto/16 :goto_1d8

    :cond_46
    invoke-virtual/range {p0 .. p2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    move-result v6

    if-nez v6, :cond_4e

    goto/16 :goto_1d8

    :cond_4e
    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    const/4 v7, 0x0

    const/4 v8, -0x2

    if-eqz v6, :cond_6b

    iget-boolean v9, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    if-eqz v9, :cond_59

    goto :goto_6b

    :cond_59
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    if-eqz v2, :cond_1b0

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-eqz v2, :cond_1b0

    iget v2, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v6, -0x1

    if-ne v2, v6, :cond_1b0

    const/4 v10, -0x1

    goto/16 :goto_1b1

    :cond_6b
    :goto_6b
    if-nez v6, :cond_e6

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v6, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v6, :cond_79

    invoke-virtual {v6}, Landroidx/appcompat/app/a;->e()Landroid/content/Context;

    move-result-object v6

    goto :goto_7a

    :cond_79
    const/4 v6, 0x0

    :goto_7a
    if-nez v6, :cond_7d

    goto :goto_7e

    :cond_7d
    move-object v2, v6

    :goto_7e
    new-instance v6, Landroid/util/TypedValue;

    invoke-direct {v6}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    const v10, 0x7f040004

    invoke-virtual {v9, v10, v6, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v10, v6, Landroid/util/TypedValue;->resourceId:I

    if-eqz v10, :cond_9f

    invoke-virtual {v9, v10, v5}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_9f
    const v10, 0x7f0404ad

    invoke-virtual {v9, v10, v6, v5}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v6, v6, Landroid/util/TypedValue;->resourceId:I

    if-eqz v6, :cond_ad

    invoke-virtual {v9, v6, v5}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    goto :goto_b3

    :cond_ad
    const v6, 0x7f140409

    invoke-virtual {v9, v6, v5}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :goto_b3
    new-instance v6, Ln/c;

    invoke-direct {v6, v2, v7}, Ln/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v6}, Ln/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iput-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->j:Ln/c;

    sget-object v2, Li/a;->j:[I

    invoke-virtual {v6, v2}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v6, 0x56

    invoke-virtual {v2, v6, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->b:I

    invoke-virtual {v2, v5, v7}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    iput v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->d:I

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    new-instance v2, Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;

    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->j:Ln/c;

    invoke-direct {v2, v0, v6}, Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Ln/c;)V

    iput-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    const/16 v2, 0x51

    iput v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->c:I

    goto :goto_f5

    :cond_e6
    iget-boolean v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    if-eqz v2, :cond_f5

    invoke-virtual {v6}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lez v2, :cond_f5

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    invoke-virtual {v2}, Landroid/view/ViewGroup;->removeAllViews()V

    :cond_f5
    :goto_f5
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    if-eqz v2, :cond_fc

    iput-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    goto :goto_157

    :cond_fc
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-nez v2, :cond_102

    goto/16 :goto_1d6

    :cond_102
    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->t:Landroidx/appcompat/app/AppCompatDelegateImpl$n;

    if-nez v2, :cond_10d

    new-instance v2, Landroidx/appcompat/app/AppCompatDelegateImpl$n;

    invoke-direct {v2, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$n;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    iput-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->t:Landroidx/appcompat/app/AppCompatDelegateImpl$n;

    :cond_10d
    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->t:Landroidx/appcompat/app/AppCompatDelegateImpl$n;

    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    if-nez v6, :cond_125

    new-instance v6, Landroidx/appcompat/view/menu/f;

    iget-object v9, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->j:Ln/c;

    invoke-direct {v6, v9}, Landroidx/appcompat/view/menu/f;-><init>(Landroid/content/Context;)V

    iput-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    iput-object v2, v6, Landroidx/appcompat/view/menu/f;->e:Landroidx/appcompat/view/menu/m$a;

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    iget-object v9, v2, Landroidx/appcompat/view/menu/h;->a:Landroid/content/Context;

    invoke-virtual {v2, v6, v9}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    :cond_125
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    iget-object v9, v2, Landroidx/appcompat/view/menu/f;->d:Landroidx/appcompat/view/menu/ExpandedMenuView;

    if-nez v9, :cond_151

    iget-object v9, v2, Landroidx/appcompat/view/menu/f;->b:Landroid/view/LayoutInflater;

    const v10, 0x7f0d000d

    invoke-virtual {v9, v10, v6, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroidx/appcompat/view/menu/ExpandedMenuView;

    iput-object v6, v2, Landroidx/appcompat/view/menu/f;->d:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object v6, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    if-nez v6, :cond_145

    new-instance v6, Landroidx/appcompat/view/menu/f$a;

    invoke-direct {v6, v2}, Landroidx/appcompat/view/menu/f$a;-><init>(Landroidx/appcompat/view/menu/f;)V

    iput-object v6, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    :cond_145
    iget-object v6, v2, Landroidx/appcompat/view/menu/f;->d:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iget-object v9, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    invoke-virtual {v6, v9}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v6, v2, Landroidx/appcompat/view/menu/f;->d:Landroidx/appcompat/view/menu/ExpandedMenuView;

    invoke-virtual {v6, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_151
    iget-object v2, v2, Landroidx/appcompat/view/menu/f;->d:Landroidx/appcompat/view/menu/ExpandedMenuView;

    iput-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    if-eqz v2, :cond_1d6

    :goto_157
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    if-nez v2, :cond_15d

    goto/16 :goto_1d6

    :cond_15d
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    if-eqz v2, :cond_162

    goto :goto_177

    :cond_162
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    iget-object v6, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    if-nez v6, :cond_16f

    new-instance v6, Landroidx/appcompat/view/menu/f$a;

    invoke-direct {v6, v2}, Landroidx/appcompat/view/menu/f$a;-><init>(Landroidx/appcompat/view/menu/f;)V

    iput-object v6, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    :cond_16f
    iget-object v2, v2, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    invoke-virtual {v2}, Landroidx/appcompat/view/menu/f$a;->getCount()I

    move-result v2

    if-lez v2, :cond_1d6

    :goto_177
    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    if-nez v2, :cond_184

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    :cond_184
    iget v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->b:I

    iget-object v9, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    invoke-virtual {v9, v6}, Landroid/view/View;->setBackgroundResource(I)V

    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v6

    instance-of v9, v6, Landroid/view/ViewGroup;

    if-eqz v9, :cond_19c

    check-cast v6, Landroid/view/ViewGroup;

    iget-object v9, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v6, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_19c
    iget-object v6, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    iget-object v9, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v6, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->hasFocus()Z

    move-result v2

    if-nez v2, :cond_1b0

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    :cond_1b0
    const/4 v10, -0x2

    :goto_1b1
    iput-boolean v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->l:Z

    new-instance v9, Landroid/view/WindowManager$LayoutParams;

    const/high16 v15, 0x820000

    const/16 v16, -0x3

    const/4 v11, -0x2

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0x3ea

    invoke-direct/range {v9 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIIIII)V

    iget v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->c:I

    iput v2, v9, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->d:I

    iput v2, v9, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    invoke-interface {v4, v2, v9}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v5, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-nez v3, :cond_1d8

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    return-void

    :cond_1d6
    :goto_1d6
    iput-boolean v5, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    :cond_1d8
    :goto_1d8
    return-void
.end method

.method public final K(Landroidx/appcompat/app/AppCompatDelegateImpl$m;ILandroid/view/KeyEvent;)Z
    .registers 6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->isSystem()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    iget-boolean v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    if-nez v0, :cond_12

    invoke-virtual {p0, p1, p3}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1b

    :cond_12
    iget-object p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-eqz p1, :cond_1b

    const/4 v0, 0x1

    invoke-virtual {p1, p2, p3, v0}, Landroidx/appcompat/view/menu/h;->performShortcut(ILandroid/view/KeyEvent;I)Z

    move-result v1

    :cond_1b
    return v1
.end method

.method public final L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z
    .registers 15

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    goto/16 :goto_10e

    :cond_7
    iget-boolean v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    iget v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    const/4 v3, 0x1

    if-eqz v0, :cond_f

    return v3

    :cond_f
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz v0, :cond_18

    if-eq v0, p1, :cond_18

    invoke-virtual {p0, v0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    :cond_18
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-interface {v0, v2}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    :cond_26
    const/16 v4, 0x6c

    if-eqz v2, :cond_2f

    if-ne v2, v4, :cond_2d

    goto :goto_2f

    :cond_2d
    const/4 v5, 0x0

    goto :goto_30

    :cond_2f
    :goto_2f
    const/4 v5, 0x1

    :goto_30
    if-eqz v5, :cond_39

    iget-object v6, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v6, :cond_39

    invoke-interface {v6}, Landroidx/appcompat/widget/v;->f()V

    :cond_39
    iget-object v6, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    if-nez v6, :cond_15b

    if-eqz v5, :cond_45

    iget-object v6, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    instance-of v6, v6, Landroidx/appcompat/app/z;

    if-nez v6, :cond_15b

    :cond_45
    iget-object v6, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    const/4 v7, 0x0

    if-eqz v6, :cond_4e

    iget-boolean v8, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->o:Z

    if-eqz v8, :cond_111

    :cond_4e
    if-nez v6, :cond_d0

    iget-object v6, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    if-eqz v2, :cond_56

    if-ne v2, v4, :cond_ad

    :cond_56
    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v4, :cond_ad

    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v6}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    const v9, 0x7f04000b

    invoke-virtual {v8, v9, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v9, v4, Landroid/util/TypedValue;->resourceId:I

    const v10, 0x7f04000c

    if-eqz v9, :cond_84

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v11, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v9, v11, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    invoke-virtual {v9, v10, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    goto :goto_88

    :cond_84
    invoke-virtual {v8, v10, v4, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-object v9, v7

    :goto_88
    iget v10, v4, Landroid/util/TypedValue;->resourceId:I

    if-eqz v10, :cond_9e

    if-nez v9, :cond_99

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    :cond_99
    iget v4, v4, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v9, v4, v3}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    :cond_9e
    if-eqz v9, :cond_ad

    new-instance v4, Ln/c;

    invoke-direct {v4, v6, v1}, Ln/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v4}, Ln/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v6

    invoke-virtual {v6, v9}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v6, v4

    :cond_ad
    new-instance v4, Landroidx/appcompat/view/menu/h;

    invoke-direct {v4, v6}, Landroidx/appcompat/view/menu/h;-><init>(Landroid/content/Context;)V

    iput-object p0, v4, Landroidx/appcompat/view/menu/h;->e:Landroidx/appcompat/view/menu/h$a;

    iget-object v6, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-ne v4, v6, :cond_b9

    goto :goto_cb

    :cond_b9
    if-eqz v6, :cond_c0

    iget-object v8, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    invoke-virtual {v6, v8}, Landroidx/appcompat/view/menu/h;->r(Landroidx/appcompat/view/menu/m;)V

    :cond_c0
    iput-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    iget-object v6, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    if-eqz v6, :cond_cb

    iget-object v8, v4, Landroidx/appcompat/view/menu/h;->a:Landroid/content/Context;

    invoke-virtual {v4, v6, v8}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    :cond_cb
    :goto_cb
    iget-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-nez v4, :cond_d0

    goto :goto_10e

    :cond_d0
    if-eqz v5, :cond_e8

    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v4, :cond_e8

    iget-object v6, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    if-nez v6, :cond_e1

    new-instance v6, Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    invoke-direct {v6, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$c;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    iput-object v6, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    :cond_e1
    iget-object v6, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    iget-object v8, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    invoke-interface {v4, v6, v8}, Landroidx/appcompat/widget/v;->d(Landroid/view/Menu;Landroidx/appcompat/view/menu/m$a;)V

    :cond_e8
    iget-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v4}, Landroidx/appcompat/view/menu/h;->w()V

    iget-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-interface {v0, v2, v4}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result v2

    if-nez v2, :cond_10f

    iget-object p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-nez p2, :cond_fa

    goto :goto_103

    :cond_fa
    if-eqz p2, :cond_101

    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->i:Landroidx/appcompat/view/menu/f;

    invoke-virtual {p2, v0}, Landroidx/appcompat/view/menu/h;->r(Landroidx/appcompat/view/menu/m;)V

    :cond_101
    iput-object v7, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    :goto_103
    if-eqz v5, :cond_10e

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz p1, :cond_10e

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    invoke-interface {p1, v7, p2}, Landroidx/appcompat/widget/v;->d(Landroid/view/Menu;Landroidx/appcompat/view/menu/m$a;)V

    :cond_10e
    :goto_10e
    return v1

    :cond_10f
    iput-boolean v1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->o:Z

    :cond_111
    iget-object v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v2}, Landroidx/appcompat/view/menu/h;->w()V

    iget-object v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->p:Landroid/os/Bundle;

    if-eqz v2, :cond_121

    iget-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v4, v2}, Landroidx/appcompat/view/menu/h;->s(Landroid/os/Bundle;)V

    iput-object v7, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->p:Landroid/os/Bundle;

    :cond_121
    iget-object v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    iget-object v4, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-interface {v0, v1, v2, v4}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v0

    if-nez v0, :cond_13c

    if-eqz v5, :cond_136

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz p2, :cond_136

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->s:Landroidx/appcompat/app/AppCompatDelegateImpl$c;

    invoke-interface {p2, v7, v0}, Landroidx/appcompat/widget/v;->d(Landroid/view/Menu;Landroidx/appcompat/view/menu/m$a;)V

    :cond_136
    iget-object p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->v()V

    return v1

    :cond_13c
    if-eqz p2, :cond_143

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result p2

    goto :goto_144

    :cond_143
    const/4 p2, -0x1

    :goto_144
    invoke-static {p2}, Landroid/view/KeyCharacterMap;->load(I)Landroid/view/KeyCharacterMap;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/KeyCharacterMap;->getKeyboardType()I

    move-result p2

    if-eq p2, v3, :cond_150

    const/4 p2, 0x1

    goto :goto_151

    :cond_150
    const/4 p2, 0x0

    :goto_151
    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v0, p2}, Landroidx/appcompat/view/menu/h;->setQwertyMode(Z)V

    iget-object p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p2}, Landroidx/appcompat/view/menu/h;->v()V

    :cond_15b
    iput-boolean v3, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    iput-boolean v1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->l:Z

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    return v3
.end method

.method public final M()V
    .registers 3

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->A:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Landroid/util/AndroidRuntimeException;

    const-string v1, "Window feature must be requested before adding content"

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final N()V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_39

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    goto :goto_1c

    :cond_c
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-boolean v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_17

    :goto_15
    const/4 v1, 0x1

    goto :goto_1c

    :cond_17
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz v0, :cond_1c

    goto :goto_15

    :cond_1c
    :goto_1c
    if-eqz v1, :cond_2b

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    if-nez v0, :cond_2b

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    invoke-static {v0, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$h;->b(Ljava/lang/Object;Landroidx/appcompat/app/AppCompatDelegateImpl;)Landroid/window/OnBackInvokedCallback;

    move-result-object v0

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    return-void

    :cond_2b
    if-nez v1, :cond_39

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    if-eqz v0, :cond_39

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    invoke-static {v1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$h;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    :cond_39
    return-void
.end method

.method public final a(Landroidx/appcompat/view/menu/h;Landroid/view/MenuItem;)Z
    .registers 10

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_31

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v2, :cond_31

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->k()Landroidx/appcompat/view/menu/h;

    move-result-object p1

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz v2, :cond_17

    array-length v3, v2

    goto :goto_18

    :cond_17
    const/4 v3, 0x0

    :goto_18
    const/4 v4, 0x0

    :goto_19
    if-ge v4, v3, :cond_27

    aget-object v5, v2, v4

    if-eqz v5, :cond_24

    iget-object v6, v5, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-ne v6, p1, :cond_24

    goto :goto_28

    :cond_24
    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    :cond_27
    const/4 v5, 0x0

    :goto_28
    if-eqz v5, :cond_31

    iget p1, v5, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    move-result p1

    return p1

    :cond_31
    return v1
.end method

.method public final b(Landroidx/appcompat/view/menu/h;)V
    .registers 7

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_7f

    invoke-interface {p1}, Landroidx/appcompat/widget/v;->a()Z

    move-result p1

    if-eqz p1, :cond_7f

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result p1

    if-eqz p1, :cond_20

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {p1}, Landroidx/appcompat/widget/v;->g()Z

    move-result p1

    if-eqz p1, :cond_7f

    :cond_20
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p1

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {v2}, Landroidx/appcompat/widget/v;->e()Z

    move-result v2

    const/16 v3, 0x6c

    if-eqz v2, :cond_43

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {v0}, Landroidx/appcompat/widget/v;->b()Z

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v0, :cond_7e

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-interface {p1, v3, v0}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void

    :cond_43
    if-eqz p1, :cond_7e

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v2, :cond_7e

    iget-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Z:Z

    if-eqz v2, :cond_60

    iget v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    and-int/2addr v0, v2

    if-eqz v0, :cond_60

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->b0:Landroidx/appcompat/app/AppCompatDelegateImpl$a;

    invoke-virtual {v0, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatDelegateImpl$a;->run()V

    :cond_60
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-eqz v2, :cond_7e

    iget-boolean v4, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->o:Z

    if-nez v4, :cond_7e

    iget-object v4, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->g:Landroid/view/View;

    invoke-interface {p1, v1, v4, v2}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result v1

    if-eqz v1, :cond_7e

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-interface {p1, v3, v0}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {p1}, Landroidx/appcompat/widget/v;->c()Z

    :cond_7e
    return-void

    :cond_7f
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object p1

    iput-boolean v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    invoke-virtual {p0, p1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->J(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)V

    return-void
.end method

.method public final c(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {p2}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final d(I)Landroid/view/View;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(I)TT;"
        }
    .end annotation

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0, p1}, Landroid/view/Window;->findViewById(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final e()Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    return-object v0
.end method

.method public final f()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory()Landroid/view/LayoutInflater$Factory;

    move-result-object v1

    if-nez v1, :cond_10

    invoke-virtual {v0, p0}, Landroid/view/LayoutInflater;->setFactory2(Landroid/view/LayoutInflater$Factory2;)V

    return-void

    :cond_10
    invoke-virtual {v0}, Landroid/view/LayoutInflater;->getFactory2()Landroid/view/LayoutInflater$Factory2;

    move-result-object v0

    instance-of v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;

    if-nez v0, :cond_1f

    const-string v0, "AppCompatDelegate"

    const-string v1, "The Activity\'s LayoutInflater already has a Factory installed so we can not install AppCompat\'s"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1f
    return-void
.end method

.method public final g()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->f()Z

    move-result v0

    if-eqz v0, :cond_10

    goto :goto_14

    :cond_10
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->G(I)V

    :cond_14
    :goto_14
    return-void
.end method

.method public final i()V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->P:Z

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->r(ZZ)Z

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->B()V

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v2, v1, Landroid/app/Activity;

    if-eqz v2, :cond_44

    :try_start_10
    check-cast v1, Landroid/app/Activity;
    :try_end_12
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_12} :catch_22

    :try_start_12
    invoke-virtual {v1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v1, v2}, Lh0/j;->c(Landroid/content/Context;Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v1
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_12 .. :try_end_1a} :catch_1b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_1a} :catch_22

    goto :goto_23

    :catch_1b
    move-exception v1

    :try_start_1c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    throw v2
    :try_end_22
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1c .. :try_end_22} :catch_22

    :catch_22
    const/4 v1, 0x0

    :goto_23
    if-eqz v1, :cond_2f

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-nez v1, :cond_2c

    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->c0:Z

    goto :goto_2f

    :cond_2c
    invoke-virtual {v1, v0}, Landroidx/appcompat/app/a;->l(Z)V

    :cond_2f
    :goto_2f
    sget-object v1, Landroidx/appcompat/app/k;->h:Ljava/lang/Object;

    monitor-enter v1

    :try_start_32
    invoke-static {p0}, Landroidx/appcompat/app/k;->l(Landroidx/appcompat/app/k;)V

    sget-object v2, Landroidx/appcompat/app/k;->g:Lv/b;

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v2, v3}, Lv/b;->add(Ljava/lang/Object;)Z

    monitor-exit v1

    goto :goto_44

    :catchall_41
    move-exception v0

    monitor-exit v1
    :try_end_43
    .catchall {:try_start_32 .. :try_end_43} :catchall_41

    throw v0

    :cond_44
    :goto_44
    new-instance v1, Landroid/content/res/Configuration;

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->S:Landroid/content/res/Configuration;

    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Q:Z

    return-void
.end method

.method public final j()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_11

    sget-object v0, Landroidx/appcompat/app/k;->h:Ljava/lang/Object;

    monitor-enter v0

    :try_start_9
    invoke-static {p0}, Landroidx/appcompat/app/k;->l(Landroidx/appcompat/app/k;)V

    monitor-exit v0

    goto :goto_11

    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_e

    throw v1

    :cond_11
    :goto_11
    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Z:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->b0:Landroidx/appcompat/app/AppCompatDelegateImpl$a;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_20
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    iget v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    const/16 v1, -0x64

    if-eq v0, v1, :cond_4d

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v1, v0, Landroid/app/Activity;

    if-eqz v1, :cond_4d

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v0

    if-eqz v0, :cond_4d

    sget-object v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->i0:Lv/g;

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5c

    :cond_4d
    sget-object v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->i0:Lv/g;

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lv/g;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_5c
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_63

    invoke-virtual {v0}, Landroidx/appcompat/app/a;->h()V

    :cond_63
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a()V

    :cond_6a
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    if-eqz v0, :cond_71

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a()V

    :cond_71
    return-void
.end method

.method public final k()V
    .registers 3

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_b

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/a;->o(Z)V

    :cond_b
    return-void
.end method

.method public final m(I)Z
    .registers 7

    const/16 v0, 0x8

    const/16 v1, 0x6d

    const/16 v2, 0x6c

    const-string v3, "AppCompatDelegate"

    if-ne p1, v0, :cond_12

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR id when requesting this feature."

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x6c

    goto :goto_1d

    :cond_12
    const/16 v0, 0x9

    if-ne p1, v0, :cond_1d

    const-string p1, "You should now use the AppCompatDelegate.FEATURE_SUPPORT_ACTION_BAR_OVERLAY id when requesting this feature."

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 p1, 0x6d

    :cond_1d
    :goto_1d
    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->K:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_25

    if-ne p1, v2, :cond_25

    return v3

    :cond_25
    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    const/4 v4, 0x1

    if-eqz v0, :cond_2e

    if-ne p1, v4, :cond_2e

    iput-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    :cond_2e
    if-eq p1, v4, :cond_63

    const/4 v0, 0x2

    if-eq p1, v0, :cond_5d

    const/4 v0, 0x5

    if-eq p1, v0, :cond_57

    const/16 v0, 0xa

    if-eq p1, v0, :cond_51

    if-eq p1, v2, :cond_4b

    if-eq p1, v1, :cond_45

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0, p1}, Landroid/view/Window;->requestFeature(I)Z

    move-result p1

    return p1

    :cond_45
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->H:Z

    return v4

    :cond_4b
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    return v4

    :cond_51
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->I:Z

    return v4

    :cond_57
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->F:Z

    return v4

    :cond_5d
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->E:Z

    return v4

    :cond_63
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->M()V

    iput-boolean v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->K:Z

    return v4
.end method

.method public final n(I)V
    .registers 4

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    invoke-virtual {v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final o(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 13

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->f0:Landroidx/appcompat/app/x;

    const/4 v0, 0x0

    if-nez p1, :cond_55

    sget-object p1, Li/a;->j:[I

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-virtual {v1, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/16 v2, 0x74

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    if-nez v2, :cond_20

    new-instance p1, Landroidx/appcompat/app/x;

    invoke-direct {p1}, Landroidx/appcompat/app/x;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->f0:Landroidx/appcompat/app/x;

    goto :goto_55

    :cond_20
    :try_start_20
    invoke-virtual {v1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/app/x;

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->f0:Landroidx/appcompat/app/x;
    :try_end_34
    .catchall {:try_start_20 .. :try_end_34} :catchall_35

    goto :goto_55

    :catchall_35
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Failed to instantiate custom view inflater "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ". Falling back to default."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "AppCompatDelegate"

    invoke-static {v2, v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance p1, Landroidx/appcompat/app/x;

    invoke-direct {p1}, Landroidx/appcompat/app/x;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->f0:Landroidx/appcompat/app/x;

    :cond_55
    :goto_55
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->f0:Landroidx/appcompat/app/x;

    sget v1, Landroidx/appcompat/widget/b1;->a:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Li/a;->y:[I

    const/4 v2, 0x0

    invoke-virtual {p3, p4, v1, v2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    const/4 v3, 0x4

    invoke-virtual {v1, v3, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    if-eqz v4, :cond_71

    const-string v5, "AppCompatViewInflater"

    const-string v6, "app:theme is now deprecated. Please move to using android:theme instead."

    invoke-static {v5, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_71
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz v4, :cond_87

    instance-of v1, p3, Ln/c;

    if-eqz v1, :cond_81

    move-object v1, p3

    check-cast v1, Ln/c;

    iget v1, v1, Ln/c;->a:I

    if-eq v1, v4, :cond_87

    :cond_81
    new-instance v1, Ln/c;

    invoke-direct {v1, p3, v4}, Ln/c;-><init>(Landroid/content/Context;I)V

    goto :goto_88

    :cond_87
    move-object v1, p3

    :goto_88
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch v4, :sswitch_data_276

    :goto_95
    const/4 v3, -0x1

    goto/16 :goto_13e

    :sswitch_98
    const-string v3, "Button"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a1

    goto :goto_95

    :cond_a1
    const/16 v3, 0xd

    goto/16 :goto_13e

    :sswitch_a5
    const-string v3, "EditText"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ae

    goto :goto_95

    :cond_ae
    const/16 v3, 0xc

    goto/16 :goto_13e

    :sswitch_b2
    const-string v3, "CheckBox"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_bb

    goto :goto_95

    :cond_bb
    const/16 v3, 0xb

    goto/16 :goto_13e

    :sswitch_bf
    const-string v3, "AutoCompleteTextView"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c8

    goto :goto_95

    :cond_c8
    const/16 v3, 0xa

    goto/16 :goto_13e

    :sswitch_cc
    const-string v3, "ImageView"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d5

    goto :goto_95

    :cond_d5
    const/16 v3, 0x9

    goto/16 :goto_13e

    :sswitch_d9
    const-string v3, "ToggleButton"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e2

    goto :goto_95

    :cond_e2
    const/16 v3, 0x8

    goto :goto_13e

    :sswitch_e5
    const-string v3, "RadioButton"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ee

    goto :goto_95

    :cond_ee
    const/4 v3, 0x7

    goto :goto_13e

    :sswitch_f0
    const-string v3, "Spinner"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f9

    goto :goto_95

    :cond_f9
    const/4 v3, 0x6

    goto :goto_13e

    :sswitch_fb
    const-string v3, "SeekBar"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_104

    goto :goto_95

    :cond_104
    const/4 v3, 0x5

    goto :goto_13e

    :sswitch_106
    const-string v4, "ImageButton"

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13e

    goto :goto_95

    :sswitch_10f
    const-string v3, "TextView"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_119

    goto/16 :goto_95

    :cond_119
    const/4 v3, 0x3

    goto :goto_13e

    :sswitch_11b
    const-string v3, "MultiAutoCompleteTextView"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_125

    goto/16 :goto_95

    :cond_125
    const/4 v3, 0x2

    goto :goto_13e

    :sswitch_127
    const-string v3, "CheckedTextView"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_131

    goto/16 :goto_95

    :cond_131
    const/4 v3, 0x1

    goto :goto_13e

    :sswitch_133
    const-string v3, "RatingBar"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13d

    goto/16 :goto_95

    :cond_13d
    const/4 v3, 0x0

    :cond_13e
    :goto_13e
    packed-switch v3, :pswitch_data_2b0

    move-object v3, v0

    goto :goto_194

    :pswitch_143
    invoke-virtual {p1, v1, p4}, Landroidx/appcompat/app/x;->b(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatButton;

    move-result-object v3

    goto :goto_194

    :pswitch_148
    new-instance v3, Landroidx/appcompat/widget/AppCompatEditText;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_14e
    invoke-virtual {p1, v1, p4}, Landroidx/appcompat/app/x;->c(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatCheckBox;

    move-result-object v3

    goto :goto_194

    :pswitch_153
    invoke-virtual {p1, v1, p4}, Landroidx/appcompat/app/x;->a(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatAutoCompleteTextView;

    move-result-object v3

    goto :goto_194

    :pswitch_158
    new-instance v3, Landroidx/appcompat/widget/AppCompatImageView;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_15e
    new-instance v3, Landroidx/appcompat/widget/AppCompatToggleButton;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatToggleButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_164
    invoke-virtual {p1, v1, p4}, Landroidx/appcompat/app/x;->d(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatRadioButton;

    move-result-object v3

    goto :goto_194

    :pswitch_169
    new-instance v3, Landroidx/appcompat/widget/AppCompatSpinner;

    const v4, 0x7f040560

    invoke-direct {v3, v1, p4, v4}, Landroidx/appcompat/widget/AppCompatSpinner;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    goto :goto_194

    :pswitch_172
    new-instance v3, Landroidx/appcompat/widget/AppCompatSeekBar;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_178
    new-instance v3, Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatImageButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_17e
    invoke-virtual {p1, v1, p4}, Landroidx/appcompat/app/x;->e(Landroid/content/Context;Landroid/util/AttributeSet;)Landroidx/appcompat/widget/AppCompatTextView;

    move-result-object v3

    goto :goto_194

    :pswitch_183
    new-instance v3, Landroidx/appcompat/widget/AppCompatMultiAutoCompleteTextView;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatMultiAutoCompleteTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_189
    new-instance v3, Landroidx/appcompat/widget/AppCompatCheckedTextView;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatCheckedTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_194

    :pswitch_18f
    new-instance v3, Landroidx/appcompat/widget/AppCompatRatingBar;

    invoke-direct {v3, v1, p4}, Landroidx/appcompat/widget/AppCompatRatingBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_194
    if-nez v3, :cond_1e5

    if-eq p3, v1, :cond_1e5

    iget-object p3, p1, Landroidx/appcompat/app/x;->a:[Ljava/lang/Object;

    const-string v3, "view"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a8

    const-string p2, "class"

    invoke-interface {p4, v0, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :cond_1a8
    :try_start_1a8
    aput-object v1, p3, v2

    aput-object p4, p3, v6

    const/16 v3, 0x2e

    invoke-virtual {p2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ne v7, v3, :cond_1d1

    const/4 v3, 0x0

    :goto_1b5
    sget-object v4, Landroidx/appcompat/app/x;->g:[Ljava/lang/String;

    if-ge v3, v5, :cond_1cc

    aget-object v4, v4, v3

    invoke-virtual {p1, v1, p2, v4}, Landroidx/appcompat/app/x;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4
    :try_end_1bf
    .catch Ljava/lang/Exception; {:try_start_1a8 .. :try_end_1bf} :catch_1e0
    .catchall {:try_start_1a8 .. :try_end_1bf} :catchall_1ca

    if-eqz v4, :cond_1c7

    aput-object v0, p3, v2

    aput-object v0, p3, v6

    move-object v0, v4

    goto :goto_1e4

    :cond_1c7
    add-int/lit8 v3, v3, 0x1

    goto :goto_1b5

    :catchall_1ca
    move-exception p1

    goto :goto_1db

    :cond_1cc
    aput-object v0, p3, v2

    aput-object v0, p3, v6

    goto :goto_1e4

    :cond_1d1
    :try_start_1d1
    invoke-virtual {p1, v1, p2, v0}, Landroidx/appcompat/app/x;->f(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1
    :try_end_1d5
    .catch Ljava/lang/Exception; {:try_start_1d1 .. :try_end_1d5} :catch_1e0
    .catchall {:try_start_1d1 .. :try_end_1d5} :catchall_1ca

    aput-object v0, p3, v2

    aput-object v0, p3, v6

    move-object v0, p1

    goto :goto_1e4

    :goto_1db
    aput-object v0, p3, v2

    aput-object v0, p3, v6

    throw p1

    :catch_1e0
    aput-object v0, p3, v2

    aput-object v0, p3, v6

    :goto_1e4
    move-object v3, v0

    :cond_1e5
    if-eqz v3, :cond_274

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p2, p1, Landroid/content/ContextWrapper;

    if-eqz p2, :cond_20d

    invoke-virtual {v3}, Landroid/view/View;->hasOnClickListeners()Z

    move-result p2

    if-nez p2, :cond_1f6

    goto :goto_20d

    :cond_1f6
    sget-object p2, Landroidx/appcompat/app/x;->c:[I

    invoke-virtual {p1, p4, p2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_20a

    new-instance p3, Landroidx/appcompat/app/x$a;

    invoke-direct {p3, v3, p2}, Landroidx/appcompat/app/x$a;-><init>(Landroid/view/View;Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20a
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_20d
    :goto_20d
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1c

    if-le p1, p2, :cond_214

    goto :goto_274

    :cond_214
    sget-object p1, Landroidx/appcompat/app/x;->d:[I

    invoke-virtual {v1, p4, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    const-class v0, Ljava/lang/Boolean;

    if-eqz p3, :cond_237

    invoke-virtual {p1, v2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    sget-object v4, Lt0/i0;->a:Ljava/util/WeakHashMap;

    new-instance v4, Lt0/h0;

    const v5, 0x7f0a119b

    invoke-direct {v4, v5, v0, v2, p2}, Lt0/i0$b;-><init>(ILjava/lang/Class;II)V

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    invoke-virtual {v4, v3, p3}, Lt0/i0$b;->c(Landroid/view/View;Ljava/lang/Object;)V

    :cond_237
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    sget-object p1, Landroidx/appcompat/app/x;->e:[I

    invoke-virtual {v1, p4, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_24d

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Lt0/i0;->r(Landroid/view/View;Ljava/lang/CharSequence;)V

    :cond_24d
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    sget-object p1, Landroidx/appcompat/app/x;->f:[I

    invoke-virtual {v1, p4, p1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p3

    if-eqz p3, :cond_271

    invoke-virtual {p1, v2, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    sget-object p4, Lt0/i0;->a:Ljava/util/WeakHashMap;

    new-instance p4, Lt0/e0;

    const v1, 0x7f0a11ab

    invoke-direct {p4, v1, v0, v2, p2}, Lt0/i0$b;-><init>(ILjava/lang/Class;II)V

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p4, v3, p2}, Lt0/i0$b;->c(Landroid/view/View;Ljava/lang/Object;)V

    :cond_271
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_274
    :goto_274
    return-object v3

    nop

    :sswitch_data_276
    .sparse-switch
        -0x7404ceea -> :sswitch_133
        -0x56c015e7 -> :sswitch_127
        -0x503aa7ad -> :sswitch_11b
        -0x37f7066e -> :sswitch_10f
        -0x37e04bb3 -> :sswitch_106
        -0x274065a5 -> :sswitch_fb
        -0x1440b607 -> :sswitch_f0
        0x2e46a6ed -> :sswitch_e5
        0x2fa453c6 -> :sswitch_d9
        0x431b5280 -> :sswitch_cc
        0x5445f9ba -> :sswitch_bf
        0x5f7507c3 -> :sswitch_b2
        0x63577677 -> :sswitch_a5
        0x77471352 -> :sswitch_98
    .end sparse-switch

    :pswitch_data_2b0
    .packed-switch 0x0
        :pswitch_18f
        :pswitch_189
        :pswitch_183
        :pswitch_17e
        :pswitch_178
        :pswitch_172
        :pswitch_169
        :pswitch_164
        :pswitch_15e
        :pswitch_158
        :pswitch_153
        :pswitch_14e
        :pswitch_148
        :pswitch_143
    .end packed-switch
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatDelegateImpl;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final p(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->A()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {p2}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->a(Landroid/view/Window$Callback;)V

    return-void
.end method

.method public final q(Ljava/lang/CharSequence;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->q:Ljava/lang/CharSequence;

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1}, Landroidx/appcompat/widget/v;->setWindowTitle(Ljava/lang/CharSequence;)V

    return-void

    :cond_a
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/a;->r(Ljava/lang/CharSequence;)V

    return-void

    :cond_12
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->C:Landroid/widget/TextView;

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_19
    return-void
.end method

.method public final r(ZZ)Z
    .registers 19

    move-object/from16 v1, p0

    iget-boolean v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_8

    return v2

    :cond_8
    const/16 v0, -0x64

    iget v3, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->T:I

    if-eq v3, v0, :cond_f

    goto :goto_11

    :cond_f
    sget v3, Landroidx/appcompat/app/k;->b:I

    :goto_11
    iget-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-virtual {v1, v3, v4}, Landroidx/appcompat/app/AppCompatDelegateImpl;->H(ILandroid/content/Context;)I

    move-result v0

    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x21

    const/4 v7, 0x0

    if-ge v5, v6, :cond_23

    invoke-static {v4}, Landroidx/appcompat/app/AppCompatDelegateImpl;->t(Landroid/content/Context;)Lp0/f;

    move-result-object v6

    goto :goto_24

    :cond_23
    move-object v6, v7

    :goto_24
    if-nez p2, :cond_34

    if-eqz v6, :cond_34

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-static {v6}, Landroidx/appcompat/app/AppCompatDelegateImpl;->D(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object v6

    :cond_34
    invoke-static {v4, v0, v6, v7, v2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->x(Landroid/content/Context;ILp0/f;Landroid/content/res/Configuration;Z)Landroid/content/res/Configuration;

    move-result-object v0

    iget-boolean v8, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->W:Z

    const/16 v9, 0x18

    const/4 v10, 0x1

    iget-object v11, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    if-nez v8, :cond_70

    instance-of v8, v11, Landroid/app/Activity;

    if-eqz v8, :cond_70

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    if-nez v8, :cond_4d

    const/4 v5, 0x0

    goto :goto_74

    :cond_4d
    const/16 v12, 0x1d

    if-lt v5, v12, :cond_54

    const/high16 v5, 0x100c0000

    goto :goto_5a

    :cond_54
    if-lt v5, v9, :cond_59

    const/high16 v5, 0xc0000

    goto :goto_5a

    :cond_59
    const/4 v5, 0x0

    :goto_5a
    :try_start_5a
    new-instance v12, Landroid/content/ComponentName;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v13

    invoke-direct {v12, v4, v13}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v8, v12, v5}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v5

    if-eqz v5, :cond_70

    iget v5, v5, Landroid/content/pm/ActivityInfo;->configChanges:I

    iput v5, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->V:I
    :try_end_6d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5a .. :try_end_6d} :catch_6e

    goto :goto_70

    :catch_6e
    iput v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->V:I

    :cond_70
    :goto_70
    iput-boolean v10, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->W:Z

    iget v5, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->V:I

    :goto_74
    iget-object v8, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->S:Landroid/content/res/Configuration;

    if-nez v8, :cond_80

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v8

    :cond_80
    iget v12, v8, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v12, v12, 0x30

    iget v13, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v13, v13, 0x30

    invoke-static {v8}, Landroidx/appcompat/app/AppCompatDelegateImpl;->D(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object v8

    if-nez v6, :cond_90

    move-object v6, v7

    goto :goto_94

    :cond_90
    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->D(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object v6

    :goto_94
    if-eq v12, v13, :cond_99

    const/16 v12, 0x200

    goto :goto_9a

    :cond_99
    const/4 v12, 0x0

    :goto_9a
    if-eqz v6, :cond_a4

    invoke-virtual {v8, v6}, Lp0/f;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a4

    or-int/lit16 v12, v12, 0x2004

    :cond_a4
    not-int v8, v5

    and-int/2addr v8, v12

    const/16 v14, 0x1c

    if-eqz v8, :cond_f9

    if-eqz p1, :cond_f9

    iget-boolean v8, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->P:Z

    if-eqz v8, :cond_f9

    sget-boolean v8, Landroidx/appcompat/app/AppCompatDelegateImpl;->k0:Z

    if-nez v8, :cond_b8

    iget-boolean v8, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Q:Z

    if-eqz v8, :cond_f9

    :cond_b8
    instance-of v8, v11, Landroid/app/Activity;

    if-eqz v8, :cond_f9

    move-object v8, v11

    check-cast v8, Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->isChild()Z

    move-result v15

    if-nez v15, :cond_f9

    sget v15, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1f

    if-lt v15, v10, :cond_de

    and-int/lit16 v10, v12, 0x2000

    if-eqz v10, :cond_de

    invoke-virtual {v8}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v10

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/view/View;->setLayoutDirection(I)V

    :cond_de
    if-lt v15, v14, :cond_e4

    invoke-virtual {v8}, Landroid/app/Activity;->recreate()V

    goto :goto_f7

    :cond_e4
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {v8}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v10

    invoke-direct {v0, v10}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v10, Lcom/applovin/impl/adview/r;

    const/16 v15, 0x9

    invoke-direct {v10, v8, v15}, Lcom/applovin/impl/adview/r;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_f7
    const/4 v0, 0x1

    goto :goto_fa

    :cond_f9
    const/4 v0, 0x0

    :goto_fa
    if-nez v0, :cond_25a

    if-eqz v12, :cond_25a

    and-int v0, v12, v5

    if-ne v0, v12, :cond_104

    const/4 v5, 0x1

    goto :goto_105

    :cond_104
    const/4 v5, 0x0

    :goto_105
    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    new-instance v10, Landroid/content/res/Configuration;

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {v10, v0}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    invoke-virtual {v8}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, -0x31

    or-int/2addr v0, v13

    iput v0, v10, Landroid/content/res/Configuration;->uiMode:I

    if-eqz v6, :cond_137

    iget-object v0, v6, Lp0/f;->a:Lp0/h;

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v12, v9, :cond_129

    invoke-static {v10, v6}, Landroidx/appcompat/app/AppCompatDelegateImpl$f;->d(Landroid/content/res/Configuration;Lp0/f;)V

    goto :goto_137

    :cond_129
    invoke-interface {v0, v2}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    invoke-interface {v0, v2}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/content/res/Configuration;->setLayoutDirection(Ljava/util/Locale;)V

    :cond_137
    :goto_137
    invoke-virtual {v8, v10, v7}, Landroid/content/res/Resources;->updateConfiguration(Landroid/content/res/Configuration;Landroid/util/DisplayMetrics;)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v12, 0x1a

    const/16 v13, 0x17

    if-ge v0, v12, :cond_213

    if-lt v0, v14, :cond_146

    goto/16 :goto_213

    :cond_146
    const-string v12, "mDrawableCache"

    const-class v14, Landroid/content/res/Resources;

    const-string v15, "ResourcesFlusher"

    if-lt v0, v9, :cond_1b2

    sget-boolean v0, Landroidx/appcompat/app/y;->h:Z

    if-nez v0, :cond_169

    :try_start_152
    const-string v0, "mResourcesImpl"

    invoke-virtual {v14, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/app/y;->g:Ljava/lang/reflect/Field;

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_15e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_152 .. :try_end_15e} :catch_160

    :goto_15e
    const/4 v14, 0x1

    goto :goto_167

    :catch_160
    move-exception v0

    const-string v14, "Could not retrieve Resources#mResourcesImpl field"

    invoke-static {v15, v14, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_15e

    :goto_167
    sput-boolean v14, Landroidx/appcompat/app/y;->h:Z

    :cond_169
    sget-object v0, Landroidx/appcompat/app/y;->g:Ljava/lang/reflect/Field;

    if-nez v0, :cond_16f

    goto/16 :goto_213

    :cond_16f
    :try_start_16f
    invoke-virtual {v0, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_173
    .catch Ljava/lang/IllegalAccessException; {:try_start_16f .. :try_end_173} :catch_175

    move-object v8, v0

    goto :goto_17c

    :catch_175
    move-exception v0

    const-string v8, "Could not retrieve value from Resources#mResourcesImpl"

    invoke-static {v15, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v8, v7

    :goto_17c
    if-nez v8, :cond_180

    goto/16 :goto_213

    :cond_180
    sget-boolean v0, Landroidx/appcompat/app/y;->b:Z

    if-nez v0, :cond_19d

    :try_start_184
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;

    const/4 v14, 0x1

    invoke-virtual {v0, v14}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_192
    .catch Ljava/lang/NoSuchFieldException; {:try_start_184 .. :try_end_192} :catch_194

    :goto_192
    const/4 v14, 0x1

    goto :goto_19b

    :catch_194
    move-exception v0

    const-string v12, "Could not retrieve ResourcesImpl#mDrawableCache field"

    invoke-static {v15, v12, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_192

    :goto_19b
    sput-boolean v14, Landroidx/appcompat/app/y;->b:Z

    :cond_19d
    sget-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_1ac

    :try_start_1a1
    invoke-virtual {v0, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1a5
    .catch Ljava/lang/IllegalAccessException; {:try_start_1a1 .. :try_end_1a5} :catch_1a6

    goto :goto_1ac

    :catch_1a6
    move-exception v0

    const-string v8, "Could not retrieve value from ResourcesImpl#mDrawableCache"

    invoke-static {v15, v8, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1ac
    :goto_1ac
    if-eqz v7, :cond_213

    invoke-static {v7}, Landroidx/appcompat/app/y;->a(Ljava/lang/Object;)V

    goto :goto_213

    :cond_1b2
    const-string v7, "Could not retrieve value from Resources#mDrawableCache"

    const-string v2, "Could not retrieve Resources#mDrawableCache field"

    if-lt v0, v13, :cond_1e5

    sget-boolean v0, Landroidx/appcompat/app/y;->b:Z

    if-nez v0, :cond_1d0

    :try_start_1bc
    invoke-virtual {v14, v12}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;
    :try_end_1c2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1bc .. :try_end_1c2} :catch_1c9

    const/4 v14, 0x1

    :try_start_1c3
    invoke-virtual {v0, v14}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_1c6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1c3 .. :try_end_1c6} :catch_1c7

    goto :goto_1ce

    :catch_1c7
    move-exception v0

    goto :goto_1cb

    :catch_1c9
    move-exception v0

    const/4 v14, 0x1

    :goto_1cb
    invoke-static {v15, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1ce
    sput-boolean v14, Landroidx/appcompat/app/y;->b:Z

    :cond_1d0
    sget-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_1dd

    :try_start_1d4
    invoke-virtual {v0, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1d8
    .catch Ljava/lang/IllegalAccessException; {:try_start_1d4 .. :try_end_1d8} :catch_1d9

    goto :goto_1de

    :catch_1d9
    move-exception v0

    invoke-static {v15, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_1dd
    const/4 v7, 0x0

    :goto_1de
    if-nez v7, :cond_1e1

    goto :goto_213

    :cond_1e1
    invoke-static {v7}, Landroidx/appcompat/app/y;->a(Ljava/lang/Object;)V

    goto :goto_213

    :cond_1e5
    sget-boolean v0, Landroidx/appcompat/app/y;->b:Z

    if-nez v0, :cond_1fd

    :try_start_1e9
    invoke-virtual {v14, v12}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    sput-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;
    :try_end_1ef
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1e9 .. :try_end_1ef} :catch_1f6

    const/4 v14, 0x1

    :try_start_1f0
    invoke-virtual {v0, v14}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_1f3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_1f0 .. :try_end_1f3} :catch_1f4

    goto :goto_1fb

    :catch_1f4
    move-exception v0

    goto :goto_1f8

    :catch_1f6
    move-exception v0

    const/4 v14, 0x1

    :goto_1f8
    invoke-static {v15, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1fb
    sput-boolean v14, Landroidx/appcompat/app/y;->b:Z

    :cond_1fd
    sget-object v0, Landroidx/appcompat/app/y;->a:Ljava/lang/reflect/Field;

    if-eqz v0, :cond_213

    :try_start_201
    invoke-virtual {v0, v8}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;
    :try_end_207
    .catch Ljava/lang/IllegalAccessException; {:try_start_201 .. :try_end_207} :catch_209

    move-object v7, v0

    goto :goto_20e

    :catch_209
    move-exception v0

    invoke-static {v15, v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v7, 0x0

    :goto_20e
    if-eqz v7, :cond_213

    invoke-interface {v7}, Ljava/util/Map;->clear()V

    :cond_213
    :goto_213
    iget v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->U:I

    if-eqz v0, :cond_229

    invoke-virtual {v4, v0}, Landroid/content/Context;->setTheme(I)V

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v13, :cond_229

    invoke-virtual {v4}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    iget v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->U:I

    const/4 v14, 0x1

    invoke-virtual {v0, v2, v14}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    goto :goto_22a

    :cond_229
    const/4 v14, 0x1

    :goto_22a
    if-eqz v5, :cond_258

    instance-of v0, v11, Landroid/app/Activity;

    if-eqz v0, :cond_258

    check-cast v11, Landroid/app/Activity;

    instance-of v0, v11, Landroidx/lifecycle/r;

    if-eqz v0, :cond_24d

    move-object v0, v11

    check-cast v0, Landroidx/lifecycle/r;

    invoke-interface {v0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    sget-object v2, Landroidx/lifecycle/k$b;->c:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v2}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    if-eqz v0, :cond_258

    invoke-virtual {v11, v10}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    goto :goto_258

    :cond_24d
    iget-boolean v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Q:Z

    if-eqz v0, :cond_258

    iget-boolean v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v0, :cond_258

    invoke-virtual {v11, v10}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    :cond_258
    :goto_258
    const/4 v10, 0x1

    goto :goto_25b

    :cond_25a
    move v10, v0

    :goto_25b
    if-eqz v6, :cond_27b

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->D(Landroid/content/res/Configuration;)Lp0/f;

    move-result-object v0

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v2, v9, :cond_271

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$f;->c(Lp0/f;)V

    goto :goto_27b

    :cond_271
    iget-object v0, v0, Lp0/f;->a:Lp0/h;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Lp0/h;->get(I)Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Locale;->setDefault(Ljava/util/Locale;)V

    :cond_27b
    :goto_27b
    if-nez v3, :cond_285

    invoke-virtual {v1, v4}, Landroidx/appcompat/app/AppCompatDelegateImpl;->C(Landroid/content/Context;)Landroidx/appcompat/app/AppCompatDelegateImpl$k;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->e()V

    goto :goto_28c

    :cond_285
    iget-object v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->X:Landroidx/appcompat/app/AppCompatDelegateImpl$l;

    if-eqz v0, :cond_28c

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a()V

    :cond_28c
    :goto_28c
    const/4 v0, 0x3

    if-ne v3, v0, :cond_2a0

    iget-object v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    if-nez v0, :cond_29a

    new-instance v0, Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    invoke-direct {v0, v1, v4}, Landroidx/appcompat/app/AppCompatDelegateImpl$j;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroid/content/Context;)V

    iput-object v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    :cond_29a
    iget-object v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->e()V

    goto :goto_2a7

    :cond_2a0
    iget-object v0, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->Y:Landroidx/appcompat/app/AppCompatDelegateImpl$j;

    if-eqz v0, :cond_2a7

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a()V

    :cond_2a7
    :goto_2a7
    return v10
.end method

.method public final s(Landroid/view/Window;)V
    .registers 9

    const-string v0, "AppCompat has already installed itself into the Window"

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    if-nez v1, :cond_80

    invoke-virtual {p1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    instance-of v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    if-nez v2, :cond_7a

    new-instance v0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroid/view/Window$Callback;)V

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setCallback(Landroid/view/Window$Callback;)V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    sget-object v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->j0:[I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v4

    if-eqz v4, :cond_3f

    invoke-virtual {v1, v3, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    if-eqz v3, :cond_3f

    invoke-static {}, Landroidx/appcompat/widget/f;->a()Landroidx/appcompat/widget/f;

    move-result-object v4

    monitor-enter v4

    :try_start_33
    iget-object v5, v4, Landroidx/appcompat/widget/f;->a:Landroidx/appcompat/widget/h0;

    const/4 v6, 0x1

    invoke-virtual {v5, v0, v6, v3}, Landroidx/appcompat/widget/h0;->g(Landroid/content/Context;ZI)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_3c

    monitor-exit v4

    goto :goto_40

    :catchall_3c
    move-exception p1

    :try_start_3d
    monitor-exit v4
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw p1

    :cond_3f
    move-object v0, v2

    :goto_40
    if-eqz v0, :cond_45

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_45
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_79

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    if-nez p1, :cond_79

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    if-eqz p1, :cond_61

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    if-eqz v1, :cond_61

    invoke-static {p1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl$h;->c(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->h0:Landroid/window/OnBackInvokedCallback;

    :cond_61
    instance-of p1, v0, Landroid/app/Activity;

    if-eqz p1, :cond_74

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_74

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$h;->a(Landroid/app/Activity;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    goto :goto_76

    :cond_74
    iput-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->g0:Landroid/window/OnBackInvokedDispatcher;

    :goto_76
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    :cond_79
    return-void

    :cond_7a
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_80
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final u(ILandroidx/appcompat/app/AppCompatDelegateImpl$m;Landroidx/appcompat/view/menu/h;)V
    .registers 7

    if-nez p3, :cond_11

    if-nez p2, :cond_d

    if-ltz p1, :cond_d

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    array-length v1, v0

    if-ge p1, v1, :cond_d

    aget-object p2, v0, p1

    :cond_d
    if-eqz p2, :cond_11

    iget-object p3, p2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    :cond_11
    if-eqz p2, :cond_18

    iget-boolean p2, p2, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-nez p2, :cond_18

    goto :goto_35

    :cond_18
    iget-boolean p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez p2, :cond_35

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_29
    iput-boolean v1, p2, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->e:Z

    invoke-interface {v0, p1, p3}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V
    :try_end_2e
    .catchall {:try_start_29 .. :try_end_2e} :catchall_31

    iput-boolean v2, p2, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->e:Z

    return-void

    :catchall_31
    move-exception p1

    iput-boolean v2, p2, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->e:Z

    throw p1

    :cond_35
    :goto_35
    return-void
.end method

.method public final v(Landroidx/appcompat/view/menu/h;)V
    .registers 4

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->L:Z

    if-eqz v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->L:Z

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {v0}, Landroidx/appcompat/widget/v;->l()V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_1e

    iget-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v1, :cond_1e

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    :cond_1e
    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->L:Z

    return-void
.end method

.method public final w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V
    .registers 6

    if-eqz p2, :cond_16

    iget v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    if-nez v0, :cond_16

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz v0, :cond_16

    invoke-interface {v0}, Landroidx/appcompat/widget/v;->e()Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->v(Landroidx/appcompat/view/menu/h;)V

    return-void

    :cond_16
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    iget-boolean v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-eqz v2, :cond_35

    iget-object v2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->e:Landroid/view/ViewGroup;

    if-eqz v2, :cond_35

    invoke-interface {v0, v2}, Landroid/view/ViewManager;->removeView(Landroid/view/View;)V

    if-eqz p2, :cond_35

    iget p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    invoke-virtual {p0, p2, p1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->u(ILandroidx/appcompat/app/AppCompatDelegateImpl$m;Landroidx/appcompat/view/menu/h;)V

    :cond_35
    const/4 p2, 0x0

    iput-boolean p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    iput-boolean p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->l:Z

    iput-boolean p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    iput-object v1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->f:Landroid/view/View;

    const/4 p2, 0x1

    iput-boolean p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-ne p2, p1, :cond_47

    iput-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    :cond_47
    iget p1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    if-nez p1, :cond_4e

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    :cond_4e
    return-void
.end method

.method public final y(Landroid/view/KeyEvent;)Z
    .registers 8

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->j:Ljava/lang/Object;

    instance-of v1, v0, Lt0/h$a;

    const/4 v2, 0x1

    if-nez v1, :cond_b

    instance-of v0, v0, Landroidx/appcompat/app/w;

    if-eqz v0, :cond_1b

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-static {v0, p1}, Lt0/h;->a(Landroid/view/View;Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto/16 :goto_fd

    :cond_1b
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x0

    const/16 v3, 0x52

    if-ne v0, v3, :cond_3f

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->m:Landroidx/appcompat/app/AppCompatDelegateImpl$i;

    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v4}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_2f
    iput-boolean v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->d:Z

    invoke-interface {v4, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v4
    :try_end_35
    .catchall {:try_start_2f .. :try_end_35} :catchall_3b

    iput-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->d:Z

    if-eqz v4, :cond_3f

    goto/16 :goto_fd

    :catchall_3b
    move-exception p1

    iput-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->d:Z

    throw p1

    :cond_3f
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v4

    const/4 v5, 0x4

    if-nez v4, :cond_6f

    if-eq v0, v5, :cond_62

    if-eq v0, v3, :cond_50

    goto/16 :goto_fe

    :cond_50
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_fd

    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-nez v1, :cond_fd

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    return v2

    :cond_62
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getFlags()I

    move-result p1

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_6b

    goto :goto_6c

    :cond_6b
    const/4 v2, 0x0

    :goto_6c
    iput-boolean v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->O:Z

    return v1

    :cond_6f
    if-eq v0, v5, :cond_f7

    if-eq v0, v3, :cond_75

    goto/16 :goto_fe

    :cond_75
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz v0, :cond_7b

    goto/16 :goto_fd

    :cond_7b
    invoke-virtual {p0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    if-eqz v3, :cond_b5

    invoke-interface {v3}, Landroidx/appcompat/widget/v;->a()Z

    move-result v3

    if-eqz v3, :cond_b5

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v3

    if-nez v3, :cond_b5

    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {v3}, Landroidx/appcompat/widget/v;->e()Z

    move-result v3

    if-nez v3, :cond_ae

    iget-boolean v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v3, :cond_d5

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_d5

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {p1}, Landroidx/appcompat/widget/v;->c()Z

    move-result p1

    goto :goto_db

    :cond_ae
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    invoke-interface {p1}, Landroidx/appcompat/widget/v;->b()Z

    move-result p1

    goto :goto_db

    :cond_b5
    iget-boolean v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-nez v3, :cond_d7

    iget-boolean v5, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->l:Z

    if-eqz v5, :cond_be

    goto :goto_d7

    :cond_be
    iget-boolean v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    if-eqz v3, :cond_d5

    iget-boolean v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->o:Z

    if-eqz v3, :cond_cd

    iput-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    move-result v3

    goto :goto_ce

    :cond_cd
    const/4 v3, 0x1

    :goto_ce
    if-eqz v3, :cond_d5

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->J(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)V

    const/4 p1, 0x1

    goto :goto_db

    :cond_d5
    const/4 p1, 0x0

    goto :goto_db

    :cond_d7
    :goto_d7
    invoke-virtual {p0, v0, v2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    move p1, v3

    :goto_db
    if-eqz p1, :cond_fd

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/AudioManager;

    if-eqz p1, :cond_ef

    invoke-virtual {p1, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    return v2

    :cond_ef
    const-string p1, "AppCompatDelegate"

    const-string v0, "Couldn\'t get audio manager"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_f7
    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->I()Z

    move-result p1

    if-eqz p1, :cond_fe

    :cond_fd
    :goto_fd
    return v2

    :cond_fe
    :goto_fe
    return v1
.end method

.method public final z(I)V
    .registers 5

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-eqz v1, :cond_24

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    iget-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v2, v1}, Landroidx/appcompat/view/menu/h;->t(Landroid/os/Bundle;)V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->size()I

    move-result v2

    if-lez v2, :cond_1a

    iput-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->p:Landroid/os/Bundle;

    :cond_1a
    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/h;->w()V

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/h;->clear()V

    :cond_24
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->o:Z

    iput-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->n:Z

    const/16 v0, 0x6c

    if-eq p1, v0, :cond_2f

    if-nez p1, :cond_3e

    :cond_2f
    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl;->r:Landroidx/appcompat/widget/v;

    if-eqz p1, :cond_3e

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iput-boolean p1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    :cond_3e
    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.ListMenuDecorView (androidx.appcompat.app.AppCompatDelegateImpl$ListMenuDecorView)
.class Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;
.super Landroidx/appcompat/widget/ContentFrameLayout;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ListMenuDecorView"
.end annotation


# instance fields
.field public final synthetic i:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Ln/c;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;->i:Landroidx/appcompat/app/AppCompatDelegateImpl;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Landroidx/appcompat/widget/ContentFrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;->i:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->y(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_11

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    return p1

    :cond_11
    :goto_11
    const/4 p1, 0x1

    return p1
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_31

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    float-to-int v1, v1

    const/4 v2, -0x5

    if-lt v0, v2, :cond_25

    if-lt v1, v2, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/lit8 v2, v2, 0x5

    if-gt v0, v2, :cond_25

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0x5

    if-le v1, v0, :cond_31

    :cond_25
    const/4 p1, 0x0

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$ListMenuDecorView;->i:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    return v1

    :cond_31
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public final setBackgroundResource(I)V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p1, v0}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.a (androidx.appcompat.app.AppCompatDelegateImpl$a)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    and-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_c

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->z(I)V

    :cond_c
    iget v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    and-int/lit16 v1, v1, 0x1000

    if-eqz v1, :cond_17

    const/16 v1, 0x6c

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->z(I)V

    :cond_17
    iput-boolean v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->Z:Z

    iput v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->a0:I

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.b (androidx.appcompat.app.AppCompatDelegateImpl$b)
.class public interface abstract Landroidx/appcompat/app/AppCompatDelegateImpl$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

###### Class androidx.appcompat.app.AppCompatDelegateImpl.c (androidx.appcompat.app.AppCompatDelegateImpl$c)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$c;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/m$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$c;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    return-void
.end method


# virtual methods
.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 3

    iget-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$c;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {p2, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->v(Landroidx/appcompat/view/menu/h;)V

    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/h;)Z
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$c;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v0

    if-eqz v0, :cond_f

    const/16 v1, 0x6c

    invoke-interface {v0, v1, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_f
    const/4 p1, 0x1

    return p1
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.d (androidx.appcompat.app.AppCompatDelegateImpl$d)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "d"
.end annotation


# instance fields
.field public final a:Ln/e$a;

.field public final synthetic b:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Ln/e$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iput-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    return-void
.end method


# virtual methods
.method public final a(Ln/a;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    iget-object v1, v0, Ln/e$a;->a:Landroid/view/ActionMode$Callback;

    invoke-virtual {v0, p1}, Ln/e$a;->a(Ln/a;)Ln/e;

    move-result-object p1

    invoke-interface {v1, p1}, Landroid/view/ActionMode$Callback;->onDestroyActionMode(Landroid/view/ActionMode;)V

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_1c

    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    iget-object v1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->x:Landroidx/appcompat/app/o;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_1c
    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz v0, :cond_3b

    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    if-eqz v0, :cond_27

    invoke-virtual {v0}, Lt0/p0;->b()V

    :cond_27
    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {v0}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lt0/p0;->a(F)V

    iput-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    new-instance v1, Landroidx/appcompat/app/AppCompatDelegateImpl$d$a;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$d$a;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl$d;)V

    invoke-virtual {v0, v1}, Lt0/p0;->d(Lt0/q0;)V

    :cond_3b
    const/4 v0, 0x0

    iput-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    iget-object v0, p1, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Lt0/i0$c;->c(Landroid/view/View;)V

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    return-void
.end method

.method public final b(Ln/a;Landroid/view/Menu;)Z
    .registers 8

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Lt0/i0$c;->c(Landroid/view/View;)V

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    iget-object v1, v0, Ln/e$a;->a:Landroid/view/ActionMode$Callback;

    invoke-virtual {v0, p1}, Ln/e$a;->a(Ln/a;)Ln/e;

    move-result-object p1

    iget-object v2, v0, Ln/e$a;->d:Lv/g;

    invoke-virtual {v2, p2}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Menu;

    if-nez v3, :cond_28

    new-instance v3, Landroidx/appcompat/view/menu/o;

    iget-object v0, v0, Ln/e$a;->b:Landroid/content/Context;

    move-object v4, p2

    check-cast v4, Ln0/a;

    invoke-direct {v3, v0, v4}, Landroidx/appcompat/view/menu/o;-><init>(Landroid/content/Context;Ln0/a;)V

    invoke-virtual {v2, p2, v3}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_28
    invoke-interface {v1, p1, v3}, Landroid/view/ActionMode$Callback;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.d.a (androidx.appcompat.app.AppCompatDelegateImpl$d$a)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$d$a;
.super Lag/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl$d;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl$d;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$d$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->dismiss()V

    goto :goto_2a

    :cond_13
    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v1, v1, Landroid/view/View;

    if-eqz v1, :cond_2a

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v1}, Lt0/i0$c;->c(Landroid/view/View;)V

    :cond_2a
    :goto_2a
    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v1}, Landroidx/appcompat/widget/ActionBarContextView;->g()V

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lt0/p0;->d(Lt0/q0;)V

    iput-object v2, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    sget-object v1, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0}, Lt0/i0$c;->c(Landroid/view/View;)V

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.e (androidx.appcompat.app.AppCompatDelegateImpl$e)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "e"
.end annotation


# direct methods
.method public static a(Landroid/os/PowerManager;)Z
    .registers 1

    invoke-virtual {p0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p0

    return p0
.end method

.method public static b(Ljava/util/Locale;)Ljava/lang/String;
    .registers 1

    invoke-virtual {p0}, Ljava/util/Locale;->toLanguageTag()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.f (androidx.appcompat.app.AppCompatDelegateImpl$f)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "f"
.end annotation


# direct methods
.method public static a(Landroid/content/res/Configuration;Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V
    .registers 4

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/os/LocaleList;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_15

    invoke-virtual {p2, v0}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    iget-object p0, p1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    iput-object p0, p2, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    :cond_15
    return-void
.end method

.method public static b(Landroid/content/res/Configuration;)Lp0/f;
    .registers 1

    invoke-virtual {p0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lp0/f;->b(Ljava/lang/String;)Lp0/f;

    move-result-object p0

    return-object p0
.end method

.method public static c(Lp0/f;)V
    .registers 1

    iget-object p0, p0, Lp0/f;->a:Lp0/h;

    invoke-interface {p0}, Lp0/h;->a()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/os/LocaleList;->forLanguageTags(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p0

    invoke-static {p0}, Landroid/os/LocaleList;->setDefault(Landroid/os/LocaleList;)V

    return-void
.end method

.method public static d(Landroid/content/res/Configuration;Lp0/f;)V
    .registers 2

    iget-object p1, p1, Lp0/f;->a:Lp0/h;

    invoke-interface {p1}, Lp0/h;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/os/LocaleList;->forLanguageTags(Ljava/lang/String;)Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.g (androidx.appcompat.app.AppCompatDelegateImpl$g)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "g"
.end annotation


# direct methods
.method public static a(Landroid/content/res/Configuration;Landroid/content/res/Configuration;Landroid/content/res/Configuration;)V
    .registers 5

    invoke-static {p0}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result v0

    and-int/lit8 v0, v0, 0x3

    invoke-static {p1}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    if-eq v0, v1, :cond_16

    invoke-static {p2}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result v0

    or-int/2addr v0, v1

    invoke-static {p2, v0}, Landroidx/appcompat/app/r;->e(Landroid/content/res/Configuration;I)V

    :cond_16
    invoke-static {p0}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result p0

    and-int/lit8 p0, p0, 0xc

    invoke-static {p1}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result p1

    and-int/lit8 p1, p1, 0xc

    if-eq p0, p1, :cond_2c

    invoke-static {p2}, Landroidx/appcompat/app/q;->a(Landroid/content/res/Configuration;)I

    move-result p0

    or-int/2addr p0, p1

    invoke-static {p2, p0}, Landroidx/appcompat/app/r;->e(Landroid/content/res/Configuration;I)V

    :cond_2c
    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.h (androidx.appcompat.app.AppCompatDelegateImpl$h)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "h"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;)Landroid/window/OnBackInvokedDispatcher;
    .registers 1

    invoke-virtual {p0}, Landroid/app/Activity;->getOnBackInvokedDispatcher()Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ljava/lang/Object;Landroidx/appcompat/app/AppCompatDelegateImpl;)Landroid/window/OnBackInvokedCallback;
    .registers 3

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/appcompat/app/u;

    invoke-direct {v0, p1}, Landroidx/appcompat/app/u;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    invoke-static {p0}, Landroidx/appcompat/app/t;->e(Ljava/lang/Object;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    const p1, 0xf4240

    invoke-interface {p0, p1, v0}, Landroid/window/OnBackInvokedDispatcher;->registerOnBackInvokedCallback(ILandroid/window/OnBackInvokedCallback;)V

    return-object v0
.end method

.method public static c(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Landroid/window/OnBackInvokedCallback;

    invoke-static {p0}, Landroidx/appcompat/app/t;->e(Ljava/lang/Object;)Landroid/window/OnBackInvokedDispatcher;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/window/OnBackInvokedDispatcher;->unregisterOnBackInvokedCallback(Landroid/window/OnBackInvokedCallback;)V

    return-void
.end method

###### Class androidx.appcompat.app.u (androidx.appcompat.app.u)
.class public final synthetic Landroidx/appcompat/app/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/window/OnBackInvokedCallback;


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public synthetic constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/u;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    return-void
.end method


# virtual methods
.method public final onBackInvoked()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/u;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->I()Z

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.i (androidx.appcompat.app.AppCompatDelegateImpl$i)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$i;
.super Ln/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "i"
.end annotation


# instance fields
.field public b:Landroidx/appcompat/app/AppCompatDelegateImpl$b;

.field public c:Z

.field public d:Z

.field public e:Z

.field public final synthetic f:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroid/view/Window$Callback;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-direct {p0, p2}, Ln/h;-><init>(Landroid/view/Window$Callback;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/Window$Callback;)V
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iput-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->c:Z

    invoke-interface {p1}, Landroid/view/Window$Callback;->onContentChanged()V
    :try_end_7
    .catchall {:try_start_2 .. :try_end_7} :catchall_a

    iput-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->c:Z

    return-void

    :catchall_a
    move-exception p1

    iput-boolean v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->c:Z

    throw p1
.end method

.method public final b(Landroid/view/ActionMode$Callback;)Ln/e;
    .registers 11

    new-instance v0, Ln/e$a;

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-direct {v0, v2, p1}, Ln/e$a;-><init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->n:Ljava/lang/Object;

    iget-object v3, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ln/a;->c()V

    :cond_12
    new-instance v3, Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    invoke-direct {v3, v1, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$d;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Ln/e$a;)V

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v4, :cond_24

    invoke-virtual {v4, v3}, Landroidx/appcompat/app/a;->s(Landroidx/appcompat/app/AppCompatDelegateImpl$d;)Ln/a;

    move-result-object v4

    iput-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    :cond_24
    iget-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    const/4 v5, 0x0

    if-nez v4, :cond_197

    iget-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    if-eqz v4, :cond_30

    invoke-virtual {v4}, Lt0/p0;->b()V

    :cond_30
    iget-object v4, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz v4, :cond_37

    invoke-virtual {v4}, Ln/a;->c()V

    :cond_37
    if-eqz p1, :cond_3b

    iget-boolean p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    :cond_3b
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v4, 0x0

    const/4 v6, 0x1

    if-nez p1, :cond_ef

    iget-boolean p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->J:Z

    if-eqz p1, :cond_c2

    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v8, 0x7f04000b

    invoke-virtual {v7, v8, p1, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v8, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz v8, :cond_75

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->newTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    iget v7, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v7, v6}, Landroid/content/res/Resources$Theme;->applyStyle(IZ)V

    new-instance v7, Ln/c;

    invoke-direct {v7, v2, v4}, Ln/c;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v7}, Ln/c;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    move-object v2, v7

    :cond_75
    new-instance v7, Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {v7, v2, v5}, Landroidx/appcompat/widget/ActionBarContextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    new-instance v7, Landroid/widget/PopupWindow;

    const v8, 0x7f04001a

    invoke-direct {v7, v2, v5, v8}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    const/4 v8, 0x2

    invoke-static {v7, v8}, Lw0/e;->b(Landroid/widget/PopupWindow;I)V

    iget-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    iget-object v8, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v7, v8}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    const/4 v8, -0x1

    invoke-virtual {v7, v8}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {v2}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v7

    const v8, 0x7f040005

    invoke-virtual {v7, v8, p1, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget p1, p1, Landroid/util/TypedValue;->data:I

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    invoke-static {p1, v2}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result p1

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2, p1}, Landroidx/appcompat/widget/ActionBarContextView;->setContentHeight(I)V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    const/4 v2, -0x2

    invoke-virtual {p1, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    new-instance p1, Landroidx/appcompat/app/o;

    invoke-direct {p1, v1}, Landroidx/appcompat/app/o;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    iput-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->x:Landroidx/appcompat/app/o;

    goto :goto_ef

    :cond_c2
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    const v7, 0x7f0a0087

    invoke-virtual {p1, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/ViewStubCompat;

    if-eqz p1, :cond_ef

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v7, :cond_db

    invoke-virtual {v7}, Landroidx/appcompat/app/a;->e()Landroid/content/Context;

    move-result-object v7

    goto :goto_dc

    :cond_db
    move-object v7, v5

    :goto_dc
    if-nez v7, :cond_df

    goto :goto_e0

    :cond_df
    move-object v2, v7

    :goto_e0
    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroidx/appcompat/widget/ViewStubCompat;->setLayoutInflater(Landroid/view/LayoutInflater;)V

    invoke-virtual {p1}, Landroidx/appcompat/widget/ViewStubCompat;->a()Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/ActionBarContextView;

    iput-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    :cond_ef
    :goto_ef
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    if-eqz p1, :cond_190

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    if-eqz p1, :cond_fa

    invoke-virtual {p1}, Lt0/p0;->b()V

    :cond_fa
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroidx/appcompat/widget/ActionBarContextView;->g()V

    new-instance p1, Ln/d;

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v7, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object v2, p1, Ln/d;->c:Landroid/content/Context;

    iput-object v7, p1, Ln/d;->d:Landroidx/appcompat/widget/ActionBarContextView;

    iput-object v3, p1, Ln/d;->e:Landroidx/appcompat/app/AppCompatDelegateImpl$d;

    new-instance v2, Landroidx/appcompat/view/menu/h;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v2, v7}, Landroidx/appcompat/view/menu/h;-><init>(Landroid/content/Context;)V

    iput v6, v2, Landroidx/appcompat/view/menu/h;->l:I

    iput-object v2, p1, Ln/d;->h:Landroidx/appcompat/view/menu/h;

    iput-object p1, v2, Landroidx/appcompat/view/menu/h;->e:Landroidx/appcompat/view/menu/h$a;

    iget-object v3, v3, Landroidx/appcompat/app/AppCompatDelegateImpl$d;->a:Ln/e$a;

    invoke-virtual {v3, p1, v2}, Ln/e$a;->c(Ln/a;Landroid/view/Menu;)Z

    move-result v2

    if-eqz v2, :cond_18e

    invoke-virtual {p1}, Ln/d;->i()V

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {v2, p1}, Landroidx/appcompat/widget/ActionBarContextView;->e(Ln/a;)V

    iput-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    iget-boolean p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->A:Z

    const/high16 v2, 0x3f800000    # 1.0f

    if-eqz p1, :cond_15d

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->B:Landroid/view/ViewGroup;

    if-eqz p1, :cond_15d

    invoke-virtual {p1}, Landroid/view/View;->isLaidOut()Z

    move-result p1

    if-eqz p1, :cond_15d

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    const/4 v3, 0x0

    invoke-virtual {p1, v3}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-static {p1}, Lt0/i0;->a(Landroid/view/View;)Lt0/p0;

    move-result-object p1

    invoke-virtual {p1, v2}, Lt0/p0;->a(F)V

    iput-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->y:Lt0/p0;

    new-instance v2, Landroidx/appcompat/app/p;

    invoke-direct {v2, v1}, Landroidx/appcompat/app/p;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    invoke-virtual {p1, v2}, Lt0/p0;->d(Lt0/q0;)V

    goto :goto_17e

    :cond_15d
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1, v4}, Landroidx/appcompat/widget/ActionBarContextView;->setVisibility(I)V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    instance-of p1, p1, Landroid/view/View;

    if-eqz p1, :cond_17e

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->v:Landroidx/appcompat/widget/ActionBarContextView;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    sget-object v2, Lt0/i0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Lt0/i0$c;->c(Landroid/view/View;)V

    :cond_17e
    :goto_17e
    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->w:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_190

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    iget-object v2, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->x:Landroidx/appcompat/app/o;

    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_190

    :cond_18e
    iput-object v5, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    :cond_190
    :goto_190
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    iput-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    :cond_197
    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->N()V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->u:Ln/a;

    if-eqz p1, :cond_1a3

    invoke-virtual {v0, p1}, Ln/e$a;->a(Ln/a;)Ln/e;

    move-result-object p1

    return-object p1

    :cond_1a3
    return-object v5
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->d:Z

    iget-object v1, p0, Ln/h;->a:Landroid/view/Window$Callback;

    if-eqz v0, :cond_b

    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_b
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->y(Landroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1c

    invoke-interface {v1, p1}, Landroid/view/Window$Callback;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_1a

    goto :goto_1c

    :cond_1a
    const/4 p1, 0x0

    return p1

    :cond_1c
    :goto_1c
    const/4 p1, 0x1

    return p1
.end method

.method public final dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z
    .registers 7

    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->dispatchKeyShortcutEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_4c

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object v3, v2, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz v3, :cond_1d

    invoke-virtual {v3, v0, p1}, Landroidx/appcompat/app/a;->i(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_4c

    :cond_1d
    iget-object v0, v2, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz v0, :cond_32

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v3

    invoke-virtual {v2, v0, v3, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->K(Landroidx/appcompat/app/AppCompatDelegateImpl$m;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_32

    iget-object p1, v2, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz p1, :cond_4c

    iput-boolean v1, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->l:Z

    return v1

    :cond_32
    iget-object v0, v2, Landroidx/appcompat/app/AppCompatDelegateImpl;->N:Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    const/4 v3, 0x0

    if-nez v0, :cond_4b

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    invoke-virtual {v2, v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->L(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Landroid/view/KeyEvent;)Z

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v4

    invoke-virtual {v2, v0, v4, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->K(Landroidx/appcompat/app/AppCompatDelegateImpl$m;ILandroid/view/KeyEvent;)Z

    move-result p1

    iput-boolean v3, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->k:Z

    if-eqz p1, :cond_4b

    goto :goto_4c

    :cond_4b
    return v3

    :cond_4c
    :goto_4c
    return v1
.end method

.method public final onContentChanged()V
    .registers 2

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->c:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0}, Landroid/view/Window$Callback;->onContentChanged()V

    :cond_9
    return-void
.end method

.method public final onCreatePanelMenu(ILandroid/view/Menu;)Z
    .registers 4

    if-nez p1, :cond_8

    instance-of v0, p2, Landroidx/appcompat/view/menu/h;

    if-nez v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onCreatePanelMenu(ILandroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method public final onCreatePanelView(I)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b:Landroidx/appcompat/app/AppCompatDelegateImpl$b;

    if-eqz v0, :cond_1c

    check-cast v0, Landroidx/appcompat/app/z$e;

    if-nez p1, :cond_18

    new-instance v1, Landroid/view/View;

    iget-object v0, v0, Landroidx/appcompat/app/z$e;->a:Landroidx/appcompat/app/z;

    iget-object v0, v0, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iget-object v0, v0, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    if-eqz v1, :cond_1c

    return-object v1

    :cond_1c
    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onCreatePanelView(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final onMenuOpened(ILandroid/view/Menu;)Z
    .registers 5

    invoke-super {p0, p1, p2}, Ln/h;->onMenuOpened(ILandroid/view/Menu;)Z

    const/16 p2, 0x6c

    const/4 v0, 0x1

    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    if-ne p1, p2, :cond_15

    invoke-virtual {v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object p1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz p1, :cond_18

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/a;->c(Z)V

    goto :goto_18

    :cond_15
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_18
    :goto_18
    return v0
.end method

.method public final onPanelClosed(ILandroid/view/Menu;)V
    .registers 5

    iget-boolean v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->e:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/Window$Callback;->onPanelClosed(ILandroid/view/Menu;)V

    return-void

    :cond_a
    invoke-super {p0, p1, p2}, Ln/h;->onPanelClosed(ILandroid/view/Menu;)V

    const/16 p2, 0x6c

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    const/4 v1, 0x0

    if-ne p1, p2, :cond_1f

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->F()V

    iget-object p1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->o:Landroidx/appcompat/app/a;

    if-eqz p1, :cond_2c

    invoke-virtual {p1, v1}, Landroidx/appcompat/app/a;->c(Z)V

    return-void

    :cond_1f
    if-nez p1, :cond_2c

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object p1

    iget-boolean p2, p1, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->m:Z

    if-eqz p2, :cond_2c

    invoke-virtual {v0, p1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    :cond_2c
    return-void
.end method

.method public final onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z
    .registers 9

    instance-of v0, p3, Landroidx/appcompat/view/menu/h;

    if-eqz v0, :cond_8

    move-object v0, p3

    check-cast v0, Landroidx/appcompat/view/menu/h;

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    const/4 v1, 0x0

    if-nez p1, :cond_f

    if-nez v0, :cond_f

    return v1

    :cond_f
    const/4 v2, 0x1

    if-eqz v0, :cond_14

    iput-boolean v2, v0, Landroidx/appcompat/view/menu/h;->x:Z

    :cond_14
    iget-object v3, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b:Landroidx/appcompat/app/AppCompatDelegateImpl$b;

    if-eqz v3, :cond_28

    check-cast v3, Landroidx/appcompat/app/z$e;

    if-nez p1, :cond_28

    iget-object v3, v3, Landroidx/appcompat/app/z$e;->a:Landroidx/appcompat/app/z;

    iget-boolean v4, v3, Landroidx/appcompat/app/z;->d:Z

    if-nez v4, :cond_28

    iget-object v4, v3, Landroidx/appcompat/app/z;->a:Landroidx/appcompat/widget/v0;

    iput-boolean v2, v4, Landroidx/appcompat/widget/v0;->l:Z

    iput-boolean v2, v3, Landroidx/appcompat/app/z;->d:Z

    :cond_28
    iget-object v2, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v2, p1, p2, p3}, Landroid/view/Window$Callback;->onPreparePanel(ILandroid/view/View;Landroid/view/Menu;)Z

    move-result p1

    if-eqz v0, :cond_32

    iput-boolean v1, v0, Landroidx/appcompat/view/menu/h;->x:Z

    :cond_32
    return p1
.end method

.method public final onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/KeyboardShortcutGroup;",
            ">;",
            "Landroid/view/Menu;",
            "I)V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->E(I)Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    move-result-object v0

    iget-object v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-eqz v0, :cond_f

    invoke-super {p0, p1, v0, p3}, Ln/h;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    return-void

    :cond_f
    invoke-super {p0, p1, p2, p3}, Ln/h;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    return-void
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 p1, 0x0

    return-object p1

    :cond_8
    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-boolean v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->z:Z

    if-eqz v0, :cond_13

    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b(Landroid/view/ActionMode$Callback;)Ln/e;

    move-result-object p1

    return-object p1

    :cond_13
    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-interface {v0, p1}, Landroid/view/Window$Callback;->onWindowStartingActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public final onWindowStartingActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->f:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-boolean v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->z:Z

    if-eqz v0, :cond_e

    if-eqz p2, :cond_9

    goto :goto_e

    :cond_9
    invoke-virtual {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$i;->b(Landroid/view/ActionMode$Callback;)Ln/e;

    move-result-object p1

    return-object p1

    :cond_e
    :goto_e
    iget-object v0, p0, Ln/h;->a:Landroid/view/Window$Callback;

    invoke-static {v0, p1, p2}, Ln/h$a;->b(Landroid/view/Window$Callback;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.j (androidx.appcompat.app.AppCompatDelegateImpl$j)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$j;
.super Landroidx/appcompat/app/AppCompatDelegateImpl$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "j"
.end annotation


# instance fields
.field public final c:Landroid/os/PowerManager;

.field public final synthetic d:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$j;->d:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-direct {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    invoke-virtual {p2}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "power"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$j;->c:Landroid/os/PowerManager;

    return-void
.end method


# virtual methods
.method public final b()Landroid/content/IntentFilter;
    .registers 3

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.os.action.POWER_SAVE_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method public final c()I
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$j;->c:Landroid/os/PowerManager;

    invoke-static {v0}, Landroidx/appcompat/app/AppCompatDelegateImpl$e;->a(Landroid/os/PowerManager;)Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x2

    return v0

    :cond_a
    const/4 v0, 0x1

    return v0
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$j;->d:Landroidx/appcompat/app/AppCompatDelegateImpl;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->r(ZZ)Z

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.k (androidx.appcompat.app.AppCompatDelegateImpl$k)
.class public abstract Landroidx/appcompat/app/AppCompatDelegateImpl$k;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "k"
.end annotation


# instance fields
.field public a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

.field public final synthetic b:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    if-eqz v0, :cond_e

    :try_start_4
    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_b} :catch_b

    :catch_b
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    :cond_e
    return-void
.end method

.method public abstract b()Landroid/content/IntentFilter;
.end method

.method public abstract c()I
.end method

.method public abstract d()V
.end method

.method public final e()V
    .registers 4

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a()V

    invoke-virtual {p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->b()Landroid/content/IntentFilter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/IntentFilter;->countActions()I

    move-result v1

    if-nez v1, :cond_e

    return-void

    :cond_e
    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    if-nez v1, :cond_19

    new-instance v1, Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    invoke-direct {v1, p0}, Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl$k;)V

    iput-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    :cond_19
    iget-object v1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->b:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v1, v1, Landroidx/appcompat/app/AppCompatDelegateImpl;->k:Landroid/content/Context;

    iget-object v2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.k.a (androidx.appcompat.app.AppCompatDelegateImpl$k$a)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;
.super Landroid/content/BroadcastReceiver;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl$k;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl$k;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    iget-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$k$a;->a:Landroidx/appcompat/app/AppCompatDelegateImpl$k;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;->d()V

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.l (androidx.appcompat.app.AppCompatDelegateImpl$l)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$l;
.super Landroidx/appcompat/app/AppCompatDelegateImpl$k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "l"
.end annotation


# instance fields
.field public final c:Landroidx/appcompat/app/b0;

.field public final synthetic d:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;Landroidx/appcompat/app/b0;)V
    .registers 3

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$l;->d:Landroidx/appcompat/app/AppCompatDelegateImpl;

    invoke-direct {p0, p1}, Landroidx/appcompat/app/AppCompatDelegateImpl$k;-><init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V

    iput-object p2, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$l;->c:Landroidx/appcompat/app/b0;

    return-void
.end method


# virtual methods
.method public final b()Landroid/content/IntentFilter;
    .registers 3

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    return-object v0
.end method

.method public final c()I
    .registers 24

    move-object/from16 v0, p0

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl$l;->c:Landroidx/appcompat/app/b0;

    iget-object v2, v1, Landroidx/appcompat/app/b0;->c:Landroidx/appcompat/app/b0$a;

    iget-object v3, v1, Landroidx/appcompat/app/b0;->b:Landroid/location/LocationManager;

    iget-wide v4, v2, Landroidx/appcompat/app/b0$a;->b:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const/4 v8, 0x1

    cmp-long v9, v4, v6

    if-lez v9, :cond_17

    iget-boolean v1, v2, Landroidx/appcompat/app/b0$a;->a:Z

    goto/16 :goto_e5

    :cond_17
    iget-object v1, v1, Landroidx/appcompat/app/b0;->a:Landroid/content/Context;

    const-string v4, "android.permission.ACCESS_COARSE_LOCATION"

    invoke-static {v1, v4}, Lcd/q0;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_30

    const-string v4, "network"

    :try_start_24
    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_30

    invoke-virtual {v3, v4}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v4
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_2e} :catch_2f

    goto :goto_31

    :catch_2f
    nop

    :cond_30
    move-object v4, v5

    :goto_31
    const-string v6, "android.permission.ACCESS_FINE_LOCATION"

    invoke-static {v1, v6}, Lcd/q0;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_47

    const-string v1, "gps"

    :try_start_3b
    invoke-virtual {v3, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_47

    invoke-virtual {v3, v1}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v5
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_45} :catch_46

    goto :goto_47

    :catch_46
    nop

    :cond_47
    :goto_47
    if-eqz v5, :cond_59

    if-eqz v4, :cond_59

    invoke-virtual {v5}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    invoke-virtual {v4}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    cmp-long v1, v6, v9

    if-lez v1, :cond_5c

    :goto_57
    move-object v4, v5

    goto :goto_5c

    :cond_59
    if-eqz v5, :cond_5c

    goto :goto_57

    :cond_5c
    :goto_5c
    const/4 v1, 0x0

    if-eqz v4, :cond_cc

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sget-object v3, Landroidx/appcompat/app/a0;->d:Landroidx/appcompat/app/a0;

    if-nez v3, :cond_6e

    new-instance v3, Landroidx/appcompat/app/a0;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    sput-object v3, Landroidx/appcompat/app/a0;->d:Landroidx/appcompat/app/a0;

    :cond_6e
    sget-object v16, Landroidx/appcompat/app/a0;->d:Landroidx/appcompat/app/a0;

    const-wide/32 v5, 0x5265c00

    sub-long v21, v14, v5

    invoke-virtual {v4}, Landroid/location/Location;->getLatitude()D

    move-result-wide v17

    invoke-virtual {v4}, Landroid/location/Location;->getLongitude()D

    move-result-wide v19

    invoke-virtual/range {v16 .. v22}, Landroidx/appcompat/app/a0;->a(DDJ)V

    invoke-virtual {v4}, Landroid/location/Location;->getLatitude()D

    move-result-wide v10

    invoke-virtual {v4}, Landroid/location/Location;->getLongitude()D

    move-result-wide v12

    move-object/from16 v9, v16

    invoke-virtual/range {v9 .. v15}, Landroidx/appcompat/app/a0;->a(DDJ)V

    iget v3, v9, Landroidx/appcompat/app/a0;->c:I

    if-ne v3, v8, :cond_92

    const/4 v1, 0x1

    :cond_92
    iget-wide v10, v9, Landroidx/appcompat/app/a0;->b:J

    iget-wide v12, v9, Landroidx/appcompat/app/a0;->a:J

    add-long v21, v14, v5

    invoke-virtual {v4}, Landroid/location/Location;->getLatitude()D

    move-result-wide v17

    invoke-virtual {v4}, Landroid/location/Location;->getLongitude()D

    move-result-wide v19

    move-object/from16 v16, v9

    invoke-virtual/range {v16 .. v22}, Landroidx/appcompat/app/a0;->a(DDJ)V

    iget-wide v3, v9, Landroidx/appcompat/app/a0;->b:J

    const-wide/16 v5, -0x1

    cmp-long v7, v10, v5

    if-eqz v7, :cond_c2

    cmp-long v7, v12, v5

    if-nez v7, :cond_b2

    goto :goto_c2

    :cond_b2
    cmp-long v5, v14, v12

    if-lez v5, :cond_b8

    move-wide v10, v3

    goto :goto_bd

    :cond_b8
    cmp-long v3, v14, v10

    if-lez v3, :cond_bd

    move-wide v10, v12

    :cond_bd
    :goto_bd
    const-wide/32 v3, 0xea60

    add-long/2addr v10, v3

    goto :goto_c7

    :cond_c2
    :goto_c2
    const-wide/32 v3, 0x2932e00

    add-long v10, v14, v3

    :goto_c7
    iput-boolean v1, v2, Landroidx/appcompat/app/b0$a;->a:Z

    iput-wide v10, v2, Landroidx/appcompat/app/b0$a;->b:J

    goto :goto_e5

    :cond_cc
    const-string v2, "TwilightManager"

    const-string v3, "Could not get last known location. This is probably because the app does not have any location permissions. Falling back to hardcoded sunrise/sunset values."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Ljava/util/Calendar;->get(I)I

    move-result v2

    const/4 v3, 0x6

    if-lt v2, v3, :cond_e4

    const/16 v3, 0x16

    if-lt v2, v3, :cond_e5

    :cond_e4
    const/4 v1, 0x1

    :cond_e5
    :goto_e5
    if-eqz v1, :cond_e9

    const/4 v1, 0x2

    return v1

    :cond_e9
    return v8
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$l;->d:Landroidx/appcompat/app/AppCompatDelegateImpl;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroidx/appcompat/app/AppCompatDelegateImpl;->r(ZZ)Z

    return-void
.end method

###### Class androidx.appcompat.app.AppCompatDelegateImpl.m (androidx.appcompat.app.AppCompatDelegateImpl$m)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$m;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "m"
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:Landroid/view/ViewGroup;

.field public f:Landroid/view/View;

.field public g:Landroid/view/View;

.field public h:Landroidx/appcompat/view/menu/h;

.field public i:Landroidx/appcompat/view/menu/f;

.field public j:Ln/c;

.field public k:Z

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:Z

.field public p:Landroid/os/Bundle;

###### Class androidx.appcompat.app.AppCompatDelegateImpl.n (androidx.appcompat.app.AppCompatDelegateImpl$n)
.class public final Landroidx/appcompat/app/AppCompatDelegateImpl$n;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/m$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "n"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/app/AppCompatDelegateImpl;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatDelegateImpl;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$n;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    return-void
.end method


# virtual methods
.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 12

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->k()Landroidx/appcompat/view/menu/h;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, p1, :cond_a

    const/4 v3, 0x1

    goto :goto_b

    :cond_a
    const/4 v3, 0x0

    :goto_b
    if-eqz v3, :cond_e

    move-object p1, v0

    :cond_e
    iget-object v4, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$n;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-object v5, v4, Landroidx/appcompat/app/AppCompatDelegateImpl;->M:[Landroidx/appcompat/app/AppCompatDelegateImpl$m;

    if-eqz v5, :cond_16

    array-length v6, v5

    goto :goto_17

    :cond_16
    const/4 v6, 0x0

    :goto_17
    if-ge v1, v6, :cond_25

    aget-object v7, v5, v1

    if-eqz v7, :cond_22

    iget-object v8, v7, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->h:Landroidx/appcompat/view/menu/h;

    if-ne v8, p1, :cond_22

    goto :goto_26

    :cond_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_25
    const/4 v7, 0x0

    :goto_26
    if-eqz v7, :cond_36

    if-eqz v3, :cond_33

    iget p1, v7, Landroidx/appcompat/app/AppCompatDelegateImpl$m;->a:I

    invoke-virtual {v4, p1, v7, v0}, Landroidx/appcompat/app/AppCompatDelegateImpl;->u(ILandroidx/appcompat/app/AppCompatDelegateImpl$m;Landroidx/appcompat/view/menu/h;)V

    invoke-virtual {v4, v7, v2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    return-void

    :cond_33
    invoke-virtual {v4, v7, p2}, Landroidx/appcompat/app/AppCompatDelegateImpl;->w(Landroidx/appcompat/app/AppCompatDelegateImpl$m;Z)V

    :cond_36
    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/h;)Z
    .registers 4

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->k()Landroidx/appcompat/view/menu/h;

    move-result-object v0

    if-ne p1, v0, :cond_1d

    iget-object v0, p0, Landroidx/appcompat/app/AppCompatDelegateImpl$n;->a:Landroidx/appcompat/app/AppCompatDelegateImpl;

    iget-boolean v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->G:Z

    if-eqz v1, :cond_1d

    iget-object v1, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->l:Landroid/view/Window;

    invoke-virtual {v1}, Landroid/view/Window;->getCallback()Landroid/view/Window$Callback;

    move-result-object v1

    if-eqz v1, :cond_1d

    iget-boolean v0, v0, Landroidx/appcompat/app/AppCompatDelegateImpl;->R:Z

    if-nez v0, :cond_1d

    const/16 v0, 0x6c

    invoke-interface {v1, v0, p1}, Landroid/view/Window$Callback;->onMenuOpened(ILandroid/view/Menu;)Z

    :cond_1d
    const/4 p1, 0x1

    return p1
.end method
