# ---------------------------------------------------------------- #

.data

szEnterFirst:     .asciiz "Enter 1st value, a:"
szEnterSecond:    .asciiz "Enter 2nd value, b:"    
szResult:         .asciiz "a + b = : "

# ---------------------------------------------------------------- #

.text

main:

# ................ print "Enter 1st value, a: " ...................... #

    li $v0, 4                         # print string
    la $a0, szEnterFirst              # load string address
    syscall                           # print it!

# ................. read first value from user .......................... #

    li $v0, 5                         # read integer
    syscall                           # read it!
    move $t0, $v0                     # keep a in $t0

# ................ print "Enter 2nd value, b: " .................. #


    li $v0, 4                         # print string
    la $a0, szEnterSecond             # load string address
    syscall                           # print it!

# ................. read second value from user ...................... #

    li $v0, 5                         # read integer
    syscall                           # read it!
    move $t1, $v0                     # keep b in $t1

# ..................... c = a + b ..................... #

    add $t2, $t0, $t1		      # $t2 = $t0 + $t1

# ...................... print "Result: " ........................ #

    li $v0, 4                         # print string
    la $a0, szResult                  # load string address
    syscall                           # print it!

# ..................... print integer result ..................... #
    
    li $v0, 1                         # print integer
    move $a0, $t2                     # integer to print must be in $a0
    syscall                           # print it!

# ....................... exit program ........................... #

    li $v0, 10                        # return to OS
    syscall                           # do it!

# ---------------------------------------------------------------- #