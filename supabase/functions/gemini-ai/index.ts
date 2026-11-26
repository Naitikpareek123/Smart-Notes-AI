import { serve } from "https://deno.land/std@0.168.0/http/server.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2.39.8";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
};

serve(async (req: Request) => {
  // Handle CORS Preflight
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const authHeader = req.headers.get("Authorization");
    if (!authHeader) {
      return new Response(JSON.stringify({ error: "Missing Authorization header" }), {
        status: 401,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    // Authenticate user via Supabase
    const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
    const supabaseAnonKey = Deno.env.get("SUPABASE_ANON_KEY") ?? "";
    const supabaseClient = createClient(supabaseUrl, supabaseAnonKey, {
      global: { headers: { Authorization: authHeader } },
    });

    const {
      data: { user },
      error: userError,
    } = await supabaseClient.auth.getUser();

    if (userError || !user) {
      return new Response(JSON.stringify({ error: "Unauthorized access" }), {
        status: 401,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const { operation, content, customPrompt } = await req.json();

    const apiKey = Deno.env.get("GEMINI_API_KEY");
    if (!apiKey) {
      return new Response(
        JSON.stringify({ error: "GEMINI_API_KEY is not configured in Supabase secrets." }),
        { status: 500, headers: { ...corsHeaders, "Content-Type": "application/json" } }
      );
    }

    // Build intelligent system instructions for each AI operation
    let systemInstruction = "You are SmartNotes AI, an expert academic and productivity assistant.";
    if (operation === "summary") {
      systemInstruction +=
        " Provide a comprehensive yet concise summary of the notes/document. Include key concepts, core takeaways, and bullet points.";
    } else if (operation === "mcq") {
      systemInstruction +=
        ' Generate 5 challenging multiple choice questions based on the content in pure JSON format: [{"question": "...", "options": ["A) ...", "B) ...", "C) ...", "D) ..."], "correct_index": 0, "explanation": "..."}]. Return ONLY valid JSON array without markdown formatting.';
    } else if (operation === "flashcards") {
      systemInstruction +=
        ' Generate 5 effective study flashcards based on the material in pure JSON format: [{"question": "...", "answer": "..."}]. Return ONLY valid JSON array without markdown formatting.';
    } else if (operation === "explain") {
      systemInstruction +=
        " Explain the following topic simply, clearly, and intuitively using relatable examples and analogies suitable for rapid learning.";
    } else if (operation === "qa") {
      systemInstruction +=
        " Answer the question accurately, referencing facts from the provided text context. If the answer is not in the text, clearly state so.";
    } else if (operation === "simplify") {
      systemInstruction +=
        " Rewrite the provided complex text in simple, easy-to-understand plain language while preserving all critical meaning.";
    } else if (operation === "translate") {
      systemInstruction +=
        " Translate the provided notes/text accurately into the requested language while maintaining original technical terms and formatting.";
    }

    const promptText = `${systemInstruction}\n\nTask: ${customPrompt || "Process the provided content"}\n\nContent:\n${content}`;

    // Call Gemini 1.5 Flash API (free-tier supported)
    const geminiUrl = `https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=${apiKey}`;
    const geminiResponse = await fetch(geminiUrl, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      body: JSON.stringify({
        contents: [{ parts: [{ text: promptText }] }],
        generationConfig: {
          temperature: 0.3,
          maxOutputTokens: 2048,
        },
      }),
    });

    const geminiData = await geminiResponse.json();

    if (geminiData.error) {
      return new Response(JSON.stringify({ error: geminiData.error.message }), {
        status: 400,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      });
    }

    const responseText = geminiData.candidates?.[0]?.content?.parts?.[0]?.text ?? "";

    return new Response(JSON.stringify({ result: responseText }), {
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  } catch (err: any) {
    return new Response(JSON.stringify({ error: err.message || "Internal server error" }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }
});
