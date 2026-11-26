###### Class j1.i (j1.i)
.class public final Lj1/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/LayoutInflater$Factory2;


# instance fields
.field public final a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/i;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 15

    const-class v0, Landroidx/fragment/app/FragmentContainerView;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lj1/i;->a:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_14

    new-instance p1, Landroidx/fragment/app/FragmentContainerView;

    invoke-direct {p1, p3, p4, v1}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Landroidx/fragment/app/FragmentManager;)V

    return-object p1

    :cond_14
    const-string v0, "fragment"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_1f

    goto/16 :goto_1d1

    :cond_1f
    const-string p2, "class"

    invoke-interface {p4, v0, p2}, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    sget-object v2, Li1/a;->a:[I

    invoke-virtual {p3, p4, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v2

    const/4 v3, 0x0

    if-nez p2, :cond_32

    invoke-virtual {v2, v3}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    :cond_32
    const/4 v4, 0x1

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v6

    const/4 v7, 0x2

    invoke-virtual {v2, v7}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    if-eqz p2, :cond_1d1

    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    :try_start_46
    invoke-static {v2, p2}, Landroidx/fragment/app/e;->b(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-class v9, Landroidx/fragment/app/c;

    invoke-virtual {v9, v2}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2
    :try_end_50
    .catch Ljava/lang/ClassNotFoundException; {:try_start_46 .. :try_end_50} :catch_51

    goto :goto_53

    :catch_51
    nop

    const/4 v2, 0x0

    :goto_53
    if-nez v2, :cond_57

    goto/16 :goto_1d1

    :cond_57
    if-eqz p1, :cond_5d

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v3

    :cond_5d
    if-ne v3, v5, :cond_82

    if-ne v6, v5, :cond_82

    if-eqz v8, :cond_64

    goto :goto_82

    :cond_64
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ": Must specify unique android:id, android:tag, or have a parent with an id for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_82
    :goto_82
    if-eq v6, v5, :cond_89

    invoke-virtual {v1, v6}, Landroidx/fragment/app/FragmentManager;->D(I)Landroidx/fragment/app/c;

    move-result-object v2

    goto :goto_8a

    :cond_89
    move-object v2, v0

    :goto_8a
    if-nez v2, :cond_92

    if-eqz v8, :cond_92

    invoke-virtual {v1, v8}, Landroidx/fragment/app/FragmentManager;->E(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v2

    :cond_92
    if-nez v2, :cond_9a

    if-eq v3, v5, :cond_9a

    invoke-virtual {v1, v3}, Landroidx/fragment/app/FragmentManager;->D(I)Landroidx/fragment/app/c;

    move-result-object v2

    :cond_9a
    const-string v5, "Fragment "

    const-string v9, "FragmentManager"

    if-nez v2, :cond_f3

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->I()Landroidx/fragment/app/e;

    move-result-object p4

    invoke-virtual {p3}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    invoke-virtual {p4, p2}, Landroidx/fragment/app/e;->a(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v2

    iput-boolean v4, v2, Landroidx/fragment/app/c;->n:Z

    if-eqz v6, :cond_b1

    move p3, v6

    goto :goto_b2

    :cond_b1
    move p3, v3

    :goto_b2
    iput p3, v2, Landroidx/fragment/app/c;->x:I

    iput v3, v2, Landroidx/fragment/app/c;->y:I

    iput-object v8, v2, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    iput-boolean v4, v2, Landroidx/fragment/app/c;->o:Z

    iput-object v1, v2, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object p3, v1, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iput-object p3, v2, Landroidx/fragment/app/c;->u:Lj1/h;

    iget-object p4, p3, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    iput-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    if-nez p3, :cond_c7

    goto :goto_c9

    :cond_c7
    iget-object v0, p3, Lj1/h;->a:Landroidx/fragment/app/FragmentActivity;

    :goto_c9
    if-eqz v0, :cond_cd

    iput-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    :cond_cd
    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->a(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object p3

    invoke-static {v7}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p4

    if-eqz p4, :cond_133

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has been inflated via the <fragment> tag: id=0x"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v9, p4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_133

    :cond_f3
    iget-boolean p3, v2, Landroidx/fragment/app/c;->o:Z

    if-nez p3, :cond_193

    iput-boolean v4, v2, Landroidx/fragment/app/c;->o:Z

    iput-object v1, v2, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object p3, v1, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iput-object p3, v2, Landroidx/fragment/app/c;->u:Lj1/h;

    iget-object p4, p3, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    iput-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    if-nez p3, :cond_106

    goto :goto_108

    :cond_106
    iget-object v0, p3, Lj1/h;->a:Landroidx/fragment/app/FragmentActivity;

    :goto_108
    if-eqz v0, :cond_10c

    iput-boolean v4, v2, Landroidx/fragment/app/c;->E:Z

    :cond_10c
    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object p3

    invoke-static {v7}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p4

    if-eqz p4, :cond_133

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Retained Fragment "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " has been re-attached via the <fragment> tag: id=0x"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {v9, p4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_133
    :goto_133
    check-cast p1, Landroid/view/ViewGroup;

    sget-object p4, Lk1/b;->a:Lk1/b$a;

    new-instance p4, Lk1/c;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Attempting to use <fragment> tag to add fragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " to container "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p4, v2, v0}, Lk1/e;-><init>(Landroidx/fragment/app/c;Ljava/lang/String;)V

    invoke-static {p4}, Lk1/b;->b(Lk1/e;)V

    invoke-static {v2}, Lk1/b;->a(Landroidx/fragment/app/c;)Lk1/b$a;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v2, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    invoke-virtual {p3}, Landroidx/fragment/app/f;->k()V

    invoke-virtual {p3}, Landroidx/fragment/app/f;->j()V

    iget-object p1, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz p1, :cond_187

    if-eqz v6, :cond_16d

    invoke-virtual {p1, v6}, Landroid/view/View;->setId(I)V

    :cond_16d
    iget-object p1, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_17a

    iget-object p1, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {p1, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_17a
    iget-object p1, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    new-instance p2, Lj1/i$a;

    invoke-direct {p2, p0, p3}, Lj1/i$a;-><init>(Lj1/i;Landroidx/fragment/app/f;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    iget-object p1, v2, Landroidx/fragment/app/c;->G:Landroid/view/View;

    return-object p1

    :cond_187
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p3, " did not create a view."

    invoke-static {v5, p2, p3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_193
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {p4}, Landroid/util/AttributeSet;->getPositionDescription()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ": Duplicate id 0x"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", tag "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, ", or parent id 0x"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, " with another fragment for "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1d1
    :goto_1d1
    return-object v0
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1, p2, p3}, Lj1/i;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

###### Class j1.i.a (j1.i$a)
.class public final Lj1/i$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/f;

.field public final synthetic b:Lj1/i;


# direct methods
.method public constructor <init>(Lj1/i;Landroidx/fragment/app/f;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/i$a;->b:Lj1/i;

    iput-object p2, p0, Lj1/i$a;->a:Landroidx/fragment/app/f;

    return-void
.end method


# virtual methods
.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 6

    iget-object p1, p0, Lj1/i$a;->a:Landroidx/fragment/app/f;

    iget-object v0, p1, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    invoke-virtual {p1}, Landroidx/fragment/app/f;->k()V

    iget-object p1, v0, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lj1/i$a;->b:Lj1/i;

    iget-object v0, v0, Lj1/i;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v0

    const v1, 0x7f0a10ee

    invoke-virtual {p1, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Landroidx/fragment/app/h;

    if-eqz v3, :cond_25

    check-cast v2, Landroidx/fragment/app/h;

    goto :goto_32

    :cond_25
    check-cast v0, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Landroidx/fragment/app/b;

    invoke-direct {v2, p1}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {p1, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_32
    invoke-virtual {v2}, Landroidx/fragment/app/h;->h()V

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method
