; ┌──────────────────────────────────────────────────────────────────────────────────────┐
; │______________________________________________________________________________________│
; │_ _____________________ ___ _______ ____ _______ ___ ____________________ ____________│
; │_/\                    \___/\       \___/\      \___/\                   \____________│
; │_\/\         _____      \__\/\       \__\/\      \__\/\        ______     \___________│
; │__\/\        \__\/\      \__\/\       \__\/\      \__\/\       \___\/\     \__________│
; │___\/\        \__\/\      \__\/\       \__\/\      \__\/\       \___\/\_____\_________│
; │____\/\        \__\/       \__\/\       \__\/\      \__\/\       \___\/_/_/_/_________│
; │_____\/\                    \__\/\       \__\/\      \__\/\       \____ _______ ______│
; │______\/\                    \__\/\       \__\/\      \__\/\       \ __/\      \______│
; │_______\/\        ___________/___\/\       \__\/\      \__\/\       \__\/\      \_____│
; │________\/\       \_/_/_/_/_/_____\/\       \__\/       \__\/\       \__\/       \____│
; │_________\/\       \_______________\/\                   \__\/\                   \___│
; │__________\/\       \_______________\/\                   \__\/\                   \__│
; │___________\/\_______\_______________\/\___________________\__\/\___________________\_│
; │____________\/_/_/_/_/________________\/_/_/_/_/_/_/_/_/_/_/___\/_/_/_/_/_/_/_/_/_/_/_│
; ├──────────────────────────────────────────────────────────────────────────────────────┤
; │                                                                                      │
; │                                    Campinas  2s24                                    │
; ├────────────────────────Organização de Sistemas  de Computação────────────────────────┤
; │                                                                                      │
; ├──────────────────────────────────────────────────────────────────────────────────────┤
; │ *Carlos Eduardo Almeida do Nascimento ---------------------------------------------- │
; └──────────────────────────────────────────────────────────────────────────────────────┘

title projeto batalha naval
.model small
.stack 100h

jmpl macro                                              ;macro para pular linha
    push ax
    push bx
    push cx
    push dx

    mov ah,02h
    mov dl,10
    int 21h
    mov dl,13
    int 21h

    pop dx
    pop cx
    pop bx
    pop ax
    endm

cls macro                                               ;macro para apagar a tela
    push ax
    push bx
    push cx
    push dx

    ;apagando o conteudo da tela
    mov ah,06h                                          ;scroll na tela
    mov al,00h                                          ;num de linhas de scroll
    mov bh,07h                                          ;atributos da linha de scroll
    mov cx,0000h                                        ;ch,cl -> linha e coluna do canto superior esquerdo
    mov dx,184Fh                                        ;dh,dl -> linha e coluna do canto inferior direito
    int 10h

    ;movendo o cursor pra posição inicial
    mov ah,02h                                          ;move o cursor
    mov bh,00h                                          ;pagina de video (0 é a atual)
    mov dx,0000h                                        ;dh -> linha, dl -> coluna
    int 10h

    pop dx
    pop cx
    pop bx
    pop ax
    endm

spacep macro                                            ;imprime 1 espaço ' '
    ;requer que ah = 02h
    mov dl,32d
    int 21h
    endm

dverticalp macro                                        ;imprime 1 '║'
    ;requer que ah = 02h
    mov dl,186d
    int 21h
    endm

num00p macro num                                        ;imprime um número menor que 100 (sempre irá imprimir os 2 char)
    push ax
    push bx
    push cx
    push dx

    xor ah,ah
    mov al,num                                          ;o que eu quero mostrar irá para ax
    mov dl,0Ah
    div dl                                              ;AX/BL, resultado -> al, resto -> ah
    mov dl,al                                           ;irei primeiro exibir o resultado
    mov dh,ah                                           ;passo o resto para dh
    or dl,30h                                           ;irei agora exibir o resto
    mov ah,02h
    int 21h
    mov dl,dh
    or dl,30h
    int 21h
    
    pop dx
    pop cx
    pop bx
    pop ax
    endm

tableheaderp macro
    push ax
    push dx

    mov ah,09h
    lea dx,cabecalhotable
    int 21h

    pop dx
    pop ax
    endm

footerp macro
    push ax
    push dx

    mov ah,09h
    lea dx,footer
    int 21h

    pop dx
    pop ax
    endm

msg1p macro
    push ax
    push dx

    mov ah,09h
    lea dx,msg1
    int 21h

    pop dx
    pop ax
    endm

formp macro
    push ax
    push dx

    mov ah,09h
    lea dx,cabecalhoform
    int 21h
    lea dx,upperbodyform
    int 21h
    lea dx,lwbodyemptyform
    int 21h
    lea dx,footer
    int 21h
    lea dx,msg2
    int 21h

    pop dx
    pop ax
    endm

fformp macro
    push ax
    push dx

    mov ah,09h
    lea dx,cabecalhoform
    int 21h
    lea dx,upperbodyform
    int 21h
    lea dx,lwbodyfullform1
    int 21h
    lea dx,lwbodyfullform2
    int 21h
    lea dx,lwbodyfullform3
    int 21h
    lea dx,lwbodyfullform4
    int 21h
    lea dx,footer
    int 21h

    pop dx
    pop ax
    endm

infosp macro
    push ax
    push dx

    mov ah,09h
    lea dx,cabecalhoinfos
    int 21h
    lea dx,infosbody1
    int 21h
    lea dx,infosbody2
    int 21h
    lea dx,infosbody3
    int 21h
    lea dx,infosbody4
    int 21h
    lea dx,infosbody5
    int 21h
    lea dx,footer
    int 21h

    pop dx
    pop ax
    endm

movecursor macro row, col
    push ax
    push bx
    push dx

    mov ah,02h
    mov bh,00h
    mov dh,row
    mov dl,col
    int 10h

    pop dx
    pop bx
    pop ax
    endm

printchar macro char
    push ax
    push dx

    mov ah,02h
    mov dl,char
    int 21h

    pop dx
    pop ax
    endm

print5cline macro colin,line,n
    push ax
    push bx
    push cx
    push dx
    push si

    mov cx,colin
    mov si,cx
    add cx,0005h

    mov ax,line
    mov bl,14h
    mul bl
    lea bx,matriz
    add bx,ax

    mov ah,02h
    imprimirlinha5c&n:
        mov dl,[bx + si]
        int 21h
        cmp dl,219d
        je imprimeparteembarcacao&n
        ;exibe espaço vazio
        mov dl,20h
        imprimeparteembarcacao&n:
        int 21h
        inc si
        cmp si,cx
        jb imprimirlinha5c&n
    
    mov dl,[bx + si]
    int 21h

    pop si
    pop dx
    pop cx
    pop bx
    pop ax
    endm

printinfosscreen macro
    push ax
    push dx
    push si
    push di

    cls                                                 ;limpo a tela
    infosp                                              ;imprimo a tela de informações
    
    xor ax,ax
    mov al,coord[0]
    mov si,ax                                           ;passo a coord x para si

    mov al,coord[1]
    mov di,ax                                           ;passo a coord y para di

    mov dl,coord[0]
    add dl,65d

    movecursor 07h,11h
    mov ah,02h
    int 21h                                             ;vou imprimir a coord x (A~T)

    mov dl,coord[1]
    inc dl
    num00p dl                                           ;imprimindo a coord y (1 ~ 20)

    ;si -> coluna, di -> linha
    ;centralizando a submatriz que será exibida
    cmp si,0002h                                        ;se a coluna for menor que 2, a coluna inicial da submatriz exibida será 00h
    ja validcolbelow
    xor si,si
    jmp checkrow

    validcolbelow:
    cmp si,0011h                                        ;se a coluna for maior que 17, a coluna inicial da submatriz exibida será 0Fh
    jb validcol
    mov si,000Fh
    jmp checkrow

    validcol:
    sub si,0002h                                        ;se 2 < coluna < 17, a coluna inicial será si - 2

    checkrow:
    cmp di,0002h                                        ;se a linha for menor que 2, a linha inicial da submatriz exibida será 00h
    ja validrowbelow
    xor di,di
    jmp rowncolvalid

    validrowbelow:
    cmp di,0011h                                        ;se a linha for maior que 17, a linha inicial da submatriz exibida será 0Fh
    jb validrow
    mov di,000Fh
    jmp rowncolvalid

    validrow:
    sub di,0002h                                        ;se 2 < linha < 17, a linha inicial será si - 2

    rowncolvalid:                                       ;quando tudo for válido, exibo a submatriz
    movecursor 08h,11h                                  ;movo cursor para a posição especifica
    print5cline si,di,0
    movecursor 09h,11h
    add di,01h
    print5cline si,di,1
    movecursor 0Ah,11h
    add di,01h
    print5cline si,di,2
    movecursor 0Bh,11h
    add di,01h
    print5cline si,di,3
    movecursor 0Ch,11h
    add di,01h
    print5cline si,di,4

    movecursor 13h,1Ah
    num00p baixas
    movecursor 14h,1Ah
    num00p disparos
    movecursor 16h,2Ah

    pop di
    pop si
    pop dx
    pop ax
    endm


.data
    state           db 0                                ;irá representar o estado de execução de meu programa 0->matriz, 1->inserção de dados, 2->processamento dos dados
    coord           db 2 dup (0)                        ;as coordenadas de meu disparo coord[0] = x, coord[1] = y
    disparos        db 0                                ;quantidade de disparos realizados
    baixas          db 0                                ;quantidade de acertos
    
    matriz	        db 20 dup (7Eh)                     ;  0, 0 ...   0,19
                    db 20 dup (7Eh)                     ; 20, 0 ...  20,19
                    db 20 dup (7Eh)                     ; 40, 0 ...  40,19
                    db 20 dup (7Eh)                     ; 60, 0 ...  60,19
                    db 20 dup (7Eh)                     ; 80, 0 ...  80,19
                    db 20 dup (7Eh)                     ;100, 0 ... 100,19
                    db 20 dup (7Eh)                     ;120, 0 ... 120,19
                    db 20 dup (7Eh)                     ;140, 0 ... 140,19
                    db 20 dup (7Eh)                     ;160, 0 ... 160,19
                    db 20 dup (7Eh)                     ;180, 0 ... 180,19
                    db 20 dup (7Eh)                     ;200, 0 ... 200,19
                    db 20 dup (7Eh)                     ;220, 0 ... 220,19
                    db 20 dup (7Eh)                     ;240, 0 ... 240,19
                    db 20 dup (7Eh)                     ;260, 0 ... 260,19
                    db 20 dup (7Eh)                     ;280, 0 ... 280,19
                    db 20 dup (7Eh)                     ;300, 0 ... 300,19
                    db 20 dup (7Eh)                     ;320, 0 ... 320,19
                    db 20 dup (7Eh)                     ;340, 0 ... 340,19
                    db 20 dup (7Eh)                     ;360, 0 ... 360,19
                    db 20 dup (7Eh)                     ;380, 0 ... 380,19
    
    cabecalhotable  db 201,205,205,181,"(@)Neptune-7111-K",198,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,187,10,13,186,"   A B C D E F G H I J K L M N O P Q R S T ",186,10,13,"$"
    cabecalhoform   db 201,205,205,181,"(@)Neptune-7111-K",198,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,187,10,13,204,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,185,10,13,186,"  *Inserir  as  coordenadas  do  disparo*  ",186,10,13,204,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,185,10,13,"$"
    cabecalhoinfos  db 201,205,205,181,"(@) Neptune-7111-K",198,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,187,10,13,204,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,185,10,13,"$"
    
    upperbodyform   db 186,"                                           ",186,10,13,186," *Insira a coordenada X (A ~ T):-          ",186,10,13,186,"                                           ",186,10,13,186," *Insira a coordenada Y (00~20):--         ",186,10,13,"$"
    
    lwbodyemptyform db 186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                                           ",186,10,13,"$"
    
    lwbodyfullform1 db 186,"                                           ",186,10,13,186,"                                           ",186,10,13,186,"                 PRESSIONE                 ",186,10,13,186,32,218,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,191,32,186,10,13,"$"
    lwbodyfullform2 db 186,32,179,32,219,219,219,219,32,32,219,219,219,219,32,32,219,219,219,219,32,32,32,219,219,219,32,32,32,219,219,219,219,32,32,32,32,219,219,219,32,32,179,32,186,10,13,186,32,179,32,219,219,32,32,32,219,219,32,32,32,32,32,219,219,32,219,219,32,219,219,32,219,219,32,219,219,32,32,219,219,32,32,219,219,32,219,219,32,179,32,186,10,13,"$"
    lwbodyfullform3 db 186,32,179,32,219,219,219,219,32,32,219,219,219,219,32,32,219,219,32,219,219,32,219,219,219,219,219,32,219,219,32,32,32,32,32,32,219,219,32,219,219,32,179,32,186,10,13,186,32,179,32,219,219,32,32,32,32,32,32,32,219,219,32,219,219,219,219,32,32,219,219,32,219,219,32,219,219,32,32,219,219,32,32,219,219,32,219,219,32,179,32,186,10,13,186,32,179,32,219,219,219,219,32,32,219,219,219,219,32,32,219,219,32,32,32,32,219,219,32,219,219,32,32,219,219,219,219,32,32,32,32,219,219,219,32,32,179,32,186,10,13,"$"
    lwbodyfullform4 db 186,32,179,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,220,219,32,32,32,32,32,32,32,32,32,32,179,32,186,10,13,186,32,192,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,196,217,32,186,10,13,186,"          PARA REALIZAR O DISPARO          ",186,10,13,186,"   enter para inserir outras coordenadas   ",186,10,13,186,"                                           ",186,10,13,"$"

    infosbody1      db 186,"                                           ",186,10,13,186,"  processan. latitude ",219,219,219,219,219,219,219,219,219,219," 100%      ",186,10,13,186,"                                           ",186,10,13,186," processan. longitude ",219,219,219,219,219,219,219,219,219,219," 100%      ",186,10,13,"$"
    infosbody2      db 186,"                                           ",186,10,13,186,"               ",218,196,196,196,196,196,196,196,196,196,196,196,191,"               ",186,10,13,186,"               ",179,"           ",179,"               ",186,10,13,186,"               ",179,"           ",179,"               ",186,10,13,"$"
    infosbody3      db 186,"               ",179,"           ",179,"               ",186,10,13,186,"               ",179,"           ",179,"               ",186,10,13,186,"               ",179,"           ",179,"               ",186,10,13,186,"               ",192,196,196,196,196,196,196,196,196,196,196,196,217,"               ",186,10,13,"$"
    infosbody4      db 186,"                                           ",186,10,13,186,"   preparando disparo ",219,219,219,219,219,219,219,219,219,219," 100%      ",186,10,13,186,"                                           ",186,10,13,186,"   realizando disparo ",219,219,219,219,219,219,219,219,219,219," 100%      ",186,10,13,"$"
    infosbody5      db 186,"                                           ",186,10,13,186,"   baixas ja detectadas:                   ",186,10,13,186," disparos ja realizados:                   ",186,10,13,204,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,185,10,13,186," *pressione qualquer  tecla para retornar* ",186,10,13,"$"
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    
                                                                                    
    footer          db 200,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,205,188,10,13,"$"
    
    msg1            db " [U] inserir coordenadas [X] finaliza progam $"
    msg2            db " [U] exibir posicao emba [X] finaliza progam $"
    
.code
main proc
    mov ax,@data
    mov ds,ax                                           ;inicializa o .data

    lea bx,matriz
    mov cl,14h

    ;colocando encouraçado
    mov ah,14h                                          ;valor máximo da linha que eu posso por o encouraçado
    call randnum                                        ;retorna um valor aleatório n<14h-1 em ax
    mul cl
    add bx,ax                                           ;linha aleatória
    
    mov ah,10h                                          ;valor máximo da coluna que eu posso por o encouraçado
    call randnum
    mov si,ax
    
    ;inserindo as partes do encouraçado na matriz
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d

    ;colocando hidroaviões
    mov dl,02h                                          ;quantidade de hidroaviões
    colocahidroaviao:
    mov ah,12h                                          ;valor máximo da linha que eu posso por o hidroaviao
    call randnum
    mul cl
    add bx,ax
    
    mov ah,12h
    call randnum
    mov si,ax
    
    ;para checar se a posição está disponivel, eu crio uma submatriz dentro de matriz. a submatriz começa em bx,si (aletórios) e neste caso tem dimensões 4x5
    mov di,si
    add di,0004h                                        ;até que coluna devo checar antes de voltar si para a pos da coluna 0
    mov ch,14h                                          ;quantidade de elementos da submatriz
    push bx                                             ;salvo a linha aleatória
    push si                                             ;salvo a coluna aleatória
    
    arredoreshidroaviao:
        cmp byte ptr [bx + si],7Eh                      ;vejo se a posição comparada tem o ascii que representa o vazio (~)
        je splivrehidroaviao
        
        ;caso a posição já esteja ocupada
        pop si                                          ;tiro o lixo (si e bx) da pilha
        pop bx
        lea bx,matriz                                   ;reatribuo o offset de matriz para bx
        jmp colocahidroaviao
        
        ;caso a posição esteja livre
        splivrehidroaviao:
        dec ch
        jz finalhidroaviao                              ;vejo se já foram checados todos os itens da submatriz
        
        inc si
        cmp si,di
        jb arredoreshidroaviao
        
        add bx,0014h                                    ;caso já tenha visto todos os itens da linha, vai para a linha debaixo da submatriz
        sub si,0004h                                    ;volta para a coluna 0 da submatriz
        jmp arredoreshidroaviao
    
    finalhidroaviao:
    pop si                                              ;recupero a pos de coluna aleatória
    pop bx                                              ;recupero a pos de linha aleatória
    
    add bx,0014h                                        ;como o espaço checado era uma matriz que tinha ao menos 1 linha ou coluna a mais de cada lado, eu sei que a partir da segunda linha segunda coluna vai estar livre
    inc si
    
    mov byte ptr [bx + si],219d
    add bx,0014h
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d
    dec si
    add bx,0014h
    mov byte ptr [bx + si],219d
    dec dl
    jnz colocahidroaviao

    ;o posicionamento de todas as embarcalçoes seguem a mesma lógica, mudando somente valores

    ;colocando fragata
    colocafragata:
    mov ah,14h
    call randnum
    mul cl
    add bx,ax
    
    mov ah,11h
    call randnum
    mov si,ax
    
    mov di,si
    add di,0005h
    mov ch,0Fh
    push bx
    push si
    
    arredoresfragata:
        cmp byte ptr [bx + si],7Eh
        je splivrefragata
        
        ;espaço ta ocupado
        pop si
        pop bx
        lea bx,matriz
        jmp colocafragata
        
        splivrefragata:
        dec ch
        jz finalfragata
        ;ainda não comparou os 15 elementos da submatriz
        inc si
        cmp si,di
        jb arredoresfragata
        
        ;já comparou todos os elementos da linha
        add bx,0014h                        ;vai para a linha debaixo
        sub si,0005h                        ;volta para a coluna inicial
        jmp arredoresfragata
    
    finalfragata:
    pop si
    pop bx
    
    add bx,0014h
    inc si
    
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d

    ;colocando submarinos
    mov dl,02h                                          ;quantidade de hidroaviões
    colocasubmarino:
    mov ah,14h                                          ;valor máximo da linha que eu posso por o hidroaviao
    call randnum
    mul cl
    add bx,ax
    
    mov ah,12h
    call randnum
    mov si,ax
    
    ;para checar se a posição está disponivel, eu crio uma submatriz dentro de matriz. a submatriz começa em bx,si (aletórios) e neste caso tem dimensões 4x5
    mov di,si
    add di,0004h                                        ;até que coluna devo checar antes de voltar si para a pos da coluna 0
    mov ch,0Ch                                          ;quantidade de elementos da submatriz
    push bx                                             ;salvo a linha aleatória
    push si                                             ;salvo a coluna aleatória
    
    arredoressubmarino:
        cmp byte ptr [bx + si],7Eh                      ;vejo se a posição comparada tem o ascii que representa o vazio (~)
        je splivresubmarino
        
        ;caso a posição já esteja ocupada
        pop si                                          ;tiro o lixo (si e bx) da pilha
        pop bx
        lea bx,matriz                                   ;reatribuo o offset de matriz para bx
        jmp colocasubmarino
        
        ;caso a posição esteja livre
        splivresubmarino:
        dec ch
        jz finalsubmarino                              ;vejo se já foram checados todos os itens da submatriz
        
        inc si
        cmp si,di
        jb arredoressubmarino
        
        add bx,0014h                                    ;caso já tenha visto todos os itens da linha, vai para a linha debaixo da submatriz
        sub si,0004h                                    ;volta para a coluna 0 da submatriz
        jmp arredoressubmarino
    
    finalsubmarino:
    pop si                                              ;recupero a pos de coluna aleatória
    pop bx                                              ;recupero a pos de linha aleatória
    
    add bx,0014h                                        ;como o espaço checado era uma matriz que tinha ao menos 1 linha ou coluna a mais de cada lado, eu sei que a partir da segunda linha segunda coluna vai estar livre
    inc si
    
    mov byte ptr [bx + si],219d
    inc si
    mov byte ptr [bx + si],219d
    dec dl
    jnz colocasubmarino

    _table:
        cls                                             ;limpo a tela
        
        tableheaderp                                    ;imprime o cabeçalho da tabela de posições
        
        mov cx,14h                                      ;irei imprimir 20 linhas
        mov dh,01h                                      ;representa o número da linha
        mov ah,02h
        lea bx,matriz
        
        looplinhas:
            dverticalp                                  ;'║'
            num00p dh                                   ;imprimo o numero da linha
            spacep                                      ;' '
            call imprimirlinha20c                       ;chamo a proc que imprimi as 20 colunas de uma linha
            dverticalp                                  ;'║'
            jmpl
            add bx,0014h                                ;somo 20 em bx para ele ir para a próxima linha
            inc dh                                      ;somo 1 no numero da linha que irá ser impresso
            loop looplinhas                             ;dec cx, jnz looplinhas
        
        footerp                                         ;imprime o footer
        msg1p                                           ;imprime "[U] inserir coordenadas [X] finaliza progam"
        
        jmp checkforkey                                 ;vou para a parte onde ocorre a checagem da tecla

    form:
        cls                                             ;limpo a tela
        
        formp                                           ;imprimo o form se a imformação do espaço
        
        mov cl,coord[0]
        or cl,cl
        jnz cursorinputy                                ;checo se a coord[0] (x) já foi inserido. se sim, vai para cursorinputy
        ;cursor no input x
        movecursor 05h,21h                              ;se ainda não foi colocado, eu coloco o cursor na posição da input da coordenada x
        jmp checkforkey                                 ;vou para a parte da checagem da tecla
        cursorinputy:
        movecursor 05h,21h                              ;se x já foi inserido, eu vou printar o valor inserido na tela, portanto, eu movo o cursor para a posição da input x
        printchar coord[0]                              ;printchar no valor de coord[0] (A~T)
        movecursor 07h,21h                              ;agora, movo o cursor para onde ocorre a input y
        call num00i                                     ;procedure responsável por fazer a input. essa procedure retorna obrigatóriamente valores entre 1 e 20, portanto, não preciso fazer mais nenhuma checagem
        mov coord[1],al                                 ;movo o valor inserido em coord[1] (y)
        cls                                             ;limpo a tela
        fformp                                          ;imprimo o formulário que informa ao usuário uma tecla a ser apertada para realizar o disparo
        movecursor 05h,21h
        printchar coord[0]                              ;printo o valor da coordenada x na posição da input x
        movecursor 07h,21h
        num00p coord[1]                                 ;printo o valor da coordenada y na posição da input y
        movecursor 11h,16h
        jmp checkforkey                                 ;vou para a parte da checagem de caractere

    infos:
        add disparos,01h                                ;se checou até aqui, quer dizer que houve 1 disparo

        sub coord[0],65d                                ;trato da coordenada x
        dec coord[1]                                    ;trato da coordenada y

        xor ax,ax
        mov al, coord[1]
        mov bl,14h
        mul bl
        lea bx,matriz
        add bx,ax                                       ;deixo em bx o offset da linha em que houve o disparo
        
        xor ax,ax
        mov al,coord[0]
        mov si,ax                                       ;deixo em si o offset da coluna em que houve o disparo

        cmp byte ptr [bx + si],219d                     ;vejo se o local em que houve o disparo tem embarcação
        jne shotmissed
        add baixas,01h                                  ;se sim, somo 1 em baixas

        shotmissed:
        mov byte ptr [bx + si],58h                      ;de qualquer forma, coloco 'X' naquela posição para indicar que houve 1 disparo lá
        printinfosscreen                                ;printo a tela de informações

        cmp baixas,13h                                  ;vejo se o número de baixas alcançou o numero de embarcações
        jb keepin                                       ;se ainda não, o jogo continua
        mov al,78h
        jmp checkforxinbelow74                          ;se sim, eu atribuo 78h (x) em al e vou para checkforxinbelow74, onde se al = 78h, o programa é finalizado

        keepin:
        mov ah,01h                                      ;se ainda não houve todas as baixas, pauso o programa até que uma tecla qualquer seja pressionada
        int 21h
        mov coord[0],00h                                ;quando for pressionada, zero os valores em coord[1] e coord[0]
        mov coord[1],00h
        mov state,00h                                   ;atribuo 0 em state
        jmp _table                                      ;volto para a exibição da tabela

    checkforkey:
    mov ah,01h
    int 21h
    
    cmp al,75h
    jne checkforxinbelow74                              ;vejo se foi apertado 'u'. se não foi, pula para a comparação com 'x'
    
    ;se foi apertado o u, o valor de state será alterado
    mov bl,coord[0]                                     ;vejo se a coord x já foi inserida
    or bl,bl
    jz checkifsttis0or1
    
    mov bl,coord[1]                                     ;vejo se a coord y já foi inserida
    or bl,bl
    jz checkifsttis0or1
    
    mov state,02h                                       ;se ambas já tiverem sido inseridas, state irá para 2
    jmp infos                                           ;ele irá para infos
    
    checkifsttis0or1:                                   ;se alguma das duas coordenadas ainda não tiver sido preenchida, state vai variar entre 0 e 1
    mov bl,state
    or bl,bl
    jz changestatetoone                                 ;se state for 0, ele irá para 1
    
    mov state,00h                                       ;alterando state para 0
    jmp _table
    
    changestatetoone:
    mov state,01h                                       ;alterando state para 1
    jmp form
    
    checkforxinbelow74:
    cmp al,78h
    je finaliza                                         ;vejo se foi apertado 'x'. se foi, vai para a finalização do programa
    
    cmp al,20h
    jne inputx                                          ;vejo se foi apertado espaço. se não, ele vai para as comparações seguintes
    movecursor 17h,2Ch
    cmp coord[0],00h                                    ;se foi apertado espaço, eu vejo se já foi inserido coord[0] (x)
    je checkforkey                                      ;se coord[0] for 0, ele volta para a captação da tecla apertada
    movecursor 17h,2Ch
    cmp coord[1],00h                                    ;se foi apertado espaço, eu vejo se já foi inserido coord[1] (y)
    je checkforkey                                      ;se coord[1] for 0, ele volta para a captação da tecla apertada

    mov state,02h                                       ;se ambas as coordenadas já tiverem sido inseridas, eu vou para a tela de informações de disparo
    jmp infos
    
    inputx:                                             ;se chegou até aqui, quer dizer que o que está sendo realizando é a input da coordenada x
    mov bx,7461h                                        ;determino que o valor minimo é 61h (a) e o máximo 74h (t)
    call isinrange                                      ;proc que checa se bl <= al <= bh
    jnz insertx                                         ;se zf = 0, al está dentro do range determinado. portanto, vou inserir o valor dado em coord[0]
    
    movecursor 05h,21h                                  ;se chegou aqui, quer dizer que não está no range determinado
    jmp checkforkey                                     ;retorno para a captação da tecla apertada
    
    insertx:
    sub al,20h                                          ;se estiver no range, eu trato do ascii inserido de modo que coord[0] tenho o maiusculo daquela letra
    mov coord[0],al                                     ;insiro a coordenana em coord[0]
    jmp form                                            ;retorno para o form

    finaliza:
    movecursor 17h,00h

    mov ah,4CH                                          ;finalizo o programa
    int 21h
main endp

randnum proc
    ;o limite máximo + 1 do retorno deve estar em ah
    ;o retorno será obrigatóriamente menor que 255 e estará em al
    push bx                                             ;salva o conteudo dos registradores que serão utilizados no topo da pilha
    push cx
    push dx

    mov bl,ah
    mov ah,2Ch                                          ;função que retorna em ch as horas, em cl os minutos, em dh os segundos e em cl os milésimos de segundo
    int 21h

    xor ax,ax
    add al,cl                                           ;somo as horas em al
    add al,ch                                           ;somo os minutos em al
    add al,dl                                           ;somo os segundos em al
    add al,dh                                           ;somo os milésimos de segundo em al

    mov cl,dh

    jc rorop                                            ;rotaciono com base nos milésimos de segundos para maior variação
    ;rol
    rol al,cl
    jmp sai
    rorop:
    ror al,cl
    
    sai:
    div bl                                              ;divido o resultado por bl para que qualquer valor de returno seja menor que o valor de parametro inserido
    mov al,ah
    xor ah,ah
    
    pop dx                                              ;tira o conteudo do topo da pilha e põe em dx
    pop cx                                              ;tira o conteudo do topo da pilha e põe em cx
    pop bx                                              ;tira o conteudo do topo da pilha e põe em bx
    ret                                                 ;retorno o controle do fluxo de intruções para o main proc
randnum endp

imprimirlinha20c proc
    ;imprimi 1 linha de uma matriz de 20 colunas
    ;o offset da linha da matriz deve estar em bx
    ;lea bx,matriz
    ;add bx,linha*20
    ;feita de modo que se encaixa a este programa

    push ax
    push cx
    push dx
    push si

    xor si,si

    mov ah,02h
    loopout:
        mov dl,[bx + si]                                ;movo o conteudo da posição bx+si para dl
        int 21h                                         ;imprimo
        cmp dl,219d
        je continua                                     ;se o conteudo for embarcação, ele continua
        mov dl,20h                                      ;se for espaço vazio, mov 20h ( ) para dl
        continua:
        int 21h                                         ;imprimo o que está em dl
        inc si                                          ;somo 1 em si
        cmp si,20                                       ;se si for menor que 20
        jb loopout                                      ;volto para lopout

    pop si
    pop dx
    pop cx
    pop ax
    ret                                                 ;retorno o controle do fluxo de intruções para o main proc
imprimirlinha20c endp

isinrange proc
    ; Checa se a <= n <= b.
    ; AL -> n, BL -> a, BH -> b.
    ; Se for fora do range: ZF = 1 e AH = 0.
    ; Se dentro do range: ZF = 0 e AH = 1.
    ; Quando ZF = 1 (fora do range), AF = 1 indica n < a, AF = 0 indica n > b.

    push cx
    push dx

    xor ah,ah                                           ;irei mudar para 1 se for dentro do range

    cmp al,bl                                           ;comparação com o limite inferior
    jae checkifbigger                                   ;se n >= a, vou checar se ele é menor que b
    jmp fim                                             ;se for menor, vou para o fim

    checkifbigger:
    cmp al,bh                                           ;comparação com o limite inferior
    ja fim                                              ;se n > b, vou para o fim

    mov ah,01h                                          ;se chegou aqui, a <= n <= b

    fim:
    or ah,ah                                            ;se for fora do range, será um or 00,00, fazendo com que zf = 1

    pop dx
    pop cx
    ret                                                 ;retorno o controle do fluxo de intruções para o main proc
isinrange endp

num00i proc
    ;retorna em al/ax um digito decimal que foi inserido. será sempre menor ou igual a 20 e maior ou igual a 1

    push bx
    push cx
    push dx

    xor bx,bx
    
    start:
    mov ah,02h
    mov bh,00h
    mov dh,07h
    mov dl,21h
    int 10h                                             ;movo o cursor pra posição de inserção do digito da casa da dezena

    mov ah,01h
    int 21h                                             ;pego o caractere

    cmp al,30h                                          ;como eu quero somente valores entre 1 e 20, eu uso '0' como limite inferior e '2' como limite superior
    jae checkbelow32
    jmp start                                           ;se for menor que '0' volto para a captação de caractere

    checkbelow32:
    cmp al,32h                                          ;vejo se é menor ou igual a '2'
    jbe inserdezena
    jmp start                                           ;se for maior que '2' volto para a captação de caractere

    inserdezena:                                        ;se chegou aqui, está no range determinado
    and al,0Fh                                          ;normalizo o ascii
    xor ah,ah                                           ;zero o byte superior
    mov bl,0Ah                                          ;movo 10 para bl
    mul bl                                              ;como a primeira casa inserida foi a da dezena, multiplico esse valor por 10
    mov bl,al                                           ;volto o resultado para bl

    unidade:
    mov ah,02h
    mov bh,00h
    mov dh,07h
    mov dl,22h
    int 10h                                             ;movo o cursor pra posição de inserção do digito da casa da unidade

    mov ah,01h
    int 21h                                             ;pego o valor da unidade

    cmp bl,14h
    je equal20                                          ;se em bh ja tiver 20, a casa da unidade dever ser 0

    cmp bl,00h
    je equal00                                          ;se bh tiver 0, a casa da unidade dever ser maior ou igual a 1

    cmp al,30h                                          ;caso contrário, a casa da unidade pode estar entre 0 e 9
    jae ckbelow39h                                      ;vejo se é maior ou igual a '0'
    jmp unidade                                         ;se não, volto para a captação da unidade

    ckbelow39h:
    cmp al,39h
    jbe insertunidade                                   ;vejo se é menor ou igual a '9'
    jmp unidade                                         ;se não, volto para a captação da unidade

    equal20:
    cmp al,30h                                          ;se o que tiver sido inserido na casa da dezena for 2, eu só posso aceitar 0 na casa da unidade
    jne unidade                                         ;se não, volto para a captação da unidade
    jmp insertunidade

    equal00:
    cmp al,31h
    jae ckunibelow39h                                   ;se o que tiver sido inserido na casa da dezena for 0, eu só posso aceitar valores maiores ou iguais a 1 na casa da unidade
    jmp unidade                                         ;se não, volto para a captação da unidade

    ckunibelow39h:
    cmp al,39h
    jbe insertunidade                                   ;checo se o valor da casa da unidade é menor igual a 9
    jmp unidade

    insertunidade:                                      ;quando der tudo certo, venho para ca
    xor ah,ah                                           ;zero o byte superior
    and al,0Fh                                          ;normalizo o ascii
    add bl,al                                           ;somo a dezena com a unidade
    mov al,bl                                           ;volto o resulta para o reg de retorno determinado

    pop dx
    pop cx
    pop bx
    ret                                                 ;retorno o controle do fluxo de intruções para o main proc
num00i endp
end main