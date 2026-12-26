import java.io.StreamTokenizer;
import java.io.StringReader;

public class Smoke {
    static native byte[] check(StreamTokenizer tokenizer);
    static native void fail();

    public static void main(String[] args) {
        System.load(args[0]);
        StreamTokenizer tokenizer = new StreamTokenizer(new StringReader(""));
        byte[] result = check(tokenizer);
        if (tokenizer.ttype != 123 || !java.util.Arrays.equals(result, new byte[]{52, 50}))
            throw new AssertionError("JNI round trip failed");
        try {
            fail();
            throw new AssertionError("expected NumberFormatException");
        } catch (NumberFormatException expected) {
            System.out.println("JNI round trip and exception propagation passed");
        }
    }
}
