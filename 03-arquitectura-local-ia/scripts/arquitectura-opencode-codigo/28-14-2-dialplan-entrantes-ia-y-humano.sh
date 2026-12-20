sudo tee /etc/asterisk/extensions.conf >/dev/null <<'EOF'
[general]
static=yes
writeprotect=yes

[entrantes]
; Llamada externa: aviso, menú DTMF y asistente de voz
exten => _X.,1,NoOp(Entrante ${CALLERID(num)} -> ${EXTEN})
 same => n,Answer()
 same => n,Wait(1)
 same => n,Playback(custom/aviso-grabación)
 same => n,Playback(custom/menu)
 same => n,WaitExten(5)
 same => n,Goto(ia,s,1)
exten => 1,1,Goto(ia,s,1)
exten => 2,1,Goto(humano,s,1)
exten => 0,1,Goto(humano,s,1)
exten => i,1,Playback(custom/menu)
exten => t,1,Goto(ia,s,1)

[ia]
exten => s,1,NoOp(Asistente de voz local)
 same => n,Set(CHANNEL(language)=es)
 same => n,AGI(agi://127.0.0.1:4573/voz)
 same => n,Hangup()

[humano]
exten => s,1,Dial(PJSIP/201,25)
 same => n,Playback(custom/sin-respuesta)
 same => n,Voicemail(201@default,u)
 same => n,Hangup()

[internas]
exten => _2XX,1,Dial(PJSIP/${EXTEN},30)
 same => n,Hangup()
exten => 700,1,Goto(ia,s,1)          ; probar la IA desde dentro
exten => 701,1,Playback(custom/menu) ; probar audios
exten => _0X.,1,Dial(PJSIP/${EXTEN:1}@trunk,60)  ; salir marcando 0
 same => n,Hangup()
EOF
sudo asterisk -rx "dialplan reload"
sudo asterisk -rx "dialplan show entrantes"
