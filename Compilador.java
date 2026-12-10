import java.io.FileNotFoundException;
import java.io.IOException;

public class Compilador {

    private final TablaSimbolos tablaSimbolos = new TablaSimbolos();
    private final Reporte reporte = new Reporte();
    private final Entorno entorno;
    private final Verificaciones verificaciones;
    private final TablaAcciones tablaAcciones;
    private AnalizadorLexico lexico;

    public Compilador() {
        this.entorno = new Entorno(tablaSimbolos);
        this.verificaciones = new Verificaciones(entorno, reporte);
        this.tablaAcciones = new TablaAcciones(reporte);
        AccionesSemanticas.registrar(tablaAcciones, entorno, verificaciones);
    }

    public void compilar(String rutaFuente) {
        reporte.setEcoEnConsola(false);
        RegistroTokens.reiniciar();
        ControlAmbito.reiniciar();

        try {
            lexico = new AnalizadorLexico(tablaSimbolos, reporte, rutaFuente);
        } catch (FileNotFoundException e) {
            System.err.println("No se encontro el archivo fuente: " + rutaFuente);
            return;
        }

        Parser parser = new Parser(lexico, tablaAcciones, reporte);
        parser.yyparse();
        lexico.cerrar();

        GeneradorTercetos generador = new GeneradorTercetos(reporte);
        generador.generar(tablaAcciones.getReducciones());

        generarArchivoAsm(generador, rutaAsmPara(rutaFuente));

        System.out.println("=== ERRORES DE COMPILACIÓN ===");
        if (reporte.hayErrores()) {
            System.out.print(reporte.contenidoErrores());
        } else {
            System.out.println("Sin errores.");
        }

        String advertencias = reporte.contenidoAdvertencias();
        if (!advertencias.isEmpty()) {
            System.out.println();
            System.out.println("=== ADVERTENCIAS ===");
            System.out.print(advertencias);
        }

        System.out.println();
        System.out.println("=== REPRESENTACIÓN INTERMEDIA (TERCETOS) ===");
        System.out.print(generador.contenido());

        System.out.println();
        System.out.println("=== TABLA DE SÍMBOLOS ===");
        System.out.print(tablaSimbolos.contenido());
    }

    private void generarArchivoAsm(GeneradorTercetos generador, String rutaAsm) {
        if (reporte.hayErrores()) {
            return;
        }
        try {
            GeneradorAssembler ensamblador = new GeneradorAssembler(
                    generador.getTercetos(),
                    this.tablaSimbolos,
                    this.entorno,
                    generador.getResultados());
            ensamblador.escribirArchivo(rutaAsm);
        } catch (IOException e) {
            System.err.println("No se pudo generar el archivo ASM: " + e.getMessage());
        }
    }

    private String rutaAsmPara(String rutaFuente) {
        int separador = Math.max(rutaFuente.lastIndexOf('/'), rutaFuente.lastIndexOf('\\'));
        int punto = rutaFuente.lastIndexOf('.');
        String base = punto > separador ? rutaFuente.substring(0, punto) : rutaFuente;
        return base + ".asm";
    }

    public TablaSimbolos getTablaSimbolos() {
        return tablaSimbolos;
    }

    public TablaAcciones getTablaAcciones() {
        return tablaAcciones;
    }

    public Entorno getEntorno() {
        return entorno;
    }

    public Verificaciones getVerificaciones() {
        return verificaciones;
    }

    public Reporte getReporte() {
        return reporte;
    }

    public AnalizadorLexico getLexico() {
        return lexico;
    }
}
