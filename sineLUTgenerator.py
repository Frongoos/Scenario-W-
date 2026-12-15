import math

def decimal_to_fp(value,width,decimal):
    scaled = value *2**decimal
    intval = round(scaled)
    if intval < (  -2**(width-1)   ):
        intval =  -2**(width-1)
    elif intval > (2**(width-1)-1):
        intval = 2**(width-1)-1
    if intval < 0:
        intval = (1 << width) + intval
    return(format(intval, f'0{width}b'))

t= 0.0
i =0
while t< (math.pi*0.5):
    print("assign LUT[",i,"] = 12'b",decimal_to_fp(math.sin(t),12,6),";")
    t+=0.07853981633
    i+=1
