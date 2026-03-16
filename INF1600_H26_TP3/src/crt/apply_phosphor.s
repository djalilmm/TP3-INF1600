/*
Signature: void applyPhosphor(Pixel& p, int subpixel);

Paramètres:
p : la référence vers le pixel à modifier (sur place)
subpixel : indice du pixel dominant

Description : Le paramètre subpixel détermine quelle composante reste dominante :
	si subpixel == 0 → le rouge est conservé, le vert et le bleu sont réduits à 70 % de leur valeur initiale.
	si subpixel == 1→ le vert est conservé, le rouge et le bleu sont réduits à 70 % de leur valeur initiale.
	sinon → le bleu est conservé, le rouge et le vert sont réduits à 70 % de leur valeur initiale.

Encore une fois, puisqu’on travaille avec des divisions entières, la réduction se fait avec la formule suivante : nouvelle_valeur = valeur_originale × 70 / 100


*/
.data 

offset:
    .int 3

factor:
    .int 70

percent_conversion: 
    .int 100
        
.text 
.globl applyPhosphor                      

applyPhosphor:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO

    #--------------------------------------------------------------------------
    movl    8(%ebp), %esi           # adresse pixel (p)
    movl    12(%ebp), %ecx          # subpixel

    cmpl    $0, %ecx
    je      subpixel_red

    cmpl    $1, %ecx
    je      subpixel_green

    jmp     subpixel_blue


subpixel_red:
    movzbl  1(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx  #securité pour la division ?
    divl    percent_conversion
    movb    %al, 1(%esi)

    movzbl  2(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx
    divl    percent_conversion 
    movb    %al, 2(%esi)

    jmp done_phosphor


subpixel_green:
    movzbl  0(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 0(%esi)

    movzbl  2(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 2(%esi)

    jmp done_phosphor


subpixel_blue:
    movzbl  0(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 0(%esi)

    movzbl  1(%esi), %eax
    imull   factor, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 1(%esi)


done_phosphor:
    #--------------------------------------------------------------------------

    # epilogue
    leave 
    ret   

