###### Class u0.a (u0.a)
.class public final Lu0/a;
.super Landroid/text/style/ClickableSpan;


# instance fields
.field public final a:I

.field public final b:Lu0/b;

.field public final c:I


# direct methods
.method public constructor <init>(ILu0/b;I)V
    .registers 4

    invoke-direct {p0}, Landroid/text/style/ClickableSpan;-><init>()V

    iput p1, p0, Lu0/a;->a:I

    iput-object p2, p0, Lu0/a;->b:Lu0/b;

    iput p3, p0, Lu0/a;->c:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v0, "ACCESSIBILITY_CLICKABLE_SPAN_ID"

    iget v1, p0, Lu0/a;->a:I

    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    iget v0, p0, Lu0/a;->c:I

    iget-object v1, p0, Lu0/a;->b:Lu0/b;

    iget-object v1, v1, Lu0/b;->a:Landroid/view/accessibility/AccessibilityNodeInfo;

    invoke-virtual {v1, v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->performAction(ILandroid/os/Bundle;)Z

    return-void
.end method
