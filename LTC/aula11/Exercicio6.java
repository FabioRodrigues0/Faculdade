// 1. Adiciona três pedidos à fila de pendentes. 
// 2. Apresenta o próximo pedido sem o retirar. 
// 3. Atende o próximo pedido, retirando-o da fila e colocando-o no histórico de concluídos. 
// 4. Atende mais um pedido. 
// 5. Mostra todos os pedidos que ainda estão pendentes. 
// 6. Implementa a operação desfazer: retira o último pedido concluído e coloca-o novamente no início da fila. 
// Para isso, adapta a declaração de pendentes para Deque<Pedido>, permitindo inserir no início. 
// Testa o comportamento quando não existem pedidos pendentes ou concluídos


import java.util.ArrayDeque;
import java.util.Deque;

public class Exercicio6 {
	public static void main(String[] args) {
		Deque<Pedido> pendentes = new ArrayDeque<>();
		Deque<Pedido> concluidos = new ArrayDeque<>();

		adicionarPedidos(pendentes);
		System.out.println("Próximo pedido: " + pendentes.peek());
		atenderPedido(pendentes, concluidos);
		atenderPedido(pendentes, concluidos);
		System.out.println("Pedidos pendentes: " + pendentes);
		desfazerUltimoPedido(pendentes, concluidos);
		System.out.println("Pedidos pendentes após desfazer: " + pendentes);

		// Testa as operações sem pedidos pendentes ou concluídos.
		atenderPedido(new ArrayDeque<>(), concluidos);
		desfazerUltimoPedido(pendentes, new ArrayDeque<>());
	}

	private static void adicionarPedidos(Deque<Pedido> pendentes) {
		pendentes.addLast(new Pedido("Pedido 1"));
		pendentes.addLast(new Pedido("Pedido 2"));
		pendentes.addLast(new Pedido("Pedido 3"));
	}

	private static void atenderPedido(Deque<Pedido> pendentes, Deque<Pedido> concluidos) {
		Pedido pedido = pendentes.pollFirst();
		if (pedido == null) {
			System.out.println("Não existem pedidos pendentes.");
			return;
		}
		concluidos.addLast(pedido);
		System.out.println("Pedido atendido: " + pedido);
	}

	private static void desfazerUltimoPedido(Deque<Pedido> pendentes, Deque<Pedido> concluidos) {
		Pedido pedido = concluidos.pollLast();
		if (pedido == null) {
			System.out.println("Não existem pedidos concluídos para desfazer.");
			return;
		}
		pendentes.addFirst(pedido);
	}

	private static class Pedido {
		private final String descricao;

		private Pedido(String descricao) {
			this.descricao = descricao;
		}

		@Override
		public String toString() {
			return descricao;
		}
	}
}
