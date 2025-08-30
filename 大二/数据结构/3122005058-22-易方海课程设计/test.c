#include <stdio.h>
#include <stdlib.h>
#include <conio.h>
#include <string.h>
#include <windows.h>
#define LEN2 sizeof(struct Book_information)
#define LEN1 sizeof(struct Reader_information)
/////////////////////////////////////////////////结构体struction
struct Reader_information
{
   long long int number;
   char name[100];
   char sex[100];	
   long long int phonenumber;
   int haveborrowed; 
   struct Reader_information *next;
};

struct Book_information
{
	long long int book_number;
	char name[100];
	char author[100];
	float price;
	int number; 
	int presented;
	struct Book_information *next;
}; 

char MenuText[4][40]={
    "[A] 借阅人信息管理管理",
    "[B] 图书库存信息管理",
    "[C] 借阅与归还管理",
    "[D] 退出系统"
};

char MenuText1[7][40]={
    "[A] 展示所有读者",
    "[B] 读者注册",
    "[C] 读取库内读者",
    "[D] 更新至库内",
    "[E] 删除读者",
    "[F] 按读者学号排序",
    "[G] 退出当前程序"
};

char MenuText2[7][40]={
    "[A]-展示所有的书",
    "[B]-添加新书",
    "[C]-从文件导入书籍",
    "[D]-保存书籍到文件中",
    "[E]-删除书本",
    "[F]-按编号排序书本",
    "[G]-退出系统"
};

//////////////////////////////////////////////////////交换函数 

void strswap(char str1[100],char str2[100])
{
	char buf[200];
	strcpy(buf,str1);
	strcpy(str1,str2);
	strcpy(str2,buf);
}

void longnumberswap(long long *a,long long *b)
{
	long long temp;
	temp=*a;
	*a=*b;
	*b=temp;
}

void numberswap(int *a,int *b)
{
	int term;
	term=*a;
	*a=*b;
	*b=term;
}

void floatnumberswap(float *a,float *b)
{
	float term;
	term=*a;
	*a=*b;
	*b=term;
}

////////////////////////////////////////////////////// fun1()
////////////////////////////////////////////////////////////////// 
void  SaveNode1(struct Reader_information *head, char *filename)//////////////////save data to file
{
    struct  Reader_information *p;
    if (head ==NULL)
	{
        printf("目前没有读者呢\n");
        return;
    }
    
    FILE *fp;
    fp=fopen(filename,"w");
    if (fp==NULL){
        printf("不存在文件,写入失败 !\n");
        return;
    }
    p=head;
    do{
        fprintf(fp,"%lld %s %s %lld %d\n",p->number,p->name,p->sex,p->phonenumber,p->haveborrowed);
        p=p->next;
    } while(p!=NULL);
    printf("保存结点数据到 <%s>............Ok\n",filename);
    fclose(fp);
}

void PrintNode1(struct Reader_information *head)/////////////////////print data to screen
{
   struct  Reader_information *p=head;
   int n=0;
   if (head==NULL)
   {
       printf("\n 当前链表为空,无法打印哦\n");
       return;
   }
   printf("例子:序号--学号--姓名--性别--电话号码--已借阅书数\n");
   do{
        printf("%2d:%lld-%s-%s-%lld-%d\n",++n,p->number,p->name,p->sex,p->phonenumber,p->haveborrowed);
        p=p->next;
   } while(p!=NULL);
}

struct Reader_information *AddNewNode1(struct Reader_information*head,struct Reader_information *newNode)////////////connect two node
{
    struct Reader_information *p=head;
    if (head==NULL){
        head=newNode;
        newNode->next=NULL;
        return head;
    }
    while(p->next!=NULL)
	{
        p=p->next;
    }
    p->next=newNode;
    newNode->next=NULL;
    return head;
}

struct Reader_information *AddNewNodeFromFile1(struct Reader_information *head,char *filename)/////////////get data from file
{
    struct Reader_information *p;
    FILE *fp;
    printf("正在读取文件: %s..........ok\n",filename);
    fp=fopen(filename,"r");
    if (fp==NULL)
	{ 
        printf("打开失败,请检查文件是否存在?\n");
        return head;
    }
	   p=(struct Reader_information *) malloc(LEN1);
    while(fscanf(fp,"%lld%s%s%lld%d",&p->number,p->name,p->sex,&p->phonenumber,&p->haveborrowed)!=EOF)
	{
        head=AddNewNode1(head, p);
        p=(struct Reader_information*)malloc(LEN1);
    }
    fclose(fp);
    return head;
}

struct Reader_information *AddNewNodeFromKeyboard1(struct Reader_information *head)///////////////get data from keyboard
{
    struct Reader_information *p;
    for (;;)
	{
        p=(struct Reader_information *) malloc(LEN1);
        printf("请输入你要添加的读者数据(如果你想结束输入,请在学号这里输入110并按回车)\n");
        printf("请先输入学号，你输入的是:");
        fflush(stdin);
        scanf("%lld",&p->number);
        fflush(stdin);
        if (p->number== 110 )
		{
            free(p);
            break;
        }else{
        	printf("请输入其他信息(格式为:姓名 性别 电话号码)\n");
			printf("你输入的是:");
			fflush(stdin);
			scanf("%s%s%lld",p->name,p->sex,&p->phonenumber);
			p->haveborrowed=0;
			head=AddNewNode1(head,p);
		}
    }
    return head;
}

struct Reader_information *FreeNodeSpace1(struct Reader_information *head)////////free space
{
    struct Reader_information *p1,*p2;
    p1=head;
    while(p1!=NULL)
	{
        p2=p1->next;
        free(p1);
        p1=p2;
    }
    return NULL;
}


struct Reader_information *Deletenode1(struct Reader_information *head,long long thenum)///////////////delete specific data
{
	struct Reader_information *p1,*p2;
	int a=0;
	if(head==NULL)
	{
		printf("\n链表为空,还想删除，看来主人是笨蛋呢\n");
		return NULL;
	}
	
	if(head->number==thenum&&head->next==NULL)
	{
		a=1;
		return NULL;
	}
	
	else if(head->number==thenum&&head->next!=NULL)
	{
		head=head->next;
		a=1;
	}
	
	p1=head;
	while(p1->number!=thenum&&p1->next!=NULL)
	{
		p2=p1;
		p1=p1->next;
	}
	
	if(p1->number==thenum)
	{
		p2->next=p1->next;
		a=1;
	}
	
	if(a==0)
	{
		printf("\n库里没有学号为%lld的人w(0 Д0)w!!!\n",thenum);
		system("pause");
	}
	return head;
}

void ListSort1(struct Reader_information *head)  
{
	int num=0,i;                            
    struct Reader_information *p;
    for (p=head;p!=NULL;p=p->next) num++;
    for (i=0;i<num-1;i++) 
	{
        p=head;
        while (p->next != NULL) 
		{
            if (p->number > p->next->number) 
			{
 				longnumberswap(&p->number,&p->next->number);//学号 
				strswap(p->name,p->next->name);//姓名 
				strswap(p->sex,p->next->sex);//性别 
				longnumberswap(&p->phonenumber,&p->next->phonenumber);//电话号码 
				numberswap(&p->haveborrowed,&p->next->haveborrowed); //借阅书数 
            }
            p=p->next;
        }
    }
}


///////////////////////////////////////////////////////////////////////////////////
void DisplayMenu1(int hilight)
{
    int i;
    printf("\n欢迎来到喵喵图书馆啊ヾ(≧▽≦*)o\n");
    printf("\n======================\n");
    for (i=0;i<8;i++){
        if (i==hilight-1){
        	printf(">>>"); 
            puts(MenuText1[i]);
        }
        else{
            puts(MenuText1[i]);
        }
    }
    printf("======================\n");
}

struct Reader_information* Function1(int sel,struct Reader_information *nodehead){
	long long int thenum;
    char readFilename[30]="data1.txt";
    char saveFilename[30]="";
    switch(sel)
	{
        case 1:
        	PrintNode1(nodehead);
            printf("点击上下键返回\n");
            return nodehead;
            break;
        case 2:
            nodehead=AddNewNodeFromKeyboard1(nodehead);
            printf("\n当前链表存储的读者：\n");
            PrintNode1(nodehead);
            printf("点击上下键返回\n");
            return nodehead;            
            break;
        case 3:
            nodehead=FreeNodeSpace1(nodehead);
            nodehead=AddNewNodeFromFile1(nodehead,readFilename);
            PrintNode1(nodehead);
            printf("点击上下键返回\n");
            return nodehead;            
            break;
        case 4:
            printf("输入文件名，如:data1.txt");
            printf("你输入的是：");
            gets(saveFilename);
            if (strlen(saveFilename)==0)strcpy(saveFilename,readFilename);
            SaveNode1(nodehead, saveFilename);
            printf("点击上下键返回\n");
            return nodehead;
            break; 
        case 5:
        	printf("原始列表\n");
        	PrintNode1(nodehead); 
	        printf("请输入你想要删除读者的编号：");
			scanf("%lld",&thenum);
			printf("你删除后的列表\n"); 
			nodehead=Deletenode1(nodehead, thenum);	
			PrintNode1(nodehead);
			printf("点击上下键返回\n");
			return nodehead;
            break;
        case 6:
            ListSort1(nodehead);
            printf("\n排序后\n");
            PrintNode1(nodehead);
            printf("点击上下键返回\n");
            return nodehead;
            break;
        case 7:
            printf("\n期待你的下次光临(按上下键返回上一级)\n");
            return nodehead;
            break;
        default:
			break;    
    }
} 


int fun1()
{
	char c=' ';
	struct Reader_information *nodehead=NULL;
    int sel=1;
    system("cls");
    DisplayMenu1(sel);
    for(;;){
        if (kbhit()){
            if (GetAsyncKeyState(VK_UP)){
                sel=(sel>1)?sel-1:7;
                Sleep(200);
                system("cls");
                DisplayMenu1(sel);//上 
            }
            if (GetAsyncKeyState(VK_DOWN)){
                sel=(sel<7)?sel+1:1;
                Sleep(200);
                system("cls");//下 
                DisplayMenu1(sel);
            }
            c=getch();
            if (c<='z'&& c>='a')c=c-('a'-'A');
            if (c<='G' && c>='A'){
                system("cls"); 
                sel=c-'A'+1;
                DisplayMenu1(sel);
                nodehead=Function1(sel,nodehead);   //当前选项 
            }
            else if (c=='\r'){
                if (sel==7){
                	printf("按上下键返回上级菜单\n"); 
                	return 0;
				}
                system("cls");
                DisplayMenu1(sel);
                nodehead=Function1(sel,nodehead); //上下进入选用功能 
            }
            else if (c=='G'){
            	printf("按上下键返回上级菜单\n"); 
            	return 0;
			}
                
        } 
    }
}

////////////////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////2
void  SaveNode2(struct Book_information *head, char *filename)
{
    struct  Book_information *p;
    if (head==NULL)
	{
        return;
    }
    FILE *fp;
    fp=fopen(filename,"w");
    if (fp==NULL){
        printf("\n文件不存在，无法读写!!!\n");
        return;
    }
    p=head; 
    do{
        fprintf(fp,"%lld %s %s %.2f %d %d\n",p->book_number,p->name,p->author,p->price,p->number,p->presented);
        p=p->next;
    } while(p!=NULL);
    printf("保存至文件%s中....成功\n",filename);
    fclose(fp);
}

void PrintNode2(struct Book_information *head)
{
   int n=0;
   struct  Book_information *p=head;
   if (head==NULL){
       printf("\n当前没有图书呢\n");
       return;
   }
   printf("序号--书号--书名--作者--价格--现存数量--未借数\n") ;
   do{
        printf("%2d:%lld-%s-%s-%.2f-%d-%d\n",++n,p->book_number,p->name,p->author,p->price,p->number,p->presented);
        p=p->next;
     }while(p!=NULL);
}

struct Book_information *AddNewNode2(struct Book_information *head,struct Book_information *newNode)
{
    struct Book_information *p=head;
    if (head==NULL)
	{
        head=newNode;
        newNode->next=NULL;
        return head;
    }
    while (p->next!=NULL)
	{
        p=p->next;
    }
    p->next=newNode;
    newNode->next=NULL;
    return head;
}

struct Book_information *AddNewNodeFromFile2(struct Book_information *head,char *filename)
{
    struct Book_information *p;
    FILE *fp;
    printf("正在读取文件: %s..........ok\n",filename);
    fp=fopen(filename,"r");
    if (fp==NULL)
	{ 
        printf("文件不存在，读取失败!\n");
        return head;
    }
    p=( struct Book_information *) malloc(LEN2);
    while(fscanf(fp,"%lld%s%s%f%d%d",&p->book_number,p->name,p->author,&p->price,&p->number,&p->presented)!=EOF){
        head=AddNewNode2(head,p);
        p=( struct Book_information *) malloc(LEN2);
    }
    fclose(fp);
    return head;
}

struct Book_information *AddNewNodeFromKeyboard2(struct Book_information *head)
{
    struct Book_information *p=NULL;
    for (;;)
	{
		printf("请输入你要添加的书本数据(如果你想结束输入,输入110并按回车)\n");
        p=(struct Book_information*) malloc(LEN2);
        printf("请先输入你要添加的书本编号:");
        fflush(stdin);
		scanf("%lld",&p->book_number);
        if (p->book_number==110)
		{
            free(p);
            break;
        }else{
        	printf("请再输入其他信息(格式为:书名 作者 价格 总数量)\n"); 
	        printf("请输入其他信息:");
			scanf("%s%s%f%d",p->name,p->author,&p->price,&p->number);
			p->presented=p->number; 
	        head=AddNewNode2(head,p);
		}
    }
    return head;
}

struct Book_information *FreeNodeSpace2(struct Book_information *head)
{
    struct Book_information *p1,*p2;
    p1=head;
    while(p1!=NULL)
	{
        p2=p1->next;
        free(p1);
        p1=p2;
    }
    return NULL;
}

struct Book_information *Deletenode2(struct Book_information *head,long long int thenum)
{
	struct Book_information *p1,*p2;
	int a=0;
	if(head==NULL)
	{
		printf("\n当前表为空，无法删除!\n");
		return NULL;
	}
	
	if(head->book_number==thenum&&head->next==NULL)
	{
		a=1;
		return NULL;
	}
	
	else if(head->book_number==thenum&&head->next!=NULL)
	{
		head=head->next;
		a=1;
	}
	
	p1=head;
	while(p1->book_number!=thenum&&p1->next!=NULL)
	{
		p2=p1;
		p1=p1->next;
	}
	if(p1->book_number==thenum)
	{
		p2->next=p1->next;
		a=1;
	}
	if(a==0)
	{
		printf("\n编号为%lld的书找不到!!!\n",thenum);
		system("pause");
	}
	return head;
}

void ListSort2(struct Book_information *head)  
{
	int num=0,i;                            
    struct Book_information *p;
    for (p=head;p!=NULL;p=p->next) num++;
    for (i=0;i<num-1;i++) 
	{
        p=head;
        while (p->next != NULL) 
		{
            if (p->number > p->next->number) 
			{
 				longnumberswap(&p->book_number,&p->next->book_number);
				strswap(p->name,p->next->name);
				strswap(p->author,p->next->author);
				floatnumberswap(&p->price,&p->next->price);
				numberswap(&p->number,&p->next->number);
				numberswap(&p->presented,&p->next->presented);
            }
            p=p->next;
        }
    }
}   


/////////////////////////////////////////////////////////////////////////////////////////////////////////////////// 
void DisplayMenu2(int hilight)
{
    int i;
    printf("\n欢迎来到喵喵图书馆啊ヾ(≧▽≦*)o\n");
    printf("\n======================\n");
    
    for (i=0;i<8;i++){
        if (i==hilight-1){
        	printf(">>>"); 
            puts(MenuText2[i]);
        }
        else{
            puts(MenuText2[i]);
        }
    }
    printf("======================\n");
}

struct Book_information* Function2(int sel,struct Book_information *nodehead){
	long long int thenum;
    char readFilename[30]="data2.txt";
    char saveFilename[30]="";
    switch(sel)
	{
		case 1:
		    PrintNode2(nodehead);
		    printf("点击上下键返回\n");
		    return nodehead;
		    break;
	    case 2:
	        nodehead=AddNewNodeFromKeyboard2(nodehead);
	        printf("\n当前链表存储的图书为：\n");
	        PrintNode2(nodehead);
	        printf("\n点击上下键返回\n");
	        return nodehead;
	        break;
	    case 3:
	        nodehead=FreeNodeSpace2(nodehead);
	        nodehead=AddNewNodeFromFile2(nodehead,readFilename);
	        PrintNode2(nodehead);
	        printf("点击上下键返回\n");
	        return nodehead;
	        break;
	    case 4:
	        printf("请输入你要保存的文件名(如:data2.txt)");
	        printf("你输入的是："); 
	        gets(saveFilename);
	        if (strlen(saveFilename)==0)strcpy(saveFilename,readFilename);
	        SaveNode2(nodehead, saveFilename);
	        printf("点击上下键返回\n");
	        return nodehead;
	        break;
        case 5:
        	printf("原始列表\n");
        	PrintNode2(nodehead); 
	        printf("请输入你想要删除书本的编号：");
			scanf("%lld",&thenum);
			printf("你删除后的列表\n"); 
			nodehead=Deletenode2(nodehead, thenum);	
			PrintNode2(nodehead);
			printf("点击上下键返回\n");
			return nodehead;
	    	break;
        case 6:
	        ListSort2(nodehead);
	        printf("\n排序后\n");
	        PrintNode2(nodehead);
	        printf("点击上下键返回\n");
	        return nodehead;
            break;
	    case 7:
	        printf("\n期待你的下次光临(按任意键返回上一级)\n");
	        return nodehead;
	    default:
			break;    
        }
}

int fun2()
{
	char c=' ';
	struct Book_information *nodehead=NULL; 
    int sel=1;
    system("cls");
    DisplayMenu2(sel);
    for(;;){
        if (kbhit()){
            if (GetAsyncKeyState(VK_UP)){
                sel=(sel>1)?sel-1:7;
                Sleep(200);
                system("cls");
                DisplayMenu2(sel);//上 
            }
            if (GetAsyncKeyState(VK_DOWN)){
                sel=(sel<7)?sel+1:1;
                Sleep(200);
                system("cls");//下 
                DisplayMenu2(sel);
            }
            c=getch();
            if (c<='z'&& c>='a')c=c-('a'-'A');
            if (c<='G' && c>='A'){
                system("cls"); 
                sel=c-'A'+1;
                DisplayMenu2(sel);
                nodehead=Function2(sel,nodehead);   //当前选项 
            }
            else if (c=='\r'){
                if (sel==7)
				{
					printf("按上下键返回上级菜单\n"); 
					return 0;
				}
                system("cls");
                DisplayMenu2(sel);
                nodehead=Function2(sel,nodehead); //上下进入选用功能 
            }
            else if (c=='G'){
            	printf("按上下键返回上级菜单\n"); 
            	return 0;
			}  
        } 
    }
}


//打印菜单的+abcd的switch 

///////////////////////////////////////////////////////////////fun4()

int fun3(){
	long long number=0;
	long long phonenumber=0;
	long long book_number=0;
	int borrow=0; 
	int a,b,c=0;
	struct Reader_information* read_nodehead=NULL,*p1=NULL;
	struct Book_information* book_nodehead=NULL,*p2=NULL;
	read_nodehead=AddNewNodeFromFile1(read_nodehead,"data1.txt");
	book_nodehead=AddNewNodeFromFile2(book_nodehead,"data2.txt");
	printf("请输入你的学号:");
	scanf("%lld",&number);
	printf("\n请输入你的手机号:"); 
	scanf("%lld",&phonenumber);
	for(p1=read_nodehead;p1!=NULL;p1=p1->next){
			if(p1->phonenumber==phonenumber&&p1->number==number){
				a++;
				printf("欢迎%s同学,下面是馆内的藏书\n",p1->name); 
				PrintNode2(book_nodehead);
				printf("==================================\n");
				printf("请输入你想借阅书的编号:");
				scanf("%lld",&book_number);
				for(p2=book_nodehead;p2!=NULL;p2=p2->next){
					if(p2->book_number==book_number){
						b++;
						loop:
						printf("当前此书有%d本你想借阅几本：",p2->presented);
						fflush(stdin);
						scanf("%d",&borrow);
						if(borrow>p2->presented){
							printf("本馆图书不足哦，请重新选择数量吧\n");
							goto loop; 
						}else{
							printf("借阅成功，记得按时归还哦\n");
							p2->presented-=borrow;
							p1->haveborrowed+=borrow;
							SaveNode1(read_nodehead,"data1.txt");
							SaveNode2(book_nodehead,"data2.txt");
							printf("\n点击上下键返回\n");
							return 0;
						}
					}
				}
				if(b==0){
					printf("本馆无此书，再试试吧\n");
					return 0;
				}
			}
	}
	if(a==0){
		printf("学号或者密码输入错误，再试试吧\n");
		return 0;
	}
} 


void displaymenu(int hilight)
{
    int i;
    printf("\n欢迎来到喵喵图书馆啊ヾ(≧▽≦*)o\n");
    printf("\n======================\n");
    for (i=0;i<5;i++){
        if (i==hilight-1){
        	printf(">>>"); 
            puts(MenuText[i]);
        }
        else{
            puts(MenuText[i]);
        }
    }
    printf("======================\n");
}


void main_Function(int sel)
{
	
    switch (sel)
    {
	    case 1:
	        fun1();
	        break;
	    case 2:
	        fun2();
	        break;
	    case 3:
	        fun3();
	        break;
	    default:
	        break;
    }
}

int main() 
{ 
	char c=' ';
    int sel=1;
    displaymenu(sel);
    for(;;){
        if (kbhit()){
            if (GetAsyncKeyState(VK_UP)){
                sel=(sel>1)?sel-1:4;
                Sleep(200);
                system("cls");
                displaymenu(sel);//上 
            }
            if (GetAsyncKeyState(VK_DOWN)){
                sel=(sel<4)?sel+1:1;
                Sleep(200);
                system("cls");//下 
                displaymenu(sel);
            }
            c=getch();
            if (c<='z'&& c>='a')c=c-('a'-'A');
            if (c<='D' && c>='A'){
                system("cls"); 
                sel=c-'A'+1;
                displaymenu(sel);
                main_Function(sel);   //当前选项 
            }
            else if (c=='\r'){
                if (sel==4)return 0;
                system("cls");
                displaymenu(sel);
                main_Function(sel); //上下进入选用功能 
            }
            else if (c=='D')
                return 0;
        } 
    }
}

