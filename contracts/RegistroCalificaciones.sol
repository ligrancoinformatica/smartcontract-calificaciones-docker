// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

contract RegistroCalificaciones {

    address public administrador;

    struct Registro {
        bytes32 huella;
        uint256 version;
        uint256 fecha;
        address responsable;
        bool existe;
    }

    mapping(string => Registro) private registros;

    event RegistroActualizado(
        string id,
        bytes32 huella,
        uint256 version,
        address responsable
    );

    constructor() {
        administrador = msg.sender;
    }

    modifier autorizado() {
        require(
            msg.sender == administrador,
            "Usuario no autorizado"
        );
        _;
    }

    function registrar(
        string calldata id,
        bytes32 huella
    ) external autorizado {
        require(bytes(id).length > 0, "ID vacio");
        require(!registros[id].existe, "Registro existente");
        require(huella != bytes32(0), "Huella invalida");

        registros[id] = Registro(
            huella,
            1,
            block.timestamp,
            msg.sender,
            true
        );

        emit RegistroActualizado(id, huella, 1, msg.sender);
    }

    function actualizar(
        string calldata id,
        bytes32 huella
    ) external autorizado {
        require(registros[id].existe, "Registro inexistente");
        require(huella != bytes32(0), "Huella invalida");

        Registro storage r = registros[id];

        r.huella = huella;
        r.version++;
        r.fecha = block.timestamp;
        r.responsable = msg.sender;

        emit RegistroActualizado(
            id, huella, r.version, msg.sender
        );
    }

    function consultar(
        string calldata id
    ) external view returns (Registro memory) {
        require(registros[id].existe, "Registro inexistente");
        return registros[id];
    }

    function verificar(
        string calldata id,
        bytes32 huella
    ) external view returns (bool) {
        return registros[id].existe &&
               registros[id].huella == huella;
    }
}
