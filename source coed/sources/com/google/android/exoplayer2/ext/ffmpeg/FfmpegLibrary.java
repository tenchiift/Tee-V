package com.google.android.exoplayer2.ext.ffmpeg;

import c5.n0;
import d7.l;
import d7.p;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class FfmpegLibrary {
    private static final l LOADER;
    private static final String TAG = "FfmpegLibrary";
    private static int inputBufferPaddingSize;
    private static String version;

    static {
        n0.a("goog.exo.ffmpeg");
        l lVar = new l();
        lVar.f21526a = new String[]{"ffmpegJNI"};
        LOADER = lVar;
        inputBufferPaddingSize = -1;
    }

    private FfmpegLibrary() {
    }

    private static native int ffmpegGetInputBufferPaddingSize();

    private static native String ffmpegGetVersion();

    private static native boolean ffmpegHasDecoder(String str);

    public static String getCodecName(String str) {
        str.getClass();
        switch (str) {
            case "audio/eac3-joc":
            case "audio/eac3":
                return "eac3";
            case "audio/amr-wb":
                return "amrwb";
            case "audio/vnd.dts":
            case "audio/vnd.dts.hd":
                return "dca";
            case "audio/vorbis":
                return "vorbis";
            case "audio/mpeg-L1":
            case "audio/mpeg-L2":
            case "audio/mpeg":
                return "mp3";
            case "audio/mp4a-latm":
                return "aac";
            case "audio/ac3":
                return "ac3";
            case "audio/3gpp":
                return "amrnb";
            case "audio/alac":
                return "alac";
            case "audio/flac":
                return "flac";
            case "audio/opus":
                return "opus";
            case "audio/true-hd":
                return "truehd";
            case "audio/g711-alaw":
                return "pcm_alaw";
            case "audio/g711-mlaw":
                return "pcm_mulaw";
            default:
                return null;
        }
    }

    public static int getInputBufferPaddingSize() {
        if (!isAvailable()) {
            return -1;
        }
        if (inputBufferPaddingSize == -1) {
            inputBufferPaddingSize = ffmpegGetInputBufferPaddingSize();
        }
        return inputBufferPaddingSize;
    }

    public static String getVersion() {
        if (!isAvailable()) {
            return null;
        }
        if (version == null) {
            version = ffmpegGetVersion();
        }
        return version;
    }

    public static boolean isAvailable() {
        l lVar = LOADER;
        synchronized (lVar) {
            if (lVar.f21527b) {
                return lVar.f21528c;
            }
            lVar.f21527b = true;
            try {
                for (String str : lVar.f21526a) {
                    System.loadLibrary(str);
                }
                lVar.f21528c = true;
            } catch (UnsatisfiedLinkError unused) {
                p.f("LibraryLoader", "Failed to load " + Arrays.toString(lVar.f21526a));
            }
            return lVar.f21528c;
        }
    }

    public static void setLibraries(String... strArr) {
        l lVar = LOADER;
        synchronized (lVar) {
            if (lVar.f21527b) {
                throw new IllegalStateException("Cannot set libraries after loading");
            }
            lVar.f21526a = strArr;
        }
    }

    public static boolean supportsFormat(String str) {
        String codecName;
        if (!isAvailable() || (codecName = getCodecName(str)) == null) {
            return false;
        }
        if (ffmpegHasDecoder(codecName)) {
            return true;
        }
        p.f(TAG, "No " + codecName + " decoder available. Check the FFmpeg build configuration.");
        return false;
    }
}
