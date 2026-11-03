import { expect, spyOn, test } from "bun:test";
import { stderr } from "node:process";
import { getAllDevices } from "./get";

// Needed for `make prepublishOnly`(!)
stderr.isTTY = false;

const stderrMock = spyOn(stderr, "write");

test("getAllDevices", async () => {
  const numConnected = (await getAllDevices({ ignoreDisplayGroups: true }))
    .length;
  expect(numConnected).toBeTypeOf("number");
  expect(stderrMock.mock.calls.slice(-2)).toEqual([
    ["betterdisplaycli get --identifiers"],
    ["\n"],
  ]);
});

test("getAllDevices quiet", async () => {
  stderrMock.mockReset();
  const numConnected = (
    await getAllDevices({ ignoreDisplayGroups: true, quiet: true })
  ).length;
  expect(numConnected).toBeTypeOf("number");
  expect(stderrMock.mock.calls).toEqual([]);
});
