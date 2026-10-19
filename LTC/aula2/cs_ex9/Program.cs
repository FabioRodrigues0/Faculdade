Console.WriteLine("Indique um numero: ");

int num = Convert.ToInt32(Console.ReadLine());

string frase = "";

if (num >= 0 && (num % 2) == 0)
{
    frase += num + " é um numero par inteiro";
} else if (num < 0 && (num % 2) == 0) {
    frase += num + " é um numero par negativo";
} else if (num >= 0 && (num % 2) != 0){
    frase += num + " é um numero inteiro mas é impar";
} else {
    frase += num + " é um numero impar negativo";
}

Console.WriteLine(frase);
