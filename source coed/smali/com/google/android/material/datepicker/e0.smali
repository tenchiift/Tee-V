###### Class com.google.android.material.datepicker.e0 (com.google.android.material.datepicker.e0)
.class public final Lcom/google/android/material/datepicker/e0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/google/android/material/datepicker/f0;


# direct methods
.method public constructor <init>(Lcom/google/android/material/datepicker/f0;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/datepicker/e0;->b:Lcom/google/android/material/datepicker/f0;

    iput p2, p0, Lcom/google/android/material/datepicker/e0;->a:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object p1, p0, Lcom/google/android/material/datepicker/e0;->b:Lcom/google/android/material/datepicker/f0;

    iget-object p1, p1, Lcom/google/android/material/datepicker/f0;->i:Lcom/google/android/material/datepicker/g;

    iget-object v0, p1, Lcom/google/android/material/datepicker/g;->a0:Lcom/google/android/material/datepicker/Month;

    iget v0, v0, Lcom/google/android/material/datepicker/Month;->b:I

    iget v1, p0, Lcom/google/android/material/datepicker/e0;->a:I

    invoke-static {v1, v0}, Lcom/google/android/material/datepicker/Month;->a(II)Lcom/google/android/material/datepicker/Month;

    move-result-object v0

    iget-object v1, p1, Lcom/google/android/material/datepicker/g;->Y:Lcom/google/android/material/datepicker/CalendarConstraints;

    iget-object v2, v1, Lcom/google/android/material/datepicker/CalendarConstraints;->b:Lcom/google/android/material/datepicker/Month;

    iget-object v1, v1, Lcom/google/android/material/datepicker/CalendarConstraints;->a:Lcom/google/android/material/datepicker/Month;

    iget-object v3, v0, Lcom/google/android/material/datepicker/Month;->a:Ljava/util/Calendar;

    iget-object v4, v1, Lcom/google/android/material/datepicker/Month;->a:Ljava/util/Calendar;

    invoke-virtual {v3, v4}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v4

    if-gez v4, :cond_20

    move-object v0, v1

    goto :goto_29

    :cond_20
    iget-object v1, v2, Lcom/google/android/material/datepicker/Month;->a:Ljava/util/Calendar;

    invoke-virtual {v3, v1}, Ljava/util/Calendar;->compareTo(Ljava/util/Calendar;)I

    move-result v1

    if-lez v1, :cond_29

    move-object v0, v2

    :cond_29
    :goto_29
    invoke-virtual {p1, v0}, Lcom/google/android/material/datepicker/g;->Q(Lcom/google/android/material/datepicker/Month;)V

    sget-object v0, Lcom/google/android/material/datepicker/g$d;->a:Lcom/google/android/material/datepicker/g$d;

    invoke-virtual {p1, v0}, Lcom/google/android/material/datepicker/g;->R(Lcom/google/android/material/datepicker/g$d;)V

    iget-object p1, p1, Lcom/google/android/material/datepicker/g;->j0:Lcom/google/android/material/button/MaterialButton;

    if-eqz p1, :cond_3a

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->sendAccessibilityEvent(I)V

    :cond_3a
    return-void
.end method
