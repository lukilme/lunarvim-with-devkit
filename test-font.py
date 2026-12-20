
blocos = [
    ("Seti-UI + Custom", 0xe5fa, 0xe6b5),
    ("Devicons", 0xe700, 0xe7c5),
    ("Font Awesome", 0xf000, 0xf2e0),
    ("Font Awesome Extension", 0xe200, 0xe2a9),
    ("Material Design Icons", 0xf0001, 0xf0150),
    ("Weather", 0xe300, 0xe3e3),
    ("Octicons", 0xf400, 0xf532),
    ("Powerline Symbols", 0xe0a0, 0xe0d4),
    ("Codicons", 0xea60, 0xebeb),
]

for nome, inicio, fim in blocos:
    print(f"\n=== {nome} ({hex(inicio)} - {hex(fim)}) ===")
    linha = []
    for cp in range(inicio, fim + 1):
        linha.append(f"{chr(cp)}")
        if len(linha) == 25:
            print("  ".join(linha))
            linha = []
    if linha:
        print("  ".join(linha))
