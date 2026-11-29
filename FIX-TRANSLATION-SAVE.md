# Fix: Homepage text save / automatic translation

The previous HomepageEditor called `supabase.functions.invoke('auto-translate')`, but the project's `supabase/functions/auto-translate/index.ts` was not an Edge Function handler: it contained frontend language dictionary exports. This caused the browser error `Failed to send a request to the Edge Function`.

HomepageEditor now uses the project's existing `src/lib/translate.ts` helper to translate Armenian text into Russian and English before saving. No Edge Function deployment is required for this save flow.

After extracting the project on Windows, run `npm.cmd install` and `npm.cmd run build` from the `anva` folder. The build could not be completed in this Linux workspace because the ZIP's `node_modules` contains Windows Rollup binaries; TypeScript checking completed before Vite failed to load the Linux optional Rollup package. On Windows, reinstall dependencies with `npm.cmd install`.

If saving next reports an RLS / permission error, that is a separate Supabase database policy issue, not the Edge Function connection issue.
