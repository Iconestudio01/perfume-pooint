/*
Fragance City - Tienda React (Tema oscuro elegante)
- Proyecto: React + Tailwind CSS
- Estructura: React Router con páginas por categoría (/dama, /caballero, /niños, /nicho, /body-shimmer)
- Precio fijo: $100 MXN por producto
- Imágenes: coloca tus imágenes reales en /public/images/ y actualiza la propiedad `img` en el array PRODUCTS (o sube desde el admin)


Instrucciones rápidas:
1) Crear proyecto: npx create-react-app fragance-city
2) Instalar Tailwind y configurarlo (siguiendo guía oficial)
3) Reemplazar src/App.jsx con este archivo y agregar dependencias: react-router-dom
4) Pegar el array PRODUCTS abajo (ya está incluido). Reemplaza las rutas de imagen y ajusta descripciones si quieres.
*/


import React, { useState, useEffect } from 'react';
import { BrowserRouter as Router, Routes, Route, Link, useParams, NavLink } from 'react-router-dom';


// ------------------ Datos de productos (versión completa, por categoría) ------------------
// Cada producto tiene: id, title, price, category, img, desc, stock
// Todas las entradas tienen precio fijo 100 MXN.


const PRODUCTS = [
// --- Nicho / Autor ---
{ id: 'n1', title: 'Tobacco Vanille (inspirada)', price: 100, category: 'nicho', img: '/images/nicho/tobacco_vanille.jpg', desc: 'Fragancia intensa con notas de vainilla, cacao y especias orientales. 120 mL', stock: 10 },
{ id: 'n2', title: 'Lost Cherry (inspirada)', price: 100, category: 'nicho', img: '/images/nicho/lost_cherry.jpg', desc: 'Mezcla de cereza negra, almendra amarga y vainilla. 120 mL', stock: 8 },
{ id: 'n3', title: 'Santal 33 (inspirada)', price: 100, category: 'nicho', img: '/images/nicho/santal_33.jpg', desc: 'Notas de sándalo, cuero y almizcle blanco. 120 mL', stock: 6 },
{ id: 'n4', title: 'Club De Nuit Intense (inspirada)', price: 100, category: 'nicho', img: '/images/nicho/club_de_nuit.jpg', desc: 'Clásico moderno con limón, grosella negra y ámbar. 120 mL', stock: 12 },


// --- Dama ---
{ id: 'd1', title: 'Amora Amora (Cacharel) - Amora Amora', price: 100, category: 'dama', img: '/images/dama/amora_amora.jpg', desc: 'Fragancia floral frutal: grosella negra, naranja, jazmín, vainilla y ámbar gris. 100 mL', stock: 20 },
{ id: 'd2', title: 'Good Girl (inspirada)', price: 100, category: 'dama', img: '/images/dama/good_girl.jpg', desc: 'Flor oriental con notas de jazmín, tuberosa y sándalo. 100 mL', stock: 18 },
{ id: 'd3', title: 'La Vie Est Belle (inspirada)', price: 100, category: 'dama', img: '/images/dama/la_vie.jpg', desc: 'Notas de grosella negra, iris, praliné y pachulí. 100 mL', stock: 15 },
{ id: 'd4', title: 'Sweet Like Candy (Ariana Grande)', price: 100, category: 'dama', img: '/images/dama/sweet_like_candy.jpg', desc: 'Fragancia dulce juvenil con frutos rojos y malvavisco. 100 mL', stock: 14 },
{ id: 'd5', title: '212 VIP Rosé (inspirada)', price: 100, category: 'dama', img: '/images/dama/212_vip_rose.jpg', desc: 'Notas de champán rosado, flor de durazno y ámbar. 100 mL', stock: 12 },
{ id: 'd6', title: 'Miss Dior (inspirada)', price: 100, category: 'dama', img: '/images/dama/miss_dior.jpg', desc: 'Fragancia floral elegante con rosa y peonía. 100 mL', stock: 10 },
{ id: 'd7', title: 'Viva La Juicy (inspirada)', price: 100, category: 'dama', img: '/images/dama/viva_la_juicy.jpg', desc: 'Dulce y floral con bayas silvestres y caramelo. 100 mL', stock: 11 },
{ id: 'd8', title: 'Coco Mademoiselle (inspirada)', price: 100, category: 'dama', img: '/images/dama/coco_mademoiselle.jpg', desc: 'Cítrica oriental con naranja, rosa y pachulí. 100 mL', stock: 9 },


// --- Caballero ---
{ id: 'm1', title: 'Bad Boy (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/bad_boy.jpg', desc: 'Oriental especiada con bergamota, pimienta negra y cacao. 100 mL', stock: 20 },
{ id: 'm2', title: '212 Men (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/212_men.jpg', desc: 'Aromática y amaderada con cítricos y vetiver. 100 mL', stock: 17 },
{ id: 'm3', title: 'Lacoste L.12.12 Bleu (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/lacoste_bleu.jpg', desc: 'Notas de menta, toronja y musgo de roble. 100 mL', stock: 15 },
{ id: 'm4', title: 'One Million (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/one_million.jpg', desc: 'Especiada y amaderada con pomelo, menta y canela. 100 mL', stock: 13 },
{ id: 'm5', title: 'Invictus (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/invictus.jpg', desc: 'Fresco y amaderado con toronja y hoja de laurel. 100 mL', stock: 12 },


// --- Niños (niñas y niños) ---
{ id: 'k1', title: 'Perfume Barbie (niñas) - Inspirada', price: 100, category: 'niños', img: '/images/ninos/barbie.jpg', desc: 'Dulce y encantador con frutas y vainilla. 100 mL', stock: 30 },
{ id: 'k2', title: 'Ariel (niñas) - Inspirada', price: 100, category: 'niños', img: '/images/ninos/ariel.jpg', desc: 'Notas marinas y florales, fresca y mágica. 100 mL', stock: 25 },
{ id: 'k3', title: 'Superhero (niños) - Inspirada', price: 100, category: 'niños', img: '/images/ninos/superhero.jpg', desc: 'Cítrica y energética para aventuras diarias. 100 mL', stock: 28 },


// --- Body Shimmer ---
{ id: 'b1', title: 'Body Shimmer - Fantasy (Britney)', price: 100, category: 'body-shimmer', img: '/images/shimmer/fantasy.jpg', desc: 'Brilla con fragancia dulce de vainilla y pera. 100 mL', stock: 40 },
{ id: 'b2', title: 'Body Shimmer - Amora Amora', price: 100, category: 'body-shimmer', img: '/images/shimmer/amora_shimmer.jpg', desc: 'Brillo con notas de lavanda, pera y praliné. 100 mL', stock: 30 },


// --- Más ejemplos populares (añadidos desde catálogo) ---
{ id: 'd9', title: 'Cloud (Ariana Grande)', price: 100, category: 'dama', img: '/images/dama/cloud.jpg', desc: 'Notas de pera y lavanda. 100 mL', stock: 10 },
{ id: 'm6', title: 'Bleu de Chanel (inspirada)', price: 100, category: 'caballero', img: '/images/caballero/bleu_de_chanel.jpg', desc: 'Amaderada y aromática con pomelo e incienso. 100 mL', stock: 9 },
{ id: 'd10', title: 'Victoria's Secret Bombshell', price: 100, category: 'dama', img: '/images/dama/bombshell.jpg', desc: 'Frutal y floral con maracuyá y vainilla. 100 mL', stock: 14 },
{ id: 'd11', title: 'Juicy Couture - Viva', price: 100, category: 'dama', img: '/images/dama/juicy_viva.jpg', desc: 'Dulce con notas de gardenia y caramelo. 100 mL', stock: 12 },
];


// ------------------ Utilidades ------------------
function formatMXN(n) {
return `$${n.toFixed(2)} MXN`;
}


function useLocalStorage(key, initial) {
const [state, setState] = useState(() => {
try {
const raw = localStorage.getItem(key);
return raw ? JSON.parse(raw) : initial;
} catch (e) {
return initial;
