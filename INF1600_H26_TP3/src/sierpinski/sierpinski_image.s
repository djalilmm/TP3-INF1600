/*
Implementation en C:
void sierpinskiImage(uint32_t x, uint32_t y, uint32_t size, Image& img, Pixel color) {
    // vérifier les bornes
    if (x >= img.largeur || y >= img.hauteur) return;

    // Cas de base: dessiner un seul pixel
    if (size == 1) {
        img.pixels[y][x] = color;
        return;
    }

    uint32_t half = size / 2;

    // Triangle en bas à gauche
    sierpinskiImage(x, y + half, half, img, color);
    // Triangle en bas à droite
    sierpinskiImage(x + half, y + half, half, img, color);
    // Triangle du haut
    sierpinskiImage(x + half / 2, y, half, img, color);
}

L’algorithme fonctionne mieux avec des tailles puissances de 2.
L’appel de la fonction dans le main sera ainsi : sierpinskiImage(0, 0, 1024, img, color);
*/

.data 

.text 
.globl sierpinskiImage                      

sierpinskiImage:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO

    #--------------------------------------------------------------------------
    pushl %ebx
    pushl %esi
    pushl %edi

    movl 8(%ebp), %eax
    movl 12(%ebp), %ebx
    movl 16(%ebp), %ecx
    movl 20(%ebp), %esi

# if (x >= img.largeur)
    movl (%esi), %edx
    cmpl %edx, %eax
    jae end_function

# if (y >= img.hauteur)
    movl 4(%esi), %edx
    cmpl %edx, %ebx
    jae end_function

# if (size != 1)
    cmpl $1, %ecx
    jne recursive_case

# img.pixels[y][x] = color
    movl 8(%esi), %edi
    movl (%edi,%ebx,4), %edi
    leal (%edi,%eax,4), %edi

    movl 24(%ebp), %edx
    movl %edx,(%edi)

    jmp end_function

recursive_case:

# half = size/2
    shrl $1,%ecx
    movl %ecx, 16(%ebp)     #recursion : half devient le nouveau size

# sierpinski(x, y+half, half)
    pushl 24(%ebp)
    pushl 20(%ebp)
    pushl %edx
    movl %ebx,%eax
    addl %edx,%eax
    pushl %eax
    pushl 8(%ebp)
    call sierpinskiImage
    addl $20,%esp

# sierpinski(x+half, y+half, half)
    pushl 24(%ebp)
    pushl 20(%ebp)
    pushl %edx

    movl %ebx,%eax
    addl %edx,%eax
    pushl %eax

    movl 8(%ebp),%eax
    addl %edx,%eax
    pushl %eax

    call sierpinskiImage
    addl $20,%esp

# sierpinski(x+half/2, y, half)
    pushl 24(%ebp)
    pushl 20(%ebp)
    pushl %edx

    movl 8(%ebp),%eax
    movl %edx,%edi
    shrl $1,%edi
    addl %edi,%eax
    pushl %eax

    pushl 12(%ebp)
    call sierpinskiImage
    addl $20,%esp

end_function:
    popl %edi
    popl %esi
    popl %ebx
    #--------------------------------------------------------------------------

    # epilogue
    leave 
    ret   

