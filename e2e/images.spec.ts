import { type APIRequestContext, expect, test } from "@playwright/test";

const NOT_ALLOWED = '"url" parameter is not allowed';

async function optimise(request: APIRequestContext, url: string) {
  const response = await request.get("/_next/image", { params: { url, w: 256, q: 75 } });
  return { status: response.status(), body: await response.text() };
}

test("photos and logos may load from files.canja.pt", async ({ request }) => {
  // No such file: the optimiser tries to fetch it, where it refuses another address outright.
  const { body } = await optimise(request, "https://files.canja.pt/e2e/none.jpg");

  expect(body).not.toContain(NOT_ALLOWED);
});

test("photos and logos may not load from another host", async ({ request }) => {
  expect(await optimise(request, "https://canja.pt/logo.png")).toEqual({
    status: 400,
    body: NOT_ALLOWED,
  });
});
