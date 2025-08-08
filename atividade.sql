-- 1. Listar todos os usuários
SELECT * FROM usuarios;

-- 2. Selecionar livros publicados no ano de 1997
SELECT * FROM livros WHERE ano_publicacao = 1997;

-- 3. Listar todos os livros do autor Graciliano Ramos
SELECT * FROM livros WHERE autor = 'Graciliano Ramos';

-- 4. Contar o número total de livros na biblioteca
SELECT COUNT(*) AS total_livros FROM livros;

-- 5. Selecionar usuários com e-mail que termina em 'gmail.com'
SELECT * FROM usuarios WHERE email LIKE '%@gmail.com';

-- 6. Selecionar livros que iniciam com a letra A
SELECT * FROM livros WHERE titulo LIKE 'A%';

-- 7. Contar o número de livros por gênero
SELECT genero, COUNT(*) AS total FROM livros GROUP BY genero;

-- 8. Selecionar empréstimos realizados na data '2024-06-01'
SELECT * FROM emprestimos WHERE data_emprestimo = '2024-06-01';

-- 9. Selecionar livros do gênero 'Ficção Científica'
SELECT * FROM livros WHERE genero = 'Ficção Científica';

-- 10. Selecionar empréstimos onde a data de devolução ainda é nula
SELECT * FROM emprestimos WHERE data_devolucao IS NULL;

-- 11. Selecionar livros com ano de publicação antes de 2000
SELECT * FROM livros WHERE ano_publicacao < 2000;

-- 12. Selecionar usuários com sobrenome 'Souza'
SELECT * FROM usuarios WHERE nome LIKE '%Souza%';

-- 13. Selecionar empréstimos realizados após '2024-06-01'
SELECT * FROM emprestimos WHERE data_emprestimo > '2024-06-01';

-- 14. Listar todos os livros junto com seus respectivos autores
SELECT titulo, autor FROM livros;

-- 15. Listar todos os empréstimos junto com informações dos livros e dos usuários
SELECT e.*, l.titulo, u.nome
FROM emprestimos e
JOIN livros l ON e.id_livro = l.id
JOIN usuarios u ON e.id_usuario = u.id;

-- 16. Listar todos os livros de um autor específico, por exemplo, 'Frank Herbert'
SELECT * FROM livros WHERE autor = 'Frank Herbert';

-- 17. Listar todos os autores que têm livros no gênero 'Ficção Científica'
SELECT DISTINCT autor FROM livros WHERE genero = 'Ficção Científica';

-- 18. Listar todos os usuários que atualmente têm livros emprestados
SELECT DISTINCT u.*
FROM usuarios u
JOIN emprestimos e ON u.id = e.id_usuario
WHERE e.data_devolucao IS NULL;

-- 19. Listar todos os livros emprestados a um usuário específico, por exemplo, 'John Smith'
SELECT l.*
FROM livros l
JOIN emprestimos e ON l.id = e.id_livro
JOIN usuarios u ON e.id_usuario = u.id
WHERE u.nome = 'John Smith';

-- 20. Listar todos os usuários com seus empréstimos, incluindo usuários que não têm empréstimos
SELECT u.*, e.*
FROM usuarios u
LEFT JOIN emprestimos e ON u.id = e.id_usuario;

-- 21. Listar os livros e seus empréstimos, incluindo livros que nunca foram emprestados
SELECT l.*, e.*
FROM livros l
LEFT JOIN emprestimos e ON l.id = e.id_livro;

-- 22. Listar todos os livros e seus respectivos autores, incluindo livros sem autores (caso haja)
SELECT titulo, autor FROM livros;

-- 23. Contar o número de empréstimos por cada usuário
SELECT u.nome, COUNT(e.id) AS total_emprestimos
FROM usuarios u
LEFT JOIN emprestimos e ON u.id = e.id_usuario
GROUP BY u.id;

-- 24. Encontrar o ano de publicação mais antigo e mais recente dos livros
SELECT MIN(ano_publicacao) AS ano_mais_antigo, MAX(ano_publicacao) AS ano_mais_recente FROM livros;

-- 25. Calcular a média de empréstimos por usuário
SELECT AVG(emprestimos_por_usuario) AS media
FROM (
  SELECT COUNT(e.id) AS emprestimos_por_usuario
  FROM usuarios u
  LEFT JOIN emprestimos e ON u.id = e.id_usuario
  GROUP BY u.id
) AS sub;

-- 26. Encontrar o número total de empréstimos em cada ano
SELECT YEAR(data_emprestimo) AS ano, COUNT(*) AS total
FROM emprestimos
GROUP BY ano
ORDER BY ano;

-- 27. Contar o número de livros escritos por cada autor
SELECT autor, COUNT(*) AS total_livros
FROM livros
GROUP BY autor;
