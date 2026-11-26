###### Class com.google.android.material.textfield.u (com.google.android.material.textfield.u)
.class public final Lcom/google/android/material/textfield/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;


# direct methods
.method public constructor <init>(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/material/textfield/u;->a:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object p1, p0, Lcom/google/android/material/textfield/u;->a:Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;

    iget-object v0, p1, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->e:Landroidx/appcompat/widget/f0;

    const/4 v1, 0x0

    if-gez p3, :cond_18

    iget-object v2, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {v2}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v2

    if-nez v2, :cond_11

    move-object v2, v1

    goto :goto_20

    :cond_11
    iget-object v2, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {v2}, Landroid/widget/AdapterView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v2

    goto :goto_20

    :cond_18
    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v2

    invoke-interface {v2, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    :goto_20
    invoke-static {p1, v2}, Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;->a(Lcom/google/android/material/textfield/MaterialAutoCompleteTextView;Ljava/lang/Object;)Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/widget/AutoCompleteTextView;->setText(Ljava/lang/CharSequence;Z)V

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getOnItemClickListener()Landroid/widget/AdapterView$OnItemClickListener;

    move-result-object v4

    if-eqz v4, :cond_71

    if-eqz p2, :cond_37

    if-gez p3, :cond_33

    goto :goto_37

    :cond_33
    :goto_33
    move-object v6, p2

    move v7, p3

    move-wide v8, p4

    goto :goto_6c

    :cond_37
    :goto_37
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-nez p1, :cond_41

    move-object p2, v1

    goto :goto_48

    :cond_41
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedView()Landroid/view/View;

    move-result-object p1

    move-object p2, p1

    :goto_48
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-nez p1, :cond_53

    const/4 p1, -0x1

    const/4 p3, -0x1

    goto :goto_5a

    :cond_53
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p1

    move p3, p1

    :goto_5a
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->z:Landroidx/appcompat/widget/k;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-nez p1, :cond_65

    const-wide/high16 p4, -0x8000000000000000L

    goto :goto_33

    :cond_65
    iget-object p1, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getSelectedItemId()J

    move-result-wide p4

    goto :goto_33

    :goto_6c
    iget-object v5, v0, Landroidx/appcompat/widget/f0;->c:Landroidx/appcompat/widget/DropDownListView;

    invoke-interface/range {v4 .. v9}, Landroid/widget/AdapterView$OnItemClickListener;->onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    :cond_71
    invoke-virtual {v0}, Landroidx/appcompat/widget/f0;->dismiss()V

    return-void
.end method
