export default function CarregandoFicha() {
  // Fixo na janela inteira: centraliza na tela, qualquer que seja o contêiner pai
  return (
    <div
      style={{
        position: "fixed",
        inset: 0,
        display: "flex",
        alignItems: "center",
        justifyContent: "center",
        background: "var(--bg)",
        color: "var(--text3)",
        fontSize: 14,
      }}
    >
      Carregando ficha...
    </div>
  );
}
