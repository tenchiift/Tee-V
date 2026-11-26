###### Class g1.a (g1.a)
.class public final Lg1/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lg1/a$a;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lg1/a$a;

    invoke-direct {v0, p1}, Lg1/a$a;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Lg1/a;->a:Lg1/a$a;

    return-void
.end method

###### Class g1.a.C0230a (g1.a$a)
.class public final Lg1/a$a;
.super Lg1/a$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/widget/EditText;

.field public final b:Lg1/g;


# direct methods
.method public constructor <init>(Landroid/widget/EditText;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/a$a;->a:Landroid/widget/EditText;

    new-instance v0, Lg1/g;

    invoke-direct {v0, p1}, Lg1/g;-><init>(Landroid/widget/EditText;)V

    iput-object v0, p0, Lg1/a$a;->b:Lg1/g;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    sget-object v0, Lg1/b;->b:Lg1/b;

    if-nez v0, :cond_37

    sget-object v0, Lg1/b;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_16
    sget-object v1, Lg1/b;->b:Lg1/b;

    if-nez v1, :cond_33

    new-instance v1, Lg1/b;

    invoke-direct {v1}, Landroid/text/Editable$Factory;-><init>()V
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_31

    :try_start_1f
    const-string v2, "android.text.DynamicLayout$ChangeWatcher"

    const-class v3, Lg1/b;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v2

    sput-object v2, Lg1/b;->c:Ljava/lang/Class;
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_2e

    :catchall_2e
    :try_start_2e
    sput-object v1, Lg1/b;->b:Lg1/b;

    goto :goto_33

    :catchall_31
    move-exception p1

    goto :goto_35

    :cond_33
    :goto_33
    monitor-exit v0

    goto :goto_37

    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_2e .. :try_end_36} :catchall_31

    throw p1

    :cond_37
    :goto_37
    sget-object v0, Lg1/b;->b:Lg1/b;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEditableFactory(Landroid/text/Editable$Factory;)V

    return-void
.end method

###### Class g1.a.b (g1.a$b)
.class public Lg1/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation
