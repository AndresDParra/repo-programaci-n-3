defmodule ElixirJOptionPane do
  # Simple message dialog
  def show_message(message, title \\ "Message") do
    java_code = """
    import javax.swing.JOptionPane;
    public class MessageDialog {
        public static void main(String[] args) {
            JOptionPane.showMessageDialog(null, "#{escape_quotes(message)}", "#{escape_quotes(title)}", JOptionPane.INFORMATION_MESSAGE);
            System.exit(0);
        }
    }
    """

    execute_java_code(java_code, "MessageDialog")
  end

  # Input dialog - returns user input
  def show_input_dialog(message, title \\ "Input") do
    java_code = """
    import javax.swing.JOptionPane;
    public class InputDialog {
        public static void main(String[] args) {
            String result = JOptionPane.showInputDialog(null, "#{escape_quotes(message)}", "#{escape_quotes(title)}", JOptionPane.QUESTION_MESSAGE);
            if (result != null) {
                System.out.println("RESULT:" + result);
            } else {
                System.out.println("RESULT:CANCELLED");
            }
            System.exit(0);
        }
    }
    """

    case execute_java_code(java_code, "InputDialog") do
      {output, 0} ->
        case String.trim(output) do
          "RESULT:CANCELLED" -> {:cancelled}
          "RESULT:" <> result -> {:ok, result}
          _ -> {:ok, ""}
        end

      {error, _} ->
        {:error, error}
    end
  end

  # Confirmation dialog - returns :yes, :no, or :cancelled
  def show_confirm_dialog(message, title \\ "Confirm") do
    java_code = """
    import javax.swing.JOptionPane;
    public class ConfirmDialog {
        public static void main(String[] args) {
            int result = JOptionPane.showConfirmDialog(
                null, 
                "#{escape_quotes(message)}", 
                "#{escape_quotes(title)}", 
                JOptionPane.YES_NO_CANCEL_OPTION
            );
            
            switch(result) {
                case JOptionPane.YES_OPTION:
                    System.out.println("RESULT:YES");
                    break;
                case JOptionPane.NO_OPTION:
                    System.out.println("RESULT:NO");
                    break;
                case JOptionPane.CANCEL_OPTION:
                case JOptionPane.CLOSED_OPTION:
                    System.out.println("RESULT:CANCELLED");
                    break;
            }
            System.exit(0);
        }
    }
    """

    case execute_java_code(java_code, "ConfirmDialog") do
      {output, 0} ->
        case String.trim(output) do
          "RESULT:YES" -> :yes
          "RESULT:NO" -> :no
          "RESULT:CANCELLED" -> :cancelled
          _ -> :cancelled
        end

      {_, _} ->
        :error
    end
  end

  # Option dialog with custom buttons
  def show_option_dialog(message, title, options) when is_list(options) do
    options_array =
      options
      |> Enum.map(&escape_quotes/1)
      |> Enum.with_index()
      |> Enum.map(fn {opt, idx} -> "\"#{opt}\"" end)
      |> Enum.join(", ")

    java_code = """
    import javax.swing.JOptionPane;
    public class OptionDialog {
        public static void main(String[] args) {
            String[] options = {#{options_array}};
            int result = JOptionPane.showOptionDialog(
                null,
                "#{escape_quotes(message)}",
                "#{escape_quotes(title)}",
                JOptionPane.YES_NO_CANCEL_OPTION,
                JOptionPane.QUESTION_MESSAGE,
                null,
                options,
                options[0]
            );
            
            if (result >= 0 && result < options.length) {
                System.out.println("RESULT:" + result + ":" + options[result]);
            } else {
                System.out.println("RESULT:CANCELLED");
            }
            System.exit(0);
        }
    }
    """

    case execute_java_code(java_code, "OptionDialog") do
      {output, 0} ->
        case String.trim(output) do
          "RESULT:CANCELLED" ->
            {:cancelled}

          "RESULT:" <> result_data ->
            [index_str, option] = String.split(result_data, ":", parts: 2)
            index = String.to_integer(index_str)
            {:ok, index, option}

          _ ->
            {:cancelled}
        end

      {_, _} ->
        :error
    end
  end

  # Error dialog
  def show_error(message, title \\ "Error") do
    java_code = """
    import javax.swing.JOptionPane;
    public class ErrorDialog {
        public static void main(String[] args) {
            JOptionPane.showMessageDialog(null, "#{escape_quotes(message)}", "#{escape_quotes(title)}", JOptionPane.ERROR_MESSAGE);
            System.exit(0);
        }
    }
    """

    execute_java_code(java_code, "ErrorDialog")
  end

  # Warning dialog
  def show_warning(message, title \\ "Warning") do
    java_code = """
    import javax.swing.JOptionPane;
    public class WarningDialog {
        public static void main(String[] args) {
            JOptionPane.showMessageDialog(null, "#{escape_quotes(message)}", "#{escape_quotes(title)}", JOptionPane.WARNING_MESSAGE);
            System.exit(0);
        }
    }
    """

    execute_java_code(java_code, "WarningDialog")
  end

  # Helper function to execute Java code
  defp execute_java_code(java_code, class_name) do
    java_file = "#{class_name}.java"
    class_file = "#{class_name}.class"

    try do
      # Write Java code to file
      File.write!(java_file, java_code)

      # Compile Java code
      case System.cmd("javac", [java_file]) do
        {_output, 0} ->
          # Run Java program
          result = System.cmd("java", [class_name])
          result

        {error, exit_code} ->
          {error, exit_code}
      end
    after
      # Clean up files
      File.rm(java_file)
      File.rm(class_file)
    end
  end

  # Helper function to escape quotes in strings
  defp escape_quotes(text) do
    text
    |> String.replace("\"", "\\\"")
    |> String.replace("\\", "\\\\")
  end
end
