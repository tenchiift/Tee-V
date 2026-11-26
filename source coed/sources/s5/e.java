package s5;

import androidx.appcompat.view.menu.r;
import com.google.android.exoplayer2.metadata.id3.ApicFrame;
import com.google.android.exoplayer2.metadata.id3.CommentFrame;
import com.google.android.exoplayer2.metadata.id3.Id3Frame;
import com.google.android.exoplayer2.metadata.id3.TextInformationFrame;
import d7.p;
import d7.x;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final String[] f32474a = {"Blues", "Classic Rock", "Country", "Dance", "Disco", "Funk", "Grunge", "Hip-Hop", "Jazz", "Metal", "New Age", "Oldies", "Other", "Pop", "R&B", "Rap", "Reggae", "Rock", "Techno", "Industrial", "Alternative", "Ska", "Death Metal", "Pranks", "Soundtrack", "Euro-Techno", "Ambient", "Trip-Hop", "Vocal", "Jazz+Funk", "Fusion", "Trance", "Classical", "Instrumental", "Acid", "House", "Game", "Sound Clip", "Gospel", "Noise", "AlternRock", "Bass", "Soul", "Punk", "Space", "Meditative", "Instrumental Pop", "Instrumental Rock", "Ethnic", "Gothic", "Darkwave", "Techno-Industrial", "Electronic", "Pop-Folk", "Eurodance", "Dream", "Southern Rock", "Comedy", "Cult", "Gangsta", "Top 40", "Christian Rap", "Pop/Funk", "Jungle", "Native American", "Cabaret", "New Wave", "Psychadelic", "Rave", "Showtunes", "Trailer", "Lo-Fi", "Tribal", "Acid Punk", "Acid Jazz", "Polka", "Retro", "Musical", "Rock & Roll", "Hard Rock", "Folk", "Folk-Rock", "National Folk", "Swing", "Fast Fusion", "Bebob", "Latin", "Revival", "Celtic", "Bluegrass", "Avantgarde", "Gothic Rock", "Progressive Rock", "Psychedelic Rock", "Symphonic Rock", "Slow Rock", "Big Band", "Chorus", "Easy Listening", "Acoustic", "Humour", "Speech", "Chanson", "Opera", "Chamber Music", "Sonata", "Symphony", "Booty Bass", "Primus", "Porn Groove", "Satire", "Slow Jam", "Club", "Tango", "Samba", "Folklore", "Ballad", "Power Ballad", "Rhythmic Soul", "Freestyle", "Duet", "Punk Rock", "Drum Solo", "A capella", "Euro-House", "Dance Hall", "Goa", "Drum & Bass", "Club-House", "Hardcore", "Terror", "Indie", "BritPop", "Afro-Punk", "Polsk Punk", "Beat", "Christian Gangsta Rap", "Heavy Metal", "Black Metal", "Crossover", "Contemporary Christian", "Christian Rock", "Merengue", "Salsa", "Thrash Metal", "Anime", "Jpop", "Synthpop", "Abstract", "Art Rock", "Baroque", "Bhangra", "Big beat", "Breakbeat", "Chillout", "Downtempo", "Dub", "EBM", "Eclectic", "Electro", "Electroclash", "Emo", "Experimental", "Garage", "Global", "IDM", "Illbient", "Industro-Goth", "Jam Band", "Krautrock", "Leftfield", "Lounge", "Math Rock", "New Romantic", "Nu-Breakz", "Post-Punk", "Post-Rock", "Psytrance", "Shoegaze", "Space Rock", "Trop Rock", "World Music", "Neoclassical", "Audiobook", "Audio theatre", "Neue Deutsche Welle", "Podcast", "Indie-Rock", "G-Funk", "Dubstep", "Garage Rock", "Psybient"};

    public static CommentFrame a(int i10, x xVar) {
        int iD = xVar.d();
        if (xVar.d() == 1684108385) {
            xVar.B(8);
            String strM = xVar.m(iD - 16);
            return new CommentFrame("und", strM, strM);
        }
        p.f("MetadataUtil", "Failed to parse comment attribute: " + a.a(i10));
        return null;
    }

    public static ApicFrame b(x xVar) {
        String str;
        int iD = xVar.d();
        if (xVar.d() != 1684108385) {
            p.f("MetadataUtil", "Failed to parse cover art attribute");
            return null;
        }
        int iD2 = xVar.d() & 16777215;
        if (iD2 == 13) {
            str = "image/jpeg";
        } else {
            str = iD2 == 14 ? "image/png" : null;
        }
        if (str == null) {
            a9.b.e(iD2, "Unrecognized cover art flags: ", "MetadataUtil");
            return null;
        }
        xVar.B(4);
        int i10 = iD - 16;
        byte[] bArr = new byte[i10];
        xVar.c(0, bArr, i10);
        return new ApicFrame(str, null, 3, bArr);
    }

    public static TextInformationFrame c(int i10, x xVar, String str) {
        int iD = xVar.d();
        if (xVar.d() == 1684108385 && iD >= 22) {
            xVar.B(10);
            int iV = xVar.v();
            if (iV > 0) {
                String strF = r.f(iV, "");
                int iV2 = xVar.v();
                if (iV2 > 0) {
                    strF = strF + "/" + iV2;
                }
                return new TextInformationFrame(str, null, strF);
            }
        }
        p.f("MetadataUtil", "Failed to parse index/count attribute: " + a.a(i10));
        return null;
    }

    public static TextInformationFrame d(int i10, x xVar, String str) {
        int iD = xVar.d();
        if (xVar.d() == 1684108385) {
            xVar.B(8);
            return new TextInformationFrame(str, null, xVar.m(iD - 16));
        }
        p.f("MetadataUtil", "Failed to parse text attribute: " + a.a(i10));
        return null;
    }

    public static Id3Frame e(int i10, String str, x xVar, boolean z10, boolean z11) {
        int iF = f(xVar);
        if (z11) {
            iF = Math.min(1, iF);
        }
        if (iF >= 0) {
            return z10 ? new TextInformationFrame(str, null, Integer.toString(iF)) : new CommentFrame("und", str, Integer.toString(iF));
        }
        p.f("MetadataUtil", "Failed to parse uint8 attribute: " + a.a(i10));
        return null;
    }

    public static int f(x xVar) {
        xVar.B(4);
        if (xVar.d() == 1684108385) {
            xVar.B(8);
            return xVar.q();
        }
        p.f("MetadataUtil", "Failed to parse uint8 attribute value");
        return -1;
    }
}
