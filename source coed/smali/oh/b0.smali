###### Class oh.b0 (oh.b0)
.class public final Loh/b0;
.super Lsh/d;


# instance fields
.field public final e:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Ljava/lang/String;

.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public h:Landroid/widget/ListView;


# direct methods
.method public constructor <init>(Lpc/a;Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0xb

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Loh/b0;->e:Lpc/a;

    iput-object p2, p0, Loh/b0;->f:Ljava/lang/String;

    iput-object p3, p0, Loh/b0;->g:Ljava/util/List;

    return-void
.end method

.method public static final o(Loh/b0;Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    instance-of p0, p1, Lng/c;

    if-eqz p0, :cond_1a

    check-cast p1, Lng/c;

    invoke-virtual {p1}, Lng/c;->p()Lah/r;

    move-result-object p0

    iget-object p0, p0, Lah/r;->g:Ljava/lang/String;

    if-nez p0, :cond_11

    iget-object p0, p1, Lng/c;->b:Ljava/lang/String;

    return-object p0

    :cond_11
    iget-object p1, p1, Lng/c;->b:Ljava/lang/String;

    const-string v0, " / "

    invoke-static {p0, v0, p1}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    instance-of p0, p1, Lng/e;

    if-eqz p0, :cond_47

    sget-object p0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->h()Z

    move-result p0

    if-eqz p0, :cond_42

    check-cast p1, Lng/e;

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p0

    iget p1, p1, Lng/e;->m:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Log/a0;->d(IZ)Log/a0$a;

    move-result-object p1

    if-eqz p1, :cond_38

    iget-object p1, p1, Log/a0$a;->d:Ljava/lang/String;

    goto :goto_39

    :cond_38
    const/4 p1, 0x0

    :goto_39
    const-string v0, " ("

    const-string v1, ")"

    invoke-static {p0, v0, p1, v1}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_42
    check-cast p1, Lng/e;

    iget-object p0, p1, Lng/e;->c:Ljava/lang/String;

    return-object p0

    :cond_47
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d0113

    return v0
.end method

.method public final i()V
    .registers 2

    iget-object v0, p0, Loh/b0;->e:Lpc/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_7
    return-void
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 2
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    const/4 p0, 0x0

    throw p0
.end method

.method public final p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Loh/b0;

    new-instance v1, Lah/x0;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0, p1}, Lah/x0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v0, v1, p2, p3}, Loh/b0;-><init>(Lpc/a;Ljava/lang/String;Ljava/util/List;)V

    invoke-super {v0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    iget-object p2, v0, Lsh/d;->b:Lsh/w4;

    const/4 p3, 0x0

    if-eqz p2, :cond_14

    goto :goto_15

    :cond_14
    move-object p2, p3

    :goto_15
    const v1, 0x7f0a0be6

    invoke-virtual {p2, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, v0, Loh/b0;->h:Landroid/widget/ListView;

    new-instance p2, Loh/b0$a;

    invoke-direct {p2, v0, p1}, Loh/b0$a;-><init>(Loh/b0;Landroid/app/Activity;)V

    iget-object v1, v0, Loh/b0;->h:Landroid/widget/ListView;

    if-nez v1, :cond_2a

    move-object v1, p3

    :cond_2a
    invoke-virtual {v1, p2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v1, v0, Loh/b0;->h:Landroid/widget/ListView;

    if-nez v1, :cond_32

    move-object v1, p3

    :cond_32
    new-instance v2, Loh/z;

    invoke-direct {v2, p2, p1}, Loh/z;-><init>(Loh/b0$a;Landroid/app/Activity;)V

    invoke-virtual {v1, v2}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object p1, v0, Loh/b0;->h:Landroid/widget/ListView;

    if-nez p1, :cond_3f

    move-object p1, p3

    :cond_3f
    new-instance v1, Loh/a0;

    invoke-direct {v1, v0}, Loh/a0;-><init>(Loh/b0;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object p1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object p1, p3

    :goto_4d
    const v1, 0x7f0a05f2

    invoke-virtual {p1, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, v0, Loh/b0;->f:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, v0, Loh/b0;->g:Ljava/util/List;

    if-eqz p1, :cond_72

    check-cast p1, Ljava/util/Collection;

    invoke-virtual {p2, p1}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_72

    iget-object p1, v0, Loh/b0;->h:Landroid/widget/ListView;

    if-nez p1, :cond_6f

    move-object p1, p3

    :cond_6f
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    :cond_72
    iget-object p1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_77

    goto :goto_78

    :cond_77
    move-object p1, p3

    :goto_78
    const p2, 0x7f0a0be4

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    sget-boolean p2, Lvh/m1;->a:Z

    const/4 p2, 0x1

    new-array v1, p2, [Landroid/view/View;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v1}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v1, Lcom/google/android/material/textfield/a;

    invoke-direct {v1, v0, p2}, Lcom/google/android/material/textfield/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, v0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_97

    move-object p3, p1

    :cond_97
    invoke-virtual {p3}, Lsh/w4;->show()V

    return-void
.end method

.method public final q(Landroid/app/Activity;)V
    .registers 7

    new-instance v0, Loh/w;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Loh/w;-><init>(Loh/b0;Landroid/app/Activity;I)V

    sget-object v2, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v2, v1}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_3b

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v2

    if-eqz v2, :cond_3b

    const/4 v2, 0x2

    invoke-static {v2}, Lah/x3;->c(I)Z

    move-result v3

    if-eqz v3, :cond_3b

    sget-boolean v3, Lvh/m1;->a:Z

    const v3, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {p1, v3, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v3, Lng/a;

    invoke-direct {v3, v0, v1}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {p1, v2, v1, v3}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_3b
    invoke-virtual {v0}, Loh/w;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class oh.b0.a (oh.b0$a)
.class public final Loh/b0$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Loh/b0$a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Loh/b0;


# direct methods
.method public constructor <init>(Loh/b0;Landroid/app/Activity;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Loh/b0$a;->a:Loh/b0;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    const v0, 0x7f0a11a1

    const/4 v1, 0x0

    if-nez p2, :cond_28

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v2, 0x7f0d0112

    invoke-virtual {p2, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    new-instance p3, Loh/b0$a$a;

    invoke-direct {p3, p2}, Loh/b0$a$a;-><init>(Landroid/view/View;)V

    sget-boolean v2, Lvh/m1;->a:Z

    const/4 v2, 0x1

    new-array v2, v2, [Landroid/view/View;

    aput-object p2, v2, v1

    invoke-static {v2}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {p2, v0, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_2e

    :cond_28
    invoke-virtual {p2, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Loh/b0$a$a;

    :goto_2e
    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const v0, 0x7f0a11a4

    invoke-virtual {p2, v0, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    instance-of v0, p1, Lng/e;

    if-eqz v0, :cond_4a

    iget-object v0, p3, Loh/b0$a$a;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p3, Loh/b0$a$a;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-object v1, p1

    check-cast v1, Lng/e;

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->c(Lng/e;)V

    goto :goto_55

    :cond_4a
    instance-of v0, p1, Lng/c;

    if-eqz v0, :cond_55

    iget-object v0, p3, Loh/b0$a$a;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_55
    :goto_55
    iget-object p3, p3, Loh/b0$a$a;->b:Landroid/widget/TextView;

    iget-object v0, p0, Loh/b0$a;->a:Loh/b0;

    invoke-static {v0, p1}, Loh/b0;->o(Loh/b0;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

###### Class oh.b0.a.C0297a (oh.b0$a$a)
.class public final Loh/b0$a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a0a84

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Loh/b0$a$a;->a:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a121a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/b0$a$a;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.a0 (oh.a0)
.class public final synthetic Loh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Loh/b0;


# direct methods
.method public synthetic constructor <init>(Loh/b0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/a0;->a:Loh/b0;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 8

    sget-object p1, Lkg/g3;->p1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_92

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_92

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_92

    const/16 p1, 0x15

    iget-object p3, p0, Loh/a0;->a:Loh/b0;

    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq p2, p1, :cond_62

    const/16 p1, 0x16

    if-eq p2, p1, :cond_23

    goto :goto_92

    :cond_23
    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, p3, Loh/b0;->h:Landroid/widget/ListView;

    if-nez p1, :cond_2a

    goto :goto_2b

    :cond_2a
    move-object v3, p1

    :goto_2b
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result p1

    if-ne p1, v2, :cond_4e

    invoke-virtual {v3}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p1

    check-cast p1, Landroid/widget/ListAdapter;

    invoke-interface {p1}, Landroid/widget/Adapter;->getCount()I

    move-result p1

    sub-int/2addr p1, v0

    invoke-virtual {v3}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p2

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    add-int/2addr p3, p2

    sub-int/2addr p3, v0

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Lvh/m1;->x(Landroid/widget/ListView;I)V

    return v0

    :cond_4e
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object p2

    check-cast p2, Landroid/widget/ListAdapter;

    invoke-interface {p2}, Landroid/widget/Adapter;->getCount()I

    move-result p2

    sub-int/2addr p2, v0

    add-int/2addr p1, v0

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Lvh/m1;->x(Landroid/widget/ListView;I)V

    return v0

    :cond_62
    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, p3, Loh/b0;->h:Landroid/widget/ListView;

    if-nez p1, :cond_69

    goto :goto_6a

    :cond_69
    move-object v3, p1

    :goto_6a
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result p1

    invoke-virtual {v3}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result p2

    if-eq p1, v2, :cond_80

    if-eq p2, v2, :cond_80

    sub-int/2addr p2, p1

    sub-int/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v3, p1}, Lvh/m1;->x(Landroid/widget/ListView;I)V

    return v0

    :cond_80
    invoke-virtual {v3}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p1

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    sub-int/2addr p1, p2

    add-int/2addr p1, v0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v3, p1}, Lvh/m1;->x(Landroid/widget/ListView;I)V

    return v0

    :cond_92
    :goto_92
    return v1
.end method

###### Class oh.z (oh.z)
.class public final synthetic Loh/z;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Loh/b0$a;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Loh/b0$a;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/z;->a:Loh/b0$a;

    iput-object p2, p0, Loh/z;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 12

    iget-object p1, p0, Loh/z;->a:Loh/b0$a;

    invoke-virtual {p1, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    instance-of p2, p1, Lng/c;

    iget-object v1, p0, Loh/z;->b:Landroid/app/Activity;

    if-eqz p2, :cond_15

    check-cast p1, Lng/c;

    const/4 p2, 0x0

    const/16 p3, 0xc

    invoke-static {p1, v1, p2, p3}, Loh/u;->c(Lng/c;Landroid/app/Activity;Lpc/a;I)V

    return-void

    :cond_15
    instance-of p2, p1, Lng/e;

    if-eqz p2, :cond_24

    move-object v0, p1

    check-cast v0, Lng/e;

    const/4 v4, 0x0

    const/16 v5, 0x1c

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    :cond_24
    return-void
.end method
