import { beforeEach } from "vitest";
import { register } from "prom-client";

// Clear Prometheus registry before each test to prevent duplicate metric registration errors
// This is necessary because vi.resetModules() in tests causes metrics to be re-registered
beforeEach(() => {
  register.clear();
});
