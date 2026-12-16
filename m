Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.5
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797447554;
	b=AT7+4u6IR1d2OllYNiOqeU+9aeP9p74ZopzgyWXXmA99CbSdL2yhnUlYTCJ/S/CwjVdo
	 dFpb+xRHdAysReiOyuPYPg2SJkGdbdq+fM6u5m49M1GeTXAG9HPtzTyceZJp33k78U1IQ
	 MXaneGBHyHLJIv/uxETgI/UOG8JwaIkpUN1QP2wuwnrbcCLrRqS1OmX9YvKrdBu5zkcbD
	 d0fSrcPDvqR9YLZQmTBG/X6Ztbpnz0VyUCEcp+3Ee1u9qcXhK8BPK2PZIro7ediuJrF3r
	 UczI1yT6eyGbUnVfMj72FEIsD3f6zeqxU9K2yRYLY85e8ucgVyB1JV9zyfohi4qauow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447554;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=AKKAjbDsh/6yhRHu4X04a1gyw1RIk7XT++LKf0Y8aAQ=;
	b=WII/DmQQQBbbF5ZEW7WwTZQdfMZvxvZbPnSeqOsKLwcnqMVqNNNKOZUUs8F5+TE2wb5V
	 gWVX5MSqAjGqbZaWuwX9f8/fkk1V5q8dJ+r8EwJCemTaCyEkgiSM4mk90bJkWxmhXklLc
	 KAsaw2sEdlVCGbwLFZQYFW6FTNlMz9EZgaT3L4j0WYbqNI2WTvDJ7vfyc+yn4u8HU2eGB
	 8noOUlXtVu/XEVGyAVM+wqw/0JwBIS57UgxmJYebJNk4iDUjDM91gWNY3dKXmN8qT7ohr
	 LXz5TTp4ym2NzfQq3i0uyfnDxMXMNoHCRve8F9gq3ANfSXfpcrIvQgAptFp73QGwyNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fs5f3+R0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.5
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013005.outbound.protection.outlook.com [40.107.159.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04491606A320;
	Wed, 16 Dec 2026 18:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04491606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fs5f3+R0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jmH3GWJ8gIC3/B96m8HbmXjjmPFgbSkzYfOgX58eH3xvhqqvG34zFAXOQBYl/Ph8ZfFWM0M2y4uhQefvoDjXq+eLFZ0R4fpYZ+jq/vf4amaz7WoXswxnKMRzVW+iiHTmCesobPYkYPqgop0IqSZoWsvMyYhEmriqKhcq40dqfOfch3OeoU+nEmu++ZUJ/7MmLt1UuYRigxPuKohxLf6d1NfhyOfAp+8Wk4ZkZ1sRDFBUhMGYaT5OlmcqaZ4GT3xo4F/2IGt4vuWD2+xfwtOMgF48QZ9p0DZLOjAT7cLVZ6ShSowN/l7S6clHmWFdtossHxCKmd64A/Njp2tWv0H9Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AKKAjbDsh/6yhRHu4X04a1gyw1RIk7XT++LKf0Y8aAQ=;
 b=KB44+Vv8Zfj7I9ukg9oohmMLsIf/9Mw7zkm90MoO0gJT6DsmzMZMlg8SZKQHIAAhIZye+V3wtyaY8MX+HNVEltJfSKvNe5aY+b4YFKA8eutLWhcLstP3FU2XrH5HOUUfrcjKP73h++FnI2xtyHBBBxV6GYPBQUxSrTJBmSwMU4+k/kfmTmlMdItvPb7tZfzYktf+A7LKSY3YNpoXU1AMpO9VvVYRSlRc/gA/MOyccc0kn5cYXRMxMIvlKCCmHnwzwpMXAlOC0VLvttrZUDjVageVcoJZxWUhOBmXs80qB7FnpoRK5N3QYaudc8go2NXdCsX+imCUJNDzDX4wFl8FSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AKKAjbDsh/6yhRHu4X04a1gyw1RIk7XT++LKf0Y8aAQ=;
 b=fs5f3+R0jmsYQHR57/29cTiOBzHDeSzIsHVrXOJw2sIk8YRfk1gr70T4WIribKeiB9bMcFVqcNIqrQild7asbsTo6rxdY+5xcq7B5AKkc3qBEHHZzuuAmNbn7HMpkB9V8tCz5ehdQCs3I/qXZGJ3+EATtixJ8WTTaN8xR7k+/M1rJT64jRR2AQV1VNIIiZPIfPSD5OTnEI6v21qtA7OCclBseQjkFx22TGlGm4ZyZ1nNzaFI0hESa4ht2aUYLfwnXjqLAN+d7tlMeBt5CpVrmrQ9GaYG/w7CyQWjgmCM/fxXjTCOFCFWNQywp6M6iGFa57GltzzX5mKw8yri04x8Ng==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB8198.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 18:59:08 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:59:08 +0000
Date: Wed, 16 Dec 2026 12:58:59 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: hongxing.zhu@oss.nxp.com
Cc: frank.li@nxp.com, l.stach@pengutronix.de, lpieralisi@kernel.org,
	kwilczynski@kernel.org, mani@kernel.org, robh@kernel.org,
	bhelgaas@google.com, s.hauer@pengutronix.de, kernel@pengutronix.de,
	festevam@gmail.com, linux-pci@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev,
	linux-kernel@vger.kernel.org, Richard Zhu <hongxing.zhu@nxp.com>
Subject: Re: [PATCH v1] PCI: imx6: Enable clocks before COLD reset on i.MX95
Message-ID: <ayLfc7rId561lxXE@SMW015318>
References: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216084252.888661-1-hongxing.zhu@oss.nxp.com>
X-ClientProxiedBy: PH5P220CA0009.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:34a::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB8198:EE_
X-MS-PublicTrafficType: Email
client-request-id: 89c55bc9-0ae4-475b-84ee-7ec607f2ffc9
request-id: baab083f-faac-4c0e-3afb-08df5ba6a9a4
X-MS-Office365-Filtering-Correlation-Id: baab083f-faac-4c0e-3afb-08df5ba6a9a4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|7416014|19092799006|1800799024|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261022075727099003|261021123027099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	lxCiibNGKOHyvnCBDPaptsCpClS1g6+qUvvu4EZpISsybIBfc5boNos4dDvbszGE/hOauMXchV3oNkMokVC2u/yjc/SD5bio4PH2mezDpKCIeDfAUcDObNs2sf637uzB3ml87Ukt2SFbTEWVbR0fSXbfd5GI8R7L1K5fYfdIqSD0smQd0F1Wo45qjzApRPEwQfmyS9E17qQifNZhc8MYtn4ZYlgeLhDJJO6xDCNHWNg/vC7803Mv/gDaJB/P85mru7lfEPDRr7PZzuuNsVQuEHG1gD4g3u4/IyymWRqp1JYfxck4vJkmcozPnqfp5F5SgbrsYuaGWSzAmv+7B6t2PafMcqINHHEKvw16sbd+ltbvE0oep6d9I8n/iceCeLp0+ESuxJZC0CxdL+5PktiX7EU2jJ0LvEiaziqH0iZZx7lDihQquH7p8UuDqZW+1o6BbaVVmtv8Rw6RkJdHwd3zIC/uYzmgpkMgzzY1oWqKD7dk9G8JJGe1JTDa455vc4Vuy1HDjDj7lRuSUkUQRXl0NgUmY3ajM1q4jIo3tRVQrIP/jBwLwtYUocbAGvwMJ45b6vLQqsH9D/n491mN9HyAOdRu0nh0oGOSnxaNHfPl6mdIb+z5T27GwRMfN/I4/Z4XnoRDu5CK40OK+TjS27/nAA+nQjM1Rdgb97BRzz3kg0k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(7416014)(19092799006)(1800799024)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022075727099003)(261021123027099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?d2gwZTh1Rjl4RWJJMEo3aHZpZDUzYnJMV1R3cUl4ODQ4MjVCV1U1c1NkS2lk?=
 =?utf-8?B?cDBRT0tTMUs1MCtjMElLMGZoSllsc0ZJRGk1VStyKzlPbTNkaXZlL0ZZV25R?=
 =?utf-8?B?ZXBVTU1FNzFpQ0tlaHBxQ1JzTXlJSFRlNWpjd2x2dkhnYjVScFBPenNYdzMr?=
 =?utf-8?B?QmFjN0R2bFBiaXJGM2prUXBpbUd1NXpCQ2hFQ0cxS3NFVy9DYk5GbVY3TTQr?=
 =?utf-8?B?YUFoMnBvQWZqeVR3WTBpSmhzdFdGNWdZcmlYaW5LL2ZNY011dTFKN2o1MW0z?=
 =?utf-8?B?ZS85Y0ZGeFpPbWR4SDV0OTBIbEg0SUdLaEpKd1l1ZktwOW03ZlUrV2dnbG5P?=
 =?utf-8?B?aDB3QXJvZm52ZW4weGpPZ1lWeEY1aGlNL0FZMm85dzlyUG9INVFYZWw1V0NL?=
 =?utf-8?B?bzJlV0pibmNDaHVWTVBPNXhHZHNZRVdFeG01N3hmaFR2b1ZJQUpCUTcvc01N?=
 =?utf-8?B?N2hDcWh6UmlrcnNWR0ppSXFZTmxqcmpRWDJZaDJZRWwwVitRK1dsVW1Wc2Ro?=
 =?utf-8?B?d1Z3UEN0QXgrYXowQzVMUDQ1K2t3dnZ5QXZTcWh4bWh2OXArU2Y4bnpGd2Fj?=
 =?utf-8?B?M0FwMVlnd05CTzhkT2x3cWtkWDhhTm45VkNGbmo1TUo1T0g0eGJ3ZThQei9z?=
 =?utf-8?B?VmNTcHVrdzBkSTRiMXliQkFQZ3Zmd1ZhVEx1NUQzczFsQ25hd2xNdlFkYWJS?=
 =?utf-8?B?S0dBb3l1OWZHekNXdjJNblFlbEp5QmlxVlBJemlJdFNTR21OMkhDUFV0N1Z6?=
 =?utf-8?B?TnZvWFVEVi9UakNoejFEQ0tZZ0hMZ2dISWkyMmFTaVB1UU13SlFwZUlZcEJx?=
 =?utf-8?B?em05T3U4dThyZmJQQ2lUY2lHSUlhZDV0NEY4RVpKK3ZuVlJ1TVhHd2hSS3gr?=
 =?utf-8?B?ZW9GTk1SaWdFbTF0OU5hUTNmNGFpSnJzOWU0NDY2TW1SVDJqNG1iN1BaQXd4?=
 =?utf-8?B?MWdodGgzMU85S3dNd3BtNUh5cm5mUjJxS3ExSHlGOTZ3SXBJaFNIUzlFWGgx?=
 =?utf-8?B?MkxydWJNYnJkV1ROMVhYTlNWOUZzTG1KWWRPaTZ0T2JhSmhDQ3BTaHdQRWlT?=
 =?utf-8?B?MkJtd3ovYlpHT2UvTmdEQTBrT3hQMDRxUFQ1SDhVLy9LN3pJZFJDcExuRU9r?=
 =?utf-8?B?OUVxOVZ4NlB1ckRLRFJoekdkRnZoY2VBZjVNMXpCSmtlS2gvTC9ZQ3h1b0Vt?=
 =?utf-8?B?ZFFhcG81ckZFMUd4eTZwT1lKYThIOHluekN3bnBwRXFMODFBUTZ2a1BhV1cx?=
 =?utf-8?B?RUxqVmxaMklDTU0weG9JUVZlZDZGa01ZWXROY2t4Vi9VZ0RTTFNYTFNxb1g3?=
 =?utf-8?B?VWljK0xjajlDUVFoSDNsUnBNWWE0NDZXLzhMaTZUTzl1ZHRtYlhIbHJKeHRB?=
 =?utf-8?B?bkZzVUdjb1RCalg4TUZ4RmxTNllDVTBESXFHdFdDTUJ4VllaTkVwa1ZjM3d2?=
 =?utf-8?B?U2wwWFgrbXVFMWhYSFhGSlRaZmxncmpCU1dCRU5EWURhRzBjY1hXMzZsaDl1?=
 =?utf-8?B?THkyeE1nVFlzb2g3aEdDa1VjQ0hRS3lObklVbWgrdFJoem1NYk1sQUJSaUpk?=
 =?utf-8?B?N2J3QW5qOFY4TGxSNFQ2SitmZW9GOUlPelgzSXBlT2tycnNpbkZVNEN5OUV5?=
 =?utf-8?B?djRJajRuK25mMkpqcFhOVW81V1B1SWdHc0lmcDliSTVtczdHMGZHVVpNNnhE?=
 =?utf-8?B?czBsMFlGN0J4Z0xkMHIxQ0RuNTV1WW5tSExIYVNnOXh6S1hUSHNRY2ZxWFlj?=
 =?utf-8?B?dXpLbmNMVUtLdjZ0UmRCRnJNaU5MVmxkZ2Z3R0ZGVzFlN3RXWXBvbGlaRzRP?=
 =?utf-8?B?ZVhaekhsd3A4cE15UnBscWtRUHhEbG1HTXpuRHNXSmxvbDhpcWd2VDRVUDd6?=
 =?utf-8?B?MzhXbHhJdjRHZWFHbCs4MW9PMGMyZm9oU2pGSGQzU0lMVVJoNXp6Rm94TnRD?=
 =?utf-8?B?NmE4dlJoY0lKWHova3pIVnFNWW5FUlhhQ1VUYXFXZ0QveU5PejdMSnRwQ1VI?=
 =?utf-8?B?SW5DaGRoSE54eTk1eFMwang1T00vKzM1KzB3ZjdNcjJlU1JndWY3NFNUMVlY?=
 =?utf-8?B?VVZxa3hDcEJ6c0R4eWNCNzlZMVdmUnpHYTFpc0xxdSsyOHBSa1hRaUtKRWdj?=
 =?utf-8?B?UXRSWDhqRWh2MnBVQXdqKzBmSnBhR1VxN3pOUFdZQmZCUytGay9NSy83STVF?=
 =?utf-8?B?R2xWZC82UU1VdzRjdXBteW1HSnl5a3orOUJDU1ZnWDAxL2piMnRJeUhtUjNO?=
 =?utf-8?B?QXRtM0s2eGFydVcrR2VBd1N2bUtDbFNzNXlGcVpsbWdQVXpLczYwNTk1K01X?=
 =?utf-8?B?ZnQ0Q2xLcHdZRmtUZTNoUTZQVThGd0kxODJwNWc1Vk9lZHN3NzBDN0x2RTU0?=
 =?utf-8?Q?xE8SpHsbIKpfKp4hJMkyFd0b9mvbVbZpNpoeU?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: baab083f-faac-4c0e-3afb-08df5ba6a9a4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:07.9938
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E7wyiMhWyQ30Q5LbjrZ7fptl4cSkoT28THXmC1J8i3OptYtt8LleY7GWTlUETYif0IjON//Yjv/5qGfbdgxCtUAaHb6RgB7gwZA/6bxhqEhaUqnBUi92Xb+iFTsFpQbo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB8198

On Wed, Dec 16, 2026 at 04:42:52PM +0800, hongxing.zhu@oss.nxp.com wrote:
> From: Richard Zhu <hongxing.zhu@nxp.com>
>
> The i.MX95 PCIe controller must have its reference clocks running
> before the COLD reset is asserted and before the REF_USE_PAD bit is
> configured (see the “PCIe initialization sequence” chapter of the
> i.MX95 Reference Manual).
>
> Move clock enablement earlier in the initialization flow for i.MX95
> to comply with this hardware requirement. Other i.MX variants continue
> to enable clocks after reset configuration as before.
>
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/pci/controller/dwc/pci-imx6.c | 21 +++++++++++++++++----
>  1 file changed, 17 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pci-imx6.c b/drivers/pci/controller/dwc/pci-imx6.c
> index 3917e11dc632f..f24f2da12b55a 100644
> --- a/drivers/pci/controller/dwc/pci-imx6.c
> +++ b/drivers/pci/controller/dwc/pci-imx6.c
> @@ -134,6 +134,7 @@ enum imx_pcie_variants {
>  /* Preserve MSI capability for platforms that require it */
>  #define IMX_PCIE_FLAG_KEEP_MSI_CAP		BIT(13)
>  #define IMX_PCIE_FLAG_PM_RUNTIME		BIT(14)
> +#define IMX_PCIE_FLAG_EN_CLK_EARLY		BIT(15)
>
>  #define imx_check_flag(pci, val)	(pci->drvdata->flags & val)
>
> @@ -1449,6 +1450,14 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
>  		pp->bridge->disable_device = imx_pcie_disable_device;
>  	}
>
> +	if (imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
> +		ret = imx_pcie_clk_enable(imx_pcie);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
> +	}
> +
>  	if (imx_pcie->drvdata->select_ref_clk_src)
>  		imx_pcie->drvdata->select_ref_clk_src(imx_pcie);
>
> @@ -1459,10 +1468,12 @@ static int imx_pcie_host_init(struct dw_pcie_rp *pp)
>
>  	imx_pcie_configure_type(imx_pcie);
>
> -	ret = imx_pcie_clk_enable(imx_pcie);
> -	if (ret) {
> -		dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> -		goto err_pwrctrl_power_off;
> +	if (!imx_check_flag(imx_pcie, IMX_PCIE_FLAG_EN_CLK_EARLY)) {
> +		ret = imx_pcie_clk_enable(imx_pcie);
> +		if (ret) {
> +			dev_err(dev, "unable to enable pcie clocks: %d\n", ret);
> +			goto err_pwrctrl_power_off;
> +		}
>  	}
>
>  	if (imx_pcie->phy) {
> @@ -2186,6 +2197,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
>  		.flags = IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_HAS_LUT |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
> +			 IMX_PCIE_FLAG_EN_CLK_EARLY |
>  			 IMX_PCIE_FLAG_PM_RUNTIME |
>  			 IMX_PCIE_FLAG_SUPPORTS_SUSPEND,
>  		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
> @@ -2245,6 +2257,7 @@ static const struct imx_pcie_drvdata drvdata[] = {
>  		.variant = IMX95_EP,
>  		.flags = IMX_PCIE_FLAG_HAS_SERDES |
>  			 IMX_PCIE_FLAG_8GT_ECN_ERR051586 |
> +			 IMX_PCIE_FLAG_EN_CLK_EARLY |
>  			 IMX_PCIE_FLAG_SUPPORT_64BIT,
>  		.ltssm_off = IMX95_PE0_GEN_CTRL_3,
>  		.ltssm_mask = IMX95_PCIE_LTSSM_EN,
> --
> 2.34.1
>
>
