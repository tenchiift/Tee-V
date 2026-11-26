###### Class studio.scillarium.ottnavigator.ui.LauncherButtons (studio.scillarium.ottnavigator.ui.LauncherButtons)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons;
.super Ljava/lang/Object;


# static fields
.field public static final f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

.field public static final g:Lcc/n;


# instance fields
.field public final a:Landroidx/fragment/app/FragmentActivity;

.field public final b:Lstudio/scillarium/ottnavigator/c;

.field public final c:Landroid/widget/GridLayout;

.field public final d:Landroid/widget/LinearLayout;

.field public e:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-wide v0, 0x661d00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    new-instance v0, Lah/z;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Lah/z;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->g:Lcc/n;

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Lstudio/scillarium/ottnavigator/c;Landroid/widget/GridLayout;Landroid/widget/LinearLayout;)V
    .registers 8

    const-wide v0, 0x655400000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x655800000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x656100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x656600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b:Lstudio/scillarium/ottnavigator/c;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->c:Landroid/widget/GridLayout;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->d:Landroid/widget/LinearLayout;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 19

    move-object/from16 v0, p0

    sget-object v1, Lkg/f3;->u:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    sget-boolean v2, Lvh/m1;->a:Z

    iget-object v2, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v2}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_16

    :cond_14
    const/4 v3, 0x0

    goto :goto_19

    :cond_16
    if-ne v1, v5, :cond_14

    const/4 v3, 0x1

    :goto_19
    invoke-static {v2}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v6

    if-eqz v6, :cond_21

    :cond_1f
    const/4 v6, 0x0

    goto :goto_24

    :cond_21
    if-nez v1, :cond_1f

    const/4 v6, 0x1

    :goto_24
    iget-object v7, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->c:Landroid/widget/GridLayout;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->removeAllViews()V

    if-lez v1, :cond_2f

    invoke-virtual {v7, v1}, Landroid/widget/GridLayout;->setColumnCount(I)V

    goto :goto_32

    :cond_2f
    invoke-virtual {v7, v5}, Landroid/widget/GridLayout;->setRowCount(I)V

    :goto_32
    iget-object v1, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->d:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    sget-object v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->f:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;->b()Ljava/util/ArrayList;

    move-result-object v8

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_54
    if-ge v12, v10, :cond_77

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v14, v11, 0x1

    if-ltz v11, :cond_72

    check-cast v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v13, v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v15, Lcc/j;

    invoke-direct {v15, v13, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v11, v14

    goto :goto_54

    :cond_72
    invoke-static {}, Ldc/l;->N()V

    const/4 v1, 0x0

    throw v1

    :cond_77
    invoke-static {v8}, Ldc/b0;->n(Ljava/lang/Iterable;)Ljava/util/Map;

    move-result-object v8

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v10

    invoke-static {v10}, Ldc/a0;->c(I)I

    move-result v10

    const/16 v11, 0x10

    if-ge v10, v11, :cond_89

    const/16 v10, 0x10

    :cond_89
    new-instance v11, Ljava/util/LinkedHashMap;

    invoke-direct {v11, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v12, 0x0

    :goto_93
    if-ge v12, v10, :cond_a9

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v14, v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    iget-boolean v13, v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->h:Z

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v13

    invoke-interface {v11, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_93

    :cond_a9
    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v12, Ljava/util/LinkedHashMap;

    invoke-direct {v12}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v13, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v13

    sget-object v14, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v13, :cond_109

    sget-object v13, Lkg/f3;->Q:Lcg/z;

    invoke-virtual {v13}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_109

    move/from16 v16, v6

    const-wide v5, 0x657100000000L

    invoke-static {v5, v6, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x6

    invoke-static {v13, v5, v4, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t$a;->a(Ljava/lang/String;)Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    move-result-object v6

    iget-object v13, v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->a:Ljava/lang/String;

    iget-object v4, v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    if-eqz v4, :cond_100

    invoke-interface {v10, v13, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_100
    iget-object v4, v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    if-eqz v4, :cond_107

    invoke-interface {v12, v13, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_107
    const/4 v4, 0x0

    goto :goto_e7

    :cond_109
    move/from16 v16, v6

    :cond_10b
    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_120

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v15, 0x1

    if-le v4, v15, :cond_120

    new-instance v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;

    invoke-direct {v4, v10, v8}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;-><init>(Ljava/util/LinkedHashMap;Ljava/util/Map;)V

    invoke-static {v9, v4}, Ldc/p;->S(Ljava/util/List;Ljava/util/Comparator;)V

    :cond_120
    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v9}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_12e
    if-ge v6, v5, :cond_216

    invoke-virtual {v9, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v6, v6, 0x1

    check-cast v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    sget-object v10, Lkg/g3;->X0:Lkg/g3;

    const/4 v15, 0x1

    invoke-virtual {v10, v15}, Lkg/g3;->l(Z)Z

    move-result v10

    if-eqz v3, :cond_143

    :goto_141
    const/4 v10, 0x1

    goto :goto_16c

    :cond_143
    if-eqz v16, :cond_147

    const/4 v10, 0x0

    goto :goto_16c

    :cond_147
    if-nez v10, :cond_14a

    goto :goto_141

    :cond_14a
    iget-object v10, v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_15d

    invoke-virtual {v12, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    sget-object v13, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v10, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    goto :goto_16c

    :cond_15d
    invoke-virtual {v11, v10}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    if-eqz v10, :cond_16a

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    goto :goto_16c

    :cond_16a
    iget-boolean v10, v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->h:Z

    :goto_16c
    sget-object v13, Lkg/a;->i:Lkg/a$a;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v13, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    if-eqz v10, :cond_177

    move-object v15, v7

    goto :goto_178

    :cond_177
    move-object v15, v1

    :goto_178
    if-eqz v3, :cond_17e

    const v10, 0x7f0d0104

    goto :goto_199

    :cond_17e
    if-eqz v16, :cond_184

    const v10, 0x7f0d0103

    goto :goto_199

    :cond_184
    if-eqz v10, :cond_196

    sget-boolean v10, Lvh/m1;->a:Z

    invoke-static {v2}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v10

    if-eqz v10, :cond_192

    const v10, 0x7f0d0105

    goto :goto_199

    :cond_192
    const v10, 0x7f0d0101

    goto :goto_199

    :cond_196
    const v10, 0x7f0d0102

    :goto_199
    invoke-direct {v13, v2, v15, v10}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;-><init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/ViewGroup;I)V

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v10

    iget-object v15, v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->c:Lpc/a;

    invoke-interface {v15}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v10, v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->d:Lpc/a;

    invoke-interface {v10}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v10

    instance-of v15, v10, Ljava/lang/Integer;

    if-eqz v15, :cond_1c3

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v15

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v15, v10}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    goto :goto_1d2

    :cond_1c3
    instance-of v15, v10, Lgg/a;

    if-eqz v15, :cond_1d2

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v15

    check-cast v10, Lgg/a;

    iget v10, v10, Lgg/a;->a:I

    invoke-virtual {v15, v10}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d(I)V

    :cond_1d2
    :goto_1d2
    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v10

    new-instance v15, Llh/g;

    invoke-direct {v15, v0, v13, v8}, Llh/g;-><init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;)V

    invoke-virtual {v10, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v10

    new-instance v15, Llh/h;

    invoke-direct {v15, v0, v8}, Llh/h;-><init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;)V

    invoke-virtual {v10, v15}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v10, Lkotlin/jvm/internal/a0;

    invoke-direct {v10}, Lkotlin/jvm/internal/a0;-><init>()V

    move-object/from16 v17, v1

    move-object v15, v2

    const-wide v1, 0x657300000000L

    invoke-static {v1, v2, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v10, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {v13}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getHolder()Landroid/view/View;

    move-result-object v1

    new-instance v2, Llh/i;

    invoke-direct {v2, v8, v0, v10}, Llh/i;-><init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lkotlin/jvm/internal/a0;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    new-instance v1, Lcc/j;

    invoke-direct {v1, v13, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v15

    move-object/from16 v1, v17

    goto/16 :goto_12e

    :cond_216
    iput-object v4, v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    return-void
.end method

.method public final b()V
    .registers 11

    const-wide v0, 0x657700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v2, "profiles"

    const/4 v3, 0x0

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->b:Ljava/lang/Object;

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v4, v4, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-static {v4, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    goto :goto_30

    :cond_2f
    move-object v1, v3

    :goto_30
    check-cast v1, Lcc/j;

    if-eqz v1, :cond_11d

    iget-object v0, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v4, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->g:Lpc/l;

    invoke-interface {v4, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_51

    const/4 v5, 0x1

    goto :goto_52

    :cond_51
    const/4 v5, 0x0

    :goto_52
    if-eq v4, v5, :cond_e5

    if-eqz v4, :cond_d9

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_66
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_84

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcc/j;

    iget-object v9, v9, Lcc/j;->b:Ljava/lang/Object;

    check-cast v9, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v9, v9, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-static {v9, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_80

    goto :goto_84

    :cond_80
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_66

    :cond_84
    :goto_84
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8b

    goto :goto_bf

    :cond_8b
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v5, 0x0

    :cond_90
    :goto_90
    if-ge v5, v2, :cond_bf

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v5, v5, 0x1

    check-cast v8, Lcc/j;

    iget-object v9, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v9, Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-nez v9, :cond_90

    iget-object v8, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    invoke-virtual {v8}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v8

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_90

    add-int/lit8 v6, v6, 0x1

    if-ltz v6, :cond_bb

    goto :goto_90

    :cond_bb
    invoke-static {}, Ldc/l;->M()V

    throw v3

    :cond_bf
    :goto_bf
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-lt v6, v2, :cond_d1

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_e5

    :cond_d1
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v0, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    goto :goto_e5

    :cond_d9
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_e5
    :goto_e5
    if-eqz v4, :cond_11d

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getTitle()Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->c:Lpc/a;

    invoke-interface {v3}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->d:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Ljava/lang/Integer;

    if-eqz v2, :cond_10e

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->a(I)V

    return-void

    :cond_10e
    instance-of v2, v1, Lgg/a;

    if-eqz v2, :cond_11d

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    move-result-object v0

    check-cast v1, Lgg/a;

    iget v1, v1, Lgg/a;->a:I

    invoke-virtual {v0, v1}, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;->d(I)V

    :cond_11d
    return-void
.end method

.method public final c()V
    .registers 8

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->e:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcc/j;

    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v4

    new-instance v5, Lt0/l0;

    invoke-direct {v5, v4}, Lt0/l0;-><init>(Landroid/view/ViewGroup;)V

    new-instance v4, Lkg/b2;

    const/16 v6, 0x18

    invoke-direct {v4, v6}, Lkg/b2;-><init>(I)V

    invoke-static {v5, v4}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v4

    invoke-static {v4, v3}, Lwc/q;->z(Lwc/h;Ljava/lang/Object;)Z

    move-result v4

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->g:Lpc/l;

    invoke-interface {v2, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v5, 0x0

    if-eq v4, v2, :cond_b7

    if-eqz v4, :cond_56

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_56
    if-eqz v2, :cond_d

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-eqz v2, :cond_6c

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_6d

    :cond_6c
    const/4 v2, 0x0

    :goto_6d
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-lt v2, v4, :cond_7f

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_98

    :cond_7f
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-eqz v4, :cond_94

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_95

    :cond_94
    const/4 v4, 0x0

    :goto_95
    invoke-virtual {v2, v3, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :goto_98
    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_ac

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_ac
    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    :cond_b7
    if-eqz v2, :cond_d

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->getContainer$tv_release()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_cd

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_cd
    add-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_d

    :cond_d8
    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.LauncherView (studio.scillarium.ottnavigator.ui.LauncherButtons$LauncherView)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;
.super Landroid/widget/FrameLayout;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lstudio/scillarium/ottnavigator/ui/LauncherButtons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LauncherView"
.end annotation


# instance fields
.field public final a:Landroid/view/ViewGroup;

.field public final b:Landroid/view/View;

.field public final c:Landroid/widget/ImageView;

.field public final d:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

.field public final e:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentActivity;Landroid/view/ViewGroup;I)V
    .registers 9

    const-wide v0, 0x699e00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x69a600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->a:Landroid/view/ViewGroup;

    invoke-static {p1, p3, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    invoke-virtual {p2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    const p3, 0x7f0a0ae9

    invoke-virtual {p0, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const-wide v0, 0x69b000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->b:Landroid/view/View;

    const v0, 0x7f0a0aeb

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-wide v3, 0x69c200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a0aea

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-wide v3, 0x69d400000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->d:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    const v0, 0x7f0a0afe

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-wide v3, 0x69e600000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->e:Landroid/widget/TextView;

    sget-boolean v0, Lvh/m1;->a:Z

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/view/View;

    aput-object p3, v0, p2

    invoke-static {v0}, Lvh/m1;->a([Landroid/view/View;)V

    sget-object p2, Lyg/c;->d:Lyg/c$a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lyg/c$a;->a()Lyg/c;

    move-result-object p2

    iget-boolean p2, p2, Lyg/c;->b:Z

    if-eqz p2, :cond_8f

    const p2, 0x7f0803da

    invoke-static {p2, p1}, Lcc/f;->d(ILandroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_8f
    return-void
.end method


# virtual methods
.method public final getContainer$tv_release()Landroid/view/ViewGroup;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->a:Landroid/view/ViewGroup;

    return-object v0
.end method

.method public final getHolder()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->b:Landroid/view/View;

    return-object v0
.end method

.method public final getIcon()Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->d:Lstudio/scillarium/ottnavigator/ui/views/ChannelIconView;

    return-object v0
.end method

.method public final getImage()Landroid/widget/ImageView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->c:Landroid/widget/ImageView;

    return-object v0
.end method

.method public final getTitle()Landroid/widget/TextView;
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;->e:Landroid/widget/TextView;

    return-object v0
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.a (studio.scillarium.ottnavigator.ui.LauncherButtons$a)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static final a(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$a;Ljava/lang/String;)Lng/c;
    .registers 8

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p0, 0x0

    if-nez p1, :cond_7

    return-object p0

    :cond_7
    const-wide v0, 0x687500000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_57

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lng/c;

    iget-object v4, v3, Lng/c;->a:Log/i;

    sget-object v5, Log/i;->u:Log/i;

    if-ne v4, v5, :cond_2b

    iget-object v3, v3, Lng/c;->b:Ljava/lang/String;

    const-wide v4, 0x687800000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2b

    move-object p0, v1

    :cond_54
    check-cast p0, Lng/c;

    return-object p0

    :cond_57
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x2

    invoke-static {v0, p1, p0, v1}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object p0

    return-object p0
.end method

.method public static b()Ljava/util/ArrayList;
    .registers 17

    sget-object v0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->g:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object v0, Lkg/f3;->P:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_a3

    const-wide v3, 0x687300000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    invoke-static {v0, v3, v2, v4}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_35

    goto :goto_36

    :cond_35
    move-object v0, v4

    :goto_36
    if-eqz v0, :cond_a3

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3e
    :goto_3e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    sget-object v6, Lvh/p;->a:Lcc/n;

    sget-object v6, Lvh/p;->n:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5a
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_70

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lvh/p$a;

    iget-object v8, v8, Lvh/p$a;->a:Ljava/lang/String;

    invoke-virtual {v8, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5a

    goto :goto_71

    :cond_70
    move-object v7, v4

    :goto_71
    check-cast v7, Lvh/p$a;

    if-eqz v7, :cond_3e

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$b;

    const-wide v9, 0x678400000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v3, v7, Lvh/p$a;->a:Ljava/lang/String;

    const-string v6, "sys_"

    invoke-virtual {v6, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lah/v2;

    const/4 v3, 0x5

    invoke-direct {v11, v7, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    new-instance v12, Lch/f;

    invoke-direct {v12, v7, v3}, Lch/f;-><init>(Ljava/lang/Object;I)V

    new-instance v13, Llh/j;

    invoke-direct {v13, v7, v2}, Llh/j;-><init>(Ljava/lang/Object;I)V

    const/4 v15, 0x0

    const/16 v16, 0x62

    const/4 v10, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v8 .. v16}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3e

    :cond_a3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    :cond_ac
    :goto_ac
    if-ge v2, v3, :cond_c9

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v2, v2, 0x1

    move-object v5, v4

    check-cast v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->b:Lpc/a;

    invoke-interface {v5}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_ac

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ac

    :cond_c9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v1
.end method

.method public static c(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V
    .registers 7

    const-wide v0, 0x686100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x686400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x686a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_26
    :goto_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_26

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :cond_3c
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_68

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_47
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_47

    goto :goto_60

    :cond_5f
    move-object v0, v2

    :goto_60
    check-cast v0, Lcg/z;

    if-eqz v0, :cond_96

    invoke-virtual {v0, v2}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_96

    :cond_68
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcg/z;

    invoke-virtual {v3}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6c

    goto :goto_81

    :cond_80
    move-object v1, v2

    :goto_81
    check-cast v1, Lcg/z;

    if-eqz v1, :cond_89

    invoke-virtual {v1, p1}, Lcg/z;->e(Ljava/lang/Object;)V

    goto :goto_96

    :cond_89
    check-cast p2, Ljava/util/Collection;

    sget-object v0, Lsc/d;->a:Lsc/d$a;

    invoke-static {p2, v0}, Ldc/s;->n0(Ljava/util/Collection;Lsc/d;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcg/z;

    invoke-virtual {p2, p1}, Lcg/z;->e(Ljava/lang/Object;)V

    :cond_96
    :goto_96
    instance-of p1, p0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz p1, :cond_9d

    move-object v2, p0

    check-cast v2, Lstudio/scillarium/ottnavigator/MainActivity;

    :cond_9d
    if-eqz v2, :cond_a8

    invoke-virtual {v2}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object p0

    if-eqz p0, :cond_a8

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/c;->h0()V

    :cond_a8
    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.b (studio.scillarium.ottnavigator.ui.LauncherButtons$b)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$b;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.c (studio.scillarium.ottnavigator.ui.LauncherButtons$c)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$c;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.d (studio.scillarium.ottnavigator.ui.LauncherButtons$d)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$d;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# direct methods
.method public constructor <init>(Lcg/z;Ljava/lang/String;)V
    .registers 15

    const-wide v0, 0x66bc00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x66c100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v8, Lch/k;

    const/4 v0, 0x1

    invoke-direct {v8, p1, v0}, Lch/k;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Llh/k;

    const/4 v0, 0x0

    invoke-direct {v9, p1, v0}, Llh/k;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Ldc/a;

    const/4 v0, 0x2

    invoke-direct {v10, p1, v0}, Ldc/a;-><init>(Ljava/lang/Object;I)V

    const/16 v11, 0x8e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p2

    invoke-direct/range {v3 .. v11}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.e (studio.scillarium.ottnavigator.ui.LauncherButtons$e)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$e;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# direct methods
.method public constructor <init>(Lcg/z;Ljava/lang/String;)V
    .registers 15

    const-wide v0, 0x696100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x696600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v8, Ljg/l;

    const/4 v0, 0x1

    invoke-direct {v8, p1, v0}, Ljg/l;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Llh/l;

    const/4 v0, 0x0

    invoke-direct {v9, p1, v0}, Llh/l;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lah/c0;

    const/4 v0, 0x2

    invoke-direct {v10, p1, v0}, Lah/c0;-><init>(Ljava/lang/Object;I)V

    const/16 v11, 0x8e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p2

    invoke-direct/range {v3 .. v11}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.f (studio.scillarium.ottnavigator.ui.LauncherButtons$f)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$f;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.g (studio.scillarium.ottnavigator.ui.LauncherButtons$g)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$g;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.h (studio.scillarium.ottnavigator.ui.LauncherButtons$h)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$h;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.i (studio.scillarium.ottnavigator.ui.LauncherButtons$i)
.class public Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "i"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Landroid/app/Activity;",
            "Lstudio/scillarium/ottnavigator/c;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Landroid/app/Activity;",
            "Lstudio/scillarium/ottnavigator/c;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V
    .registers 12

    and-int/lit8 v0, p8, 0x2

    if-eqz v0, :cond_a

    new-instance p2, Lfh/e;

    const/4 v0, 0x3

    invoke-direct {p2, v0}, Lfh/e;-><init>(I)V

    :cond_a
    and-int/lit8 v0, p8, 0x4

    if-eqz v0, :cond_15

    new-instance p3, Lfh/e;

    const/16 v0, 0x8

    invoke-direct {p3, v0}, Lfh/e;-><init>(I)V

    :cond_15
    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_20

    new-instance p4, Lah/w;

    const/16 v0, 0xb

    invoke-direct {p4, v0}, Lah/w;-><init>(I)V

    :cond_20
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_25

    const/4 p6, 0x0

    :cond_25
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_30

    new-instance p7, Lkg/i2;

    const/16 v0, 0x17

    invoke-direct {p7, v0}, Lkg/i2;-><init>(I)V

    :cond_30
    and-int/lit16 p8, p8, 0x80

    if-eqz p8, :cond_36

    const/4 p8, 0x1

    goto :goto_37

    :cond_36
    const/4 p8, 0x0

    :goto_37
    const-wide v0, 0x68ef00000000L    # 5.70031729327E-310

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x68f200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x68fc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x690200000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x690700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x690f00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->b:Lpc/a;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->c:Lpc/a;

    iput-object p4, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->d:Lpc/a;

    iput-object p5, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->e:Lpc/p;

    iput-object p6, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->f:Lpc/p;

    iput-object p7, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->g:Lpc/l;

    iput-boolean p8, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->h:Z

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.j (studio.scillarium.ottnavigator.ui.LauncherButtons$j)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$j;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "j"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.k (studio.scillarium.ottnavigator.ui.LauncherButtons$k)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$k;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "k"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.l (studio.scillarium.ottnavigator.ui.LauncherButtons$l)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$l;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "l"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.m (studio.scillarium.ottnavigator.ui.LauncherButtons$m)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$m;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "m"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 13

    const-wide v0, 0x68d000000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lah/l;

    const/16 v0, 0x9

    invoke-direct {v6, v0}, Lah/l;-><init>(I)V

    new-instance v7, Lah/m0;

    const/16 v0, 0xe

    invoke-direct {v7, v0}, Lah/m0;-><init>(I)V

    new-instance v8, Lfh/y;

    const/4 v0, 0x2

    invoke-direct {v8, v0}, Lfh/y;-><init>(I)V

    new-instance v10, Lkg/y1;

    const/16 v0, 0x1b

    invoke-direct {v10, v0}, Lkg/y1;-><init>(I)V

    const/16 v11, 0x22

    const/4 v5, 0x0

    const/4 v9, 0x0

    move-object v3, p0

    invoke-direct/range {v3 .. v11}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.n (studio.scillarium.ottnavigator.ui.LauncherButtons$n)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$n;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "n"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.o (studio.scillarium.ottnavigator.ui.LauncherButtons$o)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$o;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "o"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.p (studio.scillarium.ottnavigator.ui.LauncherButtons$p)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$p;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "p"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.q (studio.scillarium.ottnavigator.ui.LauncherButtons$q)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$q;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "q"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.r (studio.scillarium.ottnavigator.ui.LauncherButtons$r)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$r;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "r"
.end annotation

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.s (studio.scillarium.ottnavigator.ui.LauncherButtons$s)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$s;
.super Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "s"
.end annotation


# direct methods
.method public constructor <init>(Lcg/z;Ljava/lang/String;)V
    .registers 15

    const-wide v0, 0x67f700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x67fc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v8, Lch/l;

    const/4 v0, 0x2

    invoke-direct {v8, p1, v0}, Lch/l;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Llh/o;

    const/4 v0, 0x0

    invoke-direct {v9, p1, v0}, Llh/o;-><init>(Ljava/lang/Object;I)V

    new-instance v10, La3/b;

    const/4 v0, 0x2

    invoke-direct {v10, p1, v0}, La3/b;-><init>(Ljava/lang/Object;I)V

    const/16 v11, 0x8e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p2

    invoke-direct/range {v3 .. v11}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;-><init>(Ljava/lang/String;Lpc/a;Lpc/a;Lpc/a;Lpc/p;Lpc/p;Lpc/l;I)V

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.t (studio.scillarium.ottnavigator.ui.LauncherButtons$t)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "t"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t$a;
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public b:Ljava/lang/Boolean;

.field public c:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V
    .registers 7

    const-wide v0, 0x69f800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->a:Ljava/lang/String;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->b:Ljava/lang/Boolean;

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;->c:Ljava/lang/Integer;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.t.a (studio.scillarium.ottnavigator.ui.LauncherButtons$t$a)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/lang/String;)Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;
    .registers 7

    const-wide v0, 0x68c600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x68ca00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    const/4 v3, 0x0

    invoke-static {p0, v0, v3, v1}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v3, 0x2

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    new-instance v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;

    const-wide v4, 0x68cc00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_45

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_58

    :cond_45
    const-wide v4, 0x68ce00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_57

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_58

    :cond_57
    const/4 v1, 0x0

    :goto_58
    const/16 v2, 0xa

    invoke-static {v2, p0}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    invoke-direct {v3, v0, v1, p0}, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$t;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    return-object v3
.end method

###### Class studio.scillarium.ottnavigator.ui.LauncherButtons.u (studio.scillarium.ottnavigator.ui.LauncherButtons$u)
.class public final Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/LinkedHashMap;

.field public final synthetic b:Ljava/util/Map;


# direct methods
.method public constructor <init>(Ljava/util/LinkedHashMap;Ljava/util/Map;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;->a:Ljava/util/LinkedHashMap;

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;->b:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$u;->b:Ljava/util/Map;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_23

    :cond_15
    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    add-int/lit16 p1, p1, 0x3e8

    :goto_23
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    check-cast p2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v0, p2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_38

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    goto :goto_46

    :cond_38
    iget-object p2, p2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->a:Ljava/lang/String;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/lit16 p2, p2, 0x3e8

    :goto_46
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/google/android/gms/common/api/internal/n;->b(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result p1

    return p1
.end method

###### Class lh.g (lh.g)
.class public final synthetic Llh/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/g;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iput-object p2, p0, Llh/g;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    iput-object p3, p0, Llh/g;->c:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object p1, p0, Llh/g;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_b

    return-void

    :cond_b
    new-instance v1, Llh/f;

    iget-object v2, p0, Llh/g;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$LauncherView;

    iget-object v3, p0, Llh/g;->c:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    const/4 v4, 0x0

    invoke-direct {v1, v2, p1, v3, v4}, Llh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object p1, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->a()Z

    move-result p1

    if-nez p1, :cond_2d

    new-instance p1, Lah/m2;

    const/4 v2, 0x5

    invoke-direct {p1, v1, v2}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lah/f0;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v2, v4, v1}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_2d
    invoke-virtual {v1}, Llh/f;->invoke()Ljava/lang/Object;

    return-void
.end method

###### Class lh.h (lh.h)
.class public final synthetic Llh/h;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/h;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iput-object p2, p0, Llh/h;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 38

    move-object/from16 v0, p0

    iget-object v1, v0, Llh/h;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_f

    goto/16 :goto_fb

    :cond_f
    sget-object v3, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->a()Z

    move-result v3

    if-nez v3, :cond_19

    goto/16 :goto_fb

    :cond_19
    iget-object v3, v0, Llh/h;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->f:Lpc/p;

    if-eqz v3, :cond_25

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-interface {v3, v2, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v4

    :cond_25
    sget-object v3, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v3, v4}, Lkg/g3;->t(Z)J

    move-result-wide v5

    long-to-int v3, v5

    if-ltz v3, :cond_fb

    const/4 v3, 0x2

    invoke-static {v3}, Lah/x3;->c(I)Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_f3

    sget-object v5, Lkg/g3;->j3:Lkg/g3;

    invoke-virtual {v5, v4}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_f3

    new-instance v7, Lkg/z0;

    new-instance v9, Lkg/r1;

    const/16 v5, 0x1b

    invoke-direct {v9, v5}, Lkg/r1;-><init>(I)V

    new-instance v10, Lkg/z0;

    new-instance v12, Lkg/f2;

    const/16 v5, 0x18

    invoke-direct {v12, v5}, Lkg/f2;-><init>(I)V

    new-instance v15, Lkg/g2;

    const/16 v5, 0x19

    invoke-direct {v15, v5}, Lkg/g2;-><init>(I)V

    new-instance v5, Lkg/s1;

    const/16 v8, 0x1c

    invoke-direct {v5, v8}, Lkg/s1;-><init>(I)V

    new-instance v8, Lkg/h2;

    const/16 v11, 0x18

    invoke-direct {v8, v11}, Lkg/h2;-><init>(I)V

    const/16 v32, 0x0

    const v33, 0x4f6fed

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x1

    move-object/from16 v23, v5

    move-object/from16 v26, v8

    invoke-direct/range {v10 .. v33}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v5, Lkg/t2;

    new-instance v8, Lkg/u1;

    const/16 v11, 0x1b

    invoke-direct {v8, v11}, Lkg/u1;-><init>(I)V

    invoke-direct {v5, v8}, Lkg/t2;-><init>(Lpc/l;)V

    new-instance v12, Lkg/z0;

    new-instance v14, Lkg/y1;

    const/16 v8, 0x1a

    invoke-direct {v14, v8}, Lkg/y1;-><init>(I)V

    new-instance v8, Lch/j;

    const/4 v11, 0x3

    invoke-direct {v8, v1, v11}, Lch/j;-><init>(Ljava/lang/Object;I)V

    const/16 v34, 0x0

    const v35, 0x7f7ffd

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v33, 0x0

    move-object/from16 v28, v8

    invoke-direct/range {v12 .. v35}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x5

    new-array v1, v1, [Lkg/z0;

    sget-object v8, Lkg/e1;->x:Lkg/z0;

    const/4 v11, 0x0

    aput-object v8, v1, v11

    sget-object v8, Lkg/e1;->y:Lkg/z0;

    aput-object v8, v1, v4

    aput-object v10, v1, v3

    const/4 v3, 0x3

    aput-object v5, v1, v3

    const/4 v3, 0x4

    aput-object v12, v1, v3

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v21

    const v30, 0x7fdffd

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    invoke-virtual {v7, v2, v6}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    return v4

    :cond_f3
    new-instance v1, Lkg/e1;

    invoke-direct {v1}, Lkg/e1;-><init>()V

    invoke-virtual {v1, v2, v6}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    :cond_fb
    :goto_fb
    return v4
.end method

###### Class lh.i (lh.i)
.class public final synthetic Llh/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

.field public final synthetic c:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;Lstudio/scillarium/ottnavigator/ui/LauncherButtons;Lkotlin/jvm/internal/a0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/i;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iput-object p2, p0, Llh/i;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iput-object p3, p0, Llh/i;->c:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 8

    iget-object p1, p0, Llh/i;->b:Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    iget-object v0, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    iget-object v1, p1, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->b:Lstudio/scillarium/ottnavigator/c;

    sget-object v2, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_35

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v2

    if-nez v2, :cond_35

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v2

    if-ne v2, v3, :cond_35

    iget-object p2, p0, Llh/i;->a:Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;

    iget-object p2, p2, Lstudio/scillarium/ottnavigator/ui/LauncherButtons$i;->f:Lpc/p;

    if-eqz p2, :cond_29

    invoke-interface {p2, v0, v1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v3

    :cond_29
    sget-object p2, Lah/x3;->a:Lcc/n;

    new-instance p2, Leg/a;

    const/4 p3, 0x4

    invoke-direct {p2, p1, p3}, Leg/a;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, p2}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    return v3

    :cond_35
    const/4 p1, 0x7

    if-gt p1, p2, :cond_70

    const/16 p1, 0x11

    if-ge p2, p1, :cond_70

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_70

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-nez p1, :cond_70

    iget-object p1, p0, Llh/i;->c:Lkotlin/jvm/internal/a0;

    iget-object p3, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    add-int/lit8 p2, p2, 0x29

    int-to-char p2, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {p2}, Ljg/d;->b(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_8c

    sget-object p2, Lfh/m;->a:Ljava/lang/Integer;

    iget-object p1, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lfh/m;->a(Ljava/lang/String;)V

    return v3

    :cond_70
    const/16 p1, 0xac

    if-ne p2, p1, :cond_8d

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-ne p1, v3, :cond_8c

    sget-object p1, Lkg/g3;->e4:Lkg/g3;

    invoke-virtual {p1, v3}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_89

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    const/4 p1, 0x0

    invoke-virtual {v1, p1, p1}, Lstudio/scillarium/ottnavigator/c;->f0(Lng/c;Lng/e;)V

    return v3

    :cond_89
    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/c;->g0()V

    :cond_8c
    return v3

    :cond_8d
    const/4 p1, 0x0

    return p1
.end method
