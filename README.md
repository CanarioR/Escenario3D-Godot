# Proyecto 3D - Godot 4.x
## Simulación Computacion

### Descripción

Escena 3D jugable con personaje controlable en tercera persona dentro de un corral. El proyecto incluye:
- **Modelo 3D profesional** (Corral.glb) como escenario
- **Colisiones físicas** en piso y paredes del corral
- **Iluminación direccional** con sombras habilitadas
- **Personaje con cápsula de colisión** y materiales aplicados
- **Cámara en tercera persona** con SpringArm3D
- **Sistema de audio 3D** con pasos del personaje
- **Ambiente procedural** con cielo realista

## Controles

- **W, A, S, D** - Movimiento del personaje (adelante, izquierda, atrás, derecha)
- **Espacio** - Saltar
- **Mouse** - Mover cámara (horizontal y vertical)
- **ESC** - Liberar/capturar cursor (para salir del juego)

## Características Técnicas

### Estructura de Nodos
```
Mundo (Node3D)
├── Corral (Modelo 3D GLB con colisiones)
├── Player (CharacterBody3D instanciado)
│   ├── MeshInstance3D (Cápsula visual con material azul)
│   ├── CollisionShape3D (Cápsula física)
│   ├── FootstepAudio (AudioStreamPlayer3D)
│   └── pivote (Node3D)
│       └── SpringArm3D
│           └── Camera3D (FOV: 103.24°)
├── DirectionalLight3D (con sombras)
└── WorldEnvironment (cielo procedural)
```

### Sistema de Movimiento
- Velocidad: 5.0 unidades/segundo
- Velocidad de salto: 4.5 unidades/segundo
- Sensibilidad del mouse: 0.4
- Física de gravedad aplicada automáticamente
- Función `move_and_slide()` para movimiento suave sin clipping

### Cámara
- FOV: 103.24°
- Sistema de pivote para rotación suave
- Limitación de ángulo vertical: -90° a 30°
- SpringArm3D para evitar colisiones con geometría
- Seguimiento en tercera persona del personaje

### Sistema de Audio
- **Audio 3D espacial** con AudioStreamPlayer3D
- **Pasos automáticos** al caminar (intervalo: 0.2 segundos)
- **Variación de pitch** aleatoria (0.9-1.1) para realismo
- **Distancia máxima:** 20 unidades
- Se detiene automáticamente al estar quieto o en el aire

## Problemas Encontrados y Resolución

### 1. **Clipping de cámara con el piso**
**Problema:** La cámara atravesaba el piso al mirar hacia abajo.  
**Solución:** Implementación de SpringArm3D que automáticamente ajusta la distancia cuando detecta colisiones.

### 2. **Controles invertidos**
**Problema:** Movimiento inicial confuso con Input.get_vector().  
**Solución:** Configuración correcta de los parámetros: `Input.get_vector("a", "d", "w", "s")` asegurando que las teclas correspondan con las direcciones esperadas.

### 3. **Personaje atravesando el piso**
**Problema:** Falta de colisión física entre personaje y piso.  
**Solución:** Agregar StaticBody3D con CollisionShape3D al piso y CapsuleShape3D al personaje.

### 4. **Cursor visible durante el juego**
**Problema:** El cursor del mouse era visible y salía de la ventana.  
**Solución:** `Input.mouse_mode = Input.MOUSE_MODE_CAPTURED` en la función `_ready()`.

### 5. **Configuración de colisiones en modelo GLB**
**Problema:** El modelo Corral.glb importado no tenía colisiones automáticas.  
**Solución:** Usar "Create Trimesh Static Body" en cada mesh del modelo o agregar StaticBody3D + CollisionShape3D manual para el piso y paredes.

---

## 📸 Capturas de Pantalla

### Vista General del Nivel
![Vista del corral con personaje](screenshots/nivel_general.png)
*Escenario principal: Corral 3D con iluminación y sombras*

### Gameplay - Personaje en Acción
![Personaje en tercera persona](screenshots/Gameplay.png)
*Sistema de cámara en tercera persona con control de mouse*

### Detalle del Personaje
![Personaje con materiales](screenshots/player.png)
*CharacterBody3D con materiales aplicados y cápsula de colisión*

---

## 🎥 Video Demostración

[![Ver Video en YouTube](https://img.youtube.com/vi/udUpnrc_oZA/maxresdefault.jpg)](https://youtu.be/udUpnrc_oZA)
---

## 🚀 Cómo Ejecutar el Proyecto

### Desde el Repositorio

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/CanarioR/Escenario3D-Godot.git
   cd Escenario3D-Godot
   ```

2. **Abrir en Godot:**
   - Abre Godot 4.x
   - Click en "Import"
   - Selecciona la carpeta del proyecto
   - Click en "Import & Edit"

3. **Ejecutar:**
   - Presiona **F5** o click en el botón **Play** ▶️
   - Usa **WASD** para moverte, **Espacio** para saltar, **Mouse** para la cámara

### Probar la versión HTML5 (si está exportada)

Si descargaste los archivos exportados o exportaste el proyecto:

1. **Ejecutar servidor local:**
   ```bash
   # Opción 1: Usar el script incluido (Windows)
   iniciar_servidor.bat
   
   # Opción 2: Python (multiplataforma)
   cd build/web
   python -m http.server 8000
   ```

2. **Abrir en navegador:**
   - Ve a: http://localhost:8000
   - Click dentro del juego para capturar controles

### Requisitos

- **Godot 4.5** o superior
- **Sistema Operativo:** Windows, Linux o macOS
- **Audio:** Archivo `footsteps.ogg` incluido en `src/assets/audio/`
- **Python 3.x** (para probar versión HTML5)

---

## 🔗 Enlaces

- **Repositorio GitHub:** [https://github.com/CanarioR/Escenario3D-Godot](https://github.com/CanarioR/Escenario3D-Godot)
- **Video Demostración:** [![Video Demostración](https://img.youtube.com/vi/VIDEO_ID/maxresdefault.jpg)](https://www.youtube.com/watch?v=VIDEO_ID)

---

### Assets Utilizados
- **Modelo 3D:** Corral.glb (personalizado)
- **Audio:** footsteps.ogg (efectos de sonido)
- **Cielo:** ProceduralSkyMaterial (Godot built-in)

---

## 📄 Licencia

Proyecto educativo - Uso libre para fines académicos.

---

## ✨ Características Destacadas

- ✅ Sistema de física realista con CharacterBody3D
- ✅ Audio 3D espacial con variación de pitch
- ✅ Cámara profesional con SpringArm3D
- ✅ Modelo 3D importado con colisiones configuradas
- ✅ Materiales StandardMaterial3D aplicados
- ✅ Iluminación con sombras en tiempo real
- ✅ Sistema de input personalizado (WASD + Mouse)
- ✅ **Exportable a HTML5** para jugar en navegador
- ✅ **Build local** para Windows/Linux/macOS

---

## 🛠️ Archivos Incluidos

```
Proyecto 3D/
├── README.md                    ← Este archivo
├── iniciar_servidor.bat         ← Servidor HTTP para HTML5
├── screenshots/                 ← Capturas y video
│   ├── nivel_general.png
│   ├── Gameplay.png
│   ├── player.png
│   └── Gameplay_godot.mp4
├── src/
│   ├── assets/
│   │   ├── audio/
│   │   │   └── footsteps.ogg   ← Sonido de pasos
│   │   └── Corral.glb          ← Modelo 3D del escenario
│   └── scenes/
│       ├── mundo.tscn          ← Escena principal
│       ├── player.tscn         ← Escena del personaje
│       └── player.gd           ← Script de movimiento
├── build/                       ← Builds exportadas
│   ├── web/                    ← Exportación HTML5
│   └── windows/                ← Exportación Windows
└── project.godot               ← Configuración del proyecto
```

---

