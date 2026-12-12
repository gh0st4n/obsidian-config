---
date: <% tp.date.now("YYYY-MM-DD") %>
type: daily-log
---
# 📅 <% tp.date.now("dddd, DD MMMM YYYY") %>

## 🗓️ Agenda Google Calendar Hari Ini

<% tp.plugins.ics.getEvents(tp.date.now("YYYY-MM-DD")) %>

## ⏱️ Fokus & Timeblocking

- **Pagi / Siang (Dev Personal & AI):** 
- **Sore (Cyber Security - RE/VR / Web):** 
- **Malam (Komunitas T4nLabs):** 

## 💰 Quick Cashflow Log

- Catat transaksi kilat atau tautkan catatan di `01.1-Cashflow`.

## ✅ Tugas Jatuh Tempo Hari Ini

```tasks
due on <% tp.date.now("YYYY-MM-DD") %>
not done
```
