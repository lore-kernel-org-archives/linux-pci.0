Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439938;
	b=mNp/7O2O+lZDJhkicgZZp1PxJUTDFQHzyQbnAObw3YUc4CmOWUXHusALzjyJd9/fKbjj
	 clXJ0UDbx1b3jKlNXeuH1Srmw73YaQd1CmV1F4JnOqWMYKSxlZXniJxMybCnOOWOoZXNZ
	 6MI/zOrRjKZduyCOTB1SN/yiqO9wlVKSWpvLF8dMukgLSgHo7los4W9nInIvri0H8aGBk
	 TYbwYJrdq2u9N6/ZaX3of+r+PgxpgThYWLuyUpLoBmMZzqt3AF1THZVfv+LffgHibHxkn
	 pu0YUc7lhwUOVkxiG2yzl2B810NLgHdMcTKZ5OzM08IBw99ZRfZo0aF3WpBvK0lmckg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439938;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CG+/sSirPEqRm0BEFYdi1ZAU5CmDQNolYhrG2MMICJ8=;
	b=MeFTZxlqeFN2AeleWn6xwuAGKGntCLbJI3CTcGF93rUPdCIkHmrVEPG08TEdbCeBCZgS
	 Hu4cGeiY5B0cH0Z8Irl0JQ5WNtD/hhlOFiEpvAnIA0XQ9QmXEmC8IKM1Liu9jnRs6yzgp
	 Yl86SUhYbuzhAgUl40EgYTs5d5aB0Bqhf5FCN6dXtZQJMqzbtWceraBN6HjSyO20lTGHr
	 3AMZX2ysMfiC1/pgnB5ZvWstyRIjvLjp8AU4lwwlajafdLN6UK19lxkPlF3Giaay4kbU5
	 rdrz+2Q4F7lAw9JI9ilWPAWMG4Q+3PzSN1QtnWWm2bSfi3wPINjCbxwcPy/ce7hYv5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FPKUWvjM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.37
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010037.outbound.protection.outlook.com [52.101.84.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096DB606A683;
	Mon, 28 Dec 2026 06:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096DB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=FPKUWvjM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UgO8/1W20wFqkSdxPI5oIdbJdT0CLCVm4nWoCz2kK9gtWPjCWclauKp8ppenLfpAmDF31RUgrdoq6rEowx7VnI+SiMkFy2uNIUEECCCW8nli4YV+ZAkiHLjqUL4WqY7mLk5Lv47QL7oF5K7yyjYWdr45zreMiBjNxXXLsNm8wN9M8gI3k6/B+xBFce0JZLqpA2k1BM87K7YN5fCpdEVMBIaiFFC14FUsBo7neSNoZkQDRt5nd4K733OwcgGUiZiX0YO9kqxP9j8fkmd+q7RHFUT/KNHWr3dh7pgVGzm14LE+EhhsEmr4djnOJNs4Ca33mkrN/GZBxJwPN7ls15K2Jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CG+/sSirPEqRm0BEFYdi1ZAU5CmDQNolYhrG2MMICJ8=;
 b=uCQXvyAF6QBNeL+Oe9iiMK36uBJeEYYuJexJ+/xPfkLeGJJ90MegoG8RDb4+Zh+/n+5ud6NkpPSy8dnVi6xcCmrPD/NjwCpoiKZMqxjZbG4dmaGrkTraAZkTt+UsmSlvtntgOsXWFu4N8N33HFrbm6AS0MectGLTd3ii+wLQJFcZ4FOq2Mt0zEb+2oKSenGXbcPLbugbP93WJOLc7mwC0XHfp9KMSngA+j0OXxUIfScHYkPr5kmQMK710nO5jCNM0DsXf79O71ixkkjGQj/dgA9UtRh135nC7tanz2F2viF+dRZN0QdMsl4gpGEQpi0EXGZhZB+PEs6IGJ4Dm3wgKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CG+/sSirPEqRm0BEFYdi1ZAU5CmDQNolYhrG2MMICJ8=;
 b=FPKUWvjMaD+PP9X4ATypgsvtf3jN7h/DsjvRFTqSJSrm+XHIphZ3PCCMs800C/EL78btJxxyV9FFzTtBILfjNueXblRGAuB1UCB7/A+wQDyftuunA/uo/Y1fc5d5PAzUOVV+6Rb8MD0Utup0AlWlh3sTTAjxcPzRd7kVab9FuB/sO1YoYKtU8XflN4AvZUjx0gs6H6EiSizEYJBqDG1KzdMRr22dbpwCdv6YxrNqJxIZIh6mELFs1oodGHG+Cwa3ws2VFTvXDlXcClNcHPjAo5maYVTKu+NHgO41bUnv4MUFQShRk5J4lvHUnk5Rm4vgzEvq9qgvo4H4byC7CWqnRQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by MI3PR04MB12439.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 06:38:55 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:38:54 +0000
From: hongxing.zhu@oss.nxp.com
To: frank.li@nxp.com,
	l.stach@pengutronix.de,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Richard Zhu <hongxing.zhu@nxp.com>
Subject: [PATCH v4 1/2] PCI: imx6: Make enable_ref_clk() a void API
Date: Mon, 28 Dec 2026 14:42:10 +0800
Message-Id: <20261228064211.1087073-2-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
References: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR06CA0242.apcprd06.prod.outlook.com
 (2603:1096:4:c8::11) To PAXPR04MB8096.eurprd04.prod.outlook.com
 (2603:10a6:102:1c7::19)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|MI3PR04MB12439:EE_
X-MS-PublicTrafficType: Email
client-request-id: 88824900-3bfe-4cd2-8813-01e92aef462d
request-id: 726135ff-18c4-4835-9fa5-08df64ad3e38
X-MS-Office365-Filtering-Correlation-Id: 726135ff-18c4-4835-9fa5-08df64ad3e38
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|7416014|376014|261223233116899003|22082099003|18002099003|921020|10067099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261009221227099003|261026140227099003|261102123227099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	FDJ2EPzXkv3f/y26sch0lW5ewOvdewGY3H0gVff8clobJytxwDbCY2dcJCOsvZCPkMhZ9iRCGkaz8dLih9hoXhEPY1YUHNwiJ/Gyhm2KPX8nAWg/c4mi0tveIc9cFV+DnblLdlhKYJIG8xfmWcVY5mS1N2tezXWDaTlXuRB5Nng7pePSDgT3vSC80Go2XQFZGcgvoQfUNNQUn/82ETb+i6k1hx5M7KaY8p5pd75sdfgmQkJRUZAIjtIyWcGeMN1f6XYb+maYgsNZLux27maP/ervOGOgne4QSn27o6xzAzrZnIHkww12t8+zIVpzfcfz0bOQO3+1TS/vsS1Nm9IDthzloq5OjPO1Tx/yoORBKteSvm7DigUAyXlbjnaffvRVoGLqqX+SM2uVE6oC1SfrL4fT9dfPa2D/V++ycwF1CCSOMc/ScgGL3lihuICOoNFYHQSC1EtkK5tOMlp3S1MHPfpvRAXx+OrcNB4cMak251qDocqudw6xV3V90GDSSviCa9K5EucBJ6UR0QxDalGi7zmIhCeQnydehp4adiLYibI1wvBIoqciMPZw1OC90mZ+fPD6oJjJFvF4Nj0WUOLT72yaEUMOMJocmFPJDqoq5Gns9hZfFboDvmuvL84pPig628C6GNBNNKfSmfTZXMh8hMd22lTPITrp/J3KUMQAJDFxoEuYVi8Yz46HBVgMqp5fE5e9lNv+x1nBlk45m3apFw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(921020)(10067099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261009221227099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c1hZNHVoSjVRdHBVN21pLzlnZXQ0WDBYdkRhS1ZjMFVidmRWSER2b2Y1ZjZh?=
 =?utf-8?B?TGZXd0Iva29wdzduZDRBSk8vbkFtZll5UkZOMld0UXpqeFVZVS9ZUUo4ZUww?=
 =?utf-8?B?T2JabUhHMEdMRTJONHovNFUrWnIrK1pOcXJoYzYrU3ZBd2Q0aFlNNDVFYkNm?=
 =?utf-8?B?T3RTU3NmVnVJaXQ0bW9pV0gwRFJNMHBCM1ZnWFVHNHdrMzdDVnJLZkpBVkdt?=
 =?utf-8?B?d3EvOVQwQU5tSTllWmVHdWpSY1B0STdGOFFjbVRLNFNWcnhGT1lTWGZDQmZP?=
 =?utf-8?B?RGVFMkFrR0hPZ0pvdWxpREY0a3UxdlI5Ym9DazhqZkRWcThqb1VtYnZNdjl3?=
 =?utf-8?B?emxSVHJ4MFFiMkxnZUlyRVQ5empRa216Sy91dTZvQzlQVFExMVFKM05JTUs3?=
 =?utf-8?B?TGo4LzJic0lTODFuWDByTXZVTysrUW5ZUGVFRDFhZUJlU0xrelJOQkQzN29P?=
 =?utf-8?B?bXpFVmVWNkRncDFWSnJQZHl1ajg0Sk5PVldtSGxEZGgyM1I3V1JtQWVlUFN3?=
 =?utf-8?B?TlVEaHl5VFhsZDBDaWJyWGRyL0hLSFhvN1hNUE93YWduV2tBODQxdVpUdlAy?=
 =?utf-8?B?ckRCSTI1b0tkOTFYbHFwWHJCMXJFdVluVnRlay9IMGxSOU5WVE82TGhVRkFE?=
 =?utf-8?B?Y0tQcDdVSlRtdUw5eVlDZGJlNWdhZmpWaHhVSXYzbGg4ZjJkQ2FHRW1MVFB2?=
 =?utf-8?B?SG1wN09tWjZtOE9PUDkzT1B4ak93NWV1dExoNElnemhxeElwdmpmMDk3RU1n?=
 =?utf-8?B?RzVOc0F1MjVsOWJ0ZGVDKyt6cGVnMkdCVXJIbUJlNUN1Y2NvRkswWFJoay9t?=
 =?utf-8?B?bEtKcmZBWVZ4bnVQVENSamp6M1VBb1RvZXcwL1B1cms3NEEzaXdWb2V3dnVr?=
 =?utf-8?B?SWJUSzVZR2Z5ZEJVcFNqQkRnMHh5NFJEWTducDJkdk1iVUxaYkhqTHJ2a29s?=
 =?utf-8?B?dVBYNFhrV0xZMTAxeDlMM2k4UVNEWGZQTUs2TDVIdmZsQVdzRmF0S2Zvc0E5?=
 =?utf-8?B?NWoxYXVtS2QrNFcvcVkyeGdTU0FYakVRaWQ3czg3bnl3aWpGeTAwbDdDUHRP?=
 =?utf-8?B?eHJwZ3lwZno3NTAwU0tzWUxQakJCUzZPTjRLS3ZvL0YzcE9MbU96YjkzcmIy?=
 =?utf-8?B?ak05RzlaZ2ZKT2pTeFppY0l3S29mWDB4bU0wUDU3dEhaMGtJN0EwbDErdkpB?=
 =?utf-8?B?bFFrUWZSK09MOXk4aTVtaDFqcWRzdzBNaUtQT1BFTVpMOG5maHEzL3llQ1gw?=
 =?utf-8?B?dzR1Nnp6cWtVbTMyYks2S0lPclorc2g3eGdWT1VwUnpPZlNJWm52cnZ0ZGYr?=
 =?utf-8?B?VmxjMjZhcEFTTzVjZ0xkdUpUaVZWRm0xalpCSlBDY0lXMDRpclZSOEJIRjFx?=
 =?utf-8?B?czUzNkhKbTN5R3JyRFh6UGVpdSsyYlM5K05RcTNuOTJkcnZvTW1SVEo2eEFs?=
 =?utf-8?B?ZG5FbjlsSXdFSDZOZUt0aWF3YUtKamZnSE55SDVZQmw1ZTFHVmNFcGhVRWdV?=
 =?utf-8?B?czlXVERDQ09sTUNEUHVYZjMxOHEyc1JXT1J0dGlET3NDVE5ETmZFeFdIbmNS?=
 =?utf-8?B?WkRhbnVhTHZZYUM5bjNUNFBGWDNUUlpuaW5obE9zTllXd2c1MEpQaUI4VmN5?=
 =?utf-8?B?bU9ndVZjN01TNFptb25DMy8raUFJRFBvUUxBa1pQRks5cXdKandMeVd0UTZ1?=
 =?utf-8?B?TUg4WXJBRDhzVVNxN2N6VEg0MGFmWWFsWVMxb1BMU1lXTGU4OCtVZ2hLMGRU?=
 =?utf-8?B?T1hVa05RSEFGYjdVNWRHZHpzV2VCdjFxejVVK2RVYmdyMWwrdHJFVUlRUFJG?=
 =?utf-8?B?OWVUTEEwYSt5Wm9QTHVEUFRjaUZWVTdsaExldk1vQkZsMkxuN0Fhei9ISzFi?=
 =?utf-8?B?U2w5RnAzUmxnUDl2SFBOakVrbkxCeW1TdkY0RVllN2YzdSt5cENoa0pVTERa?=
 =?utf-8?B?bXNDOU5MNlF3WXBpVkNVODZSUkNDUTQrRkEyMkpSaXF6ekVNZmV1RjEwR0pl?=
 =?utf-8?B?L2RkUmJad211MHJvNk8vWEN1TW5BY2FBbUtESk1QZnN4RDNQOUdaYy9VV3Vk?=
 =?utf-8?B?dmw1QUhjRUhXcnVVNUR3alR2YndkN014OElXTVB1d3E4dTRpNFRvcVBDTm1Z?=
 =?utf-8?B?UjI5c0w1L0xlUkFRNC9JbFFOdVlQcVk0a1FIVmE2WmIrTCtQUnNEaENaRUJs?=
 =?utf-8?B?bnRaZiswVVhsTW5vUkNIQVBGRDRwbFMrSTJhNjd2eFNyN3pLTnV4NVVYWWRP?=
 =?utf-8?B?N1pVTmdKa0R3VWgzYlRYeW96Mm43L2YzUTdLVENlRlBzU3RFV3UrdkhjdGY4?=
 =?utf-8?B?T3ZUUlZlRWZVMFVJVDhJQVpvZzZJM3lveXhZTTZkNWQvV0R3RGxCblp5ZFh3?=
 =?utf-8?Q?Pn7GWpn3lOTXRtaD0AHcbuDG61e/RBSYZ2A8i?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 726135ff-18c4-4835-9fa5-08df64ad3e38
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:38:54.8699
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v/SnKqYkPrvZz2UmvpK1wco1M1tg4QldHX21IxF0MUjLi74SLYGQYTfmnsX5RpZYxABm+VQuazEe42xJghSEpI7R2FcpGZeKGSguaK5eWXdl1/bnvq1Z56EwRLOO/iI4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MI3PR04MB12439

From: Richard Zhu <hongxing.zhu@nxp.com>

'enable_ref_clk()' only programs a register; It cannot fail, yet the
driver treated it as a fallible function. Keeping it as 'int' forced
unnecessary error‑handling boilerplate ('goto err_ref_clk', 'dev_err'),
duplicated code, and made the control flow harder to read. Converting it
to 'void' clarifies the API contract and reduces code size without
affection runtime behaviour.

Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
---
 drivers/pci/controller/dwc/pci-imx6.c | 34 +++++++--------------------
 1 file changed, 8 insertions(+), 26 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 3917e11dc632f..463e8cf6c6bbb 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -154,7 +154,7 @@ struct imx_pcie_drvdata {
 	const struct pci_epc_features *epc_features;
 	int (*select_ref_clk_src)(struct imx_pcie *pcie);
 	int (*init_phy)(struct imx_pcie *pcie);
-	int (*enable_ref_clk)(struct imx_pcie *pcie, bool enable);
+	void (*enable_ref_clk)(struct imx_pcie *pcie, bool enable);
 	int (*core_reset)(struct imx_pcie *pcie, bool assert);
 	int (*wait_pll_lock)(struct imx_pcie *pcie);
 	void (*clr_clkreq_override)(struct imx_pcie *pcie);
@@ -745,12 +745,10 @@ static int imx_pcie_attach_pd(struct device *dev)
 	return 0;
 }
 
-static int imx6q_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
+static void imx6q_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 {
 	regmap_assign_bits(imx_pcie->iomuxc_gpr, IOMUXC_GPR1,
 			   IMX6Q_GPR1_PCIE_REF_CLK_EN, enable);
-
-	return 0;
 }
 
 static void imx8mm_pcie_clkreq_override(struct imx_pcie *imx_pcie, bool enable)
@@ -765,18 +763,16 @@ static void imx8mm_pcie_clkreq_override(struct imx_pcie *imx_pcie, bool enable)
 			   enable ? IMX8MQ_GPR_PCIE_CLK_REQ_OVERRIDE_EN : 0);
 }
 
-static int imx8mm_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
+static void imx8mm_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 {
 	imx8mm_pcie_clkreq_override(imx_pcie, enable);
-	return 0;
 }
 
-static int imx7d_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
+static void imx7d_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 {
 	regmap_update_bits(imx_pcie->iomuxc_gpr, IOMUXC_GPR12,
 			   IMX7D_GPR12_PCIE_PHY_REFCLK_SEL,
 			   enable ? 0 : IMX7D_GPR12_PCIE_PHY_REFCLK_SEL);
-	return 0;
 }
 
 static void imx95_pcie_clkreq_override(struct imx_pcie *imx_pcie, bool enable)
@@ -789,7 +785,7 @@ static void imx95_pcie_clkreq_override(struct imx_pcie *imx_pcie, bool enable)
 			   enable ? IMX95_PCIE_CLKREQ_OVERRIDE_VAL : 0);
 }
 
-static int imx95_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
+static void imx95_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 {
 	bool ext = imx_pcie->enable_ext_refclk;
 
@@ -813,8 +809,6 @@ static int imx95_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 	regmap_update_bits(imx_pcie->iomuxc_gpr, IMX95_PCIE_SS_RW_REG_0,
 			   IMX95_PCIE_REF_CLKEN,
 			   ext || !enable ? 0 : IMX95_PCIE_REF_CLKEN);
-
-	return 0;
 }
 
 static void imx8mm_pcie_clr_clkreq_override(struct imx_pcie *imx_pcie)
@@ -837,22 +831,12 @@ static int imx_pcie_clk_enable(struct imx_pcie *imx_pcie)
 	if (ret)
 		return ret;
 
-	if (imx_pcie->drvdata->enable_ref_clk) {
-		ret = imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
-		if (ret) {
-			dev_err(dev, "Failed to enable PCIe REFCLK\n");
-			goto err_ref_clk;
-		}
-	}
+	if (imx_pcie->drvdata->enable_ref_clk)
+		imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
 
 	/* allow the clocks to stabilize */
 	usleep_range(200, 500);
 	return 0;
-
-err_ref_clk:
-	clk_bulk_disable_unprepare(imx_pcie->num_clks, imx_pcie->clks);
-
-	return ret;
 }
 
 static void imx_pcie_clk_disable(struct imx_pcie *imx_pcie)
@@ -1803,9 +1787,7 @@ static int imx_pcie_resume_noirq(struct device *dev)
 		return 0;
 
 	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_BROKEN_SUSPEND)) {
-		ret = imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
-		if (ret)
-			return ret;
+		imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
 		imx_pcie_deassert_core_reset(imx_pcie);
 		imx_pcie_assert_perst(imx_pcie, false);
 
-- 
2.34.1

