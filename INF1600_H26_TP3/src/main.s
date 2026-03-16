/*  EQUIPE 4 : Abdeldjallil Moncef MESSAI (2379958) & Adam Aoughlis (2440405)

    Vous pouvez modifier le liens des images. SVP mettre leur source si pris en ligne.
    
    L'image utilisée est une capture d'écran de celle qui a été montrée dans la consigne du TP
    à la page 9.

    Commandes:

	make : compile le projet en générant l’exécutable principal.
	make run : compile le projet (si nécessaire) puis exécute l’application.
	make test : lance la suite de tests prévue pour vérifier le bon fonctionnement des fonctions et filtres implémentés.
	make remise : crée un fichier zip contenant l’ensemble des fichiers nécessaires pour la remise du projet, prêt à être soumis.

*/

.data 

inputCrt: 
    .asciz "images/image.png"

outputCrt:
    .asciz "crt.png"

outputSierpinski:
    .asciz "sierpinski.png"


.text 
.globl main                      

main:
    # prologue
    pushl   %ebp                      
    movl    %esp, %ebp        

          
    #--------------------------------------------------------------------------
    #################### Filtre CRT #######################
    # TODO: Charger l'image inputCrt en appelant loadImage()
    subl $16, %esp              # espace pour struct Image
    movl %esp, %esi             # %esi = &img

    pushl $inputCrt             # chemin image
    pushl %esi                  # img
    call loadImage
    addl $8, %esp               # nettoyer pile

    # TODO: Appliquer le filtre crtFilter() sur cette image
    pushl $2                    # scanlineSpacing
    pushl %esi                  # &img
    call crtFilter
    addl $8, %esp

    # TODO: Sauvegarder cette image dans le fichier outputCrt avec saveImage()
    pushl $outputCrt
    pushl %esi
    call saveImage
    addl $8, %esp

    # TODO: Libérer la mémoire de vos images avec freeImage()
    pushl %esi
    call freeImage
    addl $4, %esp
    addl $16, %esp
    #--------------------------------------------------------------------------
    #################### Triangle de Sierpinski #######################
    # TODO: Créer une image vide de taille d'une puissance de 2 en appelant createImage()
    # Puisque createImage() retourne une struct Image, il faut d’abord allouer de l’espace sur la pile pour l’image, puit push l’adresse de cet espace comme 3e paramètre avant de call la fonction.
    subl $16, %esp
    movl %esp, %esi

    pushl $1024
    pushl $1024
    pushl %esi
    call createImage
    addl $12, %esp

    # TODO: Dessiner le triangle de Sierpinski avec la fonction récursive sierpinskiImage()
    movl $0xFFFFFFFF, %eax

    pushl %eax
    pushl %esi
    pushl $1024
    pushl $0
    pushl $0
    call sierpinskiImage
    addl $20, %esp

    # TODO: Sauvegarder cette image dans le fichier outputSierpinski avec saveImage()
    pushl $outputSierpinski
    pushl %esi
    call saveImage
    addl $8, %esp

    # TODO: Libérer la mémoire de vos images avec freeImage()
    pushl %esi
    call freeImage
    addl $4, %esp

    addl $16, %esp
    #--------------------------------------------------------------------------

    movl    $0, %eax
    # epilogue
    leave 
    ret   
