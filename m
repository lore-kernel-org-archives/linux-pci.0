Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798439943;
	b=o2qRV9bQYY8PaTPgMVt0c8plMvzAieSxAAPyy15AtbCCZmy+PlSEbwDZI+VsSa0YSWVM
	 7Y/M/h6+oWsg8BJo89WaQ2BSAjBKYzia0fy834Vi9NXYdNkoNKd62VyWFd2jtwCZlcH3q
	 GbIcYJIvLARta7RKVsxJ6y6vunQ7Jl6qj+Iwu03+8IesP58/mjlUEDvlr8+VEIDKEdvc3
	 otFQ7OJUy9wTYAWSf4hWrZ9gnx5RK+18YQK1qOCSkw/M3llskhbu8OuE0dMwLL+tznt2g
	 eAx30KuunZ3rBBo/SswVnnW0ocj08ckluvVyE3URCQ29fY5lNSwDF9RWkCvcw80XsLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439943;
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
	bh=cGTahWkw8nNJyhws3Hu8i0P9KcR0sZKNobvwcu6QXIA=;
	b=OrSqzAs6AztsqDvwYNojdqUbQq63DSlXcL7/AlAQCZvhs64+YRHtTmnWIus3wVkQq0/B
	 wysIr0k+JP7o0xYM6bsRG9fzw8cilQElfV3PA3y2f20TxSF2ImlVrF1pSvXeIiY7wk1jC
	 aMKEHwWXvZSTpXJ/yeyBiAK0uAjKg6dxxxh3fmMz6Ngneu8jPMxh7e8od71GFFM9QAMuc
	 ITnvfLyDHJm1EIRlQs06FeNbzvdLlJ9UxDf4oGfVZyK4BZJWkXTxx7jcyv0/vCqPFnxgm
	 z7bGv1rL7yt9/Kg6KOQyLja46+oC9KjbAghXVj2SPmFtBxx7IG8YhlnE3TbkRFHmrag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ec8Kzh3U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.66
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013066.outbound.protection.outlook.com [52.101.83.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13649606A683;
	Mon, 28 Dec 2026 06:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13649606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ec8Kzh3U
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lcC+0+dGV58KAuyPlRXVvzaf/kFUk21Ibl4vyU7IzWBzT7UqWaItq0E6Jl85YrKD2heRxdhZ5v3RUlISPg38L0td+t4nzFd2oxt1r2YsUrjtehStHw93HvXUSNgS8ezak18S+MEWe6zMscqNV0ZJdBmrlD3+udlWgdCFzzmQYqs4T4SIEH3/T3X3o2d2L9ycRdEpFHEtF7sDCpl7qbD1ImBX1dnAJGM3MlOJReB6cKmS0IiM5UGY+DIPS24oIqkEXDfferbXSWu3diNYTMlYbO1mDiqX7GLBEXUEEVrrEj95FD6MMtfGCheKgVKVLrYFgqn6+0bIP8KECW3EjPPlIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cGTahWkw8nNJyhws3Hu8i0P9KcR0sZKNobvwcu6QXIA=;
 b=KR/dnrvdmIXAv9IUYUUQeaoPfJJ6ROqnJgpylGcvgHXHMEaNlzGyoLiT1ccU9mRDtduwr2PvqtOTw4nmZCB5k8jb7Ad/3Dr6uMjetgvVTytwj2eXbDUW+KzGYfBKZISaMIl0DYQDtaVzGmyjKJbbC8KqmUz6IvyTieDH8vhShW8npO58ud6L8VOChNGmdKw4Sb0HsKa+fDRIKvvhf430Tof9G/OvvA3t0sbxkiiQhwP2u68tDjlhYzxlrN9ftIdIryT61D4UEF15IKU6z+RhZfuBHDYIkGVU6DKK9ifQXbOsfniFYAcTJhkGvAYFbXmEnivAW/C5bmMnz1TBC6d9jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cGTahWkw8nNJyhws3Hu8i0P9KcR0sZKNobvwcu6QXIA=;
 b=ec8Kzh3Ug7eMBeMj18GrpstkW3NNlJAXZ5yh2HmO34N5yQTCZ1XQ15VqPK0PB5lZcpXQTffLP/yVQLMeRNeTlOS8Y0LcPRume7ih4m/DiUuM2y7NXNskTQcpmODzfnRNwVrAj9EBUKAVLi6pCOxFcQ1azdlCCfnpf6UOLIxQq4WsMan//GsIgf7UHGavr89jkRL9gvxjr5GE19uBgwGo4kmWB2NDRaVcdPhV11ULmRelpXy4zIWQ7T+TBF+UIfvrUwJ/kWhahOj9zduce/gVRvbadpdz/SeGB6fx/n0rORD6J+3dZLM9XmLh6qT6XzDY45L9ehl/h+hvZyy3/J9VTQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by BR0PR04MB537140.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 06:38:59 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 06:38:59 +0000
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
Subject: [PATCH v4 2/2] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Mon, 28 Dec 2026 14:42:11 +0800
Message-Id: <20261228064211.1087073-3-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
References: <20261228064211.1087073-1-hongxing.zhu@oss.nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR02CA0144.apcprd02.prod.outlook.com
 (2603:1096:4:c9::24) To PAXPR04MB8096.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|BR0PR04MB537140:EE_
X-MS-PublicTrafficType: Email
client-request-id: 9dfea31d-e76f-4999-9e68-59c296e00743
request-id: c06d8b54-382a-47cb-63fc-08df64ad4137
X-MS-Office365-Filtering-Correlation-Id: c06d8b54-382a-47cb-63fc-08df64ad4137
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|23010399003|7416014|261223233116899003|1800799024|19092799006|11063799006|5023799004|56012099006|6133799003|3023799007|921020|22082099003|18002099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	wXY9jIKM+V6c8h94fxz+K4e0C2iy+hOcBCEYwAzBGekPrAQo8CeoW5dgPPN/FKpqJyW1+K1FaljfF8qL0ODXO8MbB7uYrCnDAmAV/0Pbf1k5dw5XtJI6vT1BDaitRJGToT1VWplEKXB49fkyJvQxll11V6CeCYFnnAmKkVotOAjEiU4eGNwCkFkqP4RwExv5noe5TKOR0onPOdOUnLics70UDsZn8y+jsKTybdevMWSMDMHz4aoNYM90NiLHbicjd6eAbAUEwsQ0OWx0DPLe+SFJnJ5wKeCGOF8HEY2pU2LgPXSvoi5QpoR4t41nisc2Z1WlZzoP3NOctL6rX4bUHLlMpyhmgUil1m3YTbkmQi9K6E29y+LB9fHZzg1xhlMe/0UaDSVMRaqf3Yk6UNns5l1jCdTB/MOt6h9dAVqNPRTXSH7VmPiDfSkQxSh1uKqNpV+pSWjn36dOuzm/z4+GfAEi+iJNVrZGt5rYc2ep2JIaBeOCg4e4OqIvf20PPGbhL3FwzGx8MuVmLCVC2xqbEune9xhbjlWaEWuLb6JlO2a4AUBR+fW4dRWzveqOiVH2QiTmfPSKjfh/W8fvidN6GFFPoAEQSjPKx7eqI19y13jhlEdkBArKZ56PpZqBCIu8VCk0M3jyDfk8d86QDxus9OhSGOToX1IjierxdJI5GoxtCcKgxmwWmwet4ceOGuj4RcRJPHgibUo6wY81WGEM0g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(23010399003)(7416014)(261223233116899003)(1800799024)(19092799006)(11063799006)(5023799004)(56012099006)(6133799003)(3023799007)(921020)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aWlhdklSNjhpa0lKakZ6aWY3ZVZwVDI2cnFjTnhCZ3VnSm5zQTBMeFNiNHox?=
 =?utf-8?B?Wk02YjJ2U2I2bGpBai9iMzJST1YrZzlIZDFBUmdoV2pIb0d4dUllZllpYS9U?=
 =?utf-8?B?NmZKdFNuaWJHVHhxMXdBazdIbFhCK2ltYXMrSjVPNTBub055YXBmQTlIY0xL?=
 =?utf-8?B?L2ZhcExBVUdqd2UwVFRxQngyRDMzdTViS3J4RkUyc29veDZWUThBd2hlL2lN?=
 =?utf-8?B?RVgxYkwzR0NzeDlFYVd5QjM5V3pUZWVlMXNtaWt1dGlDMEVMcDhsWG9XSHJB?=
 =?utf-8?B?bUFxbGIwUHBYUVFzRSs0cUg5QVJwZk8wc1psOGw5MDhGOUUzUlV1aERNU1g2?=
 =?utf-8?B?TTJRL2o1Q1psVFZEdzhyQ1llYTRLdGphcHVaL2JpWGdVL2dpVUlQbHB4L3lp?=
 =?utf-8?B?RDI0UTV6ZldRZEJobXJjRzRrRjBVSzhjWWpuVldaYjZvNDcxUGtMd1VsTmZM?=
 =?utf-8?B?dmZ1Tk5aQ1YyYU5ESUtNYk01amgwRERsNEdnUXhwTnFaRTF0TmdGeWVyUFZh?=
 =?utf-8?B?UzBIMVozTUxkVm56bWdQOVlnUzUwczBsUnova0pXdFVwVi9YbUFFcTBUN0ZP?=
 =?utf-8?B?bTlRbkR3K00wYVJ2dVBvTkhENS9ZZ2U0TW54WWV2VGJ0L3U4amMzcXBoQzda?=
 =?utf-8?B?RDJML1lPd3BqU3FVbHBWL0I5MU9UUVkzOEFsZFB4a3FaOUlSU2xCeTg0REd6?=
 =?utf-8?B?ZHh4ZFUyaHNianhJOVpLQnNNbnpXeXpzcmJ3U2hPSFRNK0hTQStiQ0ZLOWJn?=
 =?utf-8?B?MHVONjRZNUNuTzAvMW02ZlU5dks4c0xyMllGMHVGM21YZzdxWW83cGRvbmxp?=
 =?utf-8?B?RmlqamFvMTF2YkJxSU1SK0lWb2dHb2FsYis5dTAyN09mbmRmOFpHS2N6MW82?=
 =?utf-8?B?Qzl6cTNVYWl1WEFwSmRsbDV1SXdBcm1jNGx0cjVCZ3ZySDl0ekxuZkRyM2RI?=
 =?utf-8?B?K1l4em5nV2IySWdWZzhWVTBRdUplRk1RVXNERUh1WURsRnUvNk1LRXAvMVNT?=
 =?utf-8?B?OER3U0xldkUzTUZsS1dXNDhyQngyWlpHajMwYVNNNWlEQmYvU0pNNXhuZlAz?=
 =?utf-8?B?ZWpCQUlnU0crMUU0SmlmdGcybXdtb2YzeWtJY29od0VVRUNIUTNPS1cxRnZi?=
 =?utf-8?B?N2FrcGxyQ3p3WThDN2JTL0NIOTJ3VWRuRjJFOTUwVTEyQ1BMUzlYbXlWY3gr?=
 =?utf-8?B?clBwejFJbmtSbmZ0ZG4xalNaUFFERWdBbWdTeEVvV3Axa2swRUh2Vno0RUI3?=
 =?utf-8?B?dnlDZEJMS21aVnVTa1h3VkViZTRFZ05GOWVibWROZ2EyVmZpdFJCaDlUTmJq?=
 =?utf-8?B?djRmT1lPaDQzNURYWlBqTUhiSmRQTWxoSjNxb0h1QzVLc0lmTFFTM1UrdC9B?=
 =?utf-8?B?cFkrL2MzVGFzQy9kRXR6YW0wRmd1bm9vaEVObmY3R0VqNEFoZWh5aS9OOGNn?=
 =?utf-8?B?elNpODgzZkNUZUZYeW5XK3JXajZ2ZUNNMDVkNjlYbzB2cjFLU3lLRWZFcys2?=
 =?utf-8?B?cThJQm9lZmsvRytVTXI4M2dmcVlKb0UrQ0RiTWlCT3YxR1ZKTElHVHduNWpm?=
 =?utf-8?B?S1ZrT0Z5OGkxRE55ZnVPc2JwN1JIZnhqcDUxM1Q2WCtRamRvQVdOMjBYR2g3?=
 =?utf-8?B?ZXdraGM3VHA4aURiWlh3MW5zYjZ3ZEFjcUNsSy93aDBhNWdkYlpzNmpCOWd5?=
 =?utf-8?B?WVg2WXo0anpNTVpCWk9hRFZDajhYMEJXM1VVclFVeTJUNVhTUEJrY3lVOE5v?=
 =?utf-8?B?QmpJQVJsdmpjVmFrUXF4bGx0T3k4VlQyRGJRa2E4N3VHWWRCZWpiL1lOTFU2?=
 =?utf-8?B?S2tQYVNsOWtQQmsrcmlYY0JYOEFML25xYXE2K09WUExvRFhrY01XNzJMU0Rv?=
 =?utf-8?B?UG5iTm1oOHR4eDlhU3BSNktQZjB5cVBRSlo0eWVTUC9NWmFhbXhTOXZ5ZXVv?=
 =?utf-8?B?aWMvbU9pcXU4RU93alltcS9JdEx2T3RFWnFsQVVFbDNZUEgyR0RIOHg2ekUw?=
 =?utf-8?B?cjc5K1BIczBrVFNYbmlFV1ZZWVgyMkgyeFRZUFVtMHc0cU1Ya05vM2tUeEpQ?=
 =?utf-8?B?VVVWcTRuSG1sbkdzaGFVNElscThZR2Yza1BYUHl5Z29CMHduTVl3c1VuVFRa?=
 =?utf-8?B?T3Y3bEdHeVFmOHlXK05ZeUxuZ09lSjMzR3RJcDNzNlpzNHFiUFdXWFUrcTlW?=
 =?utf-8?B?aG51NGtwWEozaktPN1V2dXI0dzQzaUFORjVDWTlRcWYza3Y5Mk5NQmhTMVov?=
 =?utf-8?B?MGVKdVVZVXJTdDk3ak1Ma2VOc0xHZ2N2Z1JkZVh3cTJsVEVUTisrZU82ckts?=
 =?utf-8?B?NnlwaVdpNnJxOHVMNkFLS3ZwUjEyUU01a3lnNTlRVnlTTEVsY3F0NGVUNnRO?=
 =?utf-8?Q?JdVsxqr4BhvSuSzX8lQSjkUtWQFLX2Mze+QI4?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c06d8b54-382a-47cb-63fc-08df64ad4137
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 06:38:59.7237
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gMjf22Fq0mtUqkv0VWm4qEI5vLqLVjRPlfHARoar4tGNXIzg6m0wEkRNiF1KrICvNjhl5bZs+049ohmu8x6F+F0B65gq3K99ekKabtP/u8YsQ9/joTLVF/0pvR4FUZK3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR0PR04MB537140

From: Richard Zhu <hongxing.zhu@nxp.com>

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

To comply with this hardware requirement for i.MX95 PCIe, decouple
clk_bulk_prepare_enable() from enable_ref_clk() and start the clocks
early while keeping ref_clk_en low until after COLD reset.
- Add new flag 'IMX_PCIE_FLAG_EN_CLK_EARLY' for the i.MX95 variants that
  need early clock enable.
- Add a 'bool pre_en_clk' argument in 'imx_pcie_clk_enable()' function.
  - When 'pre_en_clk' is true (early-enable path) the bulk clocks are
    enabled without invoking 'enable_ref_clk()'.
  - When 'pre_en_clk' is false and flag 'IMX_PCIE_FLAG_EN_CLK_EARLY' is
    present also, the function would invoke enable_ref_clk() only, since
    the bulk clocks had been enabled previousely.
  - When 'pre_en_clk' is false and flag 'IMX_PCIE_FLAG_EN_CLK_EARLY' is
    not present, the function behaves like the original implementation.
    So other i.MX variants continue to enable clocks after reset
    configuration as before.

Fixes: 47f54a902dcd ("PCI: imx6: Toggle the core reset for i.MX95 PCIe")
Fixes: f5c04da3a12b ("PCI: imx6: Add iMX95 PCIe Root Complex support")
Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
---
 drivers/pci/controller/dwc/pci-imx6.c | 51 ++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 12 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 463e8cf6c6bbb..36602444d0b9e 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -134,6 +134,7 @@ enum imx_pcie_variants {
 /* Preserve MSI capability for platforms that require it */
 #define IMX_PCIE_FLAG_KEEP_MSI_CAP		BIT(13)
 #define IMX_PCIE_FLAG_PM_RUNTIME		BIT(14)
+#define IMX_PCIE_FLAG_EN_CLK_EARLY		BIT(15)
 
 #define imx_check_flag(pci, val)	(pci->drvdata->flags & val)
 
@@ -821,21 +822,37 @@ static void imx95_pcie_clr_clkreq_override(struct imx_pcie *imx_pcie)
 	imx95_pcie_clkreq_override(imx_pcie, false);
 }
 
-static int imx_pcie_clk_enable(struct imx_pcie *imx_pcie)
+static int imx_pcie_clk_enable(struct imx_pcie *imx_pcie, bool pre_en_clk)
 {
-	struct dw_pcie *pci = imx_pcie->pci;
-	struct device *dev = pci->dev;
-	int ret;
+	bool flag_en_clk_early = false;
+	int r;
 
-	ret = clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
-	if (ret)
-		return ret;
+	/*
+	 * +-------------------+------------+-----------------+----------------+
+	 * | FLAG_EN_CLK_EARLY | pre_en_clk | clk_bulk_enable | enable_ref_clk |
+	 * +-------------------+------------+-----------------+----------------+
+	 * | TRUE              | TRUE       | Enabled         | Not invoked    |
+	 * +-------------------+------------+-----------------+----------------+
+	 * | TRUE              | FALSE      | Not invoked     | Enabled        |
+	 * +-------------------+------------+-----------------+----------------+
+	 * | FALSE             | FALSE      | Enabled         | Enabled        |
+	 * +-------------------+------------+-----------------+----------------+
+	 */
+	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY))
+		flag_en_clk_early = true;
+	if (pre_en_clk || !flag_en_clk_early) {
+		r = clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
+		if (r)
+			return r;
+	}
 
-	if (imx_pcie->drvdata->enable_ref_clk)
-		imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
+	if (!pre_en_clk) {
+		if (imx_pcie->drvdata->enable_ref_clk)
+			imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
 
-	/* allow the clocks to stabilize */
-	usleep_range(200, 500);
+		/* allow the clocks to stabilize */
+		usleep_range(200, 500);
+	}
 	return 0;
 }
 
@@ -1433,6 +1450,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 		pp->bridge->disable_device = imx_pcie_disable_device;
 	}
 
+	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
+		ret = imx_pcie_clk_enable(imx_pcie, true);
+		if (ret) {
+			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
+			goto err_pwrctrl_power_off;
+		}
+	}
+
 	if (imx_pcie->drvdata->select_ref_clk_src)
 		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
 
@@ -1443,7 +1468,7 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 
 	imx_pcie_configure_type(imx_pcie);
 
-	ret = imx_pcie_clk_enable(imx_pcie);
+	ret = imx_pcie_clk_enable(imx_pcie, false);
 	if (ret) {
 		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
 		goto err_pwrctrl_power_off;
@@ -2168,6 +2193,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_HAS_LUT |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
+			 IMX_PCIE_FLAG_EN_CLK_EARLY |
 			 IMX_PCIE_FLAG_PM_RUNTIME |
 			 IMX_PCIE_FLAG_SUPPORTS_SUSPEND,
 		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
@@ -2227,6 +2253,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.variant = IMX95_EP,
 		.flags = IMX_PCIE_FLAG_HAS_SERDES |
 			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
+			 IMX_PCIE_FLAG_EN_CLK_EARLY |
 			 IMX_PCIE_FLAG_SUPPORT_64BIT,
 		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
 		.ltssm_mask = IMX95_PCIE_LTSSM_EN,
-- 
2.34.1

