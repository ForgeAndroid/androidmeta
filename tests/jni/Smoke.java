import java.io.StreamTokenizer;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.concurrent.*;

public class Smoke {
    static native byte[] check(StreamTokenizer tokenizer);
    static native void exercise();
    static native void fail();
    static native void clear();
    static class Registered { static native int increment(int n); }

    static void roundTrip() {
        StreamTokenizer tokenizer = new StreamTokenizer(new StringReader(""));
        byte[] result = check(tokenizer);
        if (tokenizer.ttype != 123 || !java.util.Arrays.equals(result, new byte[]{52, 50}))
            throw new AssertionError("JNI round trip failed");
    }

    public static void main(String[] args) throws Exception {
        System.load(args[0]);
        try {
            exercise();
            throw new AssertionError("expected IllegalArgumentException");
        } catch (IllegalArgumentException expected) {
            if (!"from Zig".equals(expected.getMessage())) throw expected;
            System.out.println("JNI thread attachment, direct buffers and rethrow passed");
        }
        if (Registered.increment(41) != 42) throw new AssertionError("RegisterNatives");
        System.out.println("JNI strings, arrays, references, monitors and registration passed");
        int threads = 8;
        ExecutorService workers = Executors.newFixedThreadPool(threads);
        try {
            for (int round = 0; round < 10; round++) {
                CyclicBarrier start = new CyclicBarrier(threads);
                var tasks = new ArrayList<Future<Void>>();
                for (int i = 0; i < threads; i++) {
                    tasks.add(workers.submit(() -> {
                        start.await();
                        for (int j = 0; j < 100; j++) roundTrip();
                        return null;
                    }));
                }
                for (var task : tasks) task.get();
                clear(); // No concurrent users during teardown.
            }
        } finally {
            workers.shutdownNow();
        }
        roundTrip();
        try {
            fail();
            throw new AssertionError("expected NumberFormatException");
        } catch (NumberFormatException expected) {
            clear();
            clear();
            System.out.println("JNI concurrency, cache reset and exception propagation passed");
        }
    }
}
