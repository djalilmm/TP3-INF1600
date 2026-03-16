/*
Signature : void crtFilter(Image& img, int scanlineSpacing)

Paramètres :
img : la référence vers l’image à modifier (sur place)
scanlineSpacing : espacement entre les lignes que l’on va dessiner sur l’image pour l’effet CRT


Description : Cette fonction applique un filtre global à une image afin de reproduire l’apparence d’un ancien écran CRT. Elle combine les deux fonctions précédentes.
Il faut parcourir TOUS les pixels et appliquer les traitements suivants:
1.	Appeler applyScanline() 
    	Si la ligne y est un multiple de scanlineSpacing on applique un assombrissement de 60 %.

2.	Appler applyPhosphor()
        Le paramètre subpixel est déterminé par la position horizontale du pixel : x % 3

*/
.data   

full_color:
    .int 100

less_color:
    .int 60

max_index:
    .int 3

.text 
.globl crtFilter                      

crtFilter:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO

    #--------------------------------------------------------------------------
    pushl %ebx
    pushl %esi
    pushl %edi

    movl 8(%ebp), %esi          # Image*
    movl (%esi), %ebx           # largeur
    movl 4(%esi), %ecx          # hauteur
    movl 8(%esi), %edi          # pixels**
    movl $0, %eax               # y = 0

loop_y:
    cmpl %ecx, %eax
    jge end_filter

    movl (%edi,%eax,4), %edx    # ligne = pixels[y]
    movl $0, %esi               # x = 0

loop_x:
    cmpl %ebx, %esi
    jge next_row

    leal (%edx,%esi,4), %edi    # adresse pixel (p)

    movl %eax, %ecx
    xorl %edx, %edx
    movl 12(%ebp), %ebx
    divl %ebx
    cmpl $0, %edx
    jne skip_scanline

    pushl $60
    pushl %edi
    call applyScanline
    addl $8, %esp

skip_scanline:
    movl %esi, %ecx
    xorl %edx, %edx
    movl max_index, %ebx
    divl %ebx

    pushl %edx
    pushl %edi
    call applyPhosphor
    addl $8, %esp

    incl %esi
    jmp loop_x

next_row:
    incl %eax
    jmp loop_y

end_filter:
    popl %edi
    popl %esi
    popl %ebx
    #--------------------------------------------------------------------------

    # epilogue
    leave 
    ret 

