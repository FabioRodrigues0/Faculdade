Console.WriteLine("Hello, World!");

bool isRun = true;

while (isRun)
{
    Console.WriteLine("1 - Somar dois valores");
    Console.WriteLine("2 - Subtrair dois valores");
    Console.WriteLine("3 - Multiplicar dois valores");
    Console.WriteLine("0 - Sair");

    int op = Int32.Parse(Console.ReadLine());
    switch(op)
    {
        case 1:
            Console.WriteLine("Valor: ");
            int num1 = Int32.Parse(Console.ReadLine());

            Console.WriteLine("Valor: ");
            int num2 = Int32.Parse(Console.ReadLine());

            int soma = num1 + num2;

            Console.WriteLine("Soma: " + soma);
            break;
        case 2:
            Console.WriteLine("Valor: ");
            int num3 = Int32.Parse(Console.ReadLine());

            Console.WriteLine("Valor: ");
            int num4 = Int32.Parse(Console.ReadLine());

            int subtracao = num3 - num4;

            Console.WriteLine("Subtração: " + subtracao);
            // code block
            break;
        case 3:
            Console.WriteLine("Valor: ");
            int num5 = Int32.Parse(Console.ReadLine());

            Console.WriteLine("Valor: ");
            int num6 = Int32.Parse(Console.ReadLine());

            int multi = num5 * num6;

            Console.WriteLine("Multiplicação: " + multi);
            break;
        case 0:
            isRun = false;
            break;
        default:
            Console.WriteLine("Opção invalida");
            break;
    }
}
