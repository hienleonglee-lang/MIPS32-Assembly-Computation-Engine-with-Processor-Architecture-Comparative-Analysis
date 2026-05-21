.data
    menu: .asciiz "\nMenu:\n1. (A XOR B) NOR C\n2. (A OR B) AND C\n3. (A NAND B) OR C\n4. (A - B) + C\n5. A / (B + C)\n6. A * (B - C)\n7. Exit\nSelect an option: "
    range_msg: .asciiz "\nPlease enter a, b, and c in the range of 0 to 255.\n"
    any_int_msg: .asciiz "\nPlease enter any integer for a, b, and c.\n"
    input_a: .asciiz "Input value a: "
    input_b: .asciiz "Input value b: "
    input_c: .asciiz "Input value c: "
    result_prompt: .asciiz "Result: "
    newline: .asciiz "\n"
    separator: .asciiz "\n*****************************************\n"
    invalid: .asciiz "\nInvalid Input\n"
    div_by_zero_msg: .asciiz "\nError: Division by zero is not allowed.\n"
    continue_prompt: .asciiz "\nDo you want to continue with new values? (1 for Yes, 0 for No): "

.text
main:
    # Main loop
main_loop:
    # Display menu and read user option
    li $v0, 4               # Load syscall code for print_str
    la $a0, separator       # Load address of separator string
    syscall                 # Print separator

    li $v0, 4               # Load syscall code for print_str
    la $a0, menu            # Load address of menu string
    syscall                 # Print menu

    li $v0, 4               # Load syscall code for print_str
    la $a0, separator       # Load address of separator string
    syscall                 # Print separator

    li $v0, 5               # Load syscall code for read_int
    syscall                 # Read user input for menu option
    move $t7, $v0           # Store menu option in $t7

    # Check for valid menu options
    blt $t7, 1, invalid_input  # If less than 1, invalid input
    bgt $t7, 7, invalid_input  # If greater than 7, invalid input

    beq $t7, 7, exit_program # If option is 7, exit the program

input_values_loop:
    # Display the appropriate range or any integer prompt based on selected option
    li $t6, 3               # Set upper limit for range options
    ble $t7, $t6, prompt_range # If option 1-3, jump to prompt_range
    j prompt_any_int        # Otherwise, jump to prompt_any_int

prompt_range:
    li $v0, 4               # Load syscall code for print_str
    la $a0, range_msg       # Load address of range_msg string
    syscall                 # Print the range message
    j input_values          # Jump to input values

prompt_any_int:
    li $v0, 4               # Load syscall code for print_str
    la $a0, any_int_msg     # Load address of any_int_msg string
    syscall                 # Print the any integer message
    j input_values          # Jump to input values

input_values:
    # Display input prompts and read values for a, b, and c
    li $v0, 4               # Load syscall code for print_str
    la $a0, input_a         # Load address of input_a string
    syscall                 # Print input_a prompt
    li $v0, 5               # Load syscall code for read_int
    syscall                 # Read integer for a
    move $t0, $v0           # Store input value in $t0

    li $v0, 4               # Load syscall code for print_str
    la $a0, input_b         # Load address of input_b string
    syscall                 # Print input_b prompt
    li $v0, 5               # Load syscall code for read_int
    syscall                 # Read integer for b
    move $t1, $v0           # Store input value in $t1

    li $v0, 4               # Load syscall code for print_str
    la $a0, input_c         # Load address of input_c string
    syscall                 # Print input_c prompt
    li $v0, 5               # Load syscall code for read_int
    syscall                 # Read integer for c
    move $t2, $v0           # Store input value in $t2

    # Continue to process the selected option
    j process_option
        # Process the selected option
process_option:
    beq $t7, 1, equation_1  # If option is 1, jump to equation_1
    beq $t7, 2, equation_2  # If option is 2, jump to equation_2
    beq $t7, 3, equation_3  # If option is 3, jump to equation_3
    beq $t7, 4, equation_4  # If option is 4, jump to equation_4
    beq $t7, 5, equation_5  # If option is 5, jump to equation_5
    beq $t7, 6, equation_6  # If option is 6, jump to equation_6
    j invalid_input         # If no valid option, jump to invalid_input

equation_1:  # (A XOR B) NOR C
    xor $t3, $t0, $t1       # $t3 = A XOR B
    nor $t3, $t3, $t2       # $t3 = (A XOR B) NOR C
    j display_result        # Jump to display result

equation_2:  # (A OR B) AND C
    or $t3, $t0, $t1        # $t3 = A OR B
    and $t3, $t3, $t2       # $t3 = (A OR B) AND C
    j display_result        # Jump to display result

equation_3:  # (A NAND B) OR C
    and $t3, $t0, $t1       # $t3 = A AND B
    nor $t3, $t3, $zero     # $t3 = NOT (A AND B) (A NAND B)
    or $t3, $t3, $t2        # $t3 = (A NAND B) OR C
    j display_result        # Jump to display result

equation_4:  # (A - B) + C
    sub $t3, $t0, $t1       # $t3 = A - B
    add $t3, $t3, $t2       # $t3 = (A - B) + C
    j display_result        # Jump to display result

equation_5:  # A / (B + C)
    add $t4, $t1, $t2       # $t4 = B + C
    beq $t4, $zero, div_by_zero # Check if B + C is zero
    div $t0, $t4            # Divide A by (B + C)
    mflo $t3                # Move quotient to $t3
    j display_result        # Jump to display result

div_by_zero:
    li $v0, 4               # Load syscall code for print_str
    la $a0, div_by_zero_msg # Load address of div_by_zero_msg string
    syscall                 # Print division by zero error message
    j input_values_loop     # Return to input values loop

equation_6:  # A * (B - C)
    sub $t4, $t1, $t2       # $t4 = B - C
    mul $t3, $t0, $t4       # $t3 = A * (B - C)
    j display_result        # Jump to display result

display_result:
    li $v0, 4               # Load syscall code for print_str
    la $a0, result_prompt   # Load address of result_prompt string
    syscall                 # Print result prompt

    li $v0, 1               # Load syscall code for print_int
    move $a0, $t3           # Load result into $a0
    syscall                 # Print result

    li $v0, 4               # Load syscall code for print_str
    la $a0, newline         # Load address of newline string
    syscall                 # Print newline

    # Ask user if they want to continue with new values
    li $v0, 4               # Load syscall code for print_str
    la $a0, continue_prompt # Load address of continue_prompt string
    syscall                 # Print continue prompt

    li $v0, 5               # Load syscall code for read_int
    syscall                 # Read user input for continue option
    move $t5, $v0           # Store continue option in $t5

    beq $t5, 1, input_values_loop # If option is 1, return to input values loop
    beq $t5, 0, main_loop   # If option is 0, return to main loop

    # If invalid input, prompt again
    li $v0, 4               # Load syscall code for print_str
    la $a0, invalid         # Load address of invalid string
    syscall                 # Print invalid input message
    j input_values_loop     # Return to input values loop

invalid_input:
    li $v0, 4               # Load syscall code for print_str
    la $a0, invalid         # Load address of invalid string
    syscall                 # Print invalid input message
    j main_loop             # Return to main loop

exit_program:
    li $v0, 10              # Load syscall code for exit
    syscall                 # Exit the program
