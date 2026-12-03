import { NextResponse } from "next/server";
import { createClient } from "@/lib/supabase/server";
import { getActiveProfile } from "@/lib/panel";
import { contactsWithTag, opportunities, pipelines } from "@/lib/informes/ghl";

export const dynamic = "force-dynamic";
export const maxDuration = 60;

// Diagnóstico de solo lectura para revisar los informes (sin datos personales):
// GET /api/informes/diag?tags=a,b&pipeline=Nombre&since=AAAA-MM-DD
// → cuántos contactos tiene cada etiqueta, y las oportunidades del pipeline por etapa,
//   estado y etiquetas de origen.
export async function GET(request: Request) {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();
  if (!user || !(await getActiveProfile(supabase, user.id))) return NextResponse.json({ error: "no-auth" }, { status: 401 });
  const sp = new URL(request.url).searchParams;
  const since = sp.get("since") || null;
  const until = new Intl.DateTimeFormat("en-CA", { timeZone: "Europe/Madrid" }).format(new Date());
  const tagList = (sp.get("tags") || "").split(",").map((t) => t.trim()).filter(Boolean).slice(0, 20);
  const out: Record<string, unknown> = { since, until };
  const counts: Record<string, number | string> = {};
  await Promise.all(
    tagList.map(async (t) => {
      try { counts[t] = (await contactsWithTag(t, since, until)).length; } catch (e) { counts[t] = String((e as Error).message); }
    }),
  );
  out.tags = counts;
  const pn = sp.get("pipeline");
  if (pn) {
    const pl = (await pipelines()).find((p) => p.name.toLowerCase() === pn.toLowerCase());
    if (!pl) out.pipeline = "no-encontrado";
    else {
      const opps = await opportunities(pl.id, since, until);
      const byStage: Record<string, Record<string, number>> = {};
      for (const o of opps) {
        const st = pl.stages.find((s) => s.id === o.pipelineStageId)?.name || "?";
        const tg = (o.contact?.tags || []).map((x) => x.toLowerCase());
        const k = (byStage[st] ||= {});
        const inc = (key: string) => (k[key] = (k[key] || 0) + 1);
        inc("total");
        inc("status:" + (o.status || "?"));
        for (const t of ["origen-paid", "origen-organico", "intensivo-organico", "landing-intensivo", "compra-intensivo", "acceso-intensivo", "intensivo-comprador", "lista-espera-masterclass-enero", "masterclass-enero", "oferta-black-friday"]) if (tg.includes(t)) inc(t);
        if (!o.contact?.tags) inc("sin-tags-en-opp");
        if (o.monetaryValue) inc("con-valor");
      }
      out.pipeline = { name: pl.name, stages: pl.stages.map((s) => s.name), opps: opps.length, byStage };
    }
  }
  return NextResponse.json(out, { headers: { "cache-control": "no-store" } });
}
