###### Class a1.f (a1.f)
.class public final La1/f;
.super Lic/c;


# annotations
.annotation runtime Lic/e;
    c = "androidx.datastore.core.DataMigrationInitializer$Companion"
    f = "DataMigrationInitializer.kt"
    l = {
        0x2a,
        0x39
    }
    m = "runMigrations"
.end annotation


# instance fields
.field public a:Ljava/io/Serializable;

.field public b:Ljava/util/Iterator;

.field public synthetic c:Ljava/lang/Object;

.field public d:I


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, La1/f;->c:Ljava/lang/Object;

    iget p1, p0, La1/f;->d:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, La1/f;->d:I

    const/4 p1, 0x0

    invoke-static {p1, p1, p0}, La1/h;->a(Ljava/util/List;La1/l;Lic/c;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
