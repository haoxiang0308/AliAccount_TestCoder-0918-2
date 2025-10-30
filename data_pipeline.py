import random
import string
from functools import reduce

def generate_random_filename(extension):
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase, k=10))
    return f"{random_string}{extension}"

def pipeline(data, *functions):
    """Aplica uma série de funções em sequência (pipeline)"""
    return reduce(lambda result, func: func(result), functions, data)

def double_values(lst):
    """Dobra os valores da lista"""
    return [x * 2 for x in lst]

def filter_greater_than_10(lst):
    """Filtra valores maiores que 10"""
    return [x for x in lst if x > 10]

def sort_list(lst):
    """Ordena a lista"""
    return sorted(lst)

def convert_to_string(lst):
    """Converte elementos para string"""
    return [str(x) for x in lst]

def join_with_newlines(lst):
    """Junta elementos com quebras de linha"""
    return '\n'.join(lst)

def process_data_and_save(data):
    """Processa os dados usando pipeline e salva em arquivo com nome aleatório"""
    # Aplica o pipeline de processamento
    processed_content = pipeline(
        data,
        double_values,
        filter_greater_than_10,
        sort_list,
        convert_to_string,
        join_with_newlines
    )
    
    # Gera nome de arquivo aleatório e salva
    filename = generate_random_filename('.txt')
    with open(filename, 'w') as f:
        f.write(processed_content)
    
    print(f"Dados processados salvos no arquivo: {filename}")
    return filename

# Exemplo de uso
sample_data = [1, 3, 5, 6, 8, 9, 12, 15, 18, 20]
filename = process_data_and_save(sample_data)
print(f"Processamento concluído. Arquivo gerado: {filename}")