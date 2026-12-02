Attribute VB_Name = "DodajNowyWiersz"
Option Explicit

Sub DodajNowyWiersz()

    Dim ws As Worksheet
    Dim r As Long

    Set ws = ActiveSheet
    r = ActiveCell.Row

    If r >= ws.Rows.Count Then Exit Sub

    Application.ScreenUpdating = False
    Application.EnableEvents = False

    On Error GoTo Blad

    ' Wstawienie nowego wiersza poniżej
    ws.Rows(r + 1).Insert Shift:=xlDown

    ' Kopiowanie formatowania poprzedniego wiersza
    ws.Rows(r).Copy
    ws.Rows(r + 1).PasteSpecial Paste:=xlPasteFormats

    ' Zachowanie wysokości wiersza
    ws.Rows(r + 1).RowHeight = ws.Rows(r).RowHeight

    ' Ustawienie kursora w nowym wierszu
    Application.CutCopyMode = False
    ws.Cells(r + 1, ActiveCell.Column).Select

Koniec:
    Application.CutCopyMode = False
    Application.EnableEvents = True
    Application.ScreenUpdating = True
    Exit Sub

Blad:
    MsgBox "Nie udało się dodać wiersza. Sprawdź, czy nie koliduje ze scalonymi komórkami.", vbExclamation
    Resume Koniec

End Sub
