/**
 * Cloud Functions – Learn English app.
 *
 * checkText: proxy to the LanguageTool API (FR-7.8.3). Keeps the API key on
 * the server and only forwards the answer text (no personal data – NFR-5).
 *
 * Optional configuration in functions/.env (not committed):
 *   LANGUAGETOOL_USERNAME=...   # LanguageTool Premium account e-mail
 *   LANGUAGETOOL_API_KEY=...    # Premium API key
 *   LANGUAGETOOL_URL=...        # e.g. a self-hosted server .../v2/check
 * Without them the free public endpoint is used (rate limited).
 */
const { onCall, HttpsError } = require("firebase-functions/v2/https");
const { setGlobalOptions } = require("firebase-functions/v2");

setGlobalOptions({ region: "us-central1", maxInstances: 10 });

const MAX_CHARS = 20000;

exports.checkText = onCall(async (request) => {
  if (!request.auth) {
    throw new HttpsError("unauthenticated", "Sign in required.");
  }

  const text = String(request.data?.text ?? "").slice(0, MAX_CHARS);
  const language = String(request.data?.language ?? "en-US");
  if (!text.trim()) return { matches: [] };

  const username = process.env.LANGUAGETOOL_USERNAME;
  const apiKey = process.env.LANGUAGETOOL_API_KEY;
  const premium = Boolean(username && apiKey);
  const url =
    process.env.LANGUAGETOOL_URL ||
    (premium
      ? "https://api.languagetoolplus.com/v2/check"
      : "https://api.languagetool.org/v2/check");

  const params = new URLSearchParams({ text, language });
  if (premium) {
    params.set("username", username);
    params.set("apiKey", apiKey);
  }

  let response;
  try {
    response = await fetch(url, {
      method: "POST",
      headers: {
        "Content-Type": "application/x-www-form-urlencoded",
        Accept: "application/json",
      },
      body: params,
    });
  } catch (err) {
    throw new HttpsError("unavailable", "LanguageTool unreachable.");
  }

  if (!response.ok) {
    throw new HttpsError("unavailable", `LanguageTool HTTP ${response.status}`);
  }

  const json = await response.json();
  return {
    matches: (json.matches || []).map((m) => ({
      offset: m.offset,
      length: m.length,
      message: m.message,
      shortMessage: m.shortMessage,
      replacements: (m.replacements || []).slice(0, 3),
      rule: {
        id: m.rule?.id,
        issueType: m.rule?.issueType,
        category: { id: m.rule?.category?.id },
      },
    })),
  };
});
