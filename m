Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.88
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219219;
	b=tXBQMusRguIqPiJ1pKWd1sS9GrHH4scZdyBOC5g7ZbUnMNZb/TwQyZDq87FCDmlCN1ym
	 BHNGj2l190MV6r00tAF70ulAnWDL7FQuuB7ZagSF+X0idiZgMVzzTxSQxF6WVfidp1qsm
	 gz3dUKoxmAlv3baXAEUYOGMW8MmZ56jfG8+W8iWxDI9ejV2Bu/NGfg4KzwrSnj/028ylE
	 l/AMmQzs/KGgDZe5ybqvc6H4NRz/udeCnJ34ynOB2YlsTuaOJ5c4YunNQrEIc3NTscYKo
	 ZRK1J7Ij4lSLiYi/k3hiwNd2V1t/vkNa8Dqi4xd695LOYUAtNxHwDz1OAtyObqcbBcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219219;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=Ltm+w93SmNu7yZGBrmZaoGzGOUHOJFJH86HVZRIeK2o=;
	b=qai8Oeo8rewvCqoKQjJJR8WjS+iV2pUSWlNJzVPqiikXoJTZXhbsxlsyWTShUxYrCvKH
	 SN951JImTX6UodORXvIx3vS5uqGkr2Vn6Pysc/q6kgysqznY45Ima/BU2FPADVwi2CjbO
	 TxdRy7m9Lu15VcwRF/4YpFWwABovnCICPgbP5nAUtk7mZ8VsW6RcFEoNHzOMJDhhEmGOA
	 F2SMcerTC4CEkdY9i2msdZ1aro7kyXh7J5JflerTS1V5vyefck5DWZxoQEFCt8e2kR+cb
	 b7M25lc3m7y4FOgrGkV3BN0rUyRxcbxQsg2oxo7IaVCtJB1N32DaJIzXwxyEKs1TyKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=CfjwNA2I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.88
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021088.outbound.protection.outlook.com [40.107.74.88])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA22606A31A;
	Wed,  2 Dec 2026 13:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=CfjwNA2I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g6CPdazx/TO3Fs4nz0+pGUT4cq4vkhMEPqGLv1VDyuytpzhf4rOLyTXBVfMFuL2L3T6iyEZIAQ3wAsoL1WVOwfSdwfhkVtlDQkklgpttNtQToBsxGEAhEx10u8U5zBpZeQ+xAavDJ1mCZQ0EI5jsPz335CB9VRmbVrB7O/SVBO2I8dXsS88ZmKfLFAZ5Hzv9OoajwcoD/MQ0AtrJ5mAfc2oVBfZiEdRsAUyziI0h/qGBAy0KSr3SSqORirEwYfSgucIh7eruO6bljp4pscDyxfKw1IZEi4tkID0CNKZFcBcpUuqsApYPMLx1uvJxNKzNKtsug1wrruRraPxb00D9Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ltm+w93SmNu7yZGBrmZaoGzGOUHOJFJH86HVZRIeK2o=;
 b=Pjhrk6CafFJbRHVS5NGb5imWIlFVZZ1DRGpaqlDplwVxXTw1CMg6cS0SLbT1+u+jFos+LCOo+Mrsx+b9bIkHxS3owAkLvLRsHKr1yH0LAU51B6vKxbdsXgde9KwQAM5QmXNU8RNBtLT3Qi6la9lGYJD2EzwFaUYLPufUl9JNIvwIqr0WEM7awL4RnAi2D3yiAIX2aBOV6gbnv2IuUy5JzjIFFALcjF3KuQkhltxOvB9nOuF7RZcYqA54caPDO7j+/TQfNQzEaY8eKkGR8Tq5ZYGhy/OhmWoUv/RZ7IidO0htP3mvLTD3sDx3R3ccguQD+/5X91KYbMEmKyLWlr4qgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ltm+w93SmNu7yZGBrmZaoGzGOUHOJFJH86HVZRIeK2o=;
 b=CfjwNA2INePgtt1J78jQC5SoXyVCqGsEgjUO0BB1rtzGWniE+Vax7GUXehMWRF2ekqLkrx5nsmWU8EbYavWYjPswT5IHXYREo0nUcDjWp/B+lpA3dDq2emptxqR6lBptgzIgYC1TDEYhxvg3k45IbWGpflh1aJcg7xxrSwhfWOk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OS9P286MB4285.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:2c6::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 13:46:54 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 13:46:54 +0000
Date: Wed, 2 Dec 2026 22:46:53 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: linux-pci@vger.kernel.org, stable@vger.kernel.org, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Geert Uytterhoeven <geert+renesas@glider.be>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Magnus Damm <magnus.damm@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH] PCI: rcar-gen4: Configure bifurcation only on R-Car Gen4
 SoC PCIe controller
Message-ID: <aw_BNk1g8aa1qmPS@z790sl>
References: <20261202030253.135982-1-marek.vasut+renesas@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261202030253.135982-1-marek.vasut+renesas@mailbox.org>
X-ClientProxiedBy: TYCP301CA0044.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:400:380::6) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OS9P286MB4285:EE_
X-MS-Office365-Filtering-Correlation-Id: 51657b63-c090-4e3a-1ab0-08df507ab9ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|7416014|10067099003|56012099006|261028144727099003|261102123227099003|261022115727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	myu/FFKBBTKoLUSTP/8KujUWC7u4jesb37uq3Le3eF0gDGD/UMtEOsB1Yq/TEky2zDktCGE5+sJnH2+2gXuABRFU7MmBh60U425SE+BEJTJXZvzzM/c78S3wR5xcGrM8XhchQQlUk0tBE/pznlb76ExwrKvmoQmJ+p1JpS4zlf9XHwgw4xiVgFza0L/f6HSSLgUb0zhxawPIZynwjqoYJDsl4H5tfT0x+7ry44p0mxsI4y6lUGoq0cHIhRSqSoek6W6cCMUfm2pFupGZCv+3KVZiaSX6i+SLfBLm3UejshZwefrH1U/KR+gKC72yTyRJXnwL7Dj+XIAl5dUY4UnEH30fOhg3lw4I3Figuu2/eBNZ0WvPoNuyCc9Ff5bRneYmp+yiZg6ziHpbFOUYa78otogzhZqWxK5gEzO7kY7e6PzQ5WHPYkEX61VzDj0DDqmlPKjfr7saMWQ/3JFJBIkhoHrpjhCXHaFz4rfbrSFoIlhL7ApinfkJAYReLXyDzU9mIV0NDW6lUNRIMul6S1IsElXAyzotSaayMWSgJzzWVO4Rrv+X6fsVHnzI2jtzolru+7INDqbDwCQkTnFawvXJVbUawkesy8PAvs870+tDx7G/wkhrkG3Fsqq7bl0rd2v6Qd9z79leMpcbuiKjAbEm/nl3BO7zCoDDDq9XJb+KivQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(7416014)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022115727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?N2Fza01JT2I0OStiTXRsRGp6Q3h4ZGxVbjVWdkx4SUpwOWZYc2xwbG9SWGxw?=
 =?utf-8?B?T3VwUFJSZkdsYmxzT3AyVDBGaHhvZkk4K2FyNVVuZXphTEVESGFZd0JmNDNB?=
 =?utf-8?B?NUQ1cXhRNHQ5OE4vNUsrc0d1Q2thM2oyc0p6UTlLbHpFWlFENWJlM3RMT2ND?=
 =?utf-8?B?U0IrUVhIdmNEdWJ3dENYSHRHL3pDK0Q0UmZwZVhIbnFnYlc5VHZxeGgwN21u?=
 =?utf-8?B?MFFNMkZzMDZkalhMczFXemlZYXE5b0pLVk1HRVJkaGp3QVZUbXlET1pndjJh?=
 =?utf-8?B?Qnp6Q0xTbmZ0Um1VYmhpWnVaYnNkZ1Y4c3VrVzEvZmpkTHlUK1B3REJRU3d3?=
 =?utf-8?B?SUZIYWJKeGw2aVBoQmpXN0NROTRqcWhYTklEbG1HTzVLVTJJR21FVGE1S3hN?=
 =?utf-8?B?ZWFjOTJsRDFkbWNrV1MyL0pzMjQ4N25wdEFNbG9tQ3BybUlyZ2UvZCthRUdD?=
 =?utf-8?B?Wnh1M21ZR2c3Q2U2WTlrWXlZa3oxREJoSjBuYmg0NDhpajFSd2dOb05Ib3F2?=
 =?utf-8?B?djFUTk93dldkUjNUc251SDJML09ZTTVhcVFDLzRFOXNwTVVTWHhRdDVDbnVK?=
 =?utf-8?B?a0ZNNHN1ellkcHZaeTlPbVA0amZvc3VFSXREMjVCU0tqd0Y2eUw1QjlMQmdu?=
 =?utf-8?B?b05iZktuMEZvSEI5NCtLWi94ZHZMQmZoM0RENFhGWWw1T21vQ25wZ0VWVjhr?=
 =?utf-8?B?Y0tmQWIxMDQxdHRmU29lN0xPQTRJRml4UHJFMWJsYXZhdWZRUzBnSmtwNnlz?=
 =?utf-8?B?bngwcGhkdWhmN3BmTG9vaXhGclNpL0R2bEExY21DdjZPRjV4Vkd4VUR5SEFZ?=
 =?utf-8?B?L1ZoT2FJY3RzckxEc0J0RHZJZUVwYU85WDFIYXdYMlpDT3BpcUtnTDhHdXhr?=
 =?utf-8?B?UXdKalZvQ0JMSXo2SVpTV0hWdytjOTZLaGg5bzc5VkdIM3Nqdk51cVdWUzRm?=
 =?utf-8?B?MVhjM2gzNHNaOG1GL1ladVRZN2JTVytnQU1NbGtST0FnS3I1bHlTbkxFODBy?=
 =?utf-8?B?QVhIYU95VExrNFdoMkJWdGlEaFZtdlRKRGRjWXNiMlh0R002b1JzTFdYMzYw?=
 =?utf-8?B?Y0tDYUtFY0VCSFdwOUdva0xlNVZ0ekpqK3JPeElySWFJSzdyaFhKcTRyc0lJ?=
 =?utf-8?B?UHdiSVc2MGhiQjUwVmpQcmJyRkJ5MW91RVdUdVBYRWFQak4xaWFaZ1BhUUoz?=
 =?utf-8?B?bUdYUWYyU0p6NEwzL2VTQ2YyZHczVjl2ckJoUVZTTzJ4WnltRHpvZVZIeC9O?=
 =?utf-8?B?a1lFTXhMSVUzbGJkUHdCUHlXVjVPLzN0K0xPQzdyekRqZmhiNmNOZlRPeXZH?=
 =?utf-8?B?WGdOb2d0MG5jZXY4a3RFbUJjQUM3Y3JVZFh2d0dPbEZHZzZuQkE1REExek1I?=
 =?utf-8?B?YUlEbVdxZHUrNkVHMnFYTGZwMGxmczhGeWpHaDd0Q055SUJ2bzIreEt3UEw0?=
 =?utf-8?B?WFMzU2lxS2ZKWWNVVE9qQ1dZckVyQUlHQXdZNkgwSXlWQkhueXpudU9IdlVl?=
 =?utf-8?B?Yytlakh1ZGE2R21QdDdTdTRXTFYrVUwrVXgwbFJNUHU1WUQzb1BLQ3RnSjN0?=
 =?utf-8?B?Z1k1bmltMXNpSEhaUWdYa0IvR1hCSkl3eGN4UDZUb21tNFdFZXMxcFlWTnJa?=
 =?utf-8?B?cmxHelBHbzhHdjhORENOelhoZVMzcDVFVnJnVnZxMUZRR3EvenM3djNMd3NZ?=
 =?utf-8?B?aU1PQTV2NnJuaG5ycDlTZTcyOVpLbk9HdUY3NDVsS0dIOXB3RXRocFprYXVG?=
 =?utf-8?B?K0FGbTFqSjMxRmZuRFVkOURtSkgrYy9CWTNGbjNaSkRVQmJRdkMyREkycTgr?=
 =?utf-8?B?OEJpMkZFZlI1OTlNRlU4cUNmYjRQVC8xMUpscnhZMGNoOHF3a1VzRmpCdWNN?=
 =?utf-8?B?RmI4a25ZaG5CZ0dkMHlWM2F6OWxiSlNieTdSWnlEYVdRZ0ZEdzFDZ254eitS?=
 =?utf-8?B?RXpWQTVhQ2hDSFkzTVhuU2wraWpGQlh5SGJLaDlmWFRsajJqQ0x4aVBhREhP?=
 =?utf-8?B?U2hFcjgydXRRaXVBdm9BcHRnakRpTFRhOU56NnoyUkZHanR3RmQ2YVBndVlP?=
 =?utf-8?B?NDBDdlJoejhVWWxuT01Nd3kwQTV5T3BMWlVvWEx1Wk0xeUlFOHJhRUM2dnpB?=
 =?utf-8?B?QmloZURwVThocnhCUTdUcHRpZzZmd2xIRStOVzVaVS9EbWNoNmVkdk9wT2hk?=
 =?utf-8?B?MER5SmdaZ1VuUlVUdVhOY1dIZ3lFWnJISVJ1cUxLb0IrMGlNbmFKME4xR1ZV?=
 =?utf-8?B?TUhvelExaE1Lb0lVTk9wOVJsUEhoZlVHVWFmMUlQTzNPTUthQXhVdGIxejN5?=
 =?utf-8?B?bHJ0RG83Y1dvRGVxeThKdlpFOFllaTRNRkNCSXRXeXhTZ2xLQTV0cEFWR3ZK?=
 =?utf-8?Q?NFouvZkZQRHwb9UsM5WjHJQE1T0Anx0L8tTMQ?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 51657b63-c090-4e3a-1ab0-08df507ab9ea
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:46:54.6452
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nA0IvSjoVUNibtTle5N0J1N5jIAndK4FvKOop5TJ0nMFENDGA28nZ7xfwXU3+L8YQiE0hMs1e2qBmsZvFWjyPw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB4285

On Wed, Dec 02, 2026 at 04:02:39AM +0100, Marek Vasut wrote:
> The R-Car Gen5 SoC PCIe4 controller documentation describes the PCIEMSR0
> bits 0 and 1 as reserved. The R-Car Gen4 SoC PCIe controller documentation
> describes the PCIEMSR0 bits 0 and 1 as BFRCTNST, bifurcation mode setting.
> Set the BFRCTNST bits only on R-Car Gen4 SoC PCIe controllers, and do not
> configure those bits on R-Car Gen5 SoC PCIe4 controller.
> 
> Fixes: 3283c4db6009 ("PCI: rcar-gen4: Add support for R-Car X5H PCIe4")
> Cc: stable@vger.kernel.org
> Suggested-by: Koichiro Den <den@valinux.co.jp>
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>

Reviewed-by: Koichiro Den <den@valinux.co.jp>

Thanks for handling this!

> ---
> Cc: "Krzysztof Wilczyński" <kwilczynski@kernel.org>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Geert Uytterhoeven <geert+renesas@glider.be>
> Cc: Koichiro Den <den@valinux.co.jp>
> Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>
> Cc: Magnus Damm <magnus.damm@gmail.com>
> Cc: Manivannan Sadhasivam <mani@kernel.org>
> Cc: Rob Herring <robh@kernel.org>
> Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
> Cc: linux-pci@vger.kernel.org
> Cc: linux-renesas-soc@vger.kernel.org
> ---
>  drivers/pci/controller/dwc/pcie-rcar-gen4.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> index 2e640110e3910..ebc2957f6d322 100644
> --- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> +++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
> @@ -100,6 +100,7 @@ struct rcar_gen4_pcie_drvdata {
>  	int (*speed_control)(struct rcar_gen4_pcie *rcar);
>  	enum dw_pcie_device_mode mode;
>  	bool mrrs_256b_limit;
> +	bool bifurcation_supported;
>  };
>  
>  struct rcar_gen4_pcie {
> @@ -262,7 +263,7 @@ static int rcar_gen4_pcie_common_init(struct rcar_gen4_pcie *rcar)
>  		goto err_unprepare;
>  	}
>  
> -	if (dw->num_lanes < 4)
> +	if (rcar->drvdata->bifurcation_supported && dw->num_lanes < 4)
>  		val |= BIFUR_MOD_SET_ON;
>  
>  	writel(val, rcar->base + PCIEMSR0);
> @@ -1139,6 +1140,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
>  	.mrrs_256b_limit = true,
> +	.bifurcation_supported = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
> @@ -1148,6 +1150,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_r8a779f0_pcie_ep = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_EP_TYPE,
>  	.mrrs_256b_limit = true,
> +	.bifurcation_supported = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
> @@ -1157,6 +1160,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_RC_TYPE,
>  	.mrrs_256b_limit = true,
> +	.bifurcation_supported = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
> @@ -1166,6 +1170,7 @@ static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen4_pcie_ep = {
>  	.speed_control = rcar_gen4_pcie_speed_control,
>  	.mode = DW_PCIE_EP_TYPE,
>  	.mrrs_256b_limit = true,
> +	.bifurcation_supported = true,
>  };
>  
>  static struct rcar_gen4_pcie_drvdata drvdata_rcar_gen5_pcie = {
> -- 
> 2.53.0
> 
