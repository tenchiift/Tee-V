###### Class com.google.android.material.datepicker.MaterialCalendarGridView (com.google.android.material.datepicker.MaterialCalendarGridView)
.class final Lcom/google/android/material/datepicker/MaterialCalendarGridView;
.super Landroid/widget/GridView;


# instance fields
.field public final a:Ljava/util/Calendar;

.field public final b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/GridView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    invoke-static {p1}, Lcom/google/android/material/datepicker/d0;->e(Ljava/util/Calendar;)Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a:Ljava/util/Calendar;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x101020d

    invoke-static {p2, p1}, Lcom/google/android/material/datepicker/s;->T(ILandroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_24

    const p1, 0x7f0a03ea

    invoke-virtual {p0, p1}, Landroid/view/View;->setNextFocusLeftId(I)V

    const p1, 0x7f0a0582

    invoke-virtual {p0, p1}, Landroid/view/View;->setNextFocusRightId(I)V

    :cond_24
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f040492

    invoke-static {p2, p1}, Lcom/google/android/material/datepicker/s;->T(ILandroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b:Z

    new-instance p1, Lcom/google/android/material/datepicker/n;

    invoke-direct {p1}, Lt0/a;-><init>()V

    invoke-static {p0, p1}, Lt0/i0;->q(Landroid/view/View;Lt0/a;)V

    return-void
.end method


# virtual methods
.method public final a()Lcom/google/android/material/datepicker/v;
    .registers 2

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/v;

    return-object v0
.end method

.method public final b(I)Landroid/view/View;
    .registers 3

    invoke-virtual {p0}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final getAdapter()Landroid/widget/Adapter;
    .registers 2

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/v;

    return-object v0
.end method

.method public final getAdapter()Landroid/widget/ListAdapter;
    .registers 2

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/v;

    return-object v0
.end method

.method public final onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/GridView;->onAttachedToWindow()V

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/v;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 31

    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroid/widget/GridView;->onDraw(Landroid/graphics/Canvas;)V

    invoke-super {v0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/datepicker/v;

    iget-object v2, v1, Lcom/google/android/material/datepicker/v;->b:Lcom/google/android/material/datepicker/DateSelector;

    iget-object v3, v1, Lcom/google/android/material/datepicker/v;->a:Lcom/google/android/material/datepicker/Month;

    iget-object v4, v1, Lcom/google/android/material/datepicker/v;->d:Lcom/google/android/material/datepicker/b;

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result v5

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getFirstVisiblePosition()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->c()I

    move-result v6

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getLastVisiblePosition()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {v1, v5}, Lcom/google/android/material/datepicker/v;->b(I)Ljava/lang/Long;

    move-result-object v7

    invoke-virtual {v1, v6}, Lcom/google/android/material/datepicker/v;->b(I)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v2}, Lcom/google/android/material/datepicker/DateSelector;->x()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_39
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1aa

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ls0/c;

    iget-object v10, v9, Ls0/c;->a:Ljava/lang/Object;

    iget-object v9, v9, Ls0/c;->b:Ljava/lang/Object;

    if-eqz v10, :cond_1a6

    if-nez v9, :cond_4e

    goto :goto_39

    :cond_4e
    check-cast v10, Ljava/lang/Long;

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v13

    if-eqz v7, :cond_76

    if-eqz v8, :cond_76

    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v17

    cmp-long v10, v15, v17

    if-gtz v10, :cond_76

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v15

    cmp-long v17, v9, v15

    if-gez v17, :cond_7d

    :cond_76
    move-object/from16 v20, v1

    move-object/from16 v16, v2

    move-object v14, v3

    goto/16 :goto_19d

    :cond_7d
    invoke-virtual {v0}, Landroid/view/View;->getLayoutDirection()I

    move-result v9

    const/4 v15, 0x1

    if-ne v9, v15, :cond_86

    const/4 v9, 0x1

    goto :goto_87

    :cond_86
    const/4 v9, 0x0

    :goto_87
    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    const/4 v10, 0x5

    const/16 v19, 0x1

    iget-object v15, v0, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->a:Ljava/util/Calendar;

    cmp-long v20, v11, v16

    if-gez v20, :cond_b5

    iget v11, v3, Lcom/google/android/material/datepicker/Month;->d:I

    rem-int v11, v5, v11

    if-nez v11, :cond_9c

    const/4 v11, 0x0

    goto :goto_b3

    :cond_9c
    if-nez v9, :cond_a9

    add-int/lit8 v11, v5, -0x1

    invoke-virtual {v0, v11}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getRight()I

    move-result v11

    goto :goto_b3

    :cond_a9
    add-int/lit8 v11, v5, -0x1

    invoke-virtual {v0, v11}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getLeft()I

    move-result v11

    :goto_b3
    move v12, v5

    goto :goto_d3

    :cond_b5
    invoke-virtual {v15, v11, v12}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v15, v10}, Ljava/util/Calendar;->get(I)I

    move-result v11

    add-int/lit8 v11, v11, -0x1

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result v12

    add-int/2addr v12, v11

    invoke-virtual {v0, v12}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/View;->getLeft()I

    move-result v16

    invoke-virtual {v11}, Landroid/view/View;->getWidth()I

    move-result v11

    div-int/lit8 v11, v11, 0x2

    add-int v11, v11, v16

    :goto_d3
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v16

    cmp-long v20, v13, v16

    if-lez v20, :cond_fc

    add-int/lit8 v10, v6, 0x1

    iget v13, v3, Lcom/google/android/material/datepicker/Month;->d:I

    rem-int/2addr v10, v13

    if-nez v10, :cond_e7

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v10

    goto :goto_fa

    :cond_e7
    if-nez v9, :cond_f2

    invoke-virtual {v0, v6}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getRight()I

    move-result v10

    goto :goto_fa

    :cond_f2
    invoke-virtual {v0, v6}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLeft()I

    move-result v10

    :goto_fa
    move v13, v6

    goto :goto_119

    :cond_fc
    invoke-virtual {v15, v13, v14}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v15, v10}, Ljava/util/Calendar;->get(I)I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result v13

    add-int/2addr v13, v10

    invoke-virtual {v0, v13}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v10}, Landroid/view/View;->getLeft()I

    move-result v14

    invoke-virtual {v10}, Landroid/view/View;->getWidth()I

    move-result v10

    div-int/lit8 v10, v10, 0x2

    add-int/2addr v10, v14

    :goto_119
    invoke-virtual {v1, v12}, Lcom/google/android/material/datepicker/v;->getItemId(I)J

    move-result-wide v14

    long-to-int v15, v14

    move-object/from16 v16, v2

    move-object v14, v3

    invoke-virtual {v1, v13}, Lcom/google/android/material/datepicker/v;->getItemId(I)J

    move-result-wide v2

    long-to-int v3, v2

    :goto_126
    if-gt v15, v3, :cond_196

    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v2

    mul-int v2, v2, v15

    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v17

    add-int v17, v17, v2

    move-object/from16 v20, v1

    add-int/lit8 v1, v17, -0x1

    invoke-virtual {v0, v2}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b(I)Landroid/view/View;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/view/View;->getTop()I

    move-result v21

    iget-object v0, v4, Lcom/google/android/material/datepicker/b;->a:Lcom/google/android/material/datepicker/a;

    iget-object v0, v0, Lcom/google/android/material/datepicker/a;->a:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    add-int v0, v21, v0

    invoke-virtual/range {v17 .. v17}, Landroid/view/View;->getBottom()I

    move-result v17

    move/from16 v21, v3

    iget-object v3, v4, Lcom/google/android/material/datepicker/b;->a:Lcom/google/android/material/datepicker/a;

    iget-object v3, v3, Lcom/google/android/material/datepicker/a;->a:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    sub-int v3, v17, v3

    if-nez v9, :cond_166

    if-le v2, v12, :cond_15c

    const/4 v2, 0x0

    goto :goto_15d

    :cond_15c
    move v2, v11

    :goto_15d
    if-le v13, v1, :cond_164

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v1

    goto :goto_178

    :cond_164
    move v1, v10

    goto :goto_178

    :cond_166
    if-le v13, v1, :cond_16a

    const/4 v1, 0x0

    goto :goto_16b

    :cond_16a
    move v1, v10

    :goto_16b
    if-le v2, v12, :cond_172

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v2

    goto :goto_173

    :cond_172
    move v2, v11

    :goto_173
    move/from16 v28, v2

    move v2, v1

    move/from16 v1, v28

    :goto_178
    int-to-float v2, v2

    int-to-float v0, v0

    int-to-float v1, v1

    int-to-float v3, v3

    move/from16 v24, v0

    iget-object v0, v4, Lcom/google/android/material/datepicker/b;->h:Landroid/graphics/Paint;

    move-object/from16 v22, p1

    move-object/from16 v27, v0

    move/from16 v25, v1

    move/from16 v23, v2

    move/from16 v26, v3

    invoke-virtual/range {v22 .. v27}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, v20

    move/from16 v3, v21

    goto :goto_126

    :cond_196
    move-object/from16 v0, p0

    move-object v3, v14

    move-object/from16 v2, v16

    goto/16 :goto_39

    :goto_19d
    move-object/from16 v0, p0

    move-object v3, v14

    move-object/from16 v2, v16

    move-object/from16 v1, v20

    goto/16 :goto_39

    :cond_1a6
    move-object/from16 v0, p0

    goto/16 :goto_39

    :cond_1aa
    return-void
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4

    if-eqz p1, :cond_2b

    const/16 p1, 0x21

    if-ne p2, p1, :cond_14

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/v;->c()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->setSelection(I)V

    return-void

    :cond_14
    const/16 p1, 0x82

    if-ne p2, p1, :cond_26

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->setSelection(I)V

    return-void

    :cond_26
    const/4 p1, 0x1

    invoke-super {p0, p1, p2, p3}, Landroid/widget/GridView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void

    :cond_2b
    const/4 p1, 0x0

    invoke-super {p0, p1, p2, p3}, Landroid/widget/GridView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 6

    invoke-super {p0, p1, p2}, Landroid/widget/GridView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p2

    const/4 v0, 0x0

    if-nez p2, :cond_8

    return v0

    :cond_8
    invoke-virtual {p0}, Landroid/widget/AdapterView;->getSelectedItemPosition()I

    move-result p2

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq p2, v1, :cond_3c

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result v1

    if-lt p2, v1, :cond_29

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {v1}, Lcom/google/android/material/datepicker/v;->c()I

    move-result v1

    if-gt p2, v1, :cond_29

    goto :goto_3c

    :cond_29
    const/16 p2, 0x13

    if-ne p2, p1, :cond_3b

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->setSelection(I)V

    return v2

    :cond_3b
    return v0

    :cond_3c
    :goto_3c
    return v2
.end method

.method public final onMeasure(II)V
    .registers 4

    iget-boolean v0, p0, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->b:Z

    if-eqz v0, :cond_1b

    const p2, 0xffffff

    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/GridView;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void

    :cond_1b
    invoke-super {p0, p1, p2}, Landroid/widget/GridView;->onMeasure(II)V

    return-void
.end method

.method public final bridge synthetic setAdapter(Landroid/widget/Adapter;)V
    .registers 2

    check-cast p1, Landroid/widget/ListAdapter;

    invoke-virtual {p0, p1}, Lcom/google/android/material/datepicker/MaterialCalendarGridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method public final setAdapter(Landroid/widget/ListAdapter;)V
    .registers 6

    instance-of v0, p1, Lcom/google/android/material/datepicker/v;

    if-eqz v0, :cond_8

    invoke-super {p0, p1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-class v0, Lcom/google/android/material/datepicker/MaterialCalendarGridView;

    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    const-class v1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "%1$s must have its Adapter set to a %2$s"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final setSelection(I)V
    .registers 3

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/datepicker/v;

    invoke-virtual {v0}, Lcom/google/android/material/datepicker/v;->a()I

    move-result v0

    if-ge p1, v0, :cond_1a

    invoke-super {p0}, Landroid/widget/GridView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/datepicker/v;

    invoke-virtual {p1}, Lcom/google/android/material/datepicker/v;->a()I

    move-result p1

    invoke-super {p0, p1}, Landroid/widget/GridView;->setSelection(I)V

    return-void

    :cond_1a
    invoke-super {p0, p1}, Landroid/widget/GridView;->setSelection(I)V

    return-void
.end method
