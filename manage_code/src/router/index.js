	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import forum from '@/views/forum/list'
	import discussliulangdongwu from '@/views/discussliulangdongwu/list'
	import liulangdongwu from '@/views/liulangdongwu/list'
	import dongwulingyang from '@/views/dongwulingyang/list'
	import yonghu from '@/views/yonghu/list'
	import gonggaozixun from '@/views/gonggaozixun/list'
	import storeup from '@/views/storeup/list'
	import config from '@/views/config/list'
	import discussgonggaozixun from '@/views/discussgonggaozixun/list'
	import dongwuzhonglei from '@/views/dongwuzhonglei/list'
	import users from '@/views/users/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/forum',
			name: '我的发布',
			component: forum
		}
		,{
			path: '/discussliulangdongwu',
			name: '流浪动物评论',
			component: discussliulangdongwu
		}
		,{
			path: '/liulangdongwu',
			name: '流浪动物',
			component: liulangdongwu
		}
		,{
			path: '/dongwulingyang',
			name: '动物领养',
			component: dongwulingyang
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/gonggaozixun',
			name: '公告资讯',
			component: gonggaozixun
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/discussgonggaozixun',
			name: '公告资讯评论',
			component: discussgonggaozixun
		}
		,{
			path: '/dongwuzhonglei',
			name: '动物种类',
			component: dongwuzhonglei
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
