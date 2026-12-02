"use strict";

const { resolveServiceBaseUrl } = require("./serviceBaseUrl");

const DEFAULT_API_BASE = "https://api.pinterest.com/v5";
const SANDBOX_API_BASE = "https://api-sandbox.pinterest.com/v5";

function resolvePinterestEnvironment(env = process.env) {
  const configured = String((env && env.PINTEREST_ENV) || "").trim().toLowerCase();
  const environment = configured || "production";
  if (environment !== "production" && environment !== "sandbox") {
    throw new Error("PINTEREST_ENV must be either production or sandbox");
  }
  return environment;
}

function resolvePinterestApiBase(env = process.env) {
  const environment = resolvePinterestEnvironment(env);
  const defaultBase = environment === "sandbox" ? SANDBOX_API_BASE : DEFAULT_API_BASE;
  // The override is accepted only by the existing development/test-only resolver.
  // Production credentials can therefore reach only Pinterest's fixed host.
  return resolveServiceBaseUrl({ env, variable: "PINTEREST_API_BASE_URL", defaultBase });
}

function resolvePinterestTokenUrl(env = process.env) {
  return `${resolvePinterestApiBase(env)}/oauth/token`;
}

module.exports = {
  DEFAULT_API_BASE,
  SANDBOX_API_BASE,
  resolvePinterestEnvironment,
  resolvePinterestApiBase,
  resolvePinterestTokenUrl,
};
