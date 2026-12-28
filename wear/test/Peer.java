package com.iron.tracker;

import java.io.*;
import org.json.JSONObject;

/** «Часы» для sync.test.js: настоящий Core без Android. Строка команды на входе, строка JSON на выходе. */
public class Peer {
    public static void main(String[] a) throws Exception {
        BufferedReader in = new BufferedReader(new InputStreamReader(System.in, "UTF-8"));
        PrintStream out = new PrintStream(System.out, true, "UTF-8");
        Core c = Core.load(null, "peer");
        for (String l; (l = in.readLine()) != null; ) {
            JSONObject q = new JSONObject(l);
            long now = q.getLong("now");
            switch (q.getString("do")) {
                case "state": c.onState(new JSONObject(q.getString("j")), now); break;
                case "record": c.record(q.getDouble("w"), q.getInt("r"), now); break;
                case "endRest": c.endRest(); break;
                case "addRest": c.addRest(q.getInt("s"), now); break;
                case "move": c.moveOn(q.isNull("to") ? null : q.getString("to")); break;
                case "warm": c.warmDone(); break;
                case "rate": c.rate(q.getInt("e")); break;
                case "undo": c.undo(); break;
                case "look": break;
            }
            c = Core.load(c.save(), "other"); // заодно проверяем, что всё переживает перезапуск
            JSONObject x = c.cur();
            out.println(new JSONObject().put("events", c.events()).put("view", c.view() == null ? JSONObject.NULL : c.view())
                .put("screen", c.screen(now).name()).put("rest", c.rest == null ? JSONObject.NULL : c.rest)
                .put("w", x == null ? JSONObject.NULL : c.weight(x)).put("r", x == null ? JSONObject.NULL : c.reps(x)));
        }
    }
}
