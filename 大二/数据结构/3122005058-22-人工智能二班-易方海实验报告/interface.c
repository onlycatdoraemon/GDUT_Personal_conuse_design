#include<stdio.h>
#include<string.h>
#include<malloc.h>
 
#define TRUE 1
#define FALSE 0
#define OK 1
#define ERROR 0
#define OVERFLOW -1
#define UNSUCCESS 0
#define SUCCESS 1
typedef int ElemType;
typedef int Status;
typedef int KeyType;
typedef char AtomType;


typedef enum {
	ATOM, LIST//枚举，ATOM=0，LIST=1.
}ElemTag;
typedef struct GLNode {
	ElemTag tag;
	union {						
		AtomType atom;			//当tag == ATOM,本项有意义
		struct {					
			struct GLNode* hp;
			struct GLNode* tp;
		}ptr;		//当tag == LIST,本项有意义
	}un;
}GLNode,*GList;


GLNode* MakeAtom(AtomType e){
	GLNode* p;
	p=(GLNode*)malloc(sizeof(GLNode));
	if(p!=NULL){
		p->tag = ATOM;
		p->un.atom = e;
//		printf("创建节点存储元素为：%c\n\n",e);
		return p;
	}
} 			//创建一个原子结点e
//
GList InitGList(){
	GList L=(GLNode*)malloc(sizeof(GLNode));
	L->tag=LIST;
	L->un.ptr.hp=NULL;
	L->un.ptr.tp=NULL;
	printf("创建初始链表成功了喵(≧▽≦*)\n\n");
	return L;
}				//创建一个空的广义表L
//

Status InsertHead(GList  L, GLNode *p){
	if (L != NULL)
	{
		L->tag = LIST;
		if(L->un.ptr.hp==NULL){
			L->un.ptr.hp = p;
			printf("\n插入表头成功了喵||(- Д -*)\n");
			return OK;
		}else{
			GList L1=(GList)malloc(sizeof(GLNode));
			L1->tag=LIST;
			L1->un.ptr.hp=L->un.ptr.hp;
			L->un.ptr.hp=L1;
			L1->un.ptr.tp=p;
			printf("\n插入表头成功了喵||(- Д -*)\n");
			return OK;
		} 
	}
	else
	{
		printf("\n插入表头失败,主人是大笨蛋啦喵||￣へ￣\n");
		return OVERFLOW;
	}
}		//在广义表L的表头插入p元素

Status Append(GList L, GLNode* p){
	if (L == NULL)
	{
		printf("\n插入表尾失败,主人是大笨蛋啦喵||￣へ￣\n");
		return OVERFLOW;
	}else
	{
		if(L->un.ptr.tp==NULL){
			L->un.ptr.tp=p;
			printf("\n插入表尾成功了喵||(- Д-*)\n");
			return OK;			
		}else{
			GList tail;
			tail = (GList)malloc(sizeof(GLNode));
			tail->tag = LIST;
			tail->un.ptr.hp = L->un.ptr.tp;
			tail->un.ptr.tp = p;
			L->un.ptr.tp=tail;
			printf("插入表尾成功了喵||(- Д-*)\n");
			return OK;
		}
	}
}			//在广义表L的表尾添加p元素

GList GetHead(GList L){
	if (L->tag == LIST)
	{
		return L->un.ptr.hp;
	}
	else
	{
		return L;
	}
}				//求广义表L的表头

GList GetTail(GList L){
	if (L->tag == LIST)
	{
		return L->un.ptr.tp;
	}
	else
	{
		return NULL;
	}
}				//求广义表L的表尾

GLNode* DeleteHead(GList L)
{
	GLNode* p=NULL;
	if (L != NULL)
	{
		if (L->tag == LIST) //存放的是表结点
		{
//			printf("%c o((>ω< ))o\n",L->un.ptr.hp->un.atom);
			p = L->un.ptr.hp;
			L->un.ptr.hp = L->un.ptr.tp;
			L->un.ptr.tp=NULL;
			return p;
		}
		else				//存放的是原子结点（没有所谓的表头表尾）
		{
			p = NULL;
			printf("该表为结点，无表头表尾，所以删除失败啦喵o((> ω< ))o\n");
			return p;
		}
	}
	else
	{
		printf("该表为空啦喵(- Д-*)\n");
		p = NULL;
		return p;
	}
}		//删除一个广义表L的表头,并用p返回

int GListDepth(GList L)
{
	int h1, h2;
	if (L == NULL)
	{
		return 1;
	}
	else if (L->tag == ATOM)
	{
		return 0;
	}
	else
	{
		h1 = GListDepth(L->un.ptr.hp) + 1;	//表头深度加一
		h2 = GListDepth(L->un.ptr.tp);		//表尾深度与原表相同
		return h1 >= h2 ? h1 : h2;
	}
}	//求广义表L的深度

int GListLength(GList L)
{
	int length = 0;
	if (L == NULL)
	{
		return 0;
	}
	else
	{
		return 1 + GListLength(L->un.ptr.tp);
	}
}//求广义表L的长度

GList CopyGList(GList L)
{
	if (L == NULL)
	{
		return NULL;
	}
	else
	{
		if (L->tag == ATOM)
		{
			GLNode* p = MakeAtom(L->un.atom);
			return p;
		}
		else
		{
			GList L1;
			L1 = (GList)malloc(sizeof(GLNode));
			if (L1 != NULL)
			{
				L1->tag = LIST;
				L1->un.ptr.hp = CopyGList(L->un.ptr.hp);
				L1->un.ptr.tp = CopyGList(L->un.ptr.tp);
				return L1;
			}
		}
	}
}			//复制一个广义表L

Status GListEmpty(GList L)
{
	if ((L->un.ptr.hp == NULL && L->un.ptr.tp == NULL)||L==NULL)
	{
		printf("此时表的状态为空啦喵||ヽ(*￣▽￣*)ノ\n");
		return TRUE;
	}
	else
	{
		printf("此时表的状态不为空啦喵||(ノへ￣)\n");
		return FALSE;
	}
}					//判断广义表L是否为空

Status GListTraverse(GList L)
{
	printf("");
	if (L == NULL)
	{
		printf(" ");
		return OK;
	}
	if (L->tag == ATOM)
	{
		printf("%c", L->un.atom);
		return OK;
	}
	else if(L->tag == LIST)
	{
		printf("(");
		GListTraverse(L->un.ptr.hp);
		printf(",");
		GListTraverse(L->un.ptr.tp);
		printf(")");
		return OK;
	}
}//遍历广义表L

Status DesTroyGList(GList L)
{
	if (L != NULL)
	{
		if (L->tag == LIST)//递归实现，简单粗暴
		{
			DesTroyGList(L->un.ptr.hp);
			DesTroyGList(L->un.ptr.tp);
			free(L);
			L=NULL;
			return OK;
		}
		else
		{
			free(L);
			L=NULL;
			return OK;
		}
	}
}		//销毁一个广义表工L

int main(){
	GLNode* a=MakeAtom('h'); 
	GLNode* b=MakeAtom('t'); 
	
	GList L=InitGList(L);
	GListEmpty(L);
	InsertHead(L,a);
	Append(L,b);
	printf("\n当前表结构为："); 
	GListTraverse(L);
	printf("\n\n当前的表头为:%c||主人你到底行不行啦喵￣へ￣\n",GetHead(L)->un.atom);
	printf("\n当前的表尾为:%c||主人你到底行不行啦喵￣へ￣\n",GetTail(L)->un.atom);
	InsertHead(L,a);
	Append(L,b);
	Append(L,b);
	
	
	printf("\n\n当前表结构为："); 
	GListTraverse(L);
	
	GLNode* c=NULL;
	c=DeleteHead(L); 
	printf("\n\n删除了表头，且删除的表头为:");
	GListTraverse(c); 
	
	printf("\n\n删除后表结构如下：");
	GListTraverse(L);
	printf("\n\n而且当前的表深度为:%d,宽度为:%d\n\n",GListDepth(L),GListLength(L));
	
	GList newList=CopyGList(L);
	printf("\n\n复制成功,复制后结构如下：");
	GListTraverse(newList);
	printf("\n表表要爆炸了的说，喵呼！||(╯‵□′)╯炸弹！！！！\n");
	DesTroyGList(newList);
	printf("\n\n销毁成功,表表无了喵〒▽〒\n");
	newList=NULL; 
	return 0;
}
