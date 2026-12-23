Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798008876;
	b=o8+8VdEMeyHfvN9QTnCOR1G84KBb8ME50ZgAJQW6H6X42VPKzAld56pcgUMo6IcLM4jQ
	 tOohzBxAJcaHR0jhy3AlVKUaQnqHTqEVdrcDLxYN+6RCADNvbbBtjPvWBMc0gVj3P6LLs
	 MnRhJ2SHhM1EE8hHPjqcLi2DoHwq22J4qGBY8nUHlmPLkt6nVj+jiRRTaMJLFd6f+2Q8z
	 7WV/gDm1XW8VpMkoHwSJ9f6I1AiDIWt5apnd5XtolWOeNkE3Ml/pX2dcgrAo3jElykxG6
	 F1IszbwNq1xkBU9yrcxBMRuMYbweUNNQv5RrnNkCuKUe7mJ9jN7+/gbo956bniBV4fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798008876;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=QEaNCU+Uk9RfBnkvrP9IygaA2CUaqPBom5PYlQaGG8w=;
	b=OOZmG3Op3HDULLxUn0A+k6BAuB46bZpa4MNX0qyKpTF9ufvxhnd7PhZFULGaUNO+m7lo
	 B8Jb2hdQssjkpxb0kPkion30xqlo6GmJPlHba7L1W1OSFgpxj/1XEyVC8uCNyg3MS1hir
	 ftmpqTd4P2twkEwxL2QSRypcKqwUTHB27YygEbgOPpUhm/s0oWxYbS6Y38WKbcvtR7cbr
	 xsP/CBA8P2Nv5SiVCrL4ehRPS0en2AMORDn86B4eJXQk99XFCjyLAoqJKCbChECl3dAwY
	 aVD8rweA717PdiW7sZj6Ew9SlI5TIhmVJKRo37eqSU/gJvKSPx5RzzpIVLGVBm9LYNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gK3tNkQO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.1
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013001.outbound.protection.outlook.com [52.101.72.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3BE606A333;
	Wed, 23 Dec 2026 06:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3BE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=gK3tNkQO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oAUnAGM809aOz1gVTRQKIgmafkmUcZa44Od1THa5dQ0SDa1tty2YQKZgMhYR6+YyCjtpNeHUFq68xyU1qDzZTlkyQxrsXQsj9e1kdpYVvhi1mTjKaaAn7MaX8paSZ60kFHv8Q9zWTPZ2X17Q5xvOi6Fu/tW64JaU+1mVHRI6Fa7H3QtMDpReUHzLK9A0dKB4NRbIUFXPHYRvXt/wwicMJs2NrkPb0JI6oxdPJ25RZMzT/0viIhATOxszUyN3QCeROdpcuZTeLEqtCwQztqEhETRbFS8zhmNOGFqDud0WclOeQRE9rA/ke2/NReXxh2unKo0ZvsPFP6YzdP20UYUAkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QEaNCU+Uk9RfBnkvrP9IygaA2CUaqPBom5PYlQaGG8w=;
 b=ckzkyVRyzAP0ONB/VUiHfI99bIxSHsJx7Uy/JwXtAGXz6GR3EDBn5dzFtUvTZxoouoebrBYViijRtaj6Uo3lekxmMQ4Ntj/A1YnqzZZKAsO8pW9szW+oy1p/P9nnbehGG1LV8jT0V2MGH9pntcMOCQ29kyTaQUwjd6YFmnGbN77NZy15fmLZj/UnVzvgh/gZ42YElRohSx5egJy/PszlIZmGrt7YvjXHBWa16LMHGAcmOPS4O161DsgXNFH7MHiBdM1WIkWn7/v3g87++jlDLgsavpSkmclBdKl69saqQI0gwqKKYnKYVF6zk/MmUrYGoupeBZw/ik55JsRsSeXG+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QEaNCU+Uk9RfBnkvrP9IygaA2CUaqPBom5PYlQaGG8w=;
 b=gK3tNkQO/PhKwz3yVna96+FJ9arla+6Y02QlBK8J0x76bcy+e5jKxsx9VcLHINY6nxeBMaMgSJ9HNeVEdhhu3ACnT8xUJjTuY6VsOdV3VKMU5rPzyzk5IJHSwzZeTNtkZFsioNs/e2FXSQ1ytrpdQvSmHiUD+bgAj5/z+4SHihLI7JhLdHMIpYkITGxuUcoiPXAWjHd7S1QBZUTIPq0LdNGq6H7KB9/Jv8RT06xqc3Ra8r4XeAJBFTnOElUnDg+YkLm02x8d3FO7Qssx8qEmpuIjYVziwbzWgrnoaa+XhKizzoeA94Ia8oZ3woX15gqhZoqJX5Mh6UHFje2YXKrSNg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com (2603:10a6:102:1c7::19)
 by AMBPR04MB217899.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 23 Dec
 2026 06:54:33 +0000
Received: from PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d]) by PAXPR04MB8096.eurprd04.prod.outlook.com
 ([fe80::68be:f721:5000:3f2d%4]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 06:54:32 +0000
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
	Richard Zhu <hongxing.zhu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v3] PCI: imx6: Enable clocks before COLD reset on i.MX95
Date: Wed, 23 Dec 2026 14:58:33 +0800
Message-Id: <20261223065833.1590358-1-hongxing.zhu@oss.nxp.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SI2PR01CA0054.apcprd01.prod.exchangelabs.com
 (2603:1096:4:193::22) To PAXPR04MB8096.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PAXPR04MB8096:EE_|AMBPR04MB217899:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0aaaf35c-ec5b-4927-bcb2-c5aa46926b06
request-id: e30f4387-0448-49c6-ef39-08df60c19938
X-MS-Office365-Filtering-Correlation-Id: e30f4387-0448-49c6-ef39-08df60c19938
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|366016|1800799024|19092799006|56012099006|11063799006|6133799003|3023799007|921020|18002099003|261022105027099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009221227099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6vkwfnVjOTHCuXjRFHvdXE4whANZf6838Rh8cgLAXowYxQcoZnkxU+124BJuh8q/2ouq/XltbltH7fdc92oV6ARyXSxepeIQ19VvPWNR8wH3TOFZxo8sSg2teJCQRjCPDHXkgO2T+fkl2voBNYdHUe6EL1KCnERoWjtedjt1wItuRnFaQHbzLQnjnQ4Qicp4kYpPaKJjfGTTkafAyfs9gmqWA+Vp/MivVIU/mBCRAsNLQtJ4niqpr/NQwwGGrzg4a9hvwc6moQRLiRtbcmtW3E2rj995FINt7H7mMvP9CucN9QSgTp9EwDe+r8F740pCvvLsjphs0zq8SBtyHgNsZUeSyYE5qUXEmnOwMcdJylH3uGBQ7gQ8l4lBlwYDrih6RwExEoMur7Kuz01S0sx+KkbLy4IHFmLyHwjiFX5At1DboWbj0SqArf6ZCkAHF2slzORWLpiBq0HufoJNuDRnK/GJTMlDZQUhAbicYLD56WbI0f4LQ2qz/EkR3xCO4cRgjqOQsbwOngD9Uq4XqP3r/VVMvBGuswZuI+YphL4lNspQJJ7RQVgtoI5jljBE9e+DPRTbLxgMFfBat7uCJAfnqQI5w7Ft5Ifmxg/mjwKp8Z9Rvn67yGgwQH66yTR2H17c/coWvVC4RpCQ0uzOwM2q9wJT9d2Oj+qUu1Ql05+3ZPLNlnBShdy0KTyf3h3dfPsMpwGcOTBfZdnQgoeWwflrOw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(366016)(1800799024)(19092799006)(56012099006)(11063799006)(6133799003)(3023799007)(921020)(18002099003)(261022105027099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009221227099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T1djcnZUWktSZjF6aHJZbHkyWUQ4YmdrT24zZzRFcm1Va0ZKYWgrbjlOcktG?=
 =?utf-8?B?UTNSbXlCYjBCY1lKVWhpZXNONndCOHBueEQ3YVhpVGExWmIxdDhRL0RYbWFx?=
 =?utf-8?B?dWxlcE93WGM3eWQ4dit5NEwrUFpjb2Z4bmIyZW5yY2FsN3FkeFNGNEI3RzFu?=
 =?utf-8?B?TVNGc3dYRWwvaE14bzhOZy9ZeHkxS0crMTcyVTh4dXVSdzVPM3lXaVNSbk53?=
 =?utf-8?B?Z09za081UG5JejlYRnVvN3BhNHA0cEo5QTk3VEErQXpqTGxMQmhRdnZEWUxj?=
 =?utf-8?B?dUVlNmdDVFBDY1lWYWF5N2VEMExybUJ1MzdoOVoyQWZrWFZBaFRGOEtXNlIz?=
 =?utf-8?B?em5CSzg0UHoxcktMamN3MnlEMGFISlBkYXNZUXZXelZhR1M4bW5kb3ZheGJJ?=
 =?utf-8?B?L3MxVDlnWkwzNU5Sc0JhYWI5SWh1cWlmR2RQLzRvdFdHOWpXYnAzaU9Lb2tE?=
 =?utf-8?B?R1d3QUVPc1BYWnJ4aUI5b3JXOTFlUkZYVlFMZFdRcWgzNE9SNGp4T0RFcFFO?=
 =?utf-8?B?MDJUTmFWME5aLzJSaDhuYkFUZFZ6VzFwVStIUmh4Rmw2TkZoRVR2RXNmblA5?=
 =?utf-8?B?U2Q4bXZBWHgzNVR0TWh5K3dQUU5maUlSd0xFMFZVRGJoYTJzL0hjdnAzbUE2?=
 =?utf-8?B?bUZPQTBySHFYdE80eklhR1N5Y2xKUW1lT1p6eFVVTDAxUlUyakNiRWhKT2JQ?=
 =?utf-8?B?WnF6cE9ZR1IwM3pqZkhkak9NOUxKQW5WenJmTEVVTmdrVkdCSE5FZEJNV01N?=
 =?utf-8?B?eGYrWDVBaXozY01nWkNvVzg1enVxZ2JKV241Y2RoQ3RhTVVPaFRoQ2U2VXY5?=
 =?utf-8?B?OXE2V1ZIY2ViQkY3TWZrckdIMlI3anVlZ0VNWmxJL2Y5TTM0czJZcXhLaHBD?=
 =?utf-8?B?WFRiaHBsYThMekVyMHg4MmJhM2NZVXBnbzhycjBLdVphWWt1bHN4MDY0dTZr?=
 =?utf-8?B?KzgyTzN1U2Mvbkx4TUhRZmJQUFFhclZMMEJSZFBrZUpoSFJOU01ZNW5xZ0dL?=
 =?utf-8?B?Sm02VzlTdmdOMy9EVzYwQnVqZmhSRis3Q204U2IxS0E4bHZBR1NhU0Fyb1kv?=
 =?utf-8?B?WGlOSEFObXdIZWZrTm9Xd2hsdFNDMEsvU2ovT2dhem1pdWs0cUgyU016THlx?=
 =?utf-8?B?eDBDd1hEMk1SM1E4VXJoM2lTa2JEeG9JcUt3L1ZNOGRSaWEvQUplV2hTVEdm?=
 =?utf-8?B?MlRoVVhRS0EzT1BYMjRPYmxobXJkWkQ2NHgrVGpzV3oyNmcwQUZCUWdVWmYy?=
 =?utf-8?B?SExodHBkT2R6eGN3R2dwMkw3RjNOdkpSbEh2a0k5eFB1NmJDdTJud1p1RzAy?=
 =?utf-8?B?d05SRHU3dE5TQ29OdVd5L2FzeFRUWFZxK2RnRkx6bmhhck0vTFhRNW5KMzV6?=
 =?utf-8?B?WFlCR1NtbnBIVGtCWHRCeHkwdEJMMVd1S3h1Q09kQVViWHpWQzNtb3BVOEhX?=
 =?utf-8?B?VnIwSFo5SFZiR1ZLYjZKek1UMjlGYjMzQTBhK0N3TWNFUFlWeFd1VVVWSGhQ?=
 =?utf-8?B?R2hUdVVOVVUxWEVXdTViRVhRR3pycWFYVWxkVmxVTGhRVVROdFBnMUt5eUF3?=
 =?utf-8?B?ek95WkZiT24rSnJSM3FDTkx1TU9aMWY0SWIwZjFlYmFVYmhyWlUvVndzajV0?=
 =?utf-8?B?MlEzUU1PZ0FuL0lNUnVVcnBTSGs3QnlEanRRRm9FelhVckJIRjJGOTdlVE1N?=
 =?utf-8?B?dlY4SnN5SFZsWTBjc3V2M211b2FKV29DVFhTVEhLc3p1dEZjQllNd2JKUWlC?=
 =?utf-8?B?OXYwSG5oZEg4U245S3RBRUx3YkluT3JINFdwV1FtZVFqU3NxakJlZklmUlZT?=
 =?utf-8?B?Q3hJNVVZRHJoMktscUwydnBzczZUUFUwRm5uM3F2VXNiWDE1bkZ3NFhJSzFi?=
 =?utf-8?B?MEpJTmNhbjVuMi94N3ZJRGQvbllRcXl4Z3dSV2JCemxvWWR1T0N6a24yR2tE?=
 =?utf-8?B?MWFNbndxamlOZlFqaDI5UjRMYnJpaVNST2lnMVp0MC83NVN3NUJtTnVvaVV2?=
 =?utf-8?B?MUZTSlZNdVNJMmJQYmtiMTFtQjBFd1ZzUnVvMmRFR0JnU0Y5SjIwSmlYVk5a?=
 =?utf-8?B?ZVA5enVlT0dkNUllcHhYbTN3Yk13b2hJdjRvdm9pVUNUSmpkNVBwNVBxcXZn?=
 =?utf-8?B?Rm91NjlzOXpIWlBVOVhpeitwUyt0c0NGRThlNlR3NHlXQWVXYmJ2L0FnODJB?=
 =?utf-8?B?Q0k5eVVHejRSRSsrWEdFSzBxVG5CYUYxZGlNcmpsM3BWWDJlNUR4bjkzYnJk?=
 =?utf-8?B?eit2b013ZmNkUDBNaERvbHhhTTRpeG9CYVBsWUwxdWdxTmltd0N4VmpCYzN1?=
 =?utf-8?B?UVgxb0gxNUR4RU1uWWwrekxXc2I4UUV0Yzg3MEFVdFdyQmVML3ZGMGdoZWhr?=
 =?utf-8?Q?y27/ClZFp3zXq8dK2IU/ZGRMznDTzw3BlgnJO?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e30f4387-0448-49c6-ef39-08df60c19938
X-MS-Exchange-CrossTenant-AuthSource: PAXPR04MB8096.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 06:54:32.8935
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pcbmv+HgjAWqAdizTvj2HYuupa5x2mWgk1L9qnc+ESNytOq3PlFSkLplfL828wN3ae/3wwD7sANzl48ifJLBkMNZrfsA93KZdpttMI+zAa7yC8BOyioBCzjqOmzqhAFC
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB217899

From: Richard Zhu <hongxing.zhu@nxp.com>

The i.MX95 PCIe controller must have its reference clocks running
before the COLD reset is asserted and before the REF_USE_PAD bit is
configured (see the “PCIe initialization sequence” chapter of the
i.MX95 Reference Manual).

To comply with this hardware requirement for i.MX95 PCIe, decouple
clk_bulk_prepare_enable() from enable_ref_clk() and start the clocks
early while keeping ref_clk_en low until after COLD reset. Other i.MX
variants continue to enable clocks after reset configuration as before.

Fixes: 47f54a902dcd ("PCI: imx6: Toggle the core reset for i.MX95 PCIe")
Fixes: f5c04da3a12b ("PCI: imx6: Add iMX95 PCIe Root Complex support")
Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
Changes in v3:
- Don't break the callback symmetry.
- To keep consistence and compatibility, remain the delay after
  enable_ref_clk().

Changes in v2:
Regarding Sashiko' review comments. 
- Add Fixes tag.
- For i.MX95 PCIe, decouple clk_bulk_prepare_enable() from
  enable_ref_clk(), start the clocks early while keeping ref_clk_en low
  until after COLD reset.
---
 drivers/pci/controller/dwc/pci-imx6.c | 61 ++++++++++++++++++++++++---
 1 file changed, 55 insertions(+), 6 deletions(-)

diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
index 3917e11dc632f..2b97a9ab19e54 100644
--- a/drivers/pci/controller/dwc/pci-imx6.c
+++ b/drivers/pci/controller/dwc/pci-imx6.c
@@ -155,6 +155,7 @@ struct imx_pcie_drvdata {
 	int (*select_ref_clk_src)(struct imx_pcie *pcie);
 	int (*init_phy)(struct imx_pcie *pcie);
 	int (*enable_ref_clk)(struct imx_pcie *pcie, bool enable);
+	int (*pre_clk_enable)(struct imx_pcie *pcie, bool enable);
 	int (*core_reset)(struct imx_pcie *pcie, bool assert);
 	int (*wait_pll_lock)(struct imx_pcie *pcie);
 	void (*clr_clkreq_override)(struct imx_pcie *pcie);
@@ -817,6 +818,18 @@ static int imx95_pcie_enable_ref_clk(struct imx_pcie *imx_pcie, bool enable)
 	return 0;
 }
 
+static int imx95_pcie_pre_clk_enable(struct imx_pcie *imx_pcie, bool enable)
+{
+	int r = 0;
+
+	if (enable)
+		r = clk_bulk_prepare_enable(imx_pcie->num_clks, imx_pcie->clks);
+	else
+		clk_bulk_disable_unprepare(imx_pcie->num_clks, imx_pcie->clks);
+
+	return r;
+}
+
 static void imx8mm_pcie_clr_clkreq_override(struct imx_pcie *imx_pcie)
 {
 	imx8mm_pcie_clkreq_override(imx_pcie, false);
@@ -1449,6 +1462,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 		pp->bridge->disable_device = imx_pcie_disable_device;
 	}
 
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		ret = imx_pcie->drvdata->pre_clk_enable(imx_pcie, true);
+		if (ret) {
+			dev_err(dev, "Failed to pre_enable PCIe CLK\n");
+			goto err_pwrctrl_power_off;
+		}
+	}
+
 	if (imx_pcie->drvdata->select_ref_clk_src)
 		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
 
@@ -1459,10 +1480,24 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 
 	imx_pcie_configure_type(imx_pcie);
 
-	ret = imx_pcie_clk_enable(imx_pcie);
-	if (ret) {
-		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
-		goto err_pwrctrl_power_off;
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		if (imx_pcie->drvdata->enable_ref_clk) {
+			ret = imx_pcie->drvdata->enable_ref_clk(imx_pcie, true);
+			if (ret) {
+				dev_err(dev, "Failed to enable PCIe REFCLK\n");
+				imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
+				goto err_pwrctrl_power_off;
+			}
+
+			/* allow the clocks to stabilize */
+			usleep_range(200, 500);
+		}
+	} else {
+		ret = imx_pcie_clk_enable(imx_pcie);
+		if (ret) {
+			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
+			goto err_pwrctrl_power_off;
+		}
 	}
 
 	if (imx_pcie->phy) {
@@ -1509,7 +1544,13 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
 err_phy_exit:
 	phy_exit(imx_pcie->phy);
 err_clk_disable:
-	imx_pcie_clk_disable(imx_pcie);
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		if (imx_pcie->drvdata->enable_ref_clk)
+			imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
+		imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
+	} else {
+		imx_pcie_clk_disable(imx_pcie);
+	}
 err_pwrctrl_power_off:
 	if (!pp->skip_pwrctrl_off)
 		pci_pwrctrl_power_off_devices(dev);
@@ -1530,7 +1571,13 @@ static void imx_pcie_host_exit(struct dw_pcie_rp *pp)
 			dev_err(pci->dev, "unable to power off PHY\n");
 		phy_exit(imx_pcie->phy);
 	}
-	imx_pcie_clk_disable(imx_pcie);
+	if (imx_pcie->drvdata->pre_clk_enable) {
+		if (imx_pcie->drvdata->enable_ref_clk)
+			imx_pcie->drvdata->enable_ref_clk(imx_pcie, false);
+		imx_pcie->drvdata->pre_clk_enable(imx_pcie, false);
+	} else {
+		imx_pcie_clk_disable(imx_pcie);
+	}
 
 	if (!pci->pp.skip_pwrctrl_off)
 		pci_pwrctrl_power_off_devices(pci->dev);
@@ -2197,6 +2244,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.select_ref_clk_src = imx95_pcie_select_ref_clk_src,
 		.wait_pll_lock = imx95_pcie_wait_for_phy_pll_lock,
 		.enable_ref_clk = imx95_pcie_enable_ref_clk,
+		.pre_clk_enable = imx95_pcie_pre_clk_enable,
 		.clr_clkreq_override = imx95_pcie_clr_clkreq_override,
 	},
 	[IMX8MQ_EP] = {
@@ -2256,6 +2304,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
 		.wait_pll_lock = imx95_pcie_wait_for_phy_pll_lock,
 		.epc_features = &imx95_pcie_epc_features,
 		.enable_ref_clk = imx95_pcie_enable_ref_clk,
+		.pre_clk_enable = imx95_pcie_pre_clk_enable,
 		.mode = DW_PCIE_EP_TYPE,
 	},
 };
-- 
2.34.1

