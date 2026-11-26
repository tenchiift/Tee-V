###### Class oh.d4 (oh.d4)
.class public final Loh/d4;
.super Llh/b;


# instance fields
.field public V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public Z:Landroid/widget/TextView;

.field public a0:Landroid/widget/TextView;

.field public b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public c0:Landroid/widget/TextView;

.field public d0:Landroid/widget/ImageView;

.field public e0:Landroidx/recyclerview/widget/RecyclerView;

.field public f0:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public g0:Landroid/view/View;

.field public h0:Landroidx/recyclerview/widget/RecyclerView;

.field public i0:Lmh/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmh/p<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field

.field public j0:Landroid/view/View;

.field public k0:Landroid/view/View;

.field public l0:Ljh/j;

.field public final m0:Z

.field public final n0:Z

.field public final o0:Ljh/c0;

.field public final p0:Lcc/n;

.field public q0:Ljh/j;

.field public r0:Z

.field public s0:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Llh/b;-><init>()V

    sget-object v0, Lkg/g3;->u4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    const-string v2, "hor"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_1e

    const-string v2, "vert"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_1e

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1f

    :cond_1e
    :goto_1e
    const/4 v0, 0x1

    :goto_1f
    iput-boolean v0, p0, Loh/d4;->m0:Z

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v2

    if-nez v2, :cond_34

    if-eqz v0, :cond_34

    sget-object v0, Lkg/f3;->v:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-eqz v0, :cond_34

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    iput-boolean v1, p0, Loh/d4;->n0:Z

    new-instance v0, Ljh/c0;

    invoke-direct {v0}, Ljh/c0;-><init>()V

    iput-object v0, p0, Loh/d4;->o0:Ljh/c0;

    new-instance v0, Lah/u3;

    const/4 v1, 0x7

    invoke-direct {v0, p0, v1}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Loh/d4;->p0:Lcc/n;

    return-void
.end method

.method public static V(Loh/d4;Ljh/j;Ljh/j;I)V
    .registers 5

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_d

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    iget-object p1, p1, Lah/d5;->b:Ljh/j;

    :cond_d
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_12

    const/4 p2, 0x0

    :cond_12
    const/4 p3, 0x0

    invoke-virtual {p0, p1, p2, p3}, Loh/d4;->U(Ljh/j;Ljh/j;Z)V

    return-void
.end method


# virtual methods
.method public final H(Landroid/view/View;)V
    .registers 28
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    sget-boolean v2, Lkg/a;->a:Z

    const v2, 0x7f0a07f0

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const v2, 0x7f0a134e

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v2, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const v2, 0x7f0a1355

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v2, v0, Loh/d4;->X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const v2, 0x7f0a1334

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v2, v0, Loh/d4;->Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    const v2, 0x7f0a1337

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Loh/d4;->Z:Landroid/widget/TextView;

    const v2, 0x7f0a1343

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iput-object v2, v0, Loh/d4;->a0:Landroid/widget/TextView;

    const v2, 0x7f0a1336

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Loh/d4;->g0:Landroid/view/View;

    const v2, 0x7f0a1335

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, v0, Loh/d4;->h0:Landroidx/recyclerview/widget/RecyclerView;

    sget-object v2, Lkg/g3;->u4:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    const-string v4, "hor"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    const v6, 0x7f0a1341

    const v7, 0x7f0a133f

    const-string v8, "vert"

    if-eqz v5, :cond_77

    const v2, 0x7f0a133f

    goto :goto_84

    :cond_77
    invoke-static {v2, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_81

    const v2, 0x7f0a1341

    goto :goto_84

    :cond_81
    const v2, 0x7f0a133a

    :goto_84
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f0a133c

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    iput-object v2, v0, Loh/d4;->d0:Landroid/widget/ImageView;

    const v2, 0x7f0a0234

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, v0, Loh/d4;->j0:Landroid/view/View;

    const v2, 0x7f0a133d

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x0

    if-eqz v2, :cond_ca

    sget-boolean v10, Lvh/m1;->a:Z

    invoke-virtual {v0}, Landroidx/fragment/app/c;->L()Landroid/content/Context;

    move-result-object v10

    const v11, 0x7f040088

    invoke-static {v11, v10}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v10

    new-instance v11, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v11, v10}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v2, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v10, 0x3e99999a    # 0.3f

    invoke-virtual {v2, v10}, Landroid/view/View;->setAlpha(F)V

    goto :goto_cb

    :cond_ca
    move-object v2, v9

    :goto_cb
    iput-object v2, v0, Loh/d4;->k0:Landroid/view/View;

    iget-boolean v2, v0, Loh/d4;->m0:Z

    if-eqz v2, :cond_db

    const v10, 0x7f0a0ae5

    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/TextView;

    goto :goto_dc

    :cond_db
    move-object v10, v9

    :goto_dc
    iput-object v10, v0, Loh/d4;->c0:Landroid/widget/TextView;

    if-eqz v2, :cond_e4

    const v10, 0x7f0a0ae6

    goto :goto_e7

    :cond_e4
    const v10, 0x7f0a0ae8

    :goto_e7
    invoke-virtual {v1, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_f7

    goto :goto_f8

    :cond_f7
    move-object v1, v9

    :goto_f8
    invoke-static {v1, v5, v3}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->h(Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;ZI)V

    if-eqz v2, :cond_10f

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_102

    goto :goto_103

    :cond_102
    move-object v1, v9

    :goto_103
    invoke-virtual {v1, v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowed(Z)V

    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_10b

    goto :goto_10c

    :cond_10b
    move-object v1, v9

    :goto_10c
    invoke-virtual {v1, v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->setPosterAllowedAlways(Z)V

    :cond_10f
    iget-object v1, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v1, :cond_114

    goto :goto_115

    :cond_114
    move-object v1, v9

    :goto_115
    invoke-virtual {v1, v5}, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;->c(Z)V

    const/16 v1, 0x8

    if-nez v2, :cond_147

    iget-object v2, v0, Loh/d4;->b0:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    if-eqz v2, :cond_121

    goto :goto_122

    :cond_121
    move-object v2, v9

    :goto_122
    sget-object v10, Lkg/g3;->y4:Lkg/g3;

    invoke-virtual {v10, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v10

    const-string v11, "yes"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_132

    :cond_130
    const/4 v10, 0x0

    goto :goto_144

    :cond_132
    const-string v11, "no"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_13d

    :goto_13a
    const/16 v10, 0x8

    goto :goto_144

    :cond_13d
    invoke-static {v9}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v10

    if-eqz v10, :cond_130

    goto :goto_13a

    :goto_144
    invoke-virtual {v2, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_147
    iget-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_14c

    move-object v2, v9

    :cond_14c
    const/16 v10, 0x67

    invoke-virtual {v2, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    sget-boolean v2, Lvh/m1;->a:Z

    invoke-static {v9}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_16e

    iget-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_15e

    move-object v2, v9

    :cond_15e
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f1300b1

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_16e
    iget-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_173

    move-object v2, v9

    :cond_173
    new-array v10, v3, [Landroid/view/View;

    aput-object v2, v10, v5

    invoke-static {v10}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_17f

    move-object v2, v9

    :cond_17f
    new-instance v10, Ljg/f1;

    const/4 v11, 0x2

    invoke-direct {v10, v0, v11}, Ljg/f1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_18d

    move-object v2, v9

    :cond_18d
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_195

    move-object v2, v9

    :cond_195
    const/16 v10, 0x45

    invoke-virtual {v2, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v9}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_1b5

    iget-object v2, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_1a5

    move-object v2, v9

    :cond_1a5
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v12, 0x7f130335

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_1b5
    iget-object v2, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_1ba

    move-object v2, v9

    :cond_1ba
    new-array v10, v3, [Landroid/view/View;

    aput-object v2, v10, v5

    invoke-static {v10}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v2, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_1c6

    move-object v2, v9

    :cond_1c6
    new-instance v10, Loh/y3;

    invoke-direct {v10, v0, v5}, Loh/y3;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Loh/d4;->X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_1d3

    move-object v2, v9

    :cond_1d3
    const/16 v10, 0x66

    invoke-virtual {v2, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v9}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_1f3

    iget-object v2, v0, Loh/d4;->X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_1e3

    move-object v2, v9

    :cond_1e3
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v12, 0x7f13047b

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_1f3
    new-instance v2, Loh/k4;

    iget-object v10, v0, Loh/d4;->X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v10, :cond_1fa

    move-object v10, v9

    :cond_1fa
    const-string v12, "sort"

    invoke-direct {v2, v0, v12, v10}, Loh/k4;-><init>(Loh/d4;Ljava/lang/String;Lstudio/scillarium/ottnavigator/ui/views/IconWithText;)V

    iget-object v2, v0, Loh/d4;->Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_204

    move-object v2, v9

    :cond_204
    const/16 v10, 0x49

    invoke-virtual {v2, v10}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v9}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_224

    iget-object v2, v0, Loh/d4;->Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v2, :cond_214

    move-object v2, v9

    :cond_214
    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v12, 0x7f130336

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10, v3}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_224
    new-instance v2, Loh/k4;

    iget-object v10, v0, Loh/d4;->Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v10, :cond_22b

    move-object v10, v9

    :cond_22b
    const-string v12, "cfg"

    invoke-direct {v2, v0, v12, v10}, Loh/k4;-><init>(Loh/d4;Ljava/lang/String;Lstudio/scillarium/ottnavigator/ui/views/IconWithText;)V

    iget-object v2, v0, Loh/d4;->Z:Landroid/widget/TextView;

    if-nez v2, :cond_235

    move-object v2, v9

    :cond_235
    new-array v10, v3, [Landroid/view/View;

    aput-object v2, v10, v5

    invoke-static {v10}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v2, v0, Loh/d4;->Z:Landroid/widget/TextView;

    if-nez v2, :cond_241

    move-object v2, v9

    :cond_241
    new-instance v10, Lcom/google/android/material/textfield/a;

    invoke-direct {v10, v0, v11}, Lcom/google/android/material/textfield/a;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v2, v0, Loh/d4;->Z:Landroid/widget/TextView;

    if-nez v2, :cond_24e

    move-object v2, v9

    :cond_24e
    iget-object v10, v0, Loh/d4;->W:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v10, :cond_253

    move-object v10, v9

    :cond_253
    iget-object v12, v0, Loh/d4;->X:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v12, :cond_258

    move-object v12, v9

    :cond_258
    iget-object v13, v0, Loh/d4;->Y:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v13, :cond_25d

    move-object v13, v9

    :cond_25d
    const/4 v14, 0x4

    new-array v15, v14, [Landroid/view/View;

    aput-object v2, v15, v5

    aput-object v10, v15, v3

    aput-object v12, v15, v11

    const/4 v2, 0x3

    aput-object v13, v15, v2

    invoke-static {v15}, Lwc/m;->y([Ljava/lang/Object;)Lwc/h;

    move-result-object v2

    invoke-interface {v2}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_271
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_29e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    sget-object v12, Lkg/g3;->u4:Lkg/g3;

    invoke-virtual {v12, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_28d

    const v12, 0x7f0a133f

    goto :goto_298

    :cond_28d
    invoke-static {v12, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_297

    const v12, 0x7f0a1341

    goto :goto_298

    :cond_297
    const/4 v12, -0x1

    :goto_298
    invoke-virtual {v10, v12}, Landroid/view/View;->setNextFocusDownId(I)V

    sget-boolean v10, Lkg/a;->a:Z

    goto :goto_271

    :cond_29e
    iget-object v2, v0, Loh/d4;->p0:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_2e3

    new-instance v15, Lmh/p;

    iget-object v2, v0, Loh/d4;->h0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_2b5

    move-object/from16 v16, v9

    goto :goto_2b7

    :cond_2b5
    move-object/from16 v16, v2

    :goto_2b7
    new-instance v2, Loh/d4$b;

    invoke-direct {v2, v0}, Loh/d4$b;-><init>(Loh/d4;)V

    new-instance v6, Loh/z3;

    invoke-direct {v6, v0}, Loh/z3;-><init>(Loh/d4;)V

    new-instance v7, Lgh/h;

    invoke-direct {v7, v0, v1}, Lgh/h;-><init>(Ljava/lang/Object;I)V

    const/16 v24, 0x0

    const/16 v25, 0x7e4

    const/16 v18, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v17, v2

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-direct/range {v15 .. v25}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v15, v0, Loh/d4;->i0:Lmh/p;

    invoke-virtual {v15, v11, v5}, Lmh/p;->j(IZ)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_2ed

    :cond_2e3
    iget-object v2, v0, Loh/d4;->g0:Landroid/view/View;

    if-nez v2, :cond_2e8

    move-object v2, v9

    :cond_2e8
    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_2ed
    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    invoke-virtual {v1, v3}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    new-instance v15, Lmh/p;

    iget-object v2, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_2fc

    move-object/from16 v16, v9

    goto :goto_2fe

    :cond_2fc
    move-object/from16 v16, v2

    :goto_2fe
    new-instance v2, Loh/d4$a;

    invoke-direct {v2, v0}, Loh/d4$a;-><init>(Loh/d4;)V

    new-instance v6, Ljg/p;

    invoke-direct {v6, v0, v3}, Ljg/p;-><init>(Llh/b;I)V

    new-instance v7, Lah/k4;

    const/4 v10, 0x7

    invoke-direct {v7, v0, v10}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    new-instance v10, Lkg/h2;

    const/16 v12, 0x1d

    invoke-direct {v10, v12}, Lkg/h2;-><init>(I)V

    const v12, 0x372d31

    const v13, 0x2e7b10

    const v3, -0x5183fcfc

    const-string v9, "card_s"

    const-string v11, "card"

    if-eqz v1, :cond_347

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    if-eq v5, v3, :cond_33d

    if-eq v5, v13, :cond_336

    if-eq v5, v12, :cond_32f

    goto :goto_347

    :cond_32f
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_344

    goto :goto_347

    :cond_336
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_347

    goto :goto_344

    :cond_33d
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_344

    goto :goto_347

    :cond_344
    :goto_344
    const/16 v23, 0x0

    goto :goto_349

    :cond_347
    :goto_347
    const/16 v23, 0x1

    :goto_349
    if-eqz v1, :cond_390

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v5

    if-eq v5, v3, :cond_37d

    if-eq v5, v13, :cond_36b

    if-eq v5, v12, :cond_356

    goto :goto_390

    :cond_356
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_35d

    goto :goto_390

    :cond_35d
    invoke-virtual {v0}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f07055f

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    :goto_368
    move/from16 v24, v3

    goto :goto_392

    :cond_36b
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_390

    invoke-virtual {v0}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f07055e

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    goto :goto_368

    :cond_37d
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_384

    goto :goto_390

    :cond_384
    invoke-virtual {v0}, Landroidx/fragment/app/c;->m()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f070560

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    goto :goto_368

    :cond_390
    :goto_390
    const/16 v24, 0x0

    :goto_392
    const/16 v25, 0xe4

    const/16 v18, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v2

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v22, v10

    invoke-direct/range {v15 .. v25}, Lmh/p;-><init>(Landroidx/recyclerview/widget/RecyclerView;Lmh/b;Lmh/s;Landroid/view/View$OnKeyListener;Lpc/l;Lpc/p;Lpc/l;III)V

    iput-object v15, v0, Loh/d4;->f0:Lmh/p;

    iget-object v2, v15, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    iput-object v2, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_3b2

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_3fc

    :cond_3b2
    :goto_3b2
    const/4 v2, 0x0

    goto :goto_3da

    :sswitch_3b4
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d0

    goto :goto_3b2

    :sswitch_3bb
    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b2

    goto :goto_3d0

    :sswitch_3c2
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d0

    goto :goto_3b2

    :sswitch_3c9
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3d0

    goto :goto_3b2

    :cond_3d0
    :goto_3d0
    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_3d5

    const/4 v1, 0x0

    :cond_3d5
    const/4 v2, 0x0

    invoke-virtual {v1, v14, v2}, Lmh/p;->j(IZ)V

    goto :goto_3e3

    :goto_3da
    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_3df

    const/4 v1, 0x0

    :cond_3df
    const/4 v3, 0x2

    invoke-virtual {v1, v3, v2}, Lmh/p;->j(IZ)V

    :goto_3e3
    iget-object v1, v0, Loh/d4;->q0:Ljh/j;

    if-nez v1, :cond_3f5

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    sget-boolean v2, Lkg/a;->a:Z

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v1, Lah/d5;->b:Ljh/j;

    :cond_3f5
    const/4 v2, 0x6

    const/4 v3, 0x0

    invoke-static {v0, v1, v3, v2}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    return-void

    nop

    :sswitch_data_3fc
    .sparse-switch
        -0x5183fcfc -> :sswitch_3c9
        0x1944b -> :sswitch_3c2
        0x2e7b10 -> :sswitch_3bb
        0x372d31 -> :sswitch_3b4
    .end sparse-switch
.end method

.method public final P()Ljava/lang/String;
    .registers 2

    const-string v0, "vod"

    return-object v0
.end method

.method public final Q()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final R()I
    .registers 2

    const v0, 0x7f0d01d2

    return v0
.end method

.method public final S()Z
    .registers 2

    invoke-virtual {p0}, Loh/d4;->T()Z

    move-result v0

    return v0
.end method

.method public final T()Z
    .registers 5

    iget-object v0, p0, Loh/d4;->l0:Ljh/j;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    iget-object v2, v2, Lah/d5;->b:Ljh/j;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_26

    iget-object v0, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    instance-of v3, v0, Lstudio/scillarium/ottnavigator/c;

    if-eqz v3, :cond_1f

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    goto :goto_20

    :cond_1f
    move-object v0, v1

    :goto_20
    if-eqz v0, :cond_26

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->Y()Z

    return v2

    :cond_26
    iget-object v0, p0, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_2c

    move-object v3, v1

    goto :goto_2d

    :cond_2c
    move-object v3, v0

    :goto_2d
    iget-object v3, v3, Ljh/j;->a:Ljh/j;

    if-nez v3, :cond_33

    const/4 v0, 0x0

    return v0

    :cond_33
    if-nez v0, :cond_36

    goto :goto_37

    :cond_36
    move-object v1, v0

    :goto_37
    invoke-virtual {p0, v3, v1, v2}, Loh/d4;->U(Ljh/j;Ljh/j;Z)V

    return v2
.end method

.method public final U(Ljh/j;Ljh/j;Z)V
    .registers 13

    iget-object v0, p1, Ljh/j;->b:Lng/j;

    sget-object v1, Lng/j;->o:Lng/j;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_45

    if-eqz p3, :cond_1b

    iget-object p1, p1, Ljh/j;->a:Ljh/j;

    if-nez p1, :cond_17

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    iget-object p1, p1, Lah/d5;->b:Ljh/j;

    :cond_17
    invoke-virtual {p0, p1, p2, v3}, Loh/d4;->U(Ljh/j;Ljh/j;Z)V

    return-void

    :cond_1b
    iget-object p3, p1, Ljh/j;->l:Ljava/lang/String;

    if-eqz p3, :cond_41

    new-instance v0, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130335

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Loh/a4;

    invoke-direct {v2, p0, p1, p3, p2}, Loh/a4;-><init>(Loh/d4;Ljh/j;Ljava/lang/String;Ljh/j;)V

    invoke-virtual {v0, v1, v4, v2}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    return-void

    :cond_41
    invoke-virtual {p0, p1, p2}, Loh/d4;->W(Ljh/j;Ljh/j;)V

    return-void

    :cond_45
    sget-object p3, Lng/j;->e:Lng/j;

    if-ne v0, p3, :cond_71

    iget-object p2, p1, Ljh/j;->l:Ljava/lang/String;

    if-eqz p2, :cond_6f

    const-string p3, "/"

    filled-new-array {p3}, [Ljava/lang/String;

    move-result-object p3

    const/4 v0, 0x6

    invoke-static {p2, p3, v2, v0}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object v4

    new-instance v6, Lsh/x;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-direct {v6, p2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    sget-object p2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lkg/t0;

    const/4 v8, 0x1

    move-object v7, p0

    move-object v5, p1

    invoke-direct/range {v3 .. v8}, Lkg/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void

    :cond_6f
    move-object v7, p0

    return-void

    :cond_71
    move-object v7, p0

    move-object v5, p1

    iget-object p1, v5, Ljh/j;->o:Ljava/lang/Boolean;

    sget-object p3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p1, p3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8d

    sget-object p1, Lah/x3;->a:Lcc/n;

    invoke-virtual {p0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    new-instance p3, Ljh/v;

    const/4 v0, 0x3

    invoke-direct {p3, p0, v5, p2, v0}, Ljh/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, p1, p3}, Lah/x3;->e(ILandroid/app/Activity;Lpc/a;)V

    return-void

    :cond_8d
    invoke-virtual {p0, v5, p2}, Loh/d4;->W(Ljh/j;Ljh/j;)V

    return-void
.end method

.method public final W(Ljh/j;Ljh/j;)V
    .registers 14

    invoke-virtual {p0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v4, Lsh/x;

    invoke-direct {v4, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    iput-object p1, p0, Loh/d4;->l0:Ljh/j;

    iget-object v0, p0, Loh/d4;->Z:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    move-object v0, v1

    :cond_14
    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iget-object v2, v2, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/d4;->a0:Landroid/widget/TextView;

    if-nez v0, :cond_20

    move-object v0, v1

    :cond_20
    iget-object v2, p0, Loh/d4;->l0:Ljh/j;

    if-nez v2, :cond_25

    move-object v2, v1

    :cond_25
    invoke-virtual {v2}, Ljh/j;->l()Ljava/util/LinkedList;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_32
    :goto_32
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljh/j;

    iget-object v3, v3, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_32

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_32

    :cond_4c
    const/4 v9, 0x0

    const/16 v10, 0x3e

    const-string v6, " \u00bb "

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Loh/d4;->f0:Lmh/p;

    if-nez v0, :cond_5f

    goto :goto_60

    :cond_5f
    move-object v1, v0

    :goto_60
    iget-object v0, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, v1, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeRemoved(II)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Ljh/h;

    const/4 v6, 0x3

    move-object v3, p0

    move-object v2, p1

    move-object v5, p2

    invoke-direct/range {v1 .. v6}, Ljh/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return-void
.end method

.method public final X(Z)V
    .registers 7

    if-eqz p1, :cond_d

    iget-object p1, p0, Loh/d4;->l0:Ljh/j;

    const/4 v0, 0x0

    if-nez p1, :cond_8

    move-object p1, v0

    :cond_8
    const/4 v1, 0x6

    invoke-static {p0, p1, v0, v1}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    return-void

    :cond_d
    sget-object p1, Lag/g0;->c:Lcc/n;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance p1, Loh/d4$l;

    invoke-direct {p1, p0}, Loh/d4$l;-><init>(Loh/d4;)V

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_2f

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_2f
    sget-object v2, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/Handler;

    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final Y(Ljh/j;)V
    .registers 9

    const/4 v0, 0x0

    if-eqz p1, :cond_7

    iget-object v1, p1, Ljh/j;->i:Ljava/lang/String;

    if-nez v1, :cond_26

    :cond_7
    if-eqz p1, :cond_11

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    if-eqz p1, :cond_11

    iget-object p1, p1, Lfg/c;->p:Ljava/lang/String;

    move-object v1, p1

    goto :goto_12

    :cond_11
    move-object v1, v0

    :goto_12
    if-nez v1, :cond_26

    iget-object p1, p0, Loh/d4;->l0:Ljh/j;

    if-nez p1, :cond_1a

    move-object v1, v0

    goto :goto_1b

    :cond_1a
    move-object v1, p1

    :goto_1b
    iget-object v1, v1, Ljh/j;->i:Ljava/lang/String;

    if-nez v1, :cond_26

    if-nez p1, :cond_22

    move-object p1, v0

    :cond_22
    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object v1, p1, Lfg/c;->p:Ljava/lang/String;

    :cond_26
    iget-object p1, p0, Loh/d4;->s0:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    goto/16 :goto_a3

    :cond_30
    iput-object v1, p0, Loh/d4;->s0:Ljava/lang/String;

    const/4 p1, 0x0

    const/16 v2, 0x8

    if-nez v1, :cond_4f

    iget-object v1, p0, Loh/d4;->d0:Landroid/widget/ImageView;

    if-nez v1, :cond_3c

    goto :goto_3d

    :cond_3c
    move-object v0, v1

    :goto_3d
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Loh/d4;->j0:Landroid/view/View;

    if-eqz v0, :cond_47

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_47
    iget-object v0, p0, Loh/d4;->k0:Landroid/view/View;

    if-eqz v0, :cond_a3

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4f
    iget-object v3, p0, Loh/d4;->d0:Landroid/widget/ImageView;

    if-nez v3, :cond_54

    move-object v3, v0

    :cond_54
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v4

    new-instance v5, Lh3/g$a;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v1, v5, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v5, v3}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v1, 0x1

    invoke-virtual {v5, v1}, Lh3/g$a;->b(Z)V

    new-instance v3, Llh/d;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    new-array v1, v1, [Lk3/b;

    aput-object v3, v1, p1

    invoke-static {v1}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lm3/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v5, Lh3/g$a;->f:Ljava/util/List;

    invoke-virtual {v5}, Lh3/g$a;->a()Lh3/g;

    move-result-object v1

    invoke-interface {v4, v1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    iget-object v1, p0, Loh/d4;->j0:Landroid/view/View;

    if-eqz v1, :cond_93

    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_93
    iget-object v1, p0, Loh/d4;->d0:Landroid/widget/ImageView;

    if-nez v1, :cond_98

    goto :goto_99

    :cond_98
    move-object v0, v1

    :goto_99
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object p1, p0, Loh/d4;->k0:Landroid/view/View;

    if-eqz p1, :cond_a3

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_a3
    :goto_a3
    return-void
.end method

###### Class oh.d4.a (oh.d4$a)
.class public final Loh/d4$a;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Loh/d4$d;",
        "Ljh/j;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Loh/d4$a;->c:Loh/d4;

    sget-object p1, Lkg/g3;->u4:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_42

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_50

    goto :goto_42

    :sswitch_13
    const-string v0, "vert"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    goto :goto_42

    :sswitch_1c
    const-string v0, "card"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_42

    const p1, 0x7f0d01d4

    goto :goto_45

    :sswitch_28
    const-string v0, "hor"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    goto :goto_42

    :cond_31
    const p1, 0x7f0d01d6

    goto :goto_45

    :sswitch_35
    const-string v0, "card_s"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3e

    goto :goto_42

    :cond_3e
    const p1, 0x7f0d01d9

    goto :goto_45

    :cond_42
    :goto_42
    const p1, 0x7f0d01d7

    :goto_45
    new-instance v0, Log/u;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Log/u;-><init>(I)V

    invoke-direct {p0, p1, v0}, Lmh/a;-><init>(ILpc/l;)V

    return-void

    nop

    :sswitch_data_50
    .sparse-switch
        -0x5183fcfc -> :sswitch_35
        0x1944b -> :sswitch_28
        0x2e7b10 -> :sswitch_1c
        0x372d31 -> :sswitch_13
    .end sparse-switch
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 12

    check-cast p1, Loh/d4$d;

    check-cast p2, Ljh/j;

    iget-object v0, p0, Loh/d4$a;->c:Loh/d4;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v2, p2, Ljh/j;->d:Lag/y;

    iget-object v1, v1, Lfg/c;->p:Ljava/lang/String;

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v1, :cond_3e

    iget-object v1, p1, Loh/d4$d;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p1, Loh/d4$d;->c:Landroid/widget/ImageView;

    iget-object v5, p2, Ljh/j;->c:Lfg/c;

    iget-object v5, v5, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v6

    new-instance v7, Lh3/g$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v5, v7, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v7, v1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    const/4 v1, 0x1

    invoke-virtual {v7, v1}, Lh3/g$a;->b(Z)V

    invoke-virtual {v7}, Lh3/g$a;->a()Lh3/g;

    move-result-object v1

    invoke-interface {v6, v1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_43

    :cond_3e
    iget-object v1, p1, Loh/d4$d;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_43
    iget-object v1, p1, Loh/d4$d;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v5, p1, Loh/d4$d;->f:Landroid/widget/TextView;

    iget-object v6, p1, Loh/d4$d;->e:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljh/j;->f()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-boolean v1, v0, Loh/d4;->n0:Z

    const/4 v7, 0x0

    if-eqz v1, :cond_69

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v8, v1, Lfg/c;->p:Ljava/lang/String;

    if-eqz v8, :cond_69

    invoke-virtual {v1}, Lfg/c;->n()Z

    move-result v1

    if-eqz v1, :cond_69

    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_97

    :cond_69
    invoke-virtual {v6, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->n()Z

    move-result v1

    if-nez v1, :cond_8e

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    iget-object v8, v0, Loh/d4;->l0:Ljh/j;

    if-nez v8, :cond_7d

    move-object v8, v7

    :cond_7d
    iget-object v8, v8, Ljh/j;->c:Lfg/c;

    iget-object v8, v8, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v1, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8e

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->c()Ljava/lang/String;

    move-result-object v1

    goto :goto_94

    :cond_8e
    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v1

    :goto_94
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_97
    iget-object v1, p1, Loh/d4$d;->d:Landroid/view/View;

    const/4 v6, 0x2

    invoke-static {p2, v7, v6}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v6

    if-eqz v6, :cond_a2

    const/4 v6, 0x0

    goto :goto_a4

    :cond_a2
    const/16 v6, 0x8

    :goto_a4
    invoke-virtual {v1, v6}, Landroid/view/View;->setVisibility(I)V

    iget v1, v2, Lag/y;->b:I

    if-lez v1, :cond_ac

    const/4 v3, 0x0

    :cond_ac
    invoke-virtual {v5, v3}, Landroid/view/View;->setVisibility(I)V

    sget-boolean v1, Lvh/m1;->a:Z

    iget v1, v2, Lag/y;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lvh/m1;->e(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v2, Loh/b4;

    invoke-direct {v2, v0, p2}, Loh/b4;-><init>(Loh/d4;Ljh/j;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Loh/c4;

    invoke-direct {v1, v4, p2, v0}, Loh/c4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class oh.b4 (oh.b4)
.class public final synthetic Loh/b4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Loh/d4;

.field public final synthetic b:Ljh/j;


# direct methods
.method public synthetic constructor <init>(Loh/d4;Ljh/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/b4;->a:Loh/d4;

    iput-object p2, p0, Loh/b4;->b:Ljh/j;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 8

    iget-object p1, p0, Loh/b4;->a:Loh/d4;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p1, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_b

    const/4 v1, 0x0

    :cond_b
    move-object v2, v1

    new-instance v4, Ldh/i;

    const/4 v1, 0x6

    invoke-direct {v4, p1, v1}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const/16 v5, 0x8

    iget-object v1, p0, Loh/b4;->b:Ljh/j;

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    const/4 p1, 0x1

    return p1
.end method

###### Class oh.d4.b (oh.d4$b)
.class public final Loh/d4$b;
.super Lmh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lmh/a<",
        "Loh/d4$c;",
        "Ljh/j;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic c:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Loh/d4$b;->c:Loh/d4;

    new-instance p1, Log/w;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Log/w;-><init>(I)V

    const v0, 0x7f0d01d3

    invoke-direct {p0, v0, p1}, Lmh/a;-><init>(ILpc/l;)V

    return-void
.end method


# virtual methods
.method public final e(Landroidx/recyclerview/widget/RecyclerView$d0;Ljava/lang/Object;)V
    .registers 13

    check-cast p1, Loh/d4$c;

    check-cast p2, Ljh/j;

    iget-object v0, p0, Loh/d4$b;->c:Loh/d4;

    iget-object v1, p2, Ljh/j;->c:Lfg/c;

    iget-object v2, p2, Ljh/j;->d:Lag/y;

    iget-object v1, v1, Lfg/c;->p:Ljava/lang/String;

    const/16 v3, 0x8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_3e

    iget-object v1, p1, Loh/d4$c;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v1, p1, Loh/d4$c;->c:Landroid/widget/ImageView;

    iget-object v6, p2, Ljh/j;->c:Lfg/c;

    iget-object v6, v6, Lfg/c;->p:Ljava/lang/String;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Ly2/a;->a(Landroid/content/Context;)Ly2/d;

    move-result-object v7

    new-instance v8, Lh3/g$a;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v6, v8, Lh3/g$a;->c:Ljava/lang/Object;

    invoke-virtual {v8, v1}, Lh3/g$a;->d(Landroid/widget/ImageView;)V

    invoke-virtual {v8, v4}, Lh3/g$a;->b(Z)V

    invoke-virtual {v8}, Lh3/g$a;->a()Lh3/g;

    move-result-object v1

    invoke-interface {v7, v1}, Ly2/d;->a(Lh3/g;)Lh3/d;

    goto :goto_43

    :cond_3e
    iget-object v1, p1, Loh/d4$c;->c:Landroid/widget/ImageView;

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_43
    iget-object v1, p1, Loh/d4$c;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object v6, p1, Loh/d4$c;->e:Landroid/widget/TextView;

    invoke-virtual {p2}, Ljh/j;->f()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-object v1, p1, Loh/d4$c;->d:Landroid/widget/TextView;

    iget-object v7, p2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, v2, Lag/y;->b:I

    if-lez v1, :cond_62

    const/4 v3, 0x0

    :cond_62
    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    sget-boolean v1, Lvh/m1;->a:Z

    iget v1, v2, Lag/y;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lvh/m1;->e(Ljava/lang/Integer;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v2, Loh/l2;

    invoke-direct {v2, v4, v0, p2}, Loh/l2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$d0;->itemView:Landroid/view/View;

    new-instance v1, Loh/e4;

    invoke-direct {v1, v0, p2}, Loh/e4;-><init>(Loh/d4;Ljh/j;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

###### Class oh.e4 (oh.e4)
.class public final synthetic Loh/e4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic a:Loh/d4;

.field public final synthetic b:Ljh/j;


# direct methods
.method public synthetic constructor <init>(Loh/d4;Ljh/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/e4;->a:Loh/d4;

    iput-object p2, p0, Loh/e4;->b:Ljh/j;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .registers 8

    iget-object p1, p0, Loh/e4;->a:Loh/d4;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p1, Loh/d4;->l0:Ljh/j;

    if-nez v1, :cond_b

    const/4 v1, 0x0

    :cond_b
    move-object v2, v1

    new-instance v4, Loh/x3;

    const/4 v1, 0x1

    invoke-direct {v4, p1, v1}, Loh/x3;-><init>(Loh/d4;I)V

    const/16 v5, 0x8

    iget-object v1, p0, Loh/e4;->b:Ljh/j;

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    const/4 p1, 0x1

    return p1
.end method

###### Class oh.d4.c (oh.d4$c)
.class public final Loh/d4$c;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/widget/TextView;

.field public final e:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a134d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Loh/d4$c;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a134b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Loh/d4$c;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a1356

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Loh/d4$c;->d:Landroid/widget/TextView;

    const v0, 0x7f0a0ae4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/d4$c;->e:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.d4.d (oh.d4$d)
.class public final Loh/d4$d;
.super Landroidx/recyclerview/widget/RecyclerView$d0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final c:Landroid/widget/ImageView;

.field public final d:Landroid/view/View;

.field public final e:Landroid/widget/TextView;

.field public final f:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 3

    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$d0;-><init>(Landroid/view/View;)V

    const v0, 0x7f0a134d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Loh/d4$d;->b:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a134b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Loh/d4$d;->c:Landroid/widget/ImageView;

    const v0, 0x7f0a1354

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Loh/d4$d;->d:Landroid/view/View;

    const v0, 0x7f0a1356

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Loh/d4$d;->e:Landroid/widget/TextView;

    const v0, 0x7f0a0ae4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/d4$d;->f:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.d4.e (oh.d4$e)
.class public final synthetic Loh/d4$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1019
    name = "e"
.end annotation


# static fields
.field public static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 5

    invoke-static {}, Lng/j;->values()[Lng/j;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    const/4 v1, 0x4

    :try_start_8
    sget-object v2, Lng/j;->c:Lcc/n;

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_8 .. :try_end_d} :catch_d

    :catch_d
    const/4 v2, 0x5

    :try_start_e
    sget-object v3, Lng/j;->c:Lcc/n;

    const/4 v3, 0x2

    aput v3, v0, v2
    :try_end_13
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e .. :try_end_13} :catch_13

    :catch_13
    const/4 v3, 0x3

    :try_start_14
    sget-object v4, Lng/j;->c:Lcc/n;

    const/16 v4, 0x9

    aput v3, v0, v4
    :try_end_1a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1a} :catch_1a

    :catch_1a
    :try_start_1a
    sget-object v4, Lng/j;->c:Lcc/n;

    const/16 v4, 0xa

    aput v1, v0, v4
    :try_end_20
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1a .. :try_end_20} :catch_20

    :catch_20
    const/4 v1, 0x6

    :try_start_21
    sget-object v4, Lng/j;->c:Lcc/n;

    aput v2, v0, v1
    :try_end_25
    .catch Ljava/lang/NoSuchFieldError; {:try_start_21 .. :try_end_25} :catch_25

    :catch_25
    const/4 v2, 0x7

    :try_start_26
    sget-object v4, Lng/j;->c:Lcc/n;

    aput v1, v0, v2
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_26 .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v1, Lng/j;->c:Lcc/n;

    aput v2, v0, v3
    :try_end_2e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_2e} :catch_2e

    :catch_2e
    sput-object v0, Loh/d4$e;->a:[I

    return-void
.end method

###### Class oh.d4.f (oh.d4$f)
.class public final Loh/d4$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Loh/d4;

.field public final synthetic c:Ljh/j;

.field public final synthetic d:Ljh/j;


# direct methods
.method public constructor <init>(Lsh/x;Loh/d4;Ljh/j;Ljh/j;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$f;->a:Lsh/x;

    iput-object p2, p0, Loh/d4$f;->b:Loh/d4;

    iput-object p3, p0, Loh/d4$f;->c:Ljh/j;

    iput-object p4, p0, Loh/d4$f;->d:Ljh/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Loh/d4$f;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    iget-object v0, p0, Loh/d4$f;->b:Loh/d4;

    iget-object v1, p0, Loh/d4$f;->c:Ljh/j;

    iget-object v2, p0, Loh/d4$f;->d:Ljh/j;

    invoke-virtual {v0, v1, v2}, Loh/d4;->W(Ljh/j;Ljh/j;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.d4.g (oh.d4$g)
.class public final Loh/d4$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Loh/d4;


# direct methods
.method public constructor <init>(Lsh/x;Ljh/j;Loh/d4;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$g;->a:Lsh/x;

    iput-object p2, p0, Loh/d4$g;->b:Ljh/j;

    iput-object p3, p0, Loh/d4$g;->c:Loh/d4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Loh/d4$g;->a:Lsh/x;

    invoke-virtual {v1}, Lsh/x;->b()V

    iget-object v1, p0, Loh/d4$g;->b:Ljh/j;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_8} :catch_11

    iget-object v2, p0, Loh/d4$g;->c:Loh/d4;

    if-eqz v1, :cond_13

    const/4 v3, 0x6

    :try_start_d
    invoke-static {v2, v1, v0, v3}, Loh/d4;->V(Loh/d4;Ljh/j;Ljh/j;I)V

    return-void

    :catch_11
    move-exception v1

    goto :goto_2a

    :cond_13
    sget-boolean v1, Lvh/m1;->a:Z

    invoke-virtual {v2}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130197

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_29} :catch_11

    return-void

    :goto_2a
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.d4.h (oh.d4$h)
.class public final Loh/d4$h;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Ljava/lang/Integer;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "Ljh/j;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/LinkedHashSet;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashSet<",
            "Ljh/j;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$h;->a:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Ldc/y;

    iget-object v1, p0, Loh/d4$h;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-direct {v0, v1}, Ldc/y;-><init>(Ljava/util/Iterator;)V

    :cond_b
    iget-object v1, v0, Ldc/y;->a:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-virtual {v0}, Ldc/y;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldc/x;

    iget-object v2, v1, Ldc/x;->b:Ljava/lang/Object;

    check-cast v2, Ljh/j;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Lah/k5;->e(Ljh/j;Lfg/c;I)Ljava/lang/Integer;

    move-result-object v2

    if-nez v2, :cond_b

    iget v0, v1, Ldc/x;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_2c
    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

###### Class oh.d4.i (oh.d4$i)
.class public final Loh/d4$i;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$i;->a:Loh/d4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Loh/d4$i;->a:Loh/d4;

    invoke-virtual {v1, v0}, Loh/d4;->Y(Ljh/j;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.d4.j (oh.d4$j)
.class public final Loh/d4$j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/x;

.field public final synthetic c:Loh/d4;

.field public final synthetic d:Ljava/util/LinkedHashSet;

.field public final synthetic e:Lkotlin/jvm/internal/a0;

.field public final synthetic f:Ljh/j;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/x;Loh/d4;Ljava/util/LinkedHashSet;Lkotlin/jvm/internal/a0;Ljh/j;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$j;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Loh/d4$j;->b:Lsh/x;

    iput-object p3, p0, Loh/d4$j;->c:Loh/d4;

    iput-object p4, p0, Loh/d4$j;->d:Ljava/util/LinkedHashSet;

    iput-object p5, p0, Loh/d4$j;->e:Lkotlin/jvm/internal/a0;

    iput-object p6, p0, Loh/d4$j;->f:Ljh/j;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 16

    iget-object v0, p0, Loh/d4$j;->c:Loh/d4;

    iget-object v1, v0, Loh/d4;->p0:Lcc/n;

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Loh/d4$j;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    if-nez v3, :cond_10

    goto :goto_16

    :cond_10
    invoke-virtual {v3}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_17

    :goto_16
    return-void

    :cond_17
    iget-object v3, p0, Loh/d4$j;->b:Lsh/x;

    invoke-virtual {v3}, Lsh/x;->b()V

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_26} :catch_43

    iget-object v4, p0, Loh/d4$j;->e:Lkotlin/jvm/internal/a0;

    iget-object v5, p0, Loh/d4$j;->f:Ljh/j;

    const/16 v6, 0x8

    const/4 v7, 0x0

    iget-object v8, p0, Loh/d4$j;->d:Ljava/util/LinkedHashSet;

    if-eqz v3, :cond_102

    :try_start_31
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_46

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    goto :goto_47

    :catch_43
    move-exception v0

    goto/16 :goto_1b2

    :cond_46
    move-object v1, v8

    :goto_47
    iget-object v3, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_54
    :goto_54
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_74

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Ljh/j;

    sget-object v11, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sget-wide v13, Lag/g0;->a:J

    add-long/2addr v11, v13

    iget-wide v13, v10, Ljh/j;->h:J

    cmp-long v10, v11, v13

    if-gez v10, :cond_54

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_54

    :cond_74
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v9, 0x0

    :goto_79
    if-ge v9, v3, :cond_98

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Ljh/j;

    iget-object v11, v10, Ljh/j;->b:Lng/j;

    sget-object v12, Loh/d4$e;->a:[I

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    aget v11, v12, v11

    const/4 v12, 0x7

    if-ne v11, v12, :cond_94

    invoke-virtual {v8, v10}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_79

    :cond_94
    invoke-virtual {v1, v10}, Ljava/util/AbstractCollection;->add(Ljava/lang/Object;)Z

    goto :goto_79

    :cond_98
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_b2

    iget-object v3, v0, Loh/d4;->i0:Lmh/p;

    if-eqz v3, :cond_a9

    invoke-static {v1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lmh/p;->i(Ljava/util/List;)V

    :cond_a9
    iget-object v3, v0, Loh/d4;->g0:Landroid/view/View;

    if-nez v3, :cond_ae

    move-object v3, v2

    :cond_ae
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    goto :goto_ba

    :cond_b2
    iget-object v3, v0, Loh/d4;->g0:Landroid/view/View;

    if-nez v3, :cond_b7

    move-object v3, v2

    :cond_b7
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :goto_ba
    iget-object v3, v0, Loh/d4;->f0:Lmh/p;

    if-nez v3, :cond_bf

    move-object v3, v2

    :cond_bf
    iget-object v4, v3, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_c8

    goto :goto_d8

    :cond_c8
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface {v4, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v3, v3, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v4

    invoke-virtual {v3, v9, v4}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeInserted(II)V

    :goto_d8
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f1

    iget-object v1, v0, Loh/d4;->i0:Lmh/p;

    if-eqz v1, :cond_e8

    invoke-virtual {v1, v5, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    :cond_e8
    iget-object v1, v0, Loh/d4;->i0:Lmh/p;

    if-eqz v1, :cond_165

    invoke-virtual {v1}, Lmh/p;->e()V

    goto/16 :goto_165

    :cond_f1
    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_f6

    move-object v1, v2

    :cond_f6
    invoke-virtual {v1, v5, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v1, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_fe

    move-object v1, v2

    :cond_fe
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    goto :goto_165

    :cond_102
    iget-object v1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10f
    :goto_10f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Ljh/j;

    sget-object v10, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    sget-wide v12, Lag/g0;->a:J

    add-long/2addr v10, v12

    iget-wide v12, v9, Ljh/j;->h:J

    cmp-long v9, v10, v12

    if-gez v9, :cond_10f

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10f

    :cond_12f
    invoke-virtual {v8, v3}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_137

    move-object v1, v2

    :cond_137
    iget-object v3, v1, Lmh/p;->h:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_140

    goto :goto_150

    :cond_140
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {v3, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    iget-object v1, v1, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-interface {v8}, Ljava/util/Collection;->size()I

    move-result v3

    invoke-virtual {v1, v4, v3}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyItemRangeInserted(II)V

    :goto_150
    iget-object v1, v0, Loh/d4;->f0:Lmh/p;

    if-nez v1, :cond_155

    move-object v1, v2

    :cond_155
    new-instance v3, Loh/d4$h;

    invoke-direct {v3, v8}, Loh/d4$h;-><init>(Ljava/util/LinkedHashSet;)V

    invoke-virtual {v1, v5, v3}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object v1, v0, Loh/d4;->e0:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_162

    move-object v1, v2

    :cond_162
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_165
    :goto_165
    invoke-virtual {v8}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    const/16 v3, 0x14

    if-le v1, v3, :cond_1a9

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v8}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_176
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x3

    if-eqz v4, :cond_199

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljh/j;

    iget-object v4, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Lfg/c;->g()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_18e

    check-cast v4, Ljava/util/Collection;

    goto :goto_190

    :cond_18e
    sget-object v4, Ldc/u;->a:Ldc/u;

    :goto_190
    invoke-virtual {v1, v4}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v4

    if-lt v4, v5, :cond_176

    :cond_199
    iget-object v0, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v0, :cond_19e

    move-object v0, v2

    :cond_19e
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    move-result v1

    if-lt v1, v5, :cond_1a5

    const/4 v6, 0x0

    :cond_1a5
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1a9
    iget-object v0, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v0, :cond_1ae

    move-object v0, v2

    :cond_1ae
    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V
    :try_end_1b1
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_1b1} :catch_43

    return-void

    :goto_1b2
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.d4.k (oh.d4$k)
.class public final Loh/d4$k;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/x;

.field public final synthetic c:Loh/d4;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/x;Loh/d4;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$k;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Loh/d4$k;->b:Lsh/x;

    iput-object p3, p0, Loh/d4$k;->c:Loh/d4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget-object v0, p0, Loh/d4$k;->c:Loh/d4;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Loh/d4$k;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_e

    goto :goto_14

    :cond_e
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_15

    :goto_14
    return-void

    :cond_15
    iget-object v2, p0, Loh/d4$k;->b:Lsh/x;

    invoke-virtual {v2}, Lsh/x;->b()V

    sget-boolean v2, Lvh/m1;->a:Z

    invoke-virtual {v0}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130197

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget-object v2, v0, Loh/d4;->Z:Landroid/widget/TextView;

    if-nez v2, :cond_35

    move-object v2, v1

    :cond_35
    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    iget-object v0, v0, Loh/d4;->V:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-nez v0, :cond_3d

    move-object v0, v1

    :cond_3d
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_42} :catch_43

    return-void

    :catch_43
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.d4.l (oh.d4$l)
.class public final Loh/d4$l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/d4;


# direct methods
.method public constructor <init>(Loh/d4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d4$l;->a:Loh/d4;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Loh/d4$l;->a:Loh/d4;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    instance-of v3, v2, Lstudio/scillarium/ottnavigator/c;

    if-eqz v3, :cond_e

    check-cast v2, Lstudio/scillarium/ottnavigator/c;

    goto :goto_f

    :catch_c
    move-exception v0

    goto :goto_2b

    :cond_e
    move-object v2, v1

    :goto_f
    if-eqz v2, :cond_2a

    const-string v3, "vod"

    new-instance v4, Loh/d4;

    invoke-direct {v4}, Loh/d4;-><init>()V

    iget-object v0, v0, Loh/d4;->l0:Ljh/j;

    if-nez v0, :cond_1d

    move-object v0, v1

    :cond_1d
    iput-object v0, v4, Loh/d4;->q0:Ljh/j;

    sget-object v0, Lcc/r;->a:Lcc/r;

    new-instance v0, Ljd/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5, v0}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_2a} :catch_c

    :cond_2a
    return-void

    :goto_2b
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.z3 (oh.z3)
.class public final synthetic Loh/z3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Loh/d4;


# direct methods
.method public synthetic constructor <init>(Loh/d4;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/z3;->a:Loh/d4;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 12

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_87

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-lt p1, v0, :cond_1c

    sget-object p1, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_87

    goto/16 :goto_86

    :cond_1c
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    iget-object p3, p0, Loh/z3;->a:Loh/d4;

    const/4 v0, 0x0

    if-ne p1, v1, :cond_56

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_87

    iget-object p1, p3, Loh/d4;->i0:Lmh/p;

    if-eqz p1, :cond_86

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Ljh/j;

    if-eqz v3, :cond_86

    invoke-virtual {p3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    iget-object p1, p3, Loh/d4;->l0:Ljh/j;

    if-nez p1, :cond_48

    move-object v4, v0

    goto :goto_49

    :cond_48
    move-object v4, p1

    :goto_49
    new-instance v6, Lgh/k;

    const/4 p1, 0x7

    invoke-direct {v6, p3, p1}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    const/16 v7, 0x8

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    return v1

    :cond_56
    const/16 p1, 0x52

    if-ne p2, p1, :cond_7f

    iget-object p1, p3, Loh/d4;->i0:Lmh/p;

    if-eqz p1, :cond_86

    invoke-virtual {p1}, Lmh/p;->h()Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Ljh/j;

    if-eqz v3, :cond_86

    invoke-virtual {p3}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    iget-object p1, p3, Loh/d4;->l0:Ljh/j;

    if-nez p1, :cond_71

    move-object v4, v0

    goto :goto_72

    :cond_71
    move-object v4, p1

    :goto_72
    new-instance v6, Loh/x3;

    const/4 p1, 0x0

    invoke-direct {v6, p3, p1}, Loh/x3;-><init>(Loh/d4;I)V

    const/16 v7, 0x8

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Loh/u3;->b(Landroid/app/Activity;Ljh/j;Ljh/j;ZLpc/a;I)V

    return v1

    :cond_7f
    const/4 p1, 0x7

    if-gt p1, p2, :cond_87

    const/16 p1, 0x11

    if-ge p2, p1, :cond_87

    :cond_86
    :goto_86
    return v1

    :cond_87
    const/4 p1, 0x0

    return p1
.end method
