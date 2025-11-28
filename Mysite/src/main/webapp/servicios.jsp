<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Servicios - Dulcería Miguelito</title>
    <link href="css/dulceria.css" rel="stylesheet" type="text/css"/>
    <script type="module" src="https://ajax.googleapis.com/ajax/libs/model-viewer/4.0.0/model-viewer.min.js"></script>
    <style>
        /* MEJORAS ESPECÍFICAS PARA LA PÁGINA DE SERVICIOS */
        
        /* Modelo principal mejorado */
        .modelo-principal-container {
            width: 100%;
            height: 500px;
            background: linear-gradient(135deg, var(--pastel-azul), var(--pastel-lila));
            border-radius: 25px;
            margin: 30px 0;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(180, 150, 200, 0.3);
            border: 4px solid var(--pastel-lila);
            position: relative;
        }

        /* Indicador de carga mejorado */
        .progress-bar {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 6px;
            background: rgba(255,255,255,0.3);
            z-index: 10;
        }

        .update-bar {
            height: 100%;
            width: var(--progress, 0%);
            background: linear-gradient(90deg, var(--pastel-rosa), var(--pastel-lila));
            transition: width 0.3s ease;
            border-radius: 3px;
        }

        /* Botón AR mejorado */
        .ar-button {
            position: absolute;
            bottom: 25px;
            right: 25px;
            background: var(--pastel-rosa);
            color: var(--texto-morado);
            border: 3px solid var(--pastel-lila);
            border-radius: 15px;
            padding: 12px 20px;
            font-weight: bold;
            cursor: pointer;
            z-index: 10;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            font-size: 0.95em;
        }

        .ar-button:hover {
            background: var(--pastel-lila);
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
        }

        /* Instrucciones AR */
        .ar-instructions {
            position: absolute;
            bottom: 80px;
            right: 25px;
            background: rgba(255,255,255,0.95);
            padding: 12px 16px;
            border-radius: 12px;
            border: 2px solid var(--pastel-lila);
            font-size: 0.85em;
            max-width: 200px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            backdrop-filter: blur(10px);
        }

        .ar-instructions p {
            margin: 0;
            color: var(--texto-morado);
            font-weight: 600;
            text-align: center;
        }

        /* Mensaje de bienvenida */
        .welcome-message {
            position: absolute;
            top: 25px;
            left: 25px;
            background: rgba(255,255,255,0.95);
            padding: 15px 20px;
            border-radius: 15px;
            border: 3px solid var(--pastel-lila);
            z-index: 10;
            backdrop-filter: blur(10px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .welcome-message h4 {
            color: var(--texto-morado);
            margin: 0 0 5px 0;
            font-size: 1.1em;
        }

        .welcome-message p {
            color: var(--texto-rosado);
            margin: 0;
            font-size: 0.9em;
        }

        /* Grid de servicios mejorado */
        .servicios-grid {
            margin: 50px 0;
            padding: 0 10px;
        }

        .grid-servicios {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 35px;
            margin-top: 40px;
        }

        .card-servicio {
            background: #ffffffcc;
            border-radius: 22px;
            padding: 30px 25px;
            text-align: center;
            backdrop-filter: blur(8px);
            box-shadow: 0 10px 25px rgba(180, 150, 200, 0.2);
            border: 2px solid transparent;
            transition: all 0.4s ease;
            position: relative;
            overflow: hidden;
        }

        .card-servicio::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
            transition: left 0.6s ease;
        }

        .card-servicio:hover::before {
            left: 100%;
        }

        .card-servicio:hover {
            transform: translateY(-12px);
            border-color: var(--pastel-lila);
            box-shadow: 0 20px 40px rgba(180, 150, 200, 0.4);
        }

        .modelo-servicio {
            width: 100%;
            height: 220px;
            border-radius: 18px;
            background: linear-gradient(135deg, var(--pastel-azul), var(--pastel-lila));
            margin-bottom: 20px;
            border: 3px solid var(--pastel-lila);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        .card-servicio h4 {
            color: var(--texto-morado);
            font-size: 1.4rem;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .card-servicio p {
            color: var(--texto-rosado);
            margin-bottom: 20px;
            line-height: 1.6;
            font-size: 1.05rem;
        }

        .btn-servicio {
            background: var(--pastel-rosa);
            color: var(--texto-morado);
            border: 2px solid var(--pastel-lila);
            border-radius: 12px;
            padding: 12px 25px;
            font-weight: bold;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 1em;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .btn-servicio:hover {
            background: var(--pastel-lila);
            transform: scale(1.05);
            box-shadow: 0 6px 18px rgba(0,0,0,0.2);
        }

        /* Mascota interactiva mejorada */
        .mascota-container {
            position: fixed;
            bottom: 30px;
            left: 30px;
            width: 120px;
            height: 120px;
            z-index: 999;
            transition: transform 0.3s ease;
        }

        .mascota-container:hover {
            transform: scale(1.1);
        }

        .mascota {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            border: 3px solid var(--pastel-lila);
            background: linear-gradient(135deg, var(--pastel-azul), var(--pastel-rosa));
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
        }

        /* Responsive mejorado */
        @media (max-width: 768px) {
            .modelo-principal-container {
                height: 350px;
                margin: 20px 0;
            }
            
            .grid-servicios {
                grid-template-columns: 1fr;
                gap: 25px;
                margin-top: 30px;
            }
            
            .card-servicio {
                padding: 25px 20px;
            }
            
            .modelo-servicio {
                height: 200px;
            }
            
            .welcome-message {
                top: 15px;
                left: 15px;
                right: 15px;
                padding: 12px 15px;
            }
            
            .ar-button {
                bottom: 15px;
                right: 15px;
                padding: 10px 16px;
                font-size: 0.9em;
            }
            
            .ar-instructions {
                bottom: 60px;
                right: 15px;
                max-width: 160px;
                font-size: 0.8em;
            }
            
            .mascota-container {
                width: 80px;
                height: 80px;
                bottom: 20px;
                left: 20px;
            }
        }

        @media (max-width: 480px) {
            .modelo-principal-container {
                height: 280px;
            }
            
            .servicios-grid {
                margin: 30px 0;
            }
            
            .grid-servicios {
                gap: 20px;
            }
            
            .card-servicio {
                padding: 20px 15px;
            }
            
            .card-servicio h4 {
                font-size: 1.2rem;
            }
            
            .card-servicio p {
                font-size: 0.95rem;
            }
        }

        /* Animaciones suaves */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .card-servicio {
            animation: fadeInUp 0.6s ease-out;
        }

        .card-servicio:nth-child(1) { animation-delay: 0.1s; }
        .card-servicio:nth-child(2) { animation-delay: 0.2s; }
        .card-servicio:nth-child(3) { animation-delay: 0.3s; }
        .modelo-principal-container model-viewer {
    width: 100%;
    height: 100%;
    display: block;
}
        
    </style>
</head>
<body>
    <main>
        <header>
            <h1>🍬 Dulcería Miguelito</h1>
            <h2 class="destacado">Los mejores dulces del Sur - Servicios especiales</h2>
        </header>
    <nav class="text-center mb-4">
        <a href="login.jsp">Login</a>
        <a href="productos.jsp">Nuestros Productos</a>
        <a href="servicios.jsp">Servicios</a>
        <a href="contactos.jsp">Conctactanos</a>
    </nav>

        <!-- MODELO 3D PRINCIPAL MEJORADO -->
        <div class="modelo-principal-container">
           <model-viewer id="model-viewer" src="imagenes/man.glb" ar ar-modes="scene-viewer quick-look" camera-controls touch-action="pan-y" alt="A 3D model of an astronaut" shadow-intensity="2" auto-rotate disable-pan skybox-image="imagenes/store.jpg" skybox-height="2m" max-camera-orbit="auto 90deg auto">
  <div id="error" class="hide">AR is not supported on this device</div>
</model-viewer>
<script>
  document.querySelector("#model-viewer").addEventListener('ar-status', (event) => {
    if(event.detail.status === 'failed'){
      const error = document.querySelector("#error");
      error.classList.remove('hide');
      error.addEventListener('transitionend',(event) => {
        error.classList.add('hide');
      });
    }
  });
</script>
<style>
  #error {
    background-color: #ffffffdd;
    border-radius: 16px;
    padding: 16px;
    position: absolute;
    left: 50%;
    top: 50%;
    transform: translate3d(-50%, -50%, 0);
    transition: opacity 0.3s;
  }
  #error.hide {
    opacity: 0;
    visibility: hidden;
    transition: visibility 2s, opacity 1s 1s;
  }
</style>
            
            <!-- Mensaje de bienvenida -->
            <div class="welcome-message">
                <h4>🎪 ¡Bienvenido!</h4>
                <p>Interactúa con nuestro personaje en 3D</p>
            </div>
        </div>

        <!-- GRID DE SERVICIOS INTERACTIVOS -->
        <section class="servicios-grid">
            <h3>✨ Servicios Interactivos</h3>
            <p>Explora nuestros servicios especializados en 3D</p>
            
            <div class="grid-servicios">
                
                <!-- Servicio 1: Pedidos Personalizados -->
                <div class="card-servicio">
                    <model-viewer 
                        src="3D/candy_box.glb"
                        alt="Caja de dulces personalizada"
                        camera-controls 
                        auto-rotate
                        class="modelo-servicio">
                    </model-viewer>
                    <h4>🎁 Cajas Personalizadas</h4>
                    <p>Crea tu propia selección de dulces. Elige tus favoritos y arma la caja perfecta.</p>
                    <button class="btn-servicio">Personalizar</button>
                </div>

                <!-- Servicio 2: Delivery Express -->
                <div class="card-servicio">
                    <model-viewer 
                        src="3D/delivery_bike.glb"
                        alt="Servicio de delivery"
                        camera-controls 
                        auto-rotate
                        class="modelo-servicio">
                    </model-viewer>
                    <h4>🚚 Delivery Express</h4>
                    <p>Recibe tus dulces favoritos en menos de 30 minutos. Zonas cubiertas en el sur.</p>
                    <button class="btn-servicio">Ordenar Ahora</button>
                </div>

                <!-- Servicio 3: Eventos Especiales -->
                <div class="card-servicio">
                    <model-viewer 
                        src="3D/party_table.glb"
                        alt="Mesa de fiesta con dulces"
                        camera-controls 
                        auto-rotate
                        class="modelo-servicio">
                    </model-viewer>
                    <h4>🎊 Servicio para Eventos</h4>
                    <p>Dulcería completa para tus fiestas. Cumpleaños, bodas, eventos corporativos.</p>
                    <button class="btn-servicio">Cotizar Evento</button>
                </div>

            </div>
        </section>

        <!-- ASISTENTE VIRTUAL -->
        <button class="chat-toggle" id="chatToggle">💬</button>

        <div class="chat-box" id="chatBox">
            <div class="chat-header">
                <span>🍬 Asistente Miguelito</span>
                <button class="close-chat" id="closeChat">×</button>
            </div>
            <div class="chat-messages" id="chatMessages">
                <div class="bot-msg">
                    ¡Hola! Soy Miguelito 😊 ¿Necesitas ayuda para elegir dulces o información sobre nuestros servicios?
                </div>
            </div>
            <div class="chat-input">
                <input type="text" id="userInput" placeholder="Pregunta sobre nuestros servicios...">
                <button id="sendBtn">Enviar</button>
            </div>
        </div>

        <!-- MASCOTA INTERACTIVA -->
        <div class="mascota-container">
            <model-viewer 
                src="3D/cat.glb"
                alt="Mascota de la dulcería"
                camera-controls 
                auto-rotate
                class="mascota">
            </model-viewer>
        </div>

        <footer>
            <ul>
                <li><a href="https://www.facebook.com/carlos.pilatuna.19" target="_blank">Facebook</a></li>
                <li><a href="https://www.instagram.com/carlos_.p03" target="_blank">Instagram</a></li>
                <li><a href="https://x.com/CarlosPilatua3" target="_blank">Twitter</a></li>
            </ul>
            <p>&copy; 2025 Dulcería Miguelito - Carlos Pilatuña</p>
        </footer>
    </main>

    <script>
    // Chat interactivo
    const chatToggle = document.getElementById('chatToggle');
    const chatBox = document.getElementById('chatBox');
    const closeChat = document.getElementById('closeChat');
    const userInput = document.getElementById('userInput');
    const sendBtn = document.getElementById('sendBtn');
    const chatMessages = document.getElementById('chatMessages');

    // Respuestas del bot
    const botResponses = {
        'precio': '🎯 Nuestros precios son muy competitivos. Los dulces van desde $0.50 hasta $5.00 dependiendo del tipo y cantidad.',
        'delivery': '🚚 El delivery tiene un costo de $2.00 y llega en 30 minutos o menos en las zonas cubiertas.',
        'horario': '⏰ Estamos abiertos de lunes a sábado de 8:00 AM a 8:00 PM, domingos de 9:00 AM a 6:00 PM.',
        'eventos': '🎊 Para eventos ofrecemos paquetes desde $50.00. Incluye variedad de dulces y servicio de decoración.',
        'personalizado': '🎁 Las cajas personalizadas empiezan en $10.00. Puedes elegir entre 20 tipos diferentes de dulces.'
    };

    const defaultResponse = '😊 Puedo ayudarte con información sobre precios, delivery, horarios, eventos especiales o cajas personalizadas. ¿Qué te interesa?';

    chatToggle.addEventListener('click', () => {
        chatBox.style.display = chatBox.style.display === 'flex' ? 'none' : 'flex';
    });

    closeChat.addEventListener('click', () => {
        chatBox.style.display = 'none';
    });

    function addMessage(message, isUser = false) {
        const messageDiv = document.createElement('div');
        messageDiv.className = isUser ? 'user-msg' : 'bot-msg';
        messageDiv.textContent = message;
        chatMessages.appendChild(messageDiv);
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }

    function getBotResponse(userMessage) {
        userMessage = userMessage.toLowerCase();
        
        for (const [key, response] of Object.entries(botResponses)) {
            if (userMessage.includes(key)) {
                return response;
            }
        }
        
        return defaultResponse;
    }

    sendBtn.addEventListener('click', sendMessage);
    userInput.addEventListener('keypress', (e) => {
        if (e.key === 'Enter') sendMessage();
    });

    function sendMessage() {
        const message = userInput.value.trim();
        if (message) {
            addMessage(message, true);
            userInput.value = '';
            
            // Simular typing delay
            setTimeout(() => {
                const response = getBotResponse(message);
                addMessage(response);
            }, 1000);
        }
    }

    // Verificar carga de modelos 3D
    document.querySelectorAll('model-viewer').forEach(viewer => {
        viewer.addEventListener('load', () => {
            console.log('✅ Modelo 3D cargado:', viewer.alt);
        });
        
        viewer.addEventListener('error', (event) => {
            console.error('❌ Error cargando modelo:', viewer.alt, event.detail);
        });
    });
</script>
</body>
</html> 
