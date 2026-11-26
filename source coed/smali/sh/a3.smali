###### Class sh.a3 (sh.a3)
.class public final Lsh/a3;
.super Lsh/d;


# instance fields
.field public final e:Ljava/lang/String;

.field public final f:Z

.field public final g:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:Ljava/lang/String;

.field public k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public l:Landroid/widget/EditText;

.field public m:Landroid/view/View;

.field public final n:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLhh/p;I)V
    .registers 8

    and-int/lit8 v0, p4, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    const/4 p2, 0x0

    :cond_6
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_b

    const/4 p3, 0x0

    :cond_b
    and-int/lit8 p4, p4, 0x8

    const/4 v0, 0x1

    if-eqz p4, :cond_12

    const/4 p4, 0x1

    goto :goto_13

    :cond_12
    const/4 p4, 0x0

    :goto_13
    const/16 v2, 0x11

    invoke-direct {p0, v2}, Lsh/d;-><init>(I)V

    iput-object p1, p0, Lsh/a3;->e:Ljava/lang/String;

    iput-boolean p2, p0, Lsh/a3;->f:Z

    iput-object p3, p0, Lsh/a3;->g:Lpc/l;

    const-string p1, ""

    iput-object p1, p0, Lsh/a3;->i:Ljava/lang/String;

    sget-object p1, Ldc/u;->a:Ldc/u;

    iput-object p1, p0, Lsh/a3;->k:Ljava/util/List;

    if-eqz p4, :cond_31

    sget-object p1, Lkg/g3;->l3:Lkg/g3;

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_31

    const/4 v1, 0x1

    :cond_31
    iput-boolean v1, p0, Lsh/a3;->n:Z

    return-void
.end method

.method public static p(Lsh/a3;Ljava/lang/CharSequence;I)V
    .registers 5

    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 p2, p2, 0x2

    if-eqz p2, :cond_b

    goto :goto_d

    :cond_b
    const-string v1, "2:30"

    :goto_d
    if-eqz p1, :cond_1b

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lsh/a3;->h:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lsh/a3;->i:Ljava/lang/String;

    :cond_1b
    iput-object v1, p0, Lsh/a3;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final g()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final h()I
    .registers 2

    const v0, 0x7f0d0081

    return v0
.end method

.method public final j(ILandroid/view/KeyEvent;)V
    .registers 4

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p2

    if-nez p2, :cond_4c

    const/16 p2, 0x55

    const/4 v0, 0x0

    if-eq p1, p2, :cond_43

    const/16 p2, 0x59

    if-eq p1, p2, :cond_24

    const/16 p2, 0x5a

    if-eq p1, p2, :cond_14

    goto :goto_4c

    :cond_14
    iget-object p1, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez p1, :cond_19

    goto :goto_1a

    :cond_19
    move-object v0, p1

    :goto_1a
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/16 p2, 0x20

    invoke-interface {p1, p2}, Landroid/text/Editable;->append(C)Landroid/text/Editable;

    goto :goto_4c

    :cond_24
    iget-object p1, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez p1, :cond_29

    move-object p1, v0

    :cond_29
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_4c

    iget-object p2, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez p2, :cond_38

    goto :goto_39

    :cond_38
    move-object v0, p2

    :goto_39
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    add-int/lit8 v0, p1, -0x1

    invoke-interface {p2, v0, p1}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    goto :goto_4c

    :cond_43
    iget-object p1, p0, Lsh/a3;->m:Landroid/view/View;

    if-nez p1, :cond_48

    goto :goto_49

    :cond_48
    move-object v0, p1

    :goto_49
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_4c
    :goto_4c
    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d0082

    return v0
.end method

.method public final o(Landroid/content/Context;)V
    .registers 4

    const-string v0, "input_method"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object v0, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v0, :cond_d

    const/4 v0, 0x0

    :cond_d
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public final q(Landroid/app/Activity;Lpc/a;Lpc/l;)V
    .registers 14
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Lpc/a<",
            "Lcc/r;",
            ">;",
            "Lpc/l<",
            "-",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    move-object v0, v1

    :goto_12
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1d

    const/16 v2, 0x20

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_1d
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_22

    goto :goto_23

    :cond_22
    move-object v0, v1

    :goto_23
    const v2, 0x7f0a121a

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lsh/a3;->e:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_36

    goto :goto_37

    :cond_36
    move-object v0, v1

    :goto_37
    const v2, 0x7f0a0faa

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p0, Lsh/a3;->j:Ljava/lang/String;

    const/4 v3, 0x0

    const/16 v4, 0x8

    if-eqz v2, :cond_72

    invoke-static {v2}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    goto :goto_72

    :cond_4e
    const v2, 0x7f13019c

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Lsh/a3;->j:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    goto :goto_75

    :cond_72
    :goto_72
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_75
    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v0, v1

    :goto_7b
    const v2, 0x7f0a071e

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lsh/a3;->l:Landroid/widget/EditText;

    new-instance v2, Lsh/x2;

    invoke-direct {v2, p0, p1}, Lsh/x2;-><init>(Lsh/a3;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    iget-object v0, p0, Lsh/a3;->g:Lpc/l;

    if-eqz v0, :cond_9f

    iget-object v0, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v0, :cond_97

    move-object v0, v1

    :cond_97
    new-instance v2, Lsh/a3$a;

    invoke-direct {v2, p0}, Lsh/a3$a;-><init>(Lsh/a3;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_9f
    iget-object v0, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v0, :cond_a4

    move-object v0, v1

    :cond_a4
    iget-object v2, p0, Lsh/a3;->i:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x2

    iget-boolean v2, p0, Lsh/a3;->f:Z

    if-eqz v2, :cond_b6

    iget-object v5, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v5, :cond_b3

    move-object v5, v1

    :cond_b3
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setInputType(I)V

    :cond_b6
    iget-object v5, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez v5, :cond_bb

    move-object v5, v1

    :cond_bb
    invoke-virtual {v5}, Landroid/widget/EditText;->selectAll()V

    iget-object v5, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_c3

    goto :goto_c4

    :cond_c3
    move-object v5, v1

    :goto_c4
    const v6, 0x7f0a0359

    invoke-virtual {v5, v6}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lsh/a3;->m:Landroid/view/View;

    const/4 v6, 0x1

    new-array v7, v6, [Landroid/view/View;

    aput-object v5, v7, v3

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v5, p0, Lsh/a3;->m:Landroid/view/View;

    if-nez v5, :cond_da

    move-object v5, v1

    :cond_da
    new-instance v7, Loh/q3;

    invoke-direct {v7, v0, p0, p3}, Loh/q3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v5, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v5, :cond_e7

    goto :goto_e8

    :cond_e7
    move-object v5, v1

    :goto_e8
    const v7, 0x7f0a035d

    invoke-virtual {v5, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v5

    new-array v7, v6, [Landroid/view/View;

    aput-object v5, v7, v3

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lsh/y2;

    invoke-direct {v7, p2, p0, p3}, Lsh/y2;-><init>(Lpc/a;Lsh/a3;Lpc/l;)V

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p2, Lkotlin/jvm/internal/a0;

    invoke-direct {p2}, Lkotlin/jvm/internal/a0;-><init>()V

    :try_start_103
    const-string p3, "clipboard"

    invoke-virtual {p1, p3}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    if-eqz p3, :cond_190

    invoke-virtual {p3}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v5

    if-eqz v5, :cond_190

    invoke-virtual {p3}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object p3

    if-eqz p3, :cond_190

    invoke-virtual {p3, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v5

    invoke-virtual {p3}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v7

    const-string v8, "text/uri-list"

    invoke-virtual {v7, v8}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_138

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p3

    if-eqz p3, :cond_136

    invoke-virtual {p3}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_14e

    :catch_134
    move-exception p3

    goto :goto_18d

    :cond_136
    move-object p3, v1

    goto :goto_14e

    :cond_138
    invoke-virtual {p3}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object p3

    const-string v7, "text/plain"

    invoke-virtual {p3, v7}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_136

    invoke-virtual {v5}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    if-eqz p3, :cond_136

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_14e
    if-nez p3, :cond_158

    invoke-virtual {v5, p1}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_158
    invoke-static {p3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v2, :cond_190

    if-eqz p3, :cond_185

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v7, 0x0

    :goto_16c
    if-ge v7, v5, :cond_180

    invoke-virtual {p3, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    const/16 v9, 0x30

    if-gt v9, v8, :cond_17d

    const/16 v9, 0x3a

    if-ge v8, v9, :cond_17d

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/Appendable;

    :cond_17d
    add-int/lit8 v7, v7, 0x1

    goto :goto_16c

    :cond_180
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    goto :goto_186

    :cond_185
    move-object p3, v1

    :goto_186
    invoke-static {p3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;
    :try_end_18c
    .catch Ljava/lang/Exception; {:try_start_103 .. :try_end_18c} :catch_134

    goto :goto_190

    :goto_18d
    invoke-static {p3, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_190
    :goto_190
    iget-object p3, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p3, :cond_195

    goto :goto_196

    :cond_195
    move-object p3, v1

    :goto_196
    const v2, 0x7f0a036d

    invoke-virtual {p3, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p3

    sget-boolean v2, Lvh/m1;->a:Z

    new-array v2, v6, [Landroid/view/View;

    aput-object p3, v2, v3

    invoke-static {v2}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {p3, v4}, Landroid/view/View;->setVisibility(I)V

    new-instance v2, Ljg/v1;

    invoke-direct {v2, v0, p1, p0}, Ljg/v1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p3, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_1b6

    goto :goto_1b7

    :cond_1b6
    move-object v0, v1

    :goto_1b7
    const v2, 0x7f0a036a

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iget-object v2, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v2, :cond_1d2

    new-array v2, v6, [Landroid/view/View;

    aput-object v0, v2, v3

    invoke-static {v2}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v2, Lsh/z2;

    invoke-direct {v2, p0, p2, p1}, Lsh/z2;-><init>(Lsh/a3;Lkotlin/jvm/internal/a0;Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1d5

    :cond_1d2
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_1d5
    iget-object p2, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p2, :cond_1da

    goto :goto_1db

    :cond_1da
    move-object p2, v1

    :goto_1db
    const v0, 0x7f0a0379

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_1f8

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->e()Z

    move-result v0

    if-nez v0, :cond_1f0

    invoke-virtual {p2, v4}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1f8

    :cond_1f0
    new-instance v0, Loh/c4;

    invoke-direct {v0, v6, p1, p0}, Loh/c4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1f8
    :goto_1f8
    iget-object p1, p0, Lsh/a3;->l:Landroid/widget/EditText;

    if-nez p1, :cond_1fd

    move-object p1, v1

    :cond_1fd
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz p1, :cond_205

    move-object v1, p1

    :cond_205
    invoke-virtual {v1}, Lsh/w4;->show()V

    iget-boolean p1, p0, Lsh/a3;->n:Z

    if-eqz p1, :cond_215

    new-instance p1, Ljg/q0;

    const/4 p2, 0x6

    invoke-direct {p1, p2, p0, p3}, Ljg/q0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1}, Lag/g0;->d(Lpc/a;)V

    :cond_215
    return-void
.end method

###### Class sh.a3.a (sh.a3$a)
.class public final Lsh/a3$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lsh/a3;


# direct methods
.method public constructor <init>(Lsh/a3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/a3$a;->a:Lsh/a3;

    return-void
.end method


# virtual methods
.method public final afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public final beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public final onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_11

    goto :goto_12

    :cond_11
    const/4 p1, 0x0

    :goto_12
    if-eqz p1, :cond_1b

    iget-object p2, p0, Lsh/a3$a;->a:Lsh/a3;

    iget-object p2, p2, Lsh/a3;->g:Lpc/l;

    invoke-interface {p2, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    return-void
.end method

###### Class sh.a3.b (sh.a3$b)
.class public final Lsh/a3$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/a3$b;->a:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lsh/a3$b;->a:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class sh.x2 (sh.x2)
.class public final synthetic Lsh/x2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic a:Lsh/a3;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lsh/a3;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/x2;->a:Lsh/a3;

    iput-object p2, p0, Lsh/x2;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .registers 4

    and-int/lit16 p1, p2, 0xff

    if-nez p1, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget-object p1, p0, Lsh/x2;->a:Lsh/a3;

    iget-object p2, p0, Lsh/x2;->b:Landroid/app/Activity;

    invoke-virtual {p1, p2}, Lsh/a3;->o(Landroid/content/Context;)V

    iget-object p1, p1, Lsh/a3;->m:Landroid/view/View;

    if-nez p1, :cond_12

    const/4 p1, 0x0

    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    const/4 p1, 0x1

    return p1
.end method

###### Class sh.y2 (sh.y2)
.class public final synthetic Lsh/y2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lpc/a;

.field public final synthetic b:Lsh/a3;

.field public final synthetic c:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lpc/a;Lsh/a3;Lpc/l;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/y2;->a:Lpc/a;

    iput-object p2, p0, Lsh/y2;->b:Lsh/a3;

    iput-object p3, p0, Lsh/y2;->c:Lpc/l;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lsh/y2;->a:Lpc/a;

    iget-object v0, p0, Lsh/y2;->b:Lsh/a3;

    if-eqz p1, :cond_a

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    goto :goto_13

    :cond_a
    iget-object p1, v0, Lsh/a3;->h:Ljava/lang/String;

    if-eqz p1, :cond_13

    iget-object v1, p0, Lsh/y2;->c:Lpc/l;

    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_13
    :goto_13
    invoke-virtual {v0}, Lsh/d;->d()V

    return-void
.end method

###### Class sh.z2 (sh.z2)
.class public final synthetic Lsh/z2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Lsh/a3;

.field public final synthetic b:Lkotlin/jvm/internal/a0;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Lsh/a3;Lkotlin/jvm/internal/a0;Landroid/app/Activity;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/z2;->a:Lsh/a3;

    iput-object p2, p0, Lsh/z2;->b:Lkotlin/jvm/internal/a0;

    iput-object p3, p0, Lsh/z2;->c:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object p1, p0, Lsh/z2;->a:Lsh/a3;

    iget-object v0, p1, Lsh/a3;->l:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    move-object v0, v1

    :cond_8
    iget-object v2, p0, Lsh/z2;->b:Lkotlin/jvm/internal/a0;

    iget-object v2, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lsh/z2;->c:Landroid/app/Activity;

    invoke-virtual {p1, v0}, Lsh/a3;->o(Landroid/content/Context;)V

    iget-object p1, p1, Lsh/a3;->m:Landroid/view/View;

    if-nez p1, :cond_1b

    goto :goto_1c

    :cond_1b
    move-object v1, p1

    :goto_1c
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    return-void
.end method
