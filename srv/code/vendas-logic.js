/**
 * 
 * @On(event = { "CREATE" }, entity = "appProCodeProdutosSrv.Vendas")
 * @param {cds.Request} request - User information, tenant-specific CDS model, headers and query parameters
 * @param {Function} next - Callback function to the next handler
 */
module.exports = async function(request, next) {
    // Obter a quantidade, o ID do produto e o valor total da requisição de venda
    const { quantidade, produto_ID, valorTotal, cliente_ID } = request.data;

    // Verificar se a quantidade, produto_ID, valorTotal e cliente_ID não são indefinidos
    if (quantidade !== undefined && produto_ID !== undefined && valorTotal !== undefined && cliente_ID !== undefined) {
        // Importar as entidades Produtos e Clientes do modelo CDS
        const { Produtos, Clientes } = cds.entities;

        // Selecionar o produto específico do banco de dados usando o produto_ID
        const produto = await SELECT.one.from(Produtos).where({ ID: produto_ID });

        // Verificar se o produto foi encontrado
        if (produto) {
            // Calcular a nova quantidade em estoque subtraindo a quantidade da venda
            const novaQuantidadeEstoque = produto.quantidadeEstoque - quantidade;

            // Verificar se a nova quantidade em estoque seria negativa
            if (novaQuantidadeEstoque < 0) {
                // Lançar um erro se a quantidade em estoque for insuficiente
                return request.error(400, 'A quantidade em estoque é insuficiente para realizar a venda.');
            }

            // Atualizar a quantidade em estoque do produto no banco de dados
            await UPDATE(Produtos).set({ quantidadeEstoque: novaQuantidadeEstoque }).where({ ID: produto_ID });
        }

        // Selecionar o cliente específico do banco de dados usando o cliente_ID
        const cliente = await SELECT.one.from(Clientes).where({ ID: cliente_ID });

        // Verificar se o cliente foi encontrado
        if (cliente) {
            // Calcular os pontos de fidelidade ganhos
            const pontosGanhos = valorTotal * 2.6;

            // Calcular os novos pontos de fidelidade do cliente
            const novosPontosFidelidade = (cliente.pontosFidelidade || 0) + pontosGanhos;

            // Atualizar os pontos de fidelidade do cliente no banco de dados
            await UPDATE(Clientes).set({ pontosFidelidade: novosPontosFidelidade }).where({ ID: cliente_ID });
        }
    }

    // Chamar o próximo manipulador
    return next();
}