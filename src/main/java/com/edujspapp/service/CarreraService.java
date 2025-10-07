package com.edujspapp.service;

import com.edujspapp.model.Carrera;
import java.util.*;
import java.util.concurrent.atomic.AtomicInteger;

public class CarreraService {
    private static final List<Carrera> carreras = new ArrayList<>();
    private static final AtomicInteger idGenerator = new AtomicInteger();

    public List<Carrera> listar() {
        return new ArrayList<>(carreras);
    }

    public Carrera obtenerPorId(int id) {
        return carreras.stream().filter(c -> c.getId() == id).findFirst().orElse(null);
    }

    public void agregar(Carrera carrera) {
        carrera.setId(idGenerator.incrementAndGet());
        carreras.add(carrera);
    }

    public void actualizar(Carrera carrera) {
        eliminar(carrera.getId());
        carreras.add(carrera);
    }

    public void eliminar(int id) {
        carreras.removeIf(c -> c.getId() == id);
    }
}
