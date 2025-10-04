# R1 - Problem 9

def find_max(v, n):
    if n == 0:
        return v[0]
    return max(v[n-1], find_max(v, n - 1))
    
def invert_list(v : list, n, lv):
    if n <= lv / 2:
        return v
    v[n - 1], v[lv - n] = v[lv - n], v[n - 1]
    return invert_list(v, n - 1, lv)
    
    
#####

def first(lst):
    for element in lst:
        return element
    return None


def rest(lst):
    result = []
    found_first = False
    for element in lst:
        if found_first:
            result = result + [element]
        else:
            found_first = True
    return result


def is_empty(lst):
    for _ in lst:
        return False
    return True


def invert_list2(lst):
    if is_empty(lst):
        return []
    return invert_list2(rest(lst)) + [first(lst)]


# l = [1, 2, 3, 4, 5, 6, 7, 8]
# print(find_max(l, len(l)))
# print(invert_list(l, len(l), len(l)))
# print(invert_list2(l))