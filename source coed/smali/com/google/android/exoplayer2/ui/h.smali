###### Class com.google.android.exoplayer2.ui.h (com.google.android.exoplayer2.ui.h)
.class public final synthetic Lcom/google/android/exoplayer2/ui/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    check-cast p1, Lcom/google/android/exoplayer2/ui/f$b;

    check-cast p2, Lcom/google/android/exoplayer2/ui/f$b;

    iget v0, p2, Lcom/google/android/exoplayer2/ui/f$b;->a:I

    iget v1, p1, Lcom/google/android/exoplayer2/ui/f$b;->a:I

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_f

    return v0

    :cond_f
    iget-object v0, p2, Lcom/google/android/exoplayer2/ui/f$b;->c:Ljava/lang/String;

    iget-object v1, p1, Lcom/google/android/exoplayer2/ui/f$b;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1a

    return v0

    :cond_1a
    iget-object p2, p2, Lcom/google/android/exoplayer2/ui/f$b;->d:Ljava/lang/String;

    iget-object p1, p1, Lcom/google/android/exoplayer2/ui/f$b;->d:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method
