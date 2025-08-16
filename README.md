
# Fake 1080p Upscale

Este script permite criar e aplicar uma resolução **1920x1080 (1080p)** em monitores cujo painel nativo é **720p**.  
Ele utiliza o `xrandr` para definir um modo customizado, forçando o sistema a renderizar em 1080p e depois downscale para 720p.  

## ⚠️ Aviso
- O painel **continua sendo 720p**. O que acontece é um downscale interno.  
- Isso pode gerar **maior nitidez** em alguns casos (efeito supersampling), mas também pode causar **borrado/blurring** dependendo do driver ou scaler.  
- Testado em Linux com **X11**. Não funciona no Wayland.

## 📦 Requisitos
- Linux com suporte ao `xrandr`  
- Pacote `x11-xserver-utils` instalado (em Debian/Ubuntu):  
  ```bash
  sudo apt install x11-xserver-utils
  ```

## 🚀 Uso

1. Clone o repositório:
   ```bash
   git clone https://github.com/seu-usuario/fake-1080p-upscale.git
   cd fake-1080p-upscale
   ```

2. Dê permissão de execução ao script:
   ```bash
   chmod +x upscale.sh
   ```

3. Execute informando a saída de vídeo (ex.: `eDP-1` para notebook interno, `HDMI-1` para HDMI externo):
   ```bash
   ./upscale.sh eDP-1
   ```

## 🔍 Descobrindo o nome da saída
Rode:
```bash
xrandr
```
Exemplo de saída:
```
eDP-1 connected primary 1280x720+0+0 ...
HDMI-1 disconnected
```
No caso acima, a saída a ser usada é `eDP-1`.

## 🔄 Voltando ao 720p nativo
Se quiser retornar à resolução original (sem upscale), basta rodar:
```bash
xrandr --output eDP-1 --mode 1280x720
```

## 📖 Como funciona
1. Cria um novo modo chamado `fake1080p` (1920x1080 @ 60Hz).  
2. Adiciona o modo ao display informado.  
3. Define o display para usar o novo modo.  

## 📜 Licença
MIT