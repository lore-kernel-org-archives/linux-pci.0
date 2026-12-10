Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.155.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925984;
	b=YQwdRqSupOP5YK/SYPQC56mt0gvpMV1VQs6qaXyMFqYahvXmLFfaB+kfEs1pW18Weycd
	 vtSaZezlnIg1Lf91ADM/MCOWvE6sOXVvxV8terpvxRGBbQRfOY8sNkFtMLeVMxsPv8D/m
	 dDauLtmZPqPdZE4SYlDJkr0i8gUzVaBNc7dfxFPXgs717ZGR6+n5wG73QN0bpSkMCMMaf
	 gLzllzkMYj64FZevELLyb32kcSvayHldEZwBVe1gvcfzUwwxTzvbQxDv/+oEsSRt1PiKF
	 g0t17BrI4ZcWOxZFiGg7iaYda3QMSG3OGMX3UOTjzlBG9ZpdCVwq+0p0Vy/lwdpH4sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:Message-ID:Date:User-Agent:Content-Language:To:Cc:
	 From:Subject:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hwzt+sB91eIa5jEp+LuqYZIqBB+Wld6uUn/7A+M61w8=;
	b=Llycv3Wsm0d13eTpXNK+gONK5TsuQeqR2MWeSBg7n+xpq0MpUH4N4rp8TWyAW9FtVzZj
	 ujd6X0H10RjQ1ydO7Y4G8wc2VcxeeDyPXiafH3Dho8tWuyHM1P1OTvR0c9tthddP23+cG
	 KOpXRC2PdRGgBqyltghbOJV/uM+jO7SZRe4d83rcZsVTxs3UicVe9HqMztmNvk5DeHlXW
	 8dl9ZoVJRfc32edlzM0KUSH67Uf2QMA+Drs8Wnyf3PttSkJPsd6xwNCcz9XH2sH0qrNJk
	 d2co+5CAGYRO2PxKdJeavedoGaFfYWxWKzPZ9WYEylh6eetGBSM4jOCIHjVhv0uWfRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=llnl.gov;
	spf=pass smtp.mailfrom=llnl.gov;
	dkim=pass header.d=llnl.gov header.i=@llnl.gov header.a=rsa-sha256 header.s=02022021-podllnl header.b=CXj1xeWq;
	dkim=pass header.d=doellnl.onmicrosoft.com header.i=@doellnl.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-doellnl-onmicrosoft-com header.b="J/i3JhzT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.155.129
Received: from mx0f-00379502.gpphosted.com (mx0f-00379502.gpphosted.com [67.231.155.129])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC5C606A31D;
	Thu, 10 Dec 2026 18:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=llnl.gov
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=llnl.gov
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=llnl.gov header.i=@llnl.gov header.a=rsa-sha256 header.s=02022021-podllnl header.b=CXj1xeWq;
	dkim=pass (1024-bit key, unprotected) header.d=doellnl.onmicrosoft.com header.i=@doellnl.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-doellnl-onmicrosoft-com header.b=J/i3JhzT
Received: from pps.filterd (m0218362.ppops.net [127.0.0.1])
	by mx0f-00379502.gpphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAHdkEn1510239;
	Thu, 10 Dec 2026 10:05:43 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=llnl.gov; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=02022021-podllnl; bh=hwzt+sB91eIa5jE
	p+LuqYZIqBB+Wld6uUn/7A+M61w8=; b=CXj1xeWqrcyG1EnXaxH5xCashd37hig
	5Y006DyuLdlSf5M9YSTAg+o9rzBg3XCu1BO8B5EBdSeAvOSdE5AoTierPoN5whKZ
	CngLfsNTnTX6bLu8LyC1JkYiyrFU4qFD7v+gTAX0ELu8piabNRwNofT3hgXcIezZ
	7GVP8Q5RXuPJwol8O2y5y30/elIM2plXEWixk92uKtDF4wiXBbmVdruRDryF5SYr
	CTkWD9wZnJAbtYmZyIpb41lwMU2U9DEC0pXDvFC2PM5tYqi5U8p1+pcQXceAzejG
	IqkBKQzEGBz4QvJH3azd21MwQSPIv63C7D9rpp7C5mIB9J/sDjegYWQ==
Received: from dm4pr09cu001.outbound.protection.outlook.com (mail-centralusazon11012013.outbound.protection.outlook.com [52.101.63.13])
	by mx0f-00379502.gpphosted.com (PPS) with ESMTPS id 4jg0p4g2n7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 10:05:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JhQE0Xbs5bB4yDHb97+UNx+F/2L87ynP0cOY4znhYjn4ZACVgqC0O4rIyei5bmxA83KYNHQ1BySvd4N8fDudUj9Kgeelr7H+ZfGYvv84ZEtTJj9OYoOjg7jZZmiR8wr4n7fPmdcubh1QKOMx1sJS7p0bNumef6R3j4pGg873Wl/cruAG9ywTCoFaQ0fwS89023pKhKcdUe+3hqVYQeL7j1u+Cup0AMHDpVr7LSDFP32Mg9hTJ0pQJ6Z3UiOlGGdCdzol+Q+UmqPsuYsoOfR/YX6pgddtPEHTvXsf9YWq+BbtDzGuK9J748DyrAkGHvkJKB3jVwuJH5It7gJgAqa8tQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hwzt+sB91eIa5jEp+LuqYZIqBB+Wld6uUn/7A+M61w8=;
 b=Cfi3zXusVmzUh95h/Tin0ahr2hp3GENgw/VlvVaXiOqogmu+pq1PHoHErLVytf4uMP3xRCCQzyuf9wtKOYry5fyv4r6XEkdQv4/LhHVfWKUktH18WcNgvAYu86Z0JjXDXXBCsiqsoeWR0yAhl0BuwlTB82f5BTAgNpMGuraXDZt5/AUWMcR9nfKNpAOOatWbNySvROmD/hU7yfM3QoczqD26/zXzKXx+DXFJ4P7Q/cHneE7DSLK1V1a84Q/GgJbiit1w4t4SaPdBalrmuT8ImLelsML35wlIigoVpERzFczoXdL5tWlyQbJo8ntSV47K5YXDOTThlkl/y2ITi03/yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=llnl.gov; dmarc=pass action=none header.from=llnl.gov;
 dkim=pass header.d=llnl.gov; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=doellnl.onmicrosoft.com; s=selector1-doellnl-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hwzt+sB91eIa5jEp+LuqYZIqBB+Wld6uUn/7A+M61w8=;
 b=J/i3JhzTSxd/dHk8b+ox8VwL7npDdiQ29C2X+TDyvAr/gdFWC1J2qwY7qHLSTU2Q8zfbQFI9VEAVt+7V0K8qT+KQidEkNPDjK+qF7Y4FPtzSawFFAUrXj0ic1JfwXo9q9cxpUNWqDx/h3mlIhBAnKcKpOLEIz4r4TkXUM+NL27U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=llnl.gov;
Received: from SA1PR09MB11481.namprd09.prod.outlook.com (2603:10b6:806:372::6)
 by DS5PR09MB12617.namprd09.prod.outlook.com (2603:10b6:8:485::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 18:05:37 +0000
Received: from SA1PR09MB11481.namprd09.prod.outlook.com
 ([fe80::e01e:c29e:b1a4:697e]) by SA1PR09MB11481.namprd09.prod.outlook.com
 ([fe80::e01e:c29e:b1a4:697e%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 18:05:37 +0000
Message-ID: <ead68bda-130e-4fad-bfec-2c4199024a7b@llnl.gov>
Date: Thu, 10 Dec 2026 10:05:36 -0800
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Lukas Wunner <lukas@wunner.de>, Bjorn Helgaas <helgaas@kernel.org>
Cc: corey@minyard.net, alok.a.tiwari@oracle.com,
        mariusz.tkaczyk@linux.intel.com, minyard@acm.org,
        linux-pci@vger.kernel.org, openipmi-developer@lists.sourceforge.net,
        Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
From: Tony Hutter <hutter2@llnl.gov>
Subject: [PATCH v9] Introduce Cray ClusterStor E1000 NVMe slot LED driver
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0039.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::7) To SA1PR09MB11481.namprd09.prod.outlook.com
 (2603:10b6:806:372::6)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR09MB11481:EE_|DS5PR09MB12617:EE_
X-MS-Office365-Filtering-Correlation-Id: 64b962f8-d33d-4499-1e30-08df56e8319d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|19092799006|23010399003|261021133027099003|261026135527099003|10067099003|261022113327099003|56012099006|261022075727099003|261022105027099003|261102123227099003|261022115727099003|261009221227099003|261021130227099003|261009221727099003|261009223027099003|261009220027099003|261021123027099003|261102124527099003|261009223327099003|261021121427099003|261028144727099003|261026140227099003|261026130827099003|261021135927099003|261026121527099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nOV+9a71CVdyp4G/Yfi38IZ6pwe3zvt3TRrNjPsX/CfUPodilchlz8vYi9qfE2fEA7rmIuozOPfsxiA9BNFhWc3+NTo/oMeLG+qduNxj0LfxX+p7KhHHO/8t1dJ2J/pkmckLfPwF9fVRNbEHm+SLPRHfoAVT/fyxag7n05BRxHsmm6tVByTMRugSSmKkAYhfiY92JSUHHJS09fQP7mI0AhwnQu2g1DDsG+2/jO6YQVuhyjYOt8bMqiC0SC1XuBwjhddjxWy1lhT5/GVaB/61ejj6UgLEpaNLc5vPg+BnBWdpIn+U1OuRNo3+1FLM4UBCnakMxRmv5Hdlb5YsRXEt/MOxXoW1iuhdJopls0LCjR/tQeMtMZUl+dO09gSEKEqAeFe5TWgAnwhQjy++07gnW6FE+e3DUBCXHWtLWPPrZbufRVzo8g3+40/b2tIqt5sgMAIakUZbA8NM659FzeO7oe62qPh8a9bucNdsCRzSBj7h1Ysnh+/1glSxcLBiInwH4UOXjoLaDtIcnp6gnYXJUAZigj4onk3IyL6gfY2SXitJjv2n91eeIZPuAMJGbuGH+I7Ht2FG/Ya0UJcAZ3Xf+XbpOtL0ZV8+VX5EAEpj8DKAK2ZLH8NRHLEb+lINsy1Z4e4qEeWDBbwrJOB4TpwYpI014Xc2Z90vhl3kw9a/S/M=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR09MB11481.namprd09.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(19092799006)(23010399003)(261021133027099003)(261026135527099003)(10067099003)(261022113327099003)(56012099006)(261022075727099003)(261022105027099003)(261102123227099003)(261022115727099003)(261009221227099003)(261021130227099003)(261009221727099003)(261009223027099003)(261009220027099003)(261021123027099003)(261102124527099003)(261009223327099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026130827099003)(261021135927099003)(261026121527099003)(18002099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eWV6TDB5YTVKRDJ6aVRkdzR4UitRM0pxV2ZIdGd1bW8wU1F0WHhHSlhiTENz?=
 =?utf-8?B?Uys0TG1oOXFVQUZPMXF1WUdMMjFMb2hqbHBOd3BPQkkrZk9DNVkxRkZqQ0I5?=
 =?utf-8?B?aS9RVzI5OURHaUNuYVhtbWg3WWd5dXJ3b0htcEpweWc0c1ZGZ0taNTVKTDYw?=
 =?utf-8?B?Tk1aVVV1TStXRTQ5dEs3ZzZIQkhhZmpnZ0FiWDQrbDlOVkVBSmhoa1Q2ajVh?=
 =?utf-8?B?YzhDNmI3WkU4SUg5cGN0WlVuQUtZc2tnZ0xyN3B0VlFFVlRVMTRVTEZ4STdj?=
 =?utf-8?B?RTV0c0p2cGZqWnVSb0VjdGQ4bi9RclliR0YvYmN0RktkSVdzcVY5UXp6Ymtk?=
 =?utf-8?B?Rjk2L2FUeWlJRUhFQjZVQzRPbThpRE90emV2TkxWMll2SmZoWVlSenhFTFcz?=
 =?utf-8?B?R2FiOFpGQnFIVS9YeFhRSXc0Z2VyeTNqMDNlL1lFaVg5YnI3ZnFRZlB0dlJE?=
 =?utf-8?B?V2V1RXlHZ0hjTHRMTjMvdkhqMjBwQWdCL0ZlQVdvNm5SbjJiMFBaWWJ2V1lp?=
 =?utf-8?B?RkJtRXMxbUFtWWgxRk9IWkpWN3lkNUVzS1FUT0VtQlI0MXQ3UzNnY0NnMnJL?=
 =?utf-8?B?WWxjaGhNYnhHdm1Fd1dINStONlpESEVyZUV4R0FEbElGL3ZZNXRZYXZuaHdK?=
 =?utf-8?B?UHVablUyWVFwc3ZsM2YzKzdONy9qOU9WRXpvUWt2VmowWDllelNSTzBydUR5?=
 =?utf-8?B?YkVKTCtqaDczdXA4ZFphTXRZZkRBTDBhckpWUjVDdkNGWWtmaCt6RUw3dFFs?=
 =?utf-8?B?UXRMeWNnZnViajQ3YzJ4WEVXOTRvbjJHQWJHWlBwMWlHNnFrWUVTWFE5eVAx?=
 =?utf-8?B?VWJlNGhMeXBodTRLQk85TVJPQlk1Q1pNSWlpeWJyTXdIUi9RczE5SEw5Zy85?=
 =?utf-8?B?dDlrS1pBZ3NvaFA5V1RWd1NpMFJkMzR6eEVvQkR2SkhVTXVSVWVRR1NzeWFi?=
 =?utf-8?B?WWc4ZEJVd2p5LzlHQVIrNS9MRDF4M2R2TU8rdnFNY3BxU3lJL2c0dkwvQlFZ?=
 =?utf-8?B?Qk9ickdVUHozaDlaOUNYZXM2KytqNTlpczVWRGhuSldSOE9HaVNUVStHam1E?=
 =?utf-8?B?ZHlpdys4anZJc2lpcWxmakg0aXpmVHJaS0RxTEoxQXJaNzlEY3hJSlhVWVJ6?=
 =?utf-8?B?eVZwcmErc1BZNGt2RXA0NzZ0ZUhBUENPblNpdllVTlg3SUxCT2t4QlNucTli?=
 =?utf-8?B?RThVejZudmR3akRVYitxdmJ1VFdsSTVDd2Q0VUZjZmlWZkVOUWd3TGJJY085?=
 =?utf-8?B?S0dDRkxBV2VIVjRyWFV6UTBzUnFybnZVK0RwNmNuZXo1aTIzZE5kbVllZVox?=
 =?utf-8?B?eGhiZHA5U0srVTFHL09JWi9OZUNRTHRsN1d2Ni94c01sQzQvaXRRWmJpbmNq?=
 =?utf-8?B?YWxRRytPZFFVeDF0VjUyQ2FhdUxZS2hQZVEveW9aS0Q3S1pTVmVtSzJwVzk5?=
 =?utf-8?B?d1lYTXBSZEUyU2FzbVJIN3lNc3dtd2RiOG1BY2RUcFJMVDVtSVRqb0dya1Zr?=
 =?utf-8?B?Mk5VRHNyUHdpTS9DTU9PbGRYK2pmaExoNkxqcDIvV0xKVkNrekM4MjlJRWxE?=
 =?utf-8?B?NXM0c2RjcWZoQ3hsQXlPbmJDS01ockZuR3JWTUZ5K2ZHekJWSkR6ZHVLeUtt?=
 =?utf-8?B?UFR5SnlVT3VKMXBSdkNlbnc1aVE5WStmU0tuVzg0aDhrK3Y1ellQWVM4OGU0?=
 =?utf-8?B?bjFQL0ZJc1FjVjV4UHNYbmFDVWc0RkdJT2hEYkpMSi85NW5INU1jeENJN3dC?=
 =?utf-8?B?WnNYRGNGRk52RTBsK1NNSjA5T0dNeEovOGF3VDN6ZnBmbUwySVcvZWpxOWUx?=
 =?utf-8?B?MHlxS2FxUGNPdjIvY05FUUpaK3R3VlRRL2R3ZE5KeHEwTDljWGNFYWxsMkds?=
 =?utf-8?B?Y3BtNllMUnl0TXJ1dGtrdUFHbEVaOFFyVW5GcG00eEh5a29qK3lNeXZoNlVq?=
 =?utf-8?B?R0lYSUxIcWk3YUdRbkhsZGJMVGU1WXNjTDdxNTRmcmR6bkpBVmNUL2VrZWNy?=
 =?utf-8?B?MFI0dEFMbW0xTXBHa0JRRWxkRWduOWQ4Lzd1eWh1ajZlcXZLQ1YwQjM4eml5?=
 =?utf-8?B?bTlwTTF5MmROZ2tFS1dxMDRhMHFVVHVPZTJVZjVidWdwcEprUjNtWDZENGxB?=
 =?utf-8?B?MEo2RDJVd2lnNHdnelhVYjlvL3BjOFVTSWQ5eGhzRHhCOENDWFRYd0JKdy9W?=
 =?utf-8?B?VStpMTFyYVlsUUNjbVRTUmRlVTZCcnlxWVdRcjZPYm9kUlZrL0xLOWJEL0F5?=
 =?utf-8?B?dFg1VzFtbFM5T3dyQlpNTXVONFFYVDFxUkkxQzliTjlPR0xJbWlBak5vbmpH?=
 =?utf-8?B?YjVzVTZmbFdMUDYySHlaL1F3ZGpkYi95TlYveWdRN3JNRDJUc09ZQT09?=
X-Exchange-RoutingPolicyChecked:
	GLtS9gf84UxUiUXaSPEU3bmrGutOKBY704PMbXdwC2blAqDi5A332qYFmheqbCnur+2Jsr0mjl22IaGEcAiTRushSsueGmowsutTLCTvq+8zoLUoLBK77VMZJoGioQQeKYdXPh++aIvff8+qAvBDesn8/BBlxehdsIUJi3aP+8SQM85WyuzTGLGwSt3Ayyx3O8Z3/EPwXRaLlxbaWBJzaEUDcsYxjwuFqp9xFE8GfCNcofH3Erse1Q1OXLsZgKJjGiV3p/NQMZGZOhqx6uN3WiRvTjJzf1xpvfK/Vhe37rKsGaEZBymAOG/K4uZg9Y0ZURGBu5IWDVtZt9fraQ16Bw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/xOe03oxq0ncfOSpQ++cyTlFKLQ3FELrrYU/7GVQh6IZeGXqjT8CeUI23x+ZvtwU+U86msFzb1mx/QJ/8+zjfUVXkiK2VHzHNLoFoUwicojuzHGr9ppXU+bfOO9HBAwLapkvpZ+o1Ptikdgg71BXEcf7yoYlMmyrk7zK9lCPQnvJg1GPGtjWsgRDJ26kXgvjhOZRrzMHe2BYd1m0zoywX7uBHV0NpkAvLtLPLmmKRc8lBywoRWaMwu40EfZlVwSnbw8hKulH3+B9wEwvgmBiJsp+btcpuaS5B4xocWxYZJpqhDiWMKmqZSiCK7uVNbWijU+qfHfq4+N4AjN0kVo/bH9gL7+UGHNidnNxQLpQpLWSXi99JntEQ2APa+Wr5pCtbQzq6jXqYoLA2yxntvhS2e6QhuevI3IvCIrvSYhlXUr2zOdjUDvm/W/4pGMGhYbBHmOrohgAcKoAtu5LEt+apNWjjyjV1eVp+svOD6BLHvPMDt5X3lreZySqY0UE+RQUyEoHmMwcYf+AVJI3fTp0uc2ZjEXTbTUVoKIYaJNcQ954rVZfgrYmleZIJKVne9pgSKvB5x5QHlIKCe2yuBHDWcZCbal4cjhrggPkrNYpAAqph+A3vreoE1/2Ckm5LMgVH39QavsxDwX160jetivn4w==
X-OriginatorOrg: llnl.gov
X-MS-Exchange-CrossTenant-Network-Message-Id: 64b962f8-d33d-4499-1e30-08df56e8319d
X-MS-Exchange-CrossTenant-AuthSource: SA1PR09MB11481.namprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:05:37.5895
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: a722dec9-ae4e-4ae3-9d75-fd66e2680a63
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PR09MB12617
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXydF1WBRthCzD
 +SsQ3ImBxDUesmcCsqfAcTo1tvv6vTjlUq3Nh8a7yHrUR5J1XxVH9A9QU9VhK/XI077c3uCMBRI
 6coyAOoZufQtIx5TMimeDsuJkqbyLBOndffbXj3bi1GoIoLK/TUH
X-Proofpoint-ORIG-GUID: 60hbjswminY0HdCtGoyNUSxfTkJz2GW1
X-Authority-Analysis: v=2.4 cv=ZbyIpcVA c=1 sm=1 tr=0 ts=6b1ae9f6 cx=c_pps
 a=vBMW1VrcvOhzwPW/zPnMHQ==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=Ul2ihcTNv6sA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=zvN32FZK4hqnROEWhWPN:22 a=97G6QYFp7rf_mNjIeFqL:22
 a=VwQbUJbxAAAA:8 a=0QafeX8dEaX0NvCQ6LkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 60hbjswminY0HdCtGoyNUSxfTkJz2GW1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MiBTYWx0ZWRfXwnFqRpHukVHP
 ybjycarAWD0W8RcCQ1VG1kOaJxkGnuZeNz9oQRkpxcEo5VGKbjz0w8P3WQRgn5o6+SN+sJAZHYm
 kUvbW6u/xeJO83Tjg9E478PvO51f/zYAjO3HIWVLu8ZldCwTRHipRxW8rBFLj77xCjkWaBscQD5
 PTsLLYJQAxa8TeZnKGzgMJMC0ezN5gG4t+YQNkJ4+QTX4fzMrwGf5rgbMFVLaz69AiwHZKyZMqn
 rIgay/Pd1+lcQA9l3jRDwsx9UZTHnhoph3JM2Q7pWvyCaj+Zxd9JsEdl/1b941bJ5zbG3rrWIUV
 /34gI79WWnEV3cdZm0yOwaPhqjbRYU6WT1rNIcOKiE3evAazYTDdG9p9J40TR+utPaWk2YVE76+
 hUHU66W0+h01OZ7EMBQ+esSCtj4kyrTDWUOAKUfwfpCH4oeIsssdI18V07IFDf8iW9ahetxDKRb
 PTZwbPD55dsXuXNsIAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 clxscore=1011
 priorityscore=1501 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100072

Add driver to control the NVMe slot LEDs on the Cray ClusterStor E1000.
The driver provides hotplug attention status callbacks for the 24 NVMe
slots on the E1000.  This allows users to access the E1000's locate and
fault LEDs via the normal /sys/bus/pci/slots/<slot>/attention sysfs
entries.  This driver uses IPMI to communicate with the E1000 controller
to toggle the LEDs.

Signed-off-by: Tony Hutter <hutter2@llnl.gov>
---
Changes in v9:
 - Use kzalloc_obj()

Changes in v8:
 - Remove unused variable in craye1k_get_attention_status().

Changes in v7:
 - Update sysfs-bus-pci text from feedback.
 - Add DMI dependency to Kconfig.
 - Refactor pciehp_core.c to remove CONFIG_HOTPLUG_PCI_PCIE_CRAY_E1000
   code blocks.
 - Move errno.h #include into correct alphabetical order.
 - Add comment describing the reasoning for the debugfs counters.
 - Move craye1k_init() call from pcie_hp_init() to init_slot().
 - Make craye1k mutex global rather than in craye1k->lock.  This enables
   handling of craye1k_[get|set]_attention_status() calls before the craye1k
   driver is initialized.
 - Do driver cleanup on craye1k_smi_gone().

Changes in v6:
 - Change some dev_info_ratelimited() calls to dev_info().
 - Don't call craye1k_init() if pcie_port_service_register() fails.
 - Fix stray indent in #define CRAYE1K_POST_CMD_WAIT_MS

Changes in v5:
 - Removed unnecessary ipmi_smi.h #include.
 - Added WARN_ON() to craye1k_do_message() to sanity check that craye1k->lock
   is held.
 - Added additional comments for when craye1k->lock should be held.

Changes in v4:
 - Fix typo in Kconfig: "is it" ->  "it is"
 - Rename some #defines to CRAYE1K_SUBCMD_*
 - Use IS_ERR() check in craye1k_debugfs_init()
 - Return -EIO instead of -EINVAL when LED value check fails

Changes in v3:
 - Add 'attention' values in Documentation/ABI/testing/sysfs-bus-pci.
 - Remove ACPI_PCI_SLOT dependency.
 - Cleanup craye1k_do_message() error checking.
 - Skip unneeded memcpy() on failure in __craye1k_do_command().
 - Merge craye1k_do_command_and_netfn() code into craye1k_do_command().
 - Make craye1k_is_primary() return boolean.
 - Return negative error code on failure in craye1k_set_primary().

Changes in v2:
 - Integrated E1000 code into the pciehp driver as an built-in
   extension rather than as a standalone module.
 - Moved debug tunables and counters to debugfs.
 - Removed forward declarations.
 - Kept the /sys/bus/pci/slots/<slot>/attention interface rather
   than using NPEM/_DSM or led_classdev as suggested.  The "attention"
   interface is more beneficial for our site, since it allows us to
   control the NVMe slot LEDs agnostically across different enclosure
   vendors and kernel versions using the same scripts.  It is also
   nice to use the same /sys/bus/pci/slots/<slot>/ sysfs directory for
   both slot LED toggling ("attention") and slot power control
   ("power").
---
 Documentation/ABI/testing/sysfs-bus-pci |  21 +
 MAINTAINERS                             |   5 +
 drivers/pci/hotplug/Kconfig             |  10 +
 drivers/pci/hotplug/Makefile            |   3 +
 drivers/pci/hotplug/pciehp.h            |  20 +
 drivers/pci/hotplug/pciehp_core.c       |  20 +-
 drivers/pci/hotplug/pciehp_craye1k.c    | 687 ++++++++++++++++++++++++
 7 files changed, 765 insertions(+), 1 deletion(-)
 create mode 100644 drivers/pci/hotplug/pciehp_craye1k.c

diff --git a/Documentation/ABI/testing/sysfs-bus-pci b/Documentation/ABI/testing/sysfs-bus-pci
index be9126e56894..0548aa4a8949 100644
--- a/Documentation/ABI/testing/sysfs-bus-pci
+++ b/Documentation/ABI/testing/sysfs-bus-pci
@@ -231,6 +231,27 @@ Description:
 		    - scXX contains the device subclass;
 		    - iXX contains the device class programming interface.
 
+What:		/sys/bus/pci/slots/.../attention
+Date:		February 2025
+Contact:	linux-pci@vger.kernel.org
+Description:
+		The attention attribute is used to read or write the attention
+		status for an enclosure slot.  This is often used to set the
+		slot LED value on a NVMe storage enclosure.
+
+		Common values:
+		0 = OFF
+		1 = ON
+		2 = blink
+
+		Using the Cray ClusterStor E1000 extensions:
+		0 = fault LED OFF, locate LED OFF
+		1 = fault LED ON,  locate LED OFF
+		2 = fault LED OFF, locate LED ON
+		3 = fault LED ON,  locate LED ON
+
+		Other values are no-op, OFF, or ON depending on the driver.
+
 What:		/sys/bus/pci/slots/.../module
 Date:		June 2009
 Contact:	linux-pci@vger.kernel.org
diff --git a/MAINTAINERS b/MAINTAINERS
index 222b7fc2c3aa..530e69f80ad9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -7104,6 +7104,11 @@ S:	Maintained
 F:	Documentation/filesystems/cramfs.rst
 F:	fs/cramfs/
 
+CRAY CLUSTERSTOR E1000 NVME SLOT LED DRIVER EXTENSIONS
+M:	Tony Hutter <hutter2@llnl.gov>
+S:	Maintained
+F:	drivers/pci/hotplug/pciehp_craye1k.c
+
 CRC LIBRARY
 M:	Eric Biggers <ebiggers@kernel.org>
 R:	Ard Biesheuvel <ardb@kernel.org>
diff --git a/drivers/pci/hotplug/Kconfig b/drivers/pci/hotplug/Kconfig
index 3207860b52e4..3cb84e5e13e9 100644
--- a/drivers/pci/hotplug/Kconfig
+++ b/drivers/pci/hotplug/Kconfig
@@ -183,4 +183,14 @@ config HOTPLUG_PCI_S390
 
 	  When in doubt, say Y.
 
+config HOTPLUG_PCI_PCIE_CRAY_E1000
+	bool "PCIe Hotplug extensions for Cray ClusterStor E1000"
+	depends on DMI && HOTPLUG_PCI_PCIE && IPMI_HANDLER=y
+	help
+	  Say Y here if you have a Cray ClusterStor E1000 and want to control
+	  your NVMe slot LEDs.  Without this driver it is not possible
+	  to control the fault and locate LEDs on the E1000's 24 NVMe slots.
+
+	  When in doubt, say N.
+
 endif # HOTPLUG_PCI
diff --git a/drivers/pci/hotplug/Makefile b/drivers/pci/hotplug/Makefile
index 40aaf31fe338..82a1f0592d0a 100644
--- a/drivers/pci/hotplug/Makefile
+++ b/drivers/pci/hotplug/Makefile
@@ -66,6 +66,9 @@ pciehp-objs		:=	pciehp_core.o	\
 				pciehp_ctrl.o	\
 				pciehp_pci.o	\
 				pciehp_hpc.o
+ifdef CONFIG_HOTPLUG_PCI_PCIE_CRAY_E1000
+pciehp-objs		+=	pciehp_craye1k.o
+endif
 
 shpchp-objs		:=	shpchp_core.o	\
 				shpchp_ctrl.o	\
diff --git a/drivers/pci/hotplug/pciehp.h b/drivers/pci/hotplug/pciehp.h
index debc79b0adfb..3a8173f3e159 100644
--- a/drivers/pci/hotplug/pciehp.h
+++ b/drivers/pci/hotplug/pciehp.h
@@ -199,6 +199,17 @@ int pciehp_get_raw_indicator_status(struct hotplug_slot *h_slot, u8 *status);
 
 int pciehp_slot_reset(struct pcie_device *dev);
 
+#ifdef CONFIG_HOTPLUG_PCI_PCIE_CRAY_E1000
+int craye1k_init(void);
+bool is_craye1k_board(void);
+int craye1k_get_attention_status(struct hotplug_slot *hotplug_slot, u8 *status);
+int craye1k_set_attention_status(struct hotplug_slot *hotplug_slot, u8 status);
+#else
+#define craye1k_init() (0)
+#define craye1k_get_attention_status NULL
+#define craye1k_set_attention_status NULL
+#endif
+
 static inline const char *slot_name(struct controller *ctrl)
 {
 	return hotplug_slot_name(&ctrl->hotplug_slot);
@@ -209,4 +220,13 @@ static inline struct controller *to_ctrl(struct hotplug_slot *hotplug_slot)
 	return container_of(hotplug_slot, struct controller, hotplug_slot);
 }
 
+static inline bool is_craye1k_slot(struct controller *ctrl)
+{
+#ifdef CONFIG_HOTPLUG_PCI_PCIE_CRAY_E1000
+	return (PSN(ctrl) >= 1 && PSN(ctrl) <= 24 && is_craye1k_board());
+#else
+	return false;
+#endif
+}
+
 #endif				/* _PCIEHP_H */
diff --git a/drivers/pci/hotplug/pciehp_core.c b/drivers/pci/hotplug/pciehp_core.c
index a25fbd995424..4e5d33cea353 100644
--- a/drivers/pci/hotplug/pciehp_core.c
+++ b/drivers/pci/hotplug/pciehp_core.c
@@ -72,6 +72,22 @@ static int init_slot(struct controller *ctrl)
 	} else if (ctrl->pcie->port->hotplug_user_indicators) {
 		ops->get_attention_status = pciehp_get_raw_indicator_status;
 		ops->set_attention_status = pciehp_set_raw_indicator_status;
+	} else if (is_craye1k_slot(ctrl)) {
+		/*
+		 * The Cray E1000 driver controls slots 1-24.  Initialize the
+		 * Cray E1000 driver when slot 1 is seen.
+		 */
+		if (PSN(ctrl) == 1) {
+			retval = craye1k_init();
+			if (retval) {
+				ctrl_err(ctrl,
+					 "Error loading Cray E1000 extensions");
+				kfree(ops);
+				return retval;
+			}
+		}
+		ops->get_attention_status = craye1k_get_attention_status;
+		ops->set_attention_status = craye1k_set_attention_status;
 	}
 
 	/* register this slot with the hotplug pci core */
@@ -377,8 +393,10 @@ int __init pcie_hp_init(void)
 
 	retval = pcie_port_service_register(&hpdriver_portdrv);
 	pr_debug("pcie_port_service_register = %d\n", retval);
-	if (retval)
+	if (retval) {
 		pr_debug("Failure to register service\n");
+		return retval;
+	}
 
 	return retval;
 }
diff --git a/drivers/pci/hotplug/pciehp_craye1k.c b/drivers/pci/hotplug/pciehp_craye1k.c
new file mode 100644
index 000000000000..88ea77d67f86
--- /dev/null
+++ b/drivers/pci/hotplug/pciehp_craye1k.c
@@ -0,0 +1,687 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Copyright 2022-2024 Lawrence Livermore National Security, LLC
+ */
+/*
+ * Cray ClusterStor E1000 hotplug slot LED driver extensions
+ *
+ * This driver controls the NVMe slot LEDs on the Cray ClusterStore E1000.
+ * It provides hotplug attention status callbacks for the 24 NVMe slots on
+ * the E1000.  This allows users to access the E1000's locate and fault
+ * LEDs via the normal /sys/bus/pci/slots/<slot>/attention sysfs entries.
+ * This driver uses IPMI to communicate with the E1000 controller to toggle
+ * the LEDs.
+ *
+ * This driver is based off of ibmpex.c
+ */
+
+#include <linux/debugfs.h>
+#include <linux/delay.h>
+#include <linux/dmi.h>
+#include <linux/errno.h>
+#include <linux/ipmi.h>
+#include <linux/module.h>
+#include <linux/pci.h>
+#include <linux/pci_hotplug.h>
+#include <linux/random.h>
+#include "pciehp.h"
+
+/* Cray E1000 commands */
+#define CRAYE1K_CMD_NETFN       0x3c
+#define CRAYE1K_CMD_PRIMARY     0x33
+#define CRAYE1K_CMD_FAULT_LED   0x39
+#define CRAYE1K_CMD_LOCATE_LED  0x22
+
+/* Subcommands */
+#define CRAYE1K_SUBCMD_GET_LED		0x0
+#define CRAYE1K_SUBCMD_SET_LED		0x1
+#define CRAYE1K_SUBCMD_SET_PRIMARY	0x1
+
+/*
+ * Milliseconds to wait after get/set LED command.  200ms value found though
+ * experimentation
+ */
+#define CRAYE1K_POST_CMD_WAIT_MS	200
+
+struct craye1k {
+	struct device *dev;   /* BMC device */
+	struct mutex lock;
+	struct completion read_complete;
+	struct ipmi_addr address;
+	struct ipmi_user *user;
+	int iface;
+
+	long tx_msg_id;
+	struct kernel_ipmi_msg tx_msg;
+	unsigned char tx_msg_data[IPMI_MAX_MSG_LENGTH];
+	unsigned char rx_msg_data[IPMI_MAX_MSG_LENGTH];
+	unsigned long rx_msg_len;
+	unsigned char rx_result;	/* IPMI completion code */
+
+	/* Parent dir for all our debugfs entries */
+	struct dentry *parent;
+
+	/* debugfs stats */
+	u64 check_primary;
+	u64 check_primary_failed;
+	u64 was_already_primary;
+	u64 was_not_already_primary;
+	u64 set_primary;
+	u64 set_initial_primary_failed;
+	u64 set_primary_failed;
+	u64 set_led_locate_failed;
+	u64 set_led_fault_failed;
+	u64 set_led_readback_failed;
+	u64 set_led_failed;
+	u64 get_led_failed;
+	u64 completion_timeout;
+	u64 wrong_msgid;
+	u64 request_failed;
+
+	/* debugfs configuration options */
+
+	/* Print info on spurious IPMI messages */
+	bool print_errors;
+
+	/* Retries for kernel IPMI layer */
+	u32 ipmi_retries;
+
+	/* Timeout in ms for IPMI (0 = use IPMI default_retry_ms) */
+	u32 ipmi_timeout_ms;
+
+	/* Timeout in ms to wait for E1000 message completion */
+	u32 completion_timeout_ms;
+};
+
+/*
+ * Make our craye1k a global so get/set_attention_status() can access it.
+ * This is safe since there's only one node controller on the board, and so it's
+ * impossible to instantiate more than one craye1k.
+ */
+static struct craye1k *craye1k_global;
+static DEFINE_MUTEX(craye1k_lock);
+
+/*
+ * The E1000 command timeout and retry values were found though experimentation
+ * by looking at the error counters.  Keep the counters around to troubleshoot
+ * any issues with our current timeout/retry values.
+ */
+static struct dentry *
+craye1k_debugfs_init(struct craye1k *craye1k)
+{
+	umode_t mode = 0644;
+	struct dentry *parent = debugfs_create_dir("pciehp_craye1k", NULL);
+
+	if (IS_ERR(parent))
+		return NULL;
+
+	debugfs_create_x64("check_primary", mode, parent,
+			   &craye1k->check_primary);
+	debugfs_create_x64("check_primary_failed", mode, parent,
+			   &craye1k->check_primary_failed);
+	debugfs_create_x64("was_already_primary", mode, parent,
+			   &craye1k->was_already_primary);
+	debugfs_create_x64("was_not_already_primary", mode, parent,
+			   &craye1k->was_not_already_primary);
+	debugfs_create_x64("set_primary", mode, parent,
+			   &craye1k->set_primary);
+	debugfs_create_x64("set_initial_primary_failed", mode, parent,
+			   &craye1k->set_initial_primary_failed);
+	debugfs_create_x64("set_primary_failed", mode, parent,
+			   &craye1k->set_primary_failed);
+	debugfs_create_x64("set_led_locate_failed", mode, parent,
+			   &craye1k->set_led_locate_failed);
+	debugfs_create_x64("set_led_fault_failed", mode, parent,
+			   &craye1k->set_led_fault_failed);
+	debugfs_create_x64("set_led_readback_failed", mode, parent,
+			   &craye1k->set_led_readback_failed);
+	debugfs_create_x64("set_led_failed", mode, parent,
+			   &craye1k->set_led_failed);
+	debugfs_create_x64("get_led_failed", mode, parent,
+			   &craye1k->get_led_failed);
+	debugfs_create_x64("completion_timeout", mode, parent,
+			   &craye1k->completion_timeout);
+	debugfs_create_x64("wrong_msgid", mode, parent,
+			   &craye1k->wrong_msgid);
+	debugfs_create_x64("request_failed", mode, parent,
+			   &craye1k->request_failed);
+
+	debugfs_create_x32("ipmi_retries", mode, parent,
+			   &craye1k->ipmi_retries);
+	debugfs_create_x32("ipmi_timeout_ms", mode, parent,
+			   &craye1k->ipmi_timeout_ms);
+	debugfs_create_x32("completion_timeout_ms", mode, parent,
+			   &craye1k->completion_timeout_ms);
+	debugfs_create_bool("print_errors", mode, parent,
+			    &craye1k->print_errors);
+
+	/* Return parent dir dentry */
+	return parent;
+}
+
+/*
+ * craye1k_msg_handler() - IPMI message response handler
+ */
+static void craye1k_msg_handler(struct ipmi_recv_msg *msg, void *user_msg_data)
+{
+	struct craye1k *craye1k = user_msg_data;
+
+	if (msg->msgid != craye1k->tx_msg_id) {
+		craye1k->wrong_msgid++;
+		if (craye1k->print_errors) {
+			dev_warn_ratelimited(craye1k->dev,
+					     "rx msgid %ld != %ld",
+					     msg->msgid, craye1k->tx_msg_id);
+		}
+		ipmi_free_recv_msg(msg);
+		return;
+	}
+
+	/* Set rx_result to the IPMI completion code */
+	if (msg->msg.data_len > 0)
+		craye1k->rx_result = msg->msg.data[0];
+	else
+		craye1k->rx_result = IPMI_UNKNOWN_ERR_COMPLETION_CODE;
+
+	if (msg->msg.data_len > 1) {
+		/* Exclude completion code from data bytes */
+		craye1k->rx_msg_len = msg->msg.data_len - 1;
+		memcpy(craye1k->rx_msg_data, msg->msg.data + 1,
+		       craye1k->rx_msg_len);
+	} else {
+		craye1k->rx_msg_len = 0;
+	}
+
+	ipmi_free_recv_msg(msg);
+
+	complete(&craye1k->read_complete);
+}
+
+static const struct ipmi_user_hndl craye1k_user_hndl = {
+	.ipmi_recv_hndl = craye1k_msg_handler
+};
+
+static void craye1k_new_smi(int iface, struct device *dev)
+{
+	int rc;
+	struct craye1k *craye1k;
+
+	craye1k = kzalloc_obj(*craye1k);
+	if (!craye1k)
+		return;
+
+	craye1k->address.addr_type = IPMI_SYSTEM_INTERFACE_ADDR_TYPE;
+	craye1k->address.channel = IPMI_BMC_CHANNEL;
+	craye1k->iface = iface;
+	craye1k->dev = dev;
+	craye1k->tx_msg.data = craye1k->tx_msg_data;
+	craye1k->ipmi_retries = 4;
+	craye1k->ipmi_timeout_ms = 500;
+	craye1k->completion_timeout_ms = 300;
+
+	init_completion(&craye1k->read_complete);
+
+	dev_set_drvdata(dev, craye1k);
+
+	rc = ipmi_create_user(craye1k->iface, &craye1k_user_hndl, craye1k,
+			      &craye1k->user);
+	if (rc < 0) {
+		dev_err(dev, "Unable to register IPMI user, iface %d\n",
+			craye1k->iface);
+		kfree(craye1k);
+		dev_set_drvdata(dev, NULL);
+		return;
+	}
+
+	mutex_lock(&craye1k_lock);
+
+	/* There's only one node controller so driver data should not be set */
+	WARN_ON(craye1k_global);
+
+	craye1k_global = craye1k;
+	craye1k->parent = craye1k_debugfs_init(craye1k);
+	mutex_unlock(&craye1k_lock);
+	if (!craye1k->parent)
+		dev_warn(dev, "Cannot create debugfs");
+
+	dev_info(dev, "Cray ClusterStor E1000 slot LEDs registered");
+}
+
+static void craye1k_smi_gone(int iface)
+{
+	pr_warn("craye1k: Got unexpected smi_gone, iface=%d", iface);
+
+	mutex_lock(&craye1k_lock);
+	if (craye1k_global) {
+		debugfs_remove_recursive(craye1k_global->parent);
+		kfree(craye1k_global);
+		craye1k_global = NULL;
+	}
+	mutex_unlock(&craye1k_lock);
+}
+
+static struct ipmi_smi_watcher craye1k_smi_watcher = {
+	.owner = THIS_MODULE,
+	.new_smi = craye1k_new_smi,
+	.smi_gone = craye1k_smi_gone
+};
+
+/*
+ * craye1k_send_message() - Send the message already setup in 'craye1k'
+ *
+ * Context: craye1k_lock is already held.
+ * Return: 0 on success, non-zero on error.
+ */
+static int craye1k_send_message(struct craye1k *craye1k)
+{
+	int rc;
+
+	rc = ipmi_validate_addr(&craye1k->address, sizeof(craye1k->address));
+	if (rc) {
+		dev_err_ratelimited(craye1k->dev, "ipmi_validate_addr() = %d\n",
+				    rc);
+		return rc;
+	}
+
+	craye1k->tx_msg_id++;
+
+	rc = ipmi_request_settime(craye1k->user, &craye1k->address,
+				  craye1k->tx_msg_id, &craye1k->tx_msg, craye1k,
+				  0, craye1k->ipmi_retries,
+				  craye1k->ipmi_timeout_ms);
+
+	if (rc) {
+		craye1k->request_failed++;
+		return rc;
+	}
+
+	return 0;
+}
+
+/*
+ * craye1k_do_message() - Send the message in 'craye1k' and wait for a response
+ *
+ * Context: craye1k_lock is already held.
+ * Return: 0 on success, non-zero on error.
+ */
+static int craye1k_do_message(struct craye1k *craye1k)
+{
+	int rc;
+	struct completion *read_complete = &craye1k->read_complete;
+	unsigned long tout = msecs_to_jiffies(craye1k->completion_timeout_ms);
+
+	WARN_ON(!mutex_is_locked(&craye1k_lock));
+
+	rc = craye1k_send_message(craye1k);
+	if (rc)
+		return rc;
+
+	rc = wait_for_completion_killable_timeout(read_complete, tout);
+	if (rc == 0) {
+		/* timed out */
+		craye1k->completion_timeout++;
+		return -ETIME;
+	}
+
+	return 0;
+}
+
+/*
+ * __craye1k_do_command() - Do an IPMI command
+ *
+ * Send a command with optional data bytes, and read back response bytes.
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: 0 on success, non-zero on error.
+ */
+static int __craye1k_do_command(struct craye1k *craye1k, u8 netfn, u8 cmd,
+				u8 *send_data, u8 send_data_len, u8 *recv_data,
+				u8 recv_data_len)
+{
+	int rc;
+
+	craye1k->tx_msg.netfn = netfn;
+	craye1k->tx_msg.cmd = cmd;
+
+	if (send_data) {
+		memcpy(&craye1k->tx_msg_data[0], send_data, send_data_len);
+		craye1k->tx_msg.data_len = send_data_len;
+	} else {
+		craye1k->tx_msg_data[0] = 0;
+		craye1k->tx_msg.data_len = 0;
+	}
+
+	rc = craye1k_do_message(craye1k);
+	if (rc == 0)
+		memcpy(recv_data, craye1k->rx_msg_data, recv_data_len);
+
+	return rc;
+}
+
+/*
+ * craye1k_do_command() - Do a Cray E1000 specific IPMI command.
+ * @cmd: Cray E1000 specific command
+ * @send_data:  Data to send after the command
+ * @send_data_len: Data length
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: the last byte from the response or 0 if response had no response
+ * data bytes, else -1 on error.
+ */
+static int craye1k_do_command(struct craye1k *craye1k, u8 cmd, u8 *send_data,
+			      u8 send_data_len)
+{
+	int rc;
+
+	rc = __craye1k_do_command(craye1k, CRAYE1K_CMD_NETFN, cmd, send_data,
+				  send_data_len, NULL, 0);
+	if (rc != 0) {
+		/* Error attempting command */
+		return -1;
+	}
+
+	if (craye1k->tx_msg.data_len == 0)
+		return 0;
+
+	/* Return last received byte value */
+	return craye1k->rx_msg_data[craye1k->rx_msg_len - 1];
+}
+
+/*
+ * __craye1k_set_primary() - Tell the BMC we want to be the primary server
+ *
+ * An E1000 board has two physical servers on it.  In order to set a slot
+ * NVMe LED, this server needs to first tell the BMC that it's the primary
+ * server.
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: 0 on success, non-zero on error.
+ */
+static int __craye1k_set_primary(struct craye1k *craye1k)
+{
+	u8 bytes[2] = {CRAYE1K_SUBCMD_SET_PRIMARY, 1};	/* set primary to 1 */
+
+	craye1k->set_primary++;
+	return craye1k_do_command(craye1k, CRAYE1K_CMD_PRIMARY, bytes, 2);
+}
+
+/*
+ * craye1k_is_primary() - Are we the primary server?
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: true if we are the primary server, false otherwise.
+ */
+static bool craye1k_is_primary(struct craye1k *craye1k)
+{
+	u8 byte = 0;
+	int rc;
+
+	/* Response byte is 0x1 on success */
+	rc = craye1k_do_command(craye1k, CRAYE1K_CMD_PRIMARY, &byte, 1);
+	craye1k->check_primary++;
+	if (rc == 0x1)
+		return true;   /* success */
+
+	craye1k->check_primary_failed++;
+	return false;   /* We are not the primary server node */
+}
+
+/*
+ * craye1k_set_primary() - Attempt to set ourselves as the primary server
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: 0 on success, -1 otherwise.
+ */
+static int craye1k_set_primary(struct craye1k *craye1k)
+{
+	int tries = 10;
+
+	if (craye1k_is_primary(craye1k)) {
+		craye1k->was_already_primary++;
+		return 0;
+	}
+	craye1k->was_not_already_primary++;
+
+	/* delay found through experimentation */
+	msleep(300);
+
+	if (__craye1k_set_primary(craye1k) != 0) {
+		craye1k->set_initial_primary_failed++;
+		return -1;	/* error */
+	}
+
+	/*
+	 * It can take 2 to 3 seconds after setting primary for the controller
+	 * to report that it is the primary.
+	 */
+	while (tries--) {
+		msleep(500);
+		if (craye1k_is_primary(craye1k))
+			break;
+	}
+
+	if (tries == 0) {
+		craye1k->set_primary_failed++;
+		return -1;	/* never reported that it's primary */
+	}
+
+	/* Wait for primary switch to finish */
+	msleep(1500);
+
+	return 0;
+}
+
+/*
+ * craye1k_get_slot_led() - Get slot LED value
+ * @slot: Slot number (1-24)
+ * @is_locate_led: 0 = get fault LED value, 1 = get locate LED value
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: slot value on success, -1 on failure.
+ */
+static int craye1k_get_slot_led(struct craye1k *craye1k, unsigned char slot,
+				bool is_locate_led)
+{
+	u8 bytes[2];
+	u8 cmd;
+
+	bytes[0] = CRAYE1K_SUBCMD_GET_LED;
+	bytes[1] = slot;
+
+	cmd = is_locate_led ? CRAYE1K_CMD_LOCATE_LED : CRAYE1K_CMD_FAULT_LED;
+
+	return craye1k_do_command(craye1k, cmd, bytes, 2);
+}
+
+/*
+ * craye1k_set_slot_led() - Attempt to set the locate/fault LED to a value
+ * @slot: Slot number (1-24)
+ * @is_locate_led: 0 = use fault LED, 1 = use locate LED
+ * @value: Value to set (0 or 1)
+ *
+ * Check the LED value after calling this function to ensure it has been set
+ * properly.
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: 0 on success, non-zero on failure.
+ */
+static int craye1k_set_slot_led(struct craye1k *craye1k, unsigned char slot,
+				unsigned char is_locate_led,
+				unsigned char value)
+{
+	u8 bytes[3];
+	u8 cmd;
+
+	bytes[0] = CRAYE1K_SUBCMD_SET_LED;
+	bytes[1] = slot;
+	bytes[2] = value;
+
+	cmd = is_locate_led ? CRAYE1K_CMD_LOCATE_LED : CRAYE1K_CMD_FAULT_LED;
+
+	return craye1k_do_command(craye1k, cmd, bytes, 3);
+}
+
+/*
+ * __craye1k_get_attention_status() - Get LED value
+ *
+ * Context: craye1k_lock is already held.
+ * Returns: 0 on success, -EIO on failure.
+ */
+static int __craye1k_get_attention_status(struct hotplug_slot *hotplug_slot,
+					  u8 *status, bool set_primary)
+{
+	unsigned char slot;
+	int locate, fault;
+	struct craye1k *craye1k;
+
+	craye1k = craye1k_global;
+	slot = PSN(to_ctrl(hotplug_slot));
+
+	if (set_primary) {
+		if (craye1k_set_primary(craye1k) != 0) {
+			craye1k->get_led_failed++;
+			return -EIO;
+		}
+	}
+
+	locate = craye1k_get_slot_led(craye1k, slot, true);
+	if (locate == -1) {
+		craye1k->get_led_failed++;
+		return -EIO;
+	}
+	msleep(CRAYE1K_POST_CMD_WAIT_MS);
+
+	fault = craye1k_get_slot_led(craye1k, slot, false);
+	if (fault == -1) {
+		craye1k->get_led_failed++;
+		return -EIO;
+	}
+	msleep(CRAYE1K_POST_CMD_WAIT_MS);
+
+	*status = locate << 1 | fault;
+
+	return 0;
+}
+
+int craye1k_get_attention_status(struct hotplug_slot *hotplug_slot,
+				 u8 *status)
+{
+	int rc;
+
+	if (mutex_lock_interruptible(&craye1k_lock) != 0)
+		return -EINTR;
+
+	if (!craye1k_global) {
+		/* Driver isn't initialized yet */
+		mutex_unlock(&craye1k_lock);
+		return -EOPNOTSUPP;
+	}
+
+	rc =  __craye1k_get_attention_status(hotplug_slot, status, true);
+
+	mutex_unlock(&craye1k_lock);
+	return rc;
+}
+
+int craye1k_set_attention_status(struct hotplug_slot *hotplug_slot,
+				 u8 status)
+{
+	unsigned char slot;
+	int tries = 4;
+	int rc;
+	u8 new_status;
+	struct craye1k *craye1k;
+	bool locate, fault;
+
+	if (mutex_lock_interruptible(&craye1k_lock) != 0)
+		return -EINTR;
+
+	if (!craye1k_global) {
+		/* Driver isn't initialized yet */
+		mutex_unlock(&craye1k_lock);
+		return -EOPNOTSUPP;
+	}
+
+	craye1k = craye1k_global;
+
+	slot = PSN(to_ctrl(hotplug_slot));
+
+	/* Retry to ensure all LEDs are set */
+	while (tries--) {
+		/*
+		 * The node must first set itself to be the primary node before
+		 * setting the slot LEDs (each board has two nodes, or
+		 * "servers" as they're called by the manufacturer).  This can
+		 * lead to contention if both nodes are trying to set the LEDs
+		 * at the same time.
+		 */
+		rc = craye1k_set_primary(craye1k);
+		if (rc != 0) {
+			/* Could not set as primary node.  Just retry again. */
+			continue;
+		}
+
+		/* Write value twice to increase success rate */
+		locate = (status & 0x2) >> 1;
+		craye1k_set_slot_led(craye1k, slot, 1, locate);
+		if (craye1k_set_slot_led(craye1k, slot, 1, locate) != 0) {
+			craye1k->set_led_locate_failed++;
+			continue;	/* fail, retry */
+		}
+
+		msleep(CRAYE1K_POST_CMD_WAIT_MS);
+
+		fault = status & 0x1;
+		craye1k_set_slot_led(craye1k, slot, 0, fault);
+		if (craye1k_set_slot_led(craye1k, slot, 0, fault) != 0) {
+			craye1k->set_led_fault_failed++;
+			continue;	/* fail, retry */
+		}
+
+		msleep(CRAYE1K_POST_CMD_WAIT_MS);
+
+		rc = __craye1k_get_attention_status(hotplug_slot, &new_status,
+						    false);
+
+		msleep(CRAYE1K_POST_CMD_WAIT_MS);
+
+		if (rc == 0 && new_status == status)
+			break;	/* success */
+
+		craye1k->set_led_readback_failed++;
+
+		/*
+		 * At this point we weren't successful in setting the LED and
+		 * need to try again.
+		 *
+		 * Do a random back-off to reduce contention with other server
+		 * node in the unlikely case that both server nodes are trying to
+		 * trying to set a LED at the same time.
+		 *
+		 * The 500ms minimum in the back-off reduced the chance of this
+		 * whole retry loop failing from 1 in 700 to none in 10000.
+		 */
+		msleep(500 + (get_random_long() % 500));
+	}
+	mutex_unlock(&craye1k_lock);
+	if (tries == 0) {
+		craye1k->set_led_failed++;
+		return -EIO;
+	}
+
+	return 0;
+}
+
+bool is_craye1k_board(void)
+{
+	return dmi_match(DMI_PRODUCT_NAME, "VSSEP1EC");
+}
+
+int craye1k_init(void)
+{
+	return ipmi_smi_watcher_register(&craye1k_smi_watcher);
+}
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Tony Hutter <hutter2@llnl.gov>");
+MODULE_DESCRIPTION("Cray E1000 NVMe Slot LED driver");
-- 
2.43.7
