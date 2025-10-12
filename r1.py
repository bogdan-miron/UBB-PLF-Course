class Nod:
    def __init__(self, e):
        self.e = e
        self.urm = None


class Lista:
    def __init__(self):
        self.prim = None


'''
crearea unei liste din valori citite pana la 0
'''


def creareLista():
    lista = Lista()
    lista.prim = creareLista_rec()
    return lista


def creareLista_rec():
    x = int(input("x="))
    if x == 0:
        return None
    else:
        nod = Nod(x)
        nod.urm = creareLista_rec()
        return nod


'''
tiparirea elementelor unei liste
'''


def tipar(lista):
    tipar_rec(lista.prim)


def tipar_rec(nod):
    if nod != None:
        print(nod.e)
        tipar_rec(nod.urm)


'''
a. Inversarea unei liste
'''


def inversare(lista):
    lista.prim = inversare_rec(lista.prim, None)


def inversare_rec(nod_curent, nod_precedent):
    if nod_curent == None:
        return nod_precedent
    else:
        nod_urmator = nod_curent.urm
        nod_curent.urm = nod_precedent
        return inversare_rec(nod_urmator, nod_curent)


'''
b. Determinarea elementului maxim dintr-o lista numerica
'''


def maxim(lista):
    if lista.prim == None:
        return None
    else:
        return maxim_rec(lista.prim, lista.prim.e)


def maxim_rec(nod, max_curent):
    if nod == None:
        return max_curent
    else:
        if nod.e > max_curent:
            max_curent = nod.e
        return maxim_rec(nod.urm, max_curent)


def main():
    print("Crearea listei:")
    list = creareLista()

    print("\nLista originala:")
    tipar(list)

    print("\nElementul maxim din lista:")
    max_element = maxim(list)
    if max_element != None:
        print(max_element)
    else:
        print("Lista este vida")

    print("\nInversarea listei:")
    inversare(list)

    print("\nLista inversata:")
    tipar(list)


main()