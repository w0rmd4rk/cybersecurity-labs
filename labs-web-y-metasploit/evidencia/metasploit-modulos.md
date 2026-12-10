# Módulos de Metasploit usados contra Metasploitable (laboratorio)

Tomado del historial de msfconsole (~/.msf4/history), sin direcciones IP.

| Módulo | Tipo | Servicio atacado |
|---|---|---|
| `exploit/unix/ftp/vsftpd_234_backdoor` | Exploit | Puerta trasera de vsftpd 2.3.4 (FTP) |
| `exploit/unix/irc/unreal_ircd_3281_backdoor` | Exploit | Puerta trasera de UnrealIRCd 3.2.8.1, con payload `cmd/unix/reverse` |
| `exploit/unix/misc/distcc_exec` | Exploit | Ejecución remota de comandos en distccd |
| `auxiliary/scanner/ssh/ssh_login` | Auxiliar | Prueba de credenciales por SSH |

Flujo en cada caso: `search` → `use` → `show options` → `set RHOSTS / LHOST / PAYLOAD` → `run`.
