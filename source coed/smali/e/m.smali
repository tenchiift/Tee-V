###### Class e.m (e.m)
.class public final Le/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/lifecycle/p;


# static fields
.field public static final b:Lcc/n;


# instance fields
.field public final a:Landroidx/activity/ComponentActivity;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcc/n;

    sget-object v1, Le/m$b;->a:Le/m$b;

    invoke-direct {v0, v1}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v0, Le/m;->b:Lcc/n;

    return-void
.end method

.method public constructor <init>(Landroidx/activity/ComponentActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le/m;->a:Landroidx/activity/ComponentActivity;

    return-void
.end method


# virtual methods
.method public final onStateChanged(Landroidx/lifecycle/r;Landroidx/lifecycle/k$a;)V
    .registers 5

    sget-object p1, Landroidx/lifecycle/k$a;->ON_DESTROY:Landroidx/lifecycle/k$a;

    if-eq p2, p1, :cond_5

    goto :goto_39

    :cond_5
    iget-object p1, p0, Le/m;->a:Landroidx/activity/ComponentActivity;

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    sget-object p2, Le/m;->b:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Le/m$a;

    invoke-virtual {p2, p1}, Le/m$a;->b(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1e

    goto :goto_39

    :cond_1e
    monitor-enter v0

    :try_start_1f
    invoke-virtual {p2, p1}, Le/m$a;->c(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;

    move-result-object v1
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_3a

    if-nez v1, :cond_27

    monitor-exit v0

    return-void

    :cond_27
    :try_start_27
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1
    :try_end_2b
    .catchall {:try_start_27 .. :try_end_2b} :catchall_3a

    if-eqz v1, :cond_2f

    monitor-exit v0

    return-void

    :cond_2f
    :try_start_2f
    invoke-virtual {p2, p1}, Le/m$a;->a(Landroid/view/inputmethod/InputMethodManager;)Z

    move-result p2
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_3a

    monitor-exit v0

    if-eqz p2, :cond_39

    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodManager;->isActive()Z

    :cond_39
    :goto_39
    return-void

    :catchall_3a
    move-exception p1

    monitor-exit v0

    throw p1
.end method

###### Class e.m.a (e.m$a)
.class public abstract Le/m$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a(Landroid/view/inputmethod/InputMethodManager;)Z
.end method

.method public abstract b(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;
.end method

.method public abstract c(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;
.end method

###### Class e.m.b (e.m$b)
.class public final Le/m$b;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Le/m$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Le/m$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Le/m$b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Le/m$b;->a:Le/m$b;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    :try_start_0
    const-class v0, Landroid/view/inputmethod/InputMethodManager;

    const-string v1, "mServedView"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v3, "mNextServedView"

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v4, "mH"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    new-instance v2, Le/m$d;

    invoke-direct {v2, v0, v1, v3}, Le/m$d;-><init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V
    :try_end_23
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_23} :catch_24

    return-object v2

    :catch_24
    sget-object v0, Le/m$c;->a:Le/m$c;

    return-object v0
.end method

###### Class e.m.c (e.m$c)
.class public final Le/m$c;
.super Le/m$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# static fields
.field public static final a:Le/m$c;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Le/m$c;

    invoke-direct {v0}, Le/m$a;-><init>()V

    sput-object v0, Le/m$c;->a:Le/m$c;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/inputmethod/InputMethodManager;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public final c(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

###### Class e.m.d (e.m$d)
.class public final Le/m$d;
.super Le/m$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Ljava/lang/reflect/Field;

.field public final b:Ljava/lang/reflect/Field;

.field public final c:Ljava/lang/reflect/Field;


# direct methods
.method public constructor <init>(Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;Ljava/lang/reflect/Field;)V
    .registers 4

    invoke-direct {p0}, Le/m$a;-><init>()V

    iput-object p1, p0, Le/m$d;->a:Ljava/lang/reflect/Field;

    iput-object p2, p0, Le/m$d;->b:Ljava/lang/reflect/Field;

    iput-object p3, p0, Le/m$d;->c:Ljava/lang/reflect/Field;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/inputmethod/InputMethodManager;)Z
    .registers 4

    :try_start_0
    iget-object v0, p0, Le/m$d;->c:Ljava/lang/reflect/Field;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_6} :catch_8

    const/4 p1, 0x1

    return p1

    :catch_8
    const/4 p1, 0x0

    return p1
.end method

.method public final b(Landroid/view/inputmethod/InputMethodManager;)Ljava/lang/Object;
    .registers 3

    :try_start_0
    iget-object v0, p0, Le/m$d;->a:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_6
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p1

    :catch_7
    const/4 p1, 0x0

    return-object p1
.end method

.method public final c(Landroid/view/inputmethod/InputMethodManager;)Landroid/view/View;
    .registers 3

    :try_start_0
    iget-object v0, p0, Le/m$d;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;
    :try_end_8
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    const/4 p1, 0x0

    return-object p1
.end method
