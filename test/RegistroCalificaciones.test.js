const assert = require("node:assert/strict");
const { ethers } = require("hardhat");
const { createHash } = require("node:crypto");

describe("Registro de Calificaciones Academicas", function () {
    let contrato, admin, usuario;
    const id = "REG-001";

    const sha256 = t =>
        "0x" + createHash("sha256").update(t).digest("hex");

    const h1 = sha256("REG-001|Matematicas|8.50");
    const h2 = sha256("REG-001|Matematicas|9.00");

    beforeEach(async function () {
        [admin, usuario] = await ethers.getSigners();
        const F = await ethers.getContractFactory("RegistroCalificaciones");
        contrato = await F.deploy();
        await contrato.waitForDeployment();
    });

    it("01 - Registro correcto de SHA-256", async function () {
        await (await contrato.registrar(id, h1)).wait();
        const r = await contrato.consultar(id);
        assert.equal(r.huella, h1);
        assert.equal(r.version, 1n);
        assert.equal(r.responsable, admin.address);
    });

    it("02 - Verificacion de integridad", async function () {
        await (await contrato.registrar(id, h1)).wait();
        assert.equal(await contrato.verificar(id, h1), true);
        assert.equal(await contrato.verificar(id, h2), false);
    });

    it("03 - Actualizacion y control de versiones", async function () {
        await (await contrato.registrar(id, h1)).wait();
        await (await contrato.actualizar(id, h2)).wait();
        const r = await contrato.consultar(id);
        assert.equal(r.huella, h2);
        assert.equal(r.version, 2n);
    });

    it("04 - Rechazo de registros duplicados", async function () {
        await (await contrato.registrar(id, h1)).wait();
        await assert.rejects(
            () => contrato.registrar(id, h2),
            /Registro existente/
        );
    });

    it("05 - Rechazo de usuarios no autorizados", async function () {
        await (await contrato.registrar(id, h1)).wait();
        await assert.rejects(
            () => contrato.connect(usuario).actualizar(id, h2),
            /Usuario no autorizado/
        );
    });

    it("06 - Rechazo de huellas vacias", async function () {
        await assert.rejects(
            () => contrato.registrar(id, ethers.ZeroHash),
            /Huella invalida/
        );
    });
});
