// Cambios puntuales en las tareas del panel que se aplican UNA sola vez
// (quedan anotados en state.appliedOps) la próxima vez que alguien abre el panel.

/* eslint-disable @typescript-eslint/no-explicit-any */
type State = Record<string, any> & { tasks: any[] };

type Op = { id: string; apply: (state: State) => number };

export const OPS: Op[] = [
  {
    // 23/11/2026 · Alba: «las tareas que están sin fecha, ponlas todas para mañana».
    // Solo la columna «Sin fecha» (abiertas, sin fecha, ni «A la espera» ni «Updates»)
    // y solo las que ya existían a esa hora.
    id: "2026-11-23-sin-fecha-a-manana",
    apply: (state) => {
      const until = Date.parse("2026-11-23T17:30:00+01:00");
      let n = 0;
      for (const t of state.tasks) {
        if (t.done || t.due || t.mode === "espera" || t.mode === "update") continue;
        if (t.createdAt && t.createdAt > until) continue;
        t.due = "2026-11-24";
        t.mode = "auto";
        n++;
      }
      return n;
    },
  },
  {
    // 23/11/2026 · Alba: «todas las tareas que sean de desarrollo pónselas a ella» (Florencia).
    // Tareas abiertas del departamento Desarrollo → responsable única: Florencia.
    id: "2026-11-23-desarrollo-a-florencia",
    apply: (state) => {
      const norm = (x: string) => String(x || "").normalize("NFD").replace(/[̀-ͯ]/g, "").toLowerCase().trim();
      const flo = (state.members || []).find((m: any) => ["flor", "florencia"].includes(norm(m.name).split(/\s+/)[0]));
      if (!flo) throw new Error("florencia-no-esta");
      let n = 0;
      for (const t of state.tasks) {
        if (t.done || norm(t.dept) !== "desarrollo") continue;
        if (Array.isArray(t.assignees) && t.assignees.length === 1 && t.assignees[0] === flo.id) continue;
        t.assignees = [flo.id];
        n++;
      }
      return n;
    },
  },
  {
    // 01/12/2026 · Alba: tareas de las reuniones para revisarlas y aprobarlas antes de crearlas.
    // Propuestas a partir de los próximos pasos de las reuniones del 24/11 en adelante.
    id: "2026-12-01-propuestas-reuniones",
    apply: (state) => {
      state.proposals = Array.isArray(state.proposals) ? state.proposals : [];
      const have = new Set(state.proposals.map((p: any) => p.id));
      let n = 0;
      for (const m of state.meetings || []) {
        if (!m.date || m.date < "2026-11-24" || !m.notes) continue;
        for (const p of proposalsFromNotes(state, m)) {
          if (have.has(p.id)) continue;
          state.proposals.push(p);
          have.add(p.id);
          n++;
        }
      }
      return n;
    },
  },
];

// «• [Alba, Zak] Hacer algo» → propuesta de tarea (pendiente de aprobar en «Por aprobar»).
const normName = (x: string) => String(x || "").normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().trim();
export function proposalsFromNotes(state: State, meeting: any): any[] {
  const out: any[] = [];
  const lines = String(meeting.notes || "").split("\n");
  lines.forEach((ln, i) => {
    const m = ln.match(/^\s*[•\-*]\s*(?:\[([^\]]+)\]\s*)?(.+)$/);
    if (!m) return;
    const who = (m[1] || "").split(/,|\sy\s|;/).map((x) => x.trim()).filter(Boolean);
    const ids: string[] = [];
    const others: string[] = [];
    for (const w of who) {
      const mem = (state.members || []).find((x: any) => normName(x.name).split(/\s+/)[0] === normName(w).split(/\s+/)[0]);
      if (mem) { if (!ids.includes(mem.id)) ids.push(mem.id); } else if (!/^(equipo|el grupo)$/i.test(w)) others.push(w);
    }
    const title = m[2].trim().replace(/\.$/, "");
    out.push({
      id: `p-${meeting.id}-${i}`,
      meeting: meeting.id,
      title: title.charAt(0).toUpperCase() + title.slice(1),
      desc: `Sale de la reunión «${meeting.title}» del ${meeting.date}.` + (others.length ? ` Responsable en la reunión: ${others.join(", ")}.` : "") + (who.some((w) => /^(equipo|el grupo)$/i.test(w)) ? " Responsable en la reunión: todo el equipo." : ""),
      assignees: ids,
      priority: "media",
      due: "",
      project: "",
      dept: "",
      status: "pending",
      createdAt: Date.now(),
    });
  });
  return out;
}

export function applyOps(state: State): { state: State; applied: string[]; changed: number } {
  const done: string[] = Array.isArray(state.appliedOps) ? state.appliedOps : [];
  const pending = OPS.filter((o) => !done.includes(o.id));
  if (!pending.length) return { state, applied: [], changed: 0 };
  const next: State = JSON.parse(JSON.stringify(state));
  let changed = 0;
  const applied: string[] = [];
  for (const o of pending) {
    try {
      changed += o.apply(next);
      applied.push(o.id);
    } catch {
      // si falta algo (p. ej. la persona aún no está en el equipo) se reintenta la próxima vez
    }
  }
  if (!applied.length) return { state, applied: [], changed: 0 };
  next.appliedOps = [...done, ...applied];
  return { state: next, applied, changed };
}
