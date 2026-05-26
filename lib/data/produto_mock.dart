import '../models/produto.dart';

List<Produto> produtos = [
  Produto(
    nome: 'Salada Tropical',
    descricao: 'Mix de folhas, frutas e molho cítrico',
    preco: 42.90,
    categoria: 'Entradas',
    imagem: 'https://images.unsplash.com/photo-1546793665-c74683f339c1',
  ),

  Produto(
    nome: 'Filé au Poivre',
    descricao: 'Filé mignon com molho de pimenta',
    preco: 89.00,
    categoria: 'Pratos',
    imagem: 'https://images.unsplash.com/photo-1558030006-450675393462',
  ),

  Produto(
    nome: 'Pizza Margherita',
    descricao: 'Pizza artesanal italiana',
    preco: 64.50,
    categoria: 'Pratos',
    imagem: 'https://images.unsplash.com/photo-1513104890138-7c749659a591',
  ),

  Produto(
    nome: 'Petit Gateau',
    descricao: 'Chocolate com sorvete',
    preco: 32.00,
    categoria: 'Sobremesas',
    imagem: 'https://images.unsplash.com/photo-1563805042-7684c019e1cb',
  ),
];
