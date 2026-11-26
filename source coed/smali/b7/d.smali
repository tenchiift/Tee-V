###### Class b7.d (b7.d)
.class public final synthetic Lb7/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Integer;

    sget-object p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->f:[I

    const/4 p1, 0x0

    return p1
.end method
