import tkinter as tk
from tkinter import ttk, filedialog
from tkinter.scrolledtext import ScrolledText
from dataclasses import dataclass
from typing import Optional, Callable, List, Tuple

@dataclass
class UIConfig:
    """Configuration dataclass for UI components"""
    generate_callback: Callable = lambda ui: ui.log("Default generate")
    verify_callback: Callable = lambda ui: ui.log("Default verify")
    dropdown_options: List[str] = ("Option 1", "Option 2", "Option 3")
    file_types: List[Tuple[str, str]] = (("All files", "*.*"),)

class ConfigurableUI(tk.Tk):
    def __init__(self, config: UIConfig = None):
        super().__init__()
        self.title("File Processor")
        self.geometry("800x600")
        self.config = config or UIConfig()
        self._state = {
            'file1': tk.StringVar(),
            'file2': tk.StringVar(),
            'option': tk.StringVar(value=self.config.dropdown_options[0])
        }
        self._create_widgets()
        self._setup_layout()

    def _create_widgets(self):
        # File Inputs
        self._create_file_input("File 1:", self._state['file1'], row=0)
        self._create_file_input("File 2:", self._state['file2'], row=1)
        
        # Dropdown
        ttk.Label(self, text="Options:").grid(row=2, column=0, sticky='w', padx=5)
        self.dropdown = ttk.Combobox(
            self, 
            textvariable=self._state['option'],
            values=self.config.dropdown_options,
            state='readonly'
        )
        self.dropdown.grid(row=2, column=1, sticky='ew', padx=5, pady=5)
        
        # Buttons
        ttk.Button(self, text="Generate", command=lambda: self.config.generate_callback(self)) \
           .grid(row=3, column=0, padx=5, pady=5)
        ttk.Button(self, text="Verify", command=lambda: self.config.verify_callback(self)) \
           .grid(row=3, column=1, padx=5, pady=5)
        
        # Text Area
        self.text_area = ScrolledText(self, wrap=tk.WORD, width=70, height=20)
        self.text_area.grid(row=4, column=0, columnspan=2, sticky='nsew')

    def _setup_layout(self):
        self.grid_columnconfigure(1, weight=1)
        self.grid_rowconfigure(4, weight=1)

    def _create_file_input(self, label: str, var: tk.StringVar, row: int):
        frame = ttk.Frame(self)
        frame.grid(row=row, column=0, columnspan=2, sticky='ew', padx=5, pady=5)
        ttk.Label(frame, text=label).pack(side='left')
        ttk.Entry(frame, textvariable=var, width=50).pack(side='left', expand=True, fill='x')
        ttk.Button(frame, text="Browse", command=lambda: self._browse_file(var)) \
           .pack(side='left', padx=5)

    def _browse_file(self, var: tk.StringVar):
        path = filedialog.askopenfilename(filetypes=self.config.file_types)
        if path:
            var.set(path)

    def log(self, message: str):
        self.text_area.insert(tk.END, message + "\n")
        self.text_area.see(tk.END)

    @property
    def current_file1(self) -> str:
        return self._state['file1'].get()

    @property
    def current_file2(self) -> str:
        return self._state['file2'].get()

    @property
    def current_option(self) -> str:
        return self._state['option'].get()

# Usage Example
if __name__ == "__main__":
    # Define configuration with custom behavior
    config = UIConfig(
        generate_callback=lambda ui: ui.log(f"Generating with:\n{ui.current_file1}\n{ui.current_file2}\nOption: {ui.current_option}"),
        verify_callback=lambda ui: ui.log("Verifying files..."),
        dropdown_options=["Alpha", "Beta", "Gamma"],
        file_types=[("Text Files", "*.txt"), ("CSV Files", "*.csv")]
    )
    
    # Create and run UI with config
    app = ConfigurableUI(config)
    app.mainloop()
