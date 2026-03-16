/*
Signature: void applyPhosphor(applyScanline& p, int percent);

Paramètres:
p : la référence vers le pixel à modifier (sur place)
percent : facteur d’assombrissement

Description : Cette fonction applique un facteur d’assombrissement à un pixel en multipliant chacune de ses composantes RGB par un pourcentage donné: nouvelle_valeur = valeur_orignale x percent / 100
*/    
.data 

percent_conversion: 
.int 100

.text 
.globl applyScanline                      

applyScanline:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp                  

    # TODO

    #--------------------------------------------------------------------------
    movl    8(%ebp), %esi           # adresse pixel (p)
    movl    12(%ebp), %ecx          # pourcentage

    # Rouge (r)
    movzbl  0(%esi), %eax           # eax = p.r
    imull   %ecx, %eax              # eax = r * pourcentage
    xorl    %edx, %edx
    divl    percent_conversion      # eax = (r * pourcentage)/100
    movb    %al, 0(%esi)            # p.r = résultat

    # Vert (g)
    movzbl  1(%esi), %eax
    imull   %ecx, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 1(%esi)

    # Bleu (b)
    movzbl  2(%esi), %eax
    imull   %ecx, %eax
    xorl    %edx, %edx
    divl    percent_conversion
    movb    %al, 2(%esi)
    #--------------------------------------------------------------------------

    # epilogue
    leave 
    ret   

