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
resolution = 25
width = 12
decimal_bits = 6
i=0
t=0
t_increment = ((math.pi)/2)/resolution
LUT=[]
while t< (math.pi*0.5):
    LUT.append(decimal_to_fp(math.sin(t),width,decimal_bits))
    print("LUT[",i,"] = 12'b"+str(decimal_to_fp(math.sin(t),width,decimal_bits))+";")
    t+=t_increment
    i+=1

#prescale calculator
LUT_length = len(LUT)

input_clk_freq = 56000
desired_freq = 7000

prescale = (desired_freq/input_clk_freq) *LUT_length*4
print("t increment per rising clk is ",prescale)
