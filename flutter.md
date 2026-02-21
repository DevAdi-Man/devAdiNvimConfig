# 🚀 Flutter Keybindings & Snippets

## 🔑 Flutter Commands

| Keybinding | Command | Description |
|------------|---------|-------------|
| `<leader>fr` | FlutterRun | Start Flutter app |
| `<leader>fq` | FlutterQuit | Stop Flutter app |
| `<leader>fd` | FlutterDevices | List available devices |
| `<leader>fe` | FlutterEmulators | List available emulators |
| `<leader>fR` | FlutterReload | Hot reload |
| `<leader>fS` | FlutterRestart | Hot restart |
| `<leader>fo` | FlutterOutlineToggle | Toggle widget outline |

## 🐛 Debug Mode

To run Flutter in debug mode with DAP (Debug Adapter Protocol):
- The debugger is enabled by default in the config
- Use `:FlutterRun` - it runs via DAP automatically
- Set breakpoints with your DAP keybindings

## 📝 Flutter Snippets

Type these and press `Tab` to expand:

### Widgets
- `stless` - Stateless Widget
- `stful` - Stateful Widget
- `build` - Build Method

### Lifecycle Methods
- `initS` - initState Method
- `dis` - dispose Method
- `reassemble` - reassemble Method
- `didChangeD` - didChangeDependencies
- `didUpdateW` - didUpdateWidget

### Builders
- `listViewB` - ListView.builder
- `customScrollV` - CustomScrollView
- `streamBldr` - StreamBuilder
- `futureBldr` - FutureBuilder
- `layoutBldr` - LayoutBuilder
- `animatedBldr` - AnimatedBuilder

### Common Widgets
- `container` - Container Widget
- `row` - Row Widget
- `column` - Column Widget
- `center` - Center Widget
- `padding` - Padding Widget
- `sizedBox` - SizedBox Widget
- `text` - Text Widget
- `scaffold` - Scaffold Widget
- `appBar` - AppBar Widget

### Navigation
- `navigator` - Navigator.push
- `navigatorPop` - Navigator.pop
- `navigatorReplacement` - Navigator.pushReplacement

---

**Note:** Your `<leader>` key is typically `Space` in most Neovim configs.
