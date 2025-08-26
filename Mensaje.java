import javax.swing.JOptionPane;
public class Mensaje {
    public static void main(String[] args) {
        if (args.length > 0 && args[0].equals("input")) {
            String mensaje = args.length > 1 ? args[1] : "Ingrese un valor:";
            
            // 1. TAKE INPUT with JOptionPane
            String input = JOptionPane.showInputDialog(null, mensaje);
            input.toUpperCase(); 
            
            // 2. SHOW OUTPUT with JOptionPane            
             if (input != null) {
                JOptionPane.showMessageDialog(null, "Bienvenido a la empresa Once Ltda : " + input);
              }
            
        } else if (args.length > 0) {
            JOptionPane.showMessageDialog(null, args[0]);
        } else {
            JOptionPane.showMessageDialog(null, "No se proporcionó ningún mensaje");
        }
    }
}
