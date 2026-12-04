Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353555;
	b=BNtd0oQf6ToyKpxWsW/3U2l36vX7Sf+rKRmuN8++g9bL8dHaPJcurET2ZX+vIvsNb9u3
	 kRb8w1nDseg2oV5Q409AAD435M/621cOGkH0A1CJfWs6StuVoJj/qEJp7ONBrsuEc4B3J
	 gg+q4s9Socf92mvYefpaPS5i2I+7aSUEoR654+dgE0742lT/r4u8rJwMrz980bVxfAmXT
	 Pz1e+mZwaNgJ5jcQqQMqgiDRX/ZN5LT6seEvhnz3TklJa4kAQaSvDelHokpu+Q+qdJA1/
	 TfT4LkBUZ0df3supDtNFmAag6imyNg53Hs2cpFT8W43OazT0wmIxeYdCGx+Cz8LeASA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353555;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=dLd7yfnqjkcEwojDxQ3/Uv9irBWKZVdgtu0mooZB8EQ=;
	b=oe1zbUUz5n5YQQJKJl5e7e7bCHhxyDKj7zP3yBg0MVse45/TyGXgjmYrrOvVTx3wEhxn
	 rU7YQHx/OQvRjhl6RLgiaiLMKhEanvH1EGYK7gLXCe3P+EwI2b9rX2q6+F2ICPWh5VdBc
	 d71CAAvNHZD59jKof8wSPt8BJIK72NFaAZp7R2WiW7lP1gAdTEx1OrOwSwSLIfMxy6c2J
	 9+sEFDaKrRuxqJ5gyRuQpCTjZFMH53QdHlt9GwIUHZKrXWLK2XXsdIkVOP9ZheaAFESyz
	 +T232oq6/D+3DsqWnifA7zdwQybYK8/2m4p+8bSFGtVe37aj3/mKzKTdrGLqD1qgCkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="VmwuSH5/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.64
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011064.outbound.protection.outlook.com [52.101.52.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12694606A6A1;
	Fri,  4 Dec 2026 03:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12694606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=VmwuSH5/
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UKaxkQymKqtJVgg5Fzm2SquaTghKxHQPVcNQiBlkpL+qKxtA/JJ8VNWQRXtUvue/zixKXwPYzXh6rQkorQmnLPM1f0zNMSLsej/a+v/1Cgu2YJz0A+BMGZ3Hh6O2kvESgfv4c1zH9azh4WTNYhUl0Xtf5AVVDY1Rgn6EFkwhQPJwAhS+eQYKiL4bpu0sWWOl9u3M9RaiaxA16HBzFnLK2EtzobLfmmC0wtF2y9fE6yWULoi3dOOnau4hrA/WdWvfCG8xxTbjDIHtEloCb0lD9/c5sA8dCc0viRNZZQ6GQhdiJ3bqR1VmvPa1GXudYITKhyOiw29YGiqkxVGwf3+C5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dLd7yfnqjkcEwojDxQ3/Uv9irBWKZVdgtu0mooZB8EQ=;
 b=SO1dxw9NihwuiIAEYdNBsydbeZOLGnhLoA4JqD3yRaSD1Azld8RABXcJJBfWOMk9/5YHr2ZU5Vu7CrDpdHqwp2uEWqTy7ZFzhYnL/VDZAvTc8YBjXWj4iDvKzbV8x63+qYRHsj0fwtI+x6d2ZYM736y1gK1NAz1gblIDDI1qCf5ikP4vNHRLt0lcPzp/99QAv8K9at2fyA4zaBUMn2SOVHe87nOrHcNGJ07yRlfvqt81gFamE2p789MBI4wucpjflkHFG2GxKFDqRiyT/YiJCwLQFjOFS11MnegdQeDO39F7urAEUC1PzXbmtLJ2kib5MaoAJkP+3gTGCBUbh06P2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dLd7yfnqjkcEwojDxQ3/Uv9irBWKZVdgtu0mooZB8EQ=;
 b=VmwuSH5/EzuGR09qHM1OKUxLsvFtdxybc9ydh1QWzRHecCEknUZEyIk2es3edd5oNOtSgl8kq3cioZOhXmk8NoShgVuTZ0pKBQKWFSUN8WgIB9ntsaiwPlsOOubz0tu+gkBSLqkfCSoSA0NqNgKrk6gbzwGPOPiMmDXExLzL/9lHwTv6c4Wr15Kj73llyDqrFpcl6zLN2mQzyafoM4AIkWsepUTyEVdYzOLB3xuhWWAVAKwu39kp9Zhi38jeAlm9O+M4bMGzPRHch/H2Em+Nw1LLMGMgmsSQNbWzmpkyW7LOx56DtpTkFM4yKK7h1zCeTqjNO8lx/IIxWIiYCxXHaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:51 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:51 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:05:16 +0900
Subject: [PATCH v2 4/5] arm64: tegra: Add node for the GB10B GPU on
 Tegra264
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-t264-igpu-pci-v2-4-e36cd85f4778@nvidia.com>
References: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
In-Reply-To: <20261204-b4-t264-igpu-pci-v2-0-e36cd85f4778@nvidia.com>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Rob Herring <robh@kernel.org>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org, devicetree@vger.kernel.org, 
 Mikko Perttunen <mperttunen@nvidia.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYWPR01CA0032.jpnprd01.prod.outlook.com
 (2603:1096:400:aa::19) To SJ2PR12MB9161.namprd12.prod.outlook.com
 (2603:10b6:a03:566::20)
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|MW6PR12MB7070:EE_
X-MS-Office365-Filtering-Correlation-Id: ee574857-5405-41f4-cff1-08df51b380ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|261009223027099003|3023799007|921020|22082099003|18002099003|261026140227099003|56012099006|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	2SoSeQYcMAN6mUxCZ0Ow0WjkqBI1eKwVSZIeseBt0OcSL60sJmefdLowgQXP1xrNNVTeTzZCUR6yxQJRWNhpJ2b4RSktvE2YR/p/w9WCGHbM8OLqrZUHQNF/5xyDKjpn1UPRh3y0/Jo0cnVqUzUlrW2GGGPZYxJyr2NbGkbGhp2jKlB6bII8fhWKWnWB6zG9oyXKnLg/eNEQCkycfPytd+oSuItcWAxwXzRZR51acCRIN7450Ks6XQ4TLkq8k42q3av2WGgWTdgtL0TgFj6fAc76W3xobHMoT3MuNQASdzeV8NhzRnhN3ptLjFmOc5xWzUbVeMqu/YKXZb8cOTPo/CEU6LvTEAgcEP+KJXXNI4d07Fzu58ulRcVEcsPCNjmPJrnwqsFsY3Ne4ypEuwVoiHs2cF3kUFRkJvQSPuWNoPnulduCFiDdS6bNLSrJ+aXBTILPf9s3cx8+EVYD1sFnWBmzHIZslwkoa/LhypBUaI1VJ35h1Og0sCHfbWEJovAzClzne/F+lTPgBD7zznHg6MDwq02Lk3UQkgjnxlt51IyBu0abWkdg8e6U7QFFp+ee6EIGcBti63R6mHkmeIW77gkYofDN/55rxlUFO+as4bZspL0lsjyXOSGkEthD+Ne/ws2BgKN49+LYcC2HsV06y7Sd0f8ocCfCGgmipIO4XA7MaK9eaSqc0hfYZU8nZOyUg1qarL4fMQtyzDVY/tel7g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223027099003)(3023799007)(921020)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?M0xhM1BpMkFMd0loczBabGUxSFhiWkNyUXlQU3E4d01Pcm1kZHg0VmdJYmFh?=
 =?utf-8?B?dTMrdWRCUTd4MUYxaU94a3BFUzhSeDZ3K1ozL2VZaHljNGJzVWF0VHRxOVRY?=
 =?utf-8?B?aW1QSTM0YlhSUTl0bzBiend4NGhWcno2T3ZEYTRxeE00WW1WQlk4TjVNUHkx?=
 =?utf-8?B?cHpyU2VDUTJRZkM5T04xRXByaGlCVisyMWhqOFJtWE9hN2FKZ2dQRmlvSk81?=
 =?utf-8?B?bjZPRVdBNm41UnJVUzBXaktRMm9CK2t4d1BQVUIyWmdYNTdGcTh5NnRmVDVG?=
 =?utf-8?B?YnkxakNkUFNkUzErSXlFV0FzRFBYQVNlRXBmTkhsZ08vTWZOeXZIVWtaZk1B?=
 =?utf-8?B?VHlHSUhmWHA2aVRrUXJGTzNmWTZWZGk0dkE1aXE5VzlsRDQ5UFJERjVEQ3d1?=
 =?utf-8?B?UXlYb2RVM21ZUERJMmxoQWNsMEZnWmEvZFcyL1Vscit5MVZ1R0tRMzRCNWZM?=
 =?utf-8?B?U0VBQkhFaWVCNSsvbmJ0RHVLWVBKSnF4czIzNU15cEVQUGczTkVIUXpyVENU?=
 =?utf-8?B?N2w1aHNhWmNLcWVzTVB4WUVLaHFPek1QSlNwZGErUDZSMytuMGdmengyVjBS?=
 =?utf-8?B?ZVRMeGlMeWJmS3RBdWhnWjJrZXZMb0JaNEsvSjBrc2RhRXVrdWRraDhHVm95?=
 =?utf-8?B?bzJNWWY0ZjVLbFBObWsveFh5ZC81V2RUbDVnWVR3TncxK00reDFKK1M0VXVJ?=
 =?utf-8?B?aG5heGxUZjRZS2VWVVNhWnhzQ3M4Qmo2ZE1jY09ndVozOVFEc1Uwcmk3YkJI?=
 =?utf-8?B?OFBSZytVclNWOXNQWG8vdlhMNTJBaTlkU05GS3l2b1lxR0RMNVJ3OTNXelFF?=
 =?utf-8?B?VW5UdFdBd0cxR2k5clE3OS9QRTZINjNGdDdPaXZiNUZzU0ZPWXE3M2J1TE9B?=
 =?utf-8?B?d1kvZUtZWmR3Q1d0ZWZEY011Y1VaR1VwMmdPYWN1SjBBcXk4VlNWSnAzTFlq?=
 =?utf-8?B?ZVVLWEJVYzVvZDEyUUxtNkhpWWdrbXJKSWFqYWx0L1M5NWZnbFVuRk56SDg3?=
 =?utf-8?B?YlN2emY2Z0YvL04veTltdWdtWHFJN0dZanhNbGp3NTVtT0pNaDBmVmEwd1VW?=
 =?utf-8?B?eTBwYzFrWVF5YnhYNnJUWWwxUDZLcERCeDduOEpFSlMrZm53VTg2R0t4Uiti?=
 =?utf-8?B?eU1aOW9qTlFLY0Z3eG54WjRrS3BkcWw5WGFxeEw4MDFYUitTY1BNU0ZYRzl0?=
 =?utf-8?B?eURGUm42TEpMT3BicTdEVE9mMlJLQlUvbjZ4d2Q4ZWpqNEFoRGduWFhvVjB6?=
 =?utf-8?B?K1JKaTJ0bHRTeU9OUUVKRnBuT0FBZFFqRnJPTld3bDZRT0xFeFhaMEIyN0Nm?=
 =?utf-8?B?dDF0UVZIdWFFT1hiTi85enVhMUF0ek1RY3JmWXRid1F0TTl2c21ZeTM1Nmd4?=
 =?utf-8?B?dHErZlhvWlBTV0w5UWZ6TVB5dEZ2SFdKZDViT3RlWVk4RWxmU1h5dE54Ny9C?=
 =?utf-8?B?aGdZWlFmN3BOM3h2d3ZDY1dscjg0d2pkTUZwbUNKcGRGWFJnaWxXV0x4Vm5r?=
 =?utf-8?B?VU52VVExWGowK25sV3pCWWtyVk1IdjZJRmthSU1pdGtsZHBuNjFwV2pGT2lx?=
 =?utf-8?B?UGFpclpPY08xd0xCSllaQUF4QUdxTFFFZ3RaZ2t0UXNZc05IQ3BIcGdHQ1dG?=
 =?utf-8?B?NzdZUXorVmNTaEpGUDNoWklJK3RRVDVhQlBONFFYWXByeXNGdktseVNYMG94?=
 =?utf-8?B?YWd6RW9ldFZjQ3lZaVhSNEVTeU9rc0NBMHQ0YTI0bVlBd09XRWdOSWxOZC9y?=
 =?utf-8?B?Z09hbTByeWx3OEZxcVRJaS83RWpSc1V0TllIbVl3WThuMkZnT3llL3JjVVpp?=
 =?utf-8?B?S1k5NjM0cXkzWlhDZDhtUFBZcGswNW45bkRldVhnNkpvc2h5SWhiYnpBVGdF?=
 =?utf-8?B?Rm5zU05xUTczc1piNks3QzVJUThyMTlXam5ST25waGpoREdDUHVaaS8xZG9X?=
 =?utf-8?B?SzE3WWw0TCtBdWJVTUZTd3AyWGtmSWYxMnR5T2szTmNnOThYYjlDNWxQQndm?=
 =?utf-8?B?UXJFTGhXbEszYTFJSDNxbE9OUm1hQ08yZVhveTI5Z05hUHpNT3Nab0gyZzZS?=
 =?utf-8?B?aVVJVHhTZVNlbVA1eFVSTlBVYjZPRlJiaS93Z0JsbnRKejBFSmd3c3pXWlhB?=
 =?utf-8?B?M2EvNkdpYVA1YldWS1hWOXE2dGtMU0pnRW9iNmorRmIrR0kyanV1d2ZMME9h?=
 =?utf-8?B?MHd1d2hXMzd0dnR6SWZwaHZSNERjM2x3UmlqNk41QWc5SnQzdkZxTklVUllM?=
 =?utf-8?B?L3ViVGdtRmZqb3R2bElQbFdpNmdoUjU0RjRoS0hnTUtTVXZab2ZEc1hGUzlv?=
 =?utf-8?B?OXZkVUFFM29oTUh1REVHY0UvY2ZnQ21Qemp6QVZFalF3R2MycDVQTUgrZHJY?=
 =?utf-8?Q?1yhD+Y8Z0CFOCRh1Sfx+125s8rnl4fYakeJQy/IzEInDb?=
X-MS-Exchange-AntiSpam-MessageData-1: JkGy747U7+tHoQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ee574857-5405-41f4-cff1-08df51b380ed
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:51.5108
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +1o7OREpr+JSFcacucN2l6Iz80NSCYwyJxl1R/DFgpZY7m/Nut+iTCybDALqxbZROZB8WR38k5bgAc55ZewLRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

While the integrated GB10B GPU on Tegra264 is on the PCI bus, it
requires a BPMP power domain to be enabled or it won't enumerate on the
bus. Therefore, describe it and the power domain in the device tree to
allow the power domain to be enabled prior to enumeration.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
index 5ab34cd09a3d..4c8b320ecc40 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
@@ -3597,6 +3597,12 @@ pcie@0 {
 				#address-cells = <3>;
 				#size-cells = <2>;
 				ranges;
+
+				gpu@0 {
+					compatible = "pci10de,2b00";
+					reg = <0x00010000 0x0 0x0 0x0 0x0>;
+					power-domains = <&bpmp TEGRA264_POWER_DOMAIN_GPU>;
+				};
 			};
 		};
 

-- 
2.56.1

