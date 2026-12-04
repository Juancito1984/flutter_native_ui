# 🎯 Guía de Iconos Vectoriales Nativos

La librería **`flutter_native_ui_nyk`** incluye **215 iconos vectoriales nativos** dibujados con `CustomPainter`. Al no requerir archivos SVG ni fuentes tipográficas de terceros, garantizan **0 sobrecarga en tiempo de ejecución**, peso mínimo y total nitidez a cualquier tamaño de pantalla.

---

## ⚙️ Propiedades Comunes de los Iconos

Todos los iconos vectoriales aceptan los siguientes parámetros estandarizados:

| Parámetro | Tipo | Valor por Defecto | Descripción |
| :--- | :--- | :--- | :--- |
| **`size`** | `double` | `24.0` | Ancho y alto del contenedor del icono en píxeles lógicos. |
| **`color`** | `Color?` | `null` | Color principal de trazo o relleno (si el icono es monocromático/adaptativo). Si es nulo, toma el tema actual. |
| **`secondaryColor`** | `Color?` | `null` | Color secundario de acento para acabados bi-tonales. |
| **`semanticLabel`** | `String?` | `null` | Etiqueta descriptiva opcional disponible tanto en `NativeIcons.nombre(...)` como directamente en cada clase `*Icon` para lectores de pantalla (`Semantics`). |

---

## 📂 Catálogo Completo por Categorías (215 Iconos / 26 Categorías)

### 1. 👥 Gestión de Negocios, Sucursales, Clientes & Pagos (`business`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| 📇 | `ClientDirectoryIcon` | `NativeIcons.clientDirectory(...)` | Ficha o directorio de clientes con avatar y datos. |
| 📞 | `PhoneCallContactIcon` | `NativeIcons.phoneCallContact(...)` | Llamada telefónica y ondas de contacto activo. |
| 🛠️ | `WorkOrderToolIcon` | `NativeIcons.workOrderTool(...)` | Carpeta de orden de trabajo con herramienta técnica. |
| 🧾 | `ReceiptBillIcon` | `NativeIcons.receiptBill(...)` | Recibo o comprobante de pago con borde dentado. |
| ⚠️ | `DebtAlertBadgeIcon` | `NativeIcons.debtAlertBadge(...)` | Billete con insignia de advertencia de mora/deuda. |
| 🏪 | `StoreBranchIcon` | `NativeIcons.storeBranch(...)` | Sucursal o tienda física con toldo y vitrina. |
| 🧮 | `CashRegisterIcon` | `NativeIcons.cashRegister(...)` | Caja registradora / punto de venta (POS). |
| 📱 | `QrPaymentIcon` | `NativeIcons.qrPayment(...)` | Código QR con emblema monetario de pago (`$`). |
| 💵 | `CashPaymentIcon` | `NativeIcons.cashPayment(...)` | Billete y moneda apilada de pago en efectivo. |
| 🖨️ | `ThermalPrinterIcon` | `NativeIcons.thermalPrinter(...)` | Impresora térmica POS para tickets y comprobantes. |
| 🛡️ | `RoleUserShieldIcon` | `NativeIcons.roleUserShield(...)` | Usuario con escudo de rol y permisos administrativos. |
| 📄 | `ExportReportPdfIcon` | `NativeIcons.exportReportPdf(...)` | Exportación de reporte o estado de cuenta en PDF. |

### 2. 🔧 Taller de Microsoldadura & Electrónica (`repair`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| 🔥 | `SolderingIronIcon` | `NativeIcons.solderingIron(...)` | Cautín de microsoldadura con destello térmico en la punta. |
| 🔬 | `MicroscopeLabIcon` | `NativeIcons.microscopeLab(...)` | Microscopio óptico de laboratorio con platina para PCB. |
| 🟩 | `CircuitBoardPcbIcon` | `NativeIcons.circuitBoardPcb(...)` | Placa PCB con pistas de cobre, pads y chip SMD. |
| 📱 | `SmartphoneRepairIcon` | `NativeIcons.smartphoneRepair(...)` | Reparación de smartphones y dispositivos móviles. |
| 📋 | `DiagnosticChecklistIcon` | `NativeIcons.diagnosticChecklist(...)` | Orden de diagnóstico técnico y lista de verificación. |
| 🏅 | `WarrantySealIcon` | `NativeIcons.warrantySeal(...)` | Sello de garantía técnica con cintas y check. |
| 📦 | `SparePartsBoxIcon` | `NativeIcons.sparePartsBox(...)` | Caja organizadora de repuestos e inventario técnico. |

### 3. 💰 Control de Préstamos & Microfinanzas (`loans`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| 💵 | `LoanHandMoneyIcon` | `NativeIcons.loanHandMoney(...)` | Mano entregando/recibiendo capital en préstamo. |
| 📅 | `CalendarSchedulePayIcon` | `NativeIcons.calendarSchedulePay(...)` | Calendario con cuotas y verificación de cobro. |
| 📝 | `PromissoryNoteIcon` | `NativeIcons.promissoryNote(...)` | Documento de pagaré/contrato con firma del deudor. |
| 🧮 | `LoanCalculatorIcon` | `NativeIcons.loanCalculator(...)` | Calculadora de intereses, cuotas y amortización. |
| 🏠 | `CollateralAssetIcon` | `NativeIcons.collateralAsset(...)` | Bien patrimonial / garantía prendaria con candado. |
| ⏰ | `OverdueClockAlertIcon` | `NativeIcons.overdueClockAlert(...)` | Reloj de cuota vencida con insignia de alerta (`!`). |
| ％ | `InterestRateBadgeIcon` | `NativeIcons.interestRateBadge(...)` | Insignia de tasa de interés porcentual (`%`). |
| 🧭 | `CreditScoreGaugeIcon` | `NativeIcons.creditScoreGauge(...)` | Medidor semicircular de puntaje crediticio. |
| 🪪 | `IdCardKycIcon` | `NativeIcons.idCardKyc(...)` | Documento de identidad con verificación KYC. |
| 🗺️ | `CollectorRouteIcon` | `NativeIcons.collectorRoute(...)` | Ruta diaria de cobranza con paradas y destino. |
| 🔐 | `VaultCapitalIcon` | `NativeIcons.vaultCapital(...)` | Bóveda / caja fuerte de capital financiero. |

### 4. 🤖 Inteligencia Artificial & GenAI (`ai`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🧠 | `BrainAiIcon` | Cerebro con conexiones de red neuronal. |
| 🤖 | `BotMessageIcon` | Cabeza de robot chatbot IA. |
| 🪄 | `WandMagicIcon` | Varita mágica de prompts e IA generativa. |
| 🔲 | `CpuChipIcon` | Procesador CPU / Chip NPU de IA. |
| 🎙️ | `AiVoiceMicIcon` | Entrada de voz asistida por IA con destello estelar. |
| 🔎 | `AiSearchSparkleIcon` | Búsqueda inteligente / semántica asistida por IA. |
| ✳️ | `OpenAiIcon` | Logotipo floral hexagonal oficial de OpenAI. |
| ✴️ | `ClaudeAiIcon` | Estallido solar oficial de Claude AI (`#D97757`). |
| ✦ | `GeminiSparkIcon` | Estrella cóncava de 4 puntas de Gemini Spark. |
| 🤖 | `AiAgentIcon` | Agente autónomo de IA con núcleo y nodos orbitales. |
| >_ | `PromptTerminalIcon` | Terminal de prompts de IA con destello generativo. |
| 🖼️ | `ImageGenerateAiIcon` | Generación de imágenes asistida por IA. |
| </> | `CodeAssistAiIcon` | Asistente de programación y código con IA. |
| 📄 | `DocumentSummaryAiIcon` | Resumen inteligente de documentos con IA. |

### 5. 🔒 Biometría & Seguridad (`security`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 👆 | `FingerprintScanIcon` | Escaneo de huella dactilar. |
| 👤 | `FaceIdIcon` | Reconocimiento facial / Face ID. |
| 🔑 | `KeyholeLockIcon` | Candado con ojo de cerradura. |
| 🗝️ | `PasskeyIcon` | Autenticación moderna sin contraseña con Passkey (FIDO2). |

### 6. 🏠 Domótica & Smart Home (`smarthome`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🔓 | `SmartLockIcon` | Candado inteligente con señal inalámbrica. |
| 💡 | `LightBulbSmartIcon` | Foco domótico inteligente. |
| 🌡️ | `ThermometerSmartIcon` | Termostato digital inteligente. |
| ☀️ | `SolarPanelIcon` | Panel solar de energía limpia. |

### 7. 🏋️ Salud, Fitness & Deportes (`fitness`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🏋️ | `DumbbellIcon` | Mancuerna / Pesas de gimnasio. |
| 🔥 | `FlameKcalIcon` | Llama de calorías quemadas. |
| 💧 | `WaterDropIcon` | Gota de agua / Hidratación. |
| 🏆 | `TrophyAwardIcon` | Trofeo / Copa de victoria. |
| 🌙 | `SleepMoonIcon` | Luna creciente y estrellas para seguimiento de sueño. |
| 👟 | `StepsWalkIcon` | Huellas de pasos y actividad física diaria. |
| 🍎 | `NutritionAppleIcon` | Manzana de nutrición y alimentación saludable. |

### 8. 📦 Logística, Envíos & GPS (`logistics`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 📦 | `PackageBoxIcon` | Caja de paquete / Envío. |
| 📷 | `QrScannerIcon` | Marco de escáner de código QR. |
| 📍 | `LocationRadarIcon` | Pin de mapa con radar de ubicación. |

### 9. 🔥 Firebase & Nube (`cloud`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🔥 | `FirebaseIcon` | Llama oficial de Firebase de 3 colores. |
| 🗄️ | `FirestoreIcon` | Logotipo oficial de Cloud Firestore. |
| 🔑 | `FirebaseAuthIcon` | Icono de autenticación de Firebase. |
| ☁️ | `CloudStorageIcon` | Nube de almacenamiento de datos. |
| 🚫 | `DatabaseDisabledIcon` | Base de datos deshabilitada o fuera de línea. |
| ✅ | `CloudOfflineSavedIcon` | Nube sincronizada con copia guardada offline. |

### 10. 📱 Redes Sociales & Autenticación (`social`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🌐 | `GoogleIcon` | G multicolor oficial de Google. |
| 👍 | `FacebookIcon` | Logotipo oficial de Facebook. |
| 🍎 | `AppleIcon` | Manzana vectorial oficial de Apple. |
| 🐙 | `GitHubIcon` | Octocat / Logotipo de GitHub. |
| 📸 | `InstagramIcon` | Cámara con gradiente de Instagram. |
| 𝕏 | `TwitterXIcon` | Logotipo X / Twitter. |
| 💼 | `LinkedInIcon` | Logotipo profesional de LinkedIn. |
| 🎵 | `TikTokIcon` | Nota musical estilizada de TikTok. |
| 💬 | `WhatsAppIcon` | Burbuja de chat de WhatsApp. |
| ▶️ | `YouTubeIcon` | Botón de reproducción oficial de YouTube. |

### 11. 💳 Pasarelas de Pago (`payments`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 💳 | `VisaIcon` | Logotipo oficial de Visa. |
| 💳 | `MastercardIcon` | Esferas entrelazadas de Mastercard. |
| 🅿️ | `PayPalIcon` | Logotipo oficial de PayPal. |
|  | `ApplePayIcon` | Insignia oficial de Apple Pay adaptativa al tema. |
| 🇬 | `GooglePayIcon` | Insignia oficial multicolor de Google Pay. |
| 🟣 | `StripeIcon` | Logotipo oficial de Stripe. |
| 🟢 | `WiseIcon` | Insignia oficial de transferencias Wise. |
| Ⓡ | `RevolutIcon` | Logotipo geométrico oficial de Revolut. |
| 🟪 | `ZelleIcon` | Logotipo oficial de pagos Zelle. |

### 12. ✦ Sistema & UI (`system`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| ✨ | `SparklesIcon` | Destellos de Inteligencia Artificial / Magia. |
| 🛡️ | `ShieldCheckIcon` | Escudo de seguridad verificado. |
| 🌓 | `ThemeSunMoonIcon` | Selector de tema Claro / Oscuro (Sol / Luna). |
| 🌐 | `LanguageGlobeIcon` | Globo terráqueo de idioma / internacionalización. |
| 📵 | `WifiOfflineIcon` | Señal Wi-Fi tachada / Sin conexión. |
| 🔔 | `BellNotificationIcon` | Campana de notificaciones con insignia activa. |
| 🎛️ | `FilterSlidersIcon` | Controles deslizantes de filtros y ajustes. |
| ✅ | `VerifiedBadgeIcon` | Roseta oficial de cuenta o entidad verificada. |
| 👑 | `CrownProIcon` | Corona de membresía Pro / Premium. |
| 📋 | `CopyClipboardIcon` | Copiar contenido al portapapeles. |
| 🔗 | `ShareNodesIcon` | Red de nodos para compartir contenido. |
| 📊 | `ExportExcelCsvIcon` | Hoja de cálculo con flecha de exportación CSV/Excel. |

### 13. 🏗️ Ingeniería & Construcción (`engineering`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 👷 | `HardhatWorkerIcon` | Casco de obrero de construcción. |
| 👥 | `WorkCrewIcon` | Equipo de trabajo de ingeniería. |
| 🚜 | `ExcavatorIcon` | Excavadora pesada de obra. |
| 🚛 | `DumpTruckIcon` | Camión de volteo / volquete. |
| 🚜 | `TractorIcon` | Tractor agrícola e industrial. |
| 🛠️ | `EngineeringToolsIcon` | Herramientas cruzadas de ingeniería. |

### 14. 🎵 Música, Alabanzas & Controles (`music`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🎼 | `MusicSheetIcon` | Partitura musical. |
| 🎸 | `MusicChordsIcon` | Acordes y notas musicales. |
| ▶️ | `PlayControlIcon` | Botón de reproducción. |
| ⏸️ | `PauseControlIcon` | Botón de pausa. |
| ⏹️ | `StopControlIcon` | Botón de detención. |
| 🎸 | `GuitarAcousticIcon` | Guitarra acústica para alabanzas y acordes. |
| 🎹 | `PianoKeysIcon` | Teclado de piano / sintetizador musical. |
| 🎤 | `MicrophoneStageIcon` | Micrófono vocal de escenario y alabanza. |
| ⏱️ | `MetronomeBeatIcon` | Metrónomo musical para tempo (BPM). |
| ↕️ | `TransposePitchIcon` | Transposición de tonalidad / semitonos para acordes. |
| 📃 | `SetlistQueueIcon` | Repertorio / setlist de canciones. |
| 🗜️ | `CapoClipIcon` | Cejilla / capo sujetando el diapasón. |
| 🎼 | `MusicStandPresentationIcon` | Atril de partituras y modo presentación en vivo. |

### 15. ⚽ Deportes & Campeonatos de Fútbol (`football`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| ⚽ | `SoccerBallIcon` | Balón de fútbol clásico. |
| 🏃 | `SoccerPlayerIcon` | Silueta de jugador de fútbol. |
| 👥 | `SoccerTeamIcon` | Alineación de equipo. |
| 🟨 | `YellowCardIcon` | Tarjeta amarilla reglamentaria. |
| 🟥 | `RedCardIcon` | Tarjeta roja de expulsión. |
| 🟨🟥 | `RefereeCardIcon` | Tarjetas de árbitro. |
| 📢 | `RefereeWhistleIcon` | Silbato de árbitro. |
| 📅 | `MatchCalendarIcon` | Calendario de partidos. |
| 🏆 | `TournamentBracketIcon` | Llaves eliminatorias de torneo / campeonato. |
| 🥇 | `StandingsPodiumIcon` | Podio y tabla de posiciones (1°, 2° y 3°). |
| 📟 | `ScoreboardLiveIcon` | Marcador deportivo con indicador LIVE. |
| 🏟️ | `SoccerFieldIcon` | Cancha de fútbol vista cenital con áreas penales. |
| 🥅 | `GoalNetIcon` | Portería con red y balón en anotación. |
| 🔄 | `PlayerSubstitutionIcon` | Flechas de cambio / sustitución de jugador. |
| ⏱️ | `MatchStopwatchIcon` | Cronómetro de tiempo reglamentario y añadido. |
| 🛡️ | `ClubCrestIcon` | Escudo heráldico de club con estrella de título. |

### 16. 💊 Farmacia & Salud (`pharmacy`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 💊 | `PillIcon` | Cápsula / Pastilla médica. |
| 💉 | `SyringeIcon` | Jeringa de inyección. |
| 🩺 | `StethoscopeIcon` | Estetoscopio médico. |
| 🧰 | `FirstAidKitIcon` | Botiquín de primeros auxilios. |
| 🏥 | `HospitalBuildingIcon` | Edificio de hospital. |
| 🍾 | `MedicineBottleIcon` | Frasco de medicina. |
| 💓 | `EcgHeartIcon` | Corazón con trazo de electrocardiograma ECG. |
| 📹 | `DoctorVideoCallIcon` | Videoconsulta médica y telemedicina. |
| 🚑 | `AmbulanceIcon` | Ambulancia de emergencias médicas. |

### 17. 🛒 E-Commerce (`ecommerce`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🛍️ | `ShoppingBagIcon` | Bolsa de compras. |
| 🛒 | `ShoppingCartIcon` | Carrito de compras. |
| 🏷️ | `TagDiscountIcon` | Etiqueta de descuento. |
| 🚚 | `DeliveryTruckIcon` | Camión de envíos. |
| 📊 | `BarcodeQrIcon` | Código de barras y QR. |

### 18. 🍔 Gastronomía (`food`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🍽️ | `RestaurantPlateIcon` | Plato de restaurante con cubiertos. |
| 🍔 | `BurgerPizzaIcon` | Comida rápida (hamburguesa/pizza). |
| ☕ | `CoffeeCupIcon` | Taza de café. |
| 🛵 | `DeliveryMotorcycleIcon` | Motocicleta de reparto gastronómico. |
| 👨‍🍳 | `ChefHatIcon` | Gorro de chef. |

### 19. 💼 Finanzas (`finance`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 👛 | `WalletIcon` | Billetera digital/física. |
| 🐖 | `PiggyBankIcon` | Alcancía de ahorro. |
| ₿ | `BitcoinCryptoIcon` | Moneda Bitcoin / Cripto. |
| 📈 | `TrendingChartIcon` | Gráfico financiero ascendente. |
| 🏦 | `BankBuildingIcon` | Edificio bancario. |

### 20. ✈️ Viajes & Turismo (`travel`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| ✈️ | `AirplaneIcon` | Avión comercial. |
| 🧳 | `SuitcaseIcon` | Maleta de viaje. |
| 📍 | `MapPinIcon` | Pin de ubicación en mapa. |
| 🧭 | `CompassIcon` | Brújula de navegación. |
| 🏨 | `HotelBedIcon` | Cama de hotel. |

### 21. 🎓 Educación (`education`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🎓 | `GraduationCapIcon` | Birrete de graduación. |
| 📖 | `BookOpenIcon` | Libro abierto. |
| 📜 | `CertificateAwardIcon` | Certificado / Diploma. |
| 💡 | `IdeaBulbIcon` | Bombilla de idea / conocimiento. |

### 22. 🚗 Automotriz (`automotive`)
| Icono | Clase Dart | Descripción |
| :--- | :--- | :--- |
| 🚗 | `CarIcon` | Vehículo automóvil. |
| ⛽ | `FuelGasIcon` | Surtidor de combustible / Gasolina. |
| ⏱️ | `SpeedometerIcon` | Velocímetro. |
| 🔑 | `CarKeyIcon` | Llave de auto. |

### 23. 🪙 Criptomonedas de Pago (`crypto`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| ₿ | `BitcoinIcon` | `NativeIcons.bitcoin(...)` | Icono vectorial oficial de Bitcoin (BTC). |
| ₮ | `TetherUsdtIcon` | `NativeIcons.tetherUsdt(...)` | Icono vectorial oficial de Tether (USDT). |
| 💲 | `UsdcIcon` | `NativeIcons.usdc(...)` | Icono vectorial oficial de USD Coin (USDC). |
| ◆ | `EthereumIcon` | `NativeIcons.ethereum(...)` | Icono vectorial oficial de Ethereum (ETH). |
| ≋ | `SolanaIcon` | `NativeIcons.solana(...)` | Icono vectorial oficial de Solana (SOL). |
| ⬡ | `BinanceIcon` | `NativeIcons.binance(...)` | Icono vectorial oficial de BNB (BNB Chain). |
| ⟁ | `TronTrxIcon` | `NativeIcons.tronTrx(...)` | Icono vectorial oficial de TRON (TRX). |
| Ł | `LitecoinIcon` | `NativeIcons.litecoin(...)` | Icono vectorial oficial de Litecoin (LTC). |

### 24. 🌎 Billeteras Virtuales — Bolivia & LatAm (`wallets`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| 💜 | `YapeBoliviaIcon` | `NativeIcons.yapeBolivia(...)` | Icono oficial de Yape Bolivia (BCP) con pestaña tricolor y burbuja `Bs`. |
| 💙 | `TigoMoneyIcon` | `NativeIcons.tigoMoney(...)` | Icono oficial de Tigo Money Bolivia. |
| 🟣 | `YoloPagoIcon` | `NativeIcons.yoloPago(...)` | Icono oficial de Yolo Pago (Banco Ganadero). |
| 🟠 | `AltokeIcon` | `NativeIcons.altoke(...)` | Icono oficial de altoke (BancoSol). |
| 🟢 | `YastaIcon` | `NativeIcons.yasta(...)` | Icono oficial de Yasta (Banco Unión). |
| 💚 | `BilleBnbIcon` | `NativeIcons.billeBnb(...)` | Icono oficial de Bille BNB (Banco Nacional de Bolivia). |
| ⚜️ | `KoinBmscIcon` | `NativeIcons.koinBmsc(...)` | Icono oficial de Koin (Banco Mercantil Santa Cruz). |
| 📡 | `MovilinkIcon` | `NativeIcons.movilink(...)` | Icono oficial de Movilink (Linkser). |
| 🟪 | `TakenosIcon` | `NativeIcons.takenos(...)` | Icono oficial de Takenos. |
| 〰️ | `MeruIcon` | `NativeIcons.meru(...)` | Icono oficial de Meru. |
| 🔴 | `RedotPayIcon` | `NativeIcons.redotPay(...)` | Icono oficial de RedotPay. |
| 💠 | `PixIcon` | `NativeIcons.pix(...)` | Icono oficial de Pix Brasil. |
| 🤝 | `MercadoPagoIcon` | `NativeIcons.mercadoPago(...)` | Icono oficial de Mercado Pago. |
| 💜 | `NubankIcon` | `NativeIcons.nubank(...)` | Icono oficial de Nubank. |
| 🟪 | `NequiIcon` | `NativeIcons.nequi(...)` | Icono oficial de Nequi Colombia. |
| 🔵 | `PseIcon` | `NativeIcons.pse(...)` | Icono oficial de PSE Colombia. |
| 🩵 | `PlinIcon` | `NativeIcons.plin(...)` | Icono oficial de Plin Perú. |
| 💜 | `YapePeruIcon` | `NativeIcons.yapePeru(...)` | Icono oficial de Yape Perú (BCP) con emblema `S/`. |
| 💚 | `ModoIcon` | `NativeIcons.modo(...)` | Icono oficial de MODO Argentina. |
| 🔷 | `UalaIcon` | `NativeIcons.uala(...)` | Icono oficial de Ualá. |
| 🔴 | `OxxoPayIcon` | `NativeIcons.oxxoPay(...)` | Icono oficial de OXXO Pay México. |

### 25. 💻 Desarrollo, Backend & DevOps (`dev`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| ⚡ | `SupabaseIcon` | `NativeIcons.supabase(...)` | Logotipo oficial de Supabase. |
| ☁️ | `AwsIcon` | `NativeIcons.aws(...)` | Nube y flecha sonrisa oficial de AWS. |
| 🌈 | `GoogleCloudIcon` | `NativeIcons.googleCloud(...)` | Logotipo oficial de Google Cloud Platform. |
| 🐳 | `DockerIcon` | `NativeIcons.docker(...)` | Ballena oficial de Docker con contenedores. |
| 🌿 | `GitBranchIcon` | `NativeIcons.gitBranch(...)` | Rama de control de versiones Git. |
| 🔌 | `ApiWebhookIcon` | `NativeIcons.apiWebhook(...)` | Nodos entrelazados de API / Webhook. |
| 🐘 | `PostgresDbIcon` | `NativeIcons.postgresDb(...)` | Base de datos relacional PostgreSQL. |
| 🪶 | `SqliteDbIcon` | `NativeIcons.sqliteDb(...)` | Base de datos local embebida SQLite. |
| 📲 | `PushNotificationIcon` | `NativeIcons.pushNotification(...)` | Notificación Push móvil con insignia de alerta. |
| 💙 | `FlutterLogoIcon` | `NativeIcons.flutterLogo(...)` | Logotipo oficial de 3 facetas de Flutter. |

### 26. 🏠 Inmobiliaria & Servicios (`realestate`)
| Icono | Clase Dart | Acceso NativeIcons | Descripción |
| :--- | :--- | :--- | :--- |
| 🔑 | `HouseKeyIcon` | `NativeIcons.houseKey(...)` | Casa con llave de entrega de propiedad. |
| 🏢 | `ApartmentBuildingIcon` | `NativeIcons.apartmentBuilding(...)` | Edificio de departamentos y condominio. |
| 📐 | `BlueprintPlanIcon` | `NativeIcons.blueprintPlan(...)` | Plano arquitectónico de distribución de planta. |
| ⭐ | `StarRatingIcon` | `NativeIcons.starRating(...)` | Estrella de calificación y reseñas. |
| 🎧 | `SupportHeadsetIcon` | `NativeIcons.supportHeadset(...)` | Diadema de soporte y atención al cliente. |

---

## 💻 Ejemplos de Código

```dart
import 'package:material_ui/material_ui.dart'; // o package:flutter/material.dart / widgets.dart
import 'package:flutter_native_ui_nyk/flutter_native_ui_nyk.dart';

// 1. Icono de Cerebro IA con etiqueta de accesibilidad
final aiBrain = NativeIcons.brainAi(
  size: 48,
  semanticLabel: 'Inteligencia Artificial',
);

// 2. Icono de Huella Dactilar
const fingerprint = FingerprintScanIcon(size: 32);

// 3. Icono de Smart Lock en ListTile
ListTile(
  leading: const SmartLockIcon(size: 32),
  title: const Text('Cerradura Inteligente'),
  subtitle: const Text('Conectada por WiFi'),
);
```
