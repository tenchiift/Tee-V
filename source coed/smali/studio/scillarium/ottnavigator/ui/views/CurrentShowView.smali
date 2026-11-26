###### Class studio.scillarium.ottnavigator.ui.views.CurrentShowView (studio.scillarium.ottnavigator.ui.views.CurrentShowView)
.class public Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;
.super Landroid/widget/LinearLayout;


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->a()I

    move-result p2

    invoke-static {p1, p2, p0}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a05f5

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->a:Landroid/widget/TextView;

    const p1, 0x7f0a0baf

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    return-void
.end method


# virtual methods
.method public a()I
    .registers 2

    const v0, 0x7f0d0066

    return v0
.end method

.method public final b(Lng/h;Z)V
    .registers 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    const/16 v0, 0x8

    if-eqz p1, :cond_50

    invoke-virtual {p1}, Lng/h;->x()Z

    move-result v1

    if-nez v1, :cond_50

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->a:Landroid/widget/TextView;

    invoke-virtual {p1}, Lng/h;->u()J

    move-result-wide v3

    sget-boolean v5, Lvh/j1;->a:Z

    invoke-static {v3, v4, v5}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lng/h;->v()J

    move-result-wide v4

    sget-boolean v6, Lvh/j1;->a:Z

    invoke-static {v4, v5, v6}, Lvh/j1;->f(JZ)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_4a

    iget-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    const-wide/16 v2, 0x0

    invoke-virtual {p2, p1, v2, v3}, Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;->b(Lng/h;J)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_4a
    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b:Lstudio/scillarium/ottnavigator/ui/views/LiveProgressView;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_50
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
