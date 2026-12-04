Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353549;
	b=j9eH6Js1k1RACg64VZ9kv3cAhlA3U/R0zCbSR7Yq43VDDnDs/XUEaACr2Kmvg9GUdRez
	 dof1Et9wWM38mn+kpJxhQjm3n93yQ64dz/pQtDg5ceMYhNt62C14j8aMx+y1kx7VEu1xm
	 gM29pClcWb0z9j0B+cVLtOVwXyNbF8KN/6bcn5idoe8IOYoGB+qc87Th2oeZGKfc+OuFW
	 ykMRFHFiHUT0kl/F+TGx+EcpLKCYr63xmWWjgRFE05W/ODs4byQpKYcEYJ6FI/xZB/BNk
	 os7rsSjfAX90pHW1axyw/Towf/j7hn6Sc0At+3LBfrSpp6+h5MsIdySB8QVTSUkr9hA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353549;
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
	bh=8mHDJwyDRonkrBx++S3y9C2gollvhJWAuk4VehpLE+Y=;
	b=VP2wuG9BvQBMaTEST3fwFv3gMbtCSRZcwn6IVB1j/9txIe1s4Q8IwfbI4KbelC+yFzBF
	 X15Arc2HzaCDZB0aTLuA7NCfakBdanzCWArvoN/BBZUllK3+QecbWpb1i/uAKvwl4mY9x
	 GhmGYq1ZRn6HvLrgbNSFWj67+h0pdgjQ/0awQBkjgxyJwgPQCfbRaYPMztzeGQ9xeMJh8
	 ZGWZ3TC7yids06n8VcaA6H5oSFTVdZQphXDrUBu/QqkrvrORxZ6t3v8jMzU5jot1hMsqd
	 mzSTTPvND2xgrurdn1Z533XyU07AO4WbEDL8j6WtTW5jMGVuNmSqT0AkC5jU3kQ78gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F6hCUt6t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.11
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011011.outbound.protection.outlook.com [52.101.52.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80CD606A681;
	Fri,  4 Dec 2026 03:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C80CD606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F6hCUt6t
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qz1ayUq1R5NgD9GQXd2a/pzS+6rIUtPxcee5Kq1tIdotb/MuWlebBiO0lDolEsdSs9lR8VjmBqeHKnqOlOQqVdpNfmP5g67qV0DAyZeCSN+FgH1rfPxQy2+wrwgmxOrpLn8NviTNX0afc1ldPfB0Zq7axnH+wfysGgNaugAUMVEOFbuMOJJj7vLCnjz9sMg4HVU8H68jCY7ttbhucyLlUVULxcnZ7MISc+Djv5qkrOVwLxjrplpUdqLJAZaKpnntVd+Rmf/0zntomF1QL3vfRk8G++71fTGFAcKZwmJrjvOdfjcCI5qH4KEMxhJbbhi23LlLVtvR+cqEhWBwsRNQhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8mHDJwyDRonkrBx++S3y9C2gollvhJWAuk4VehpLE+Y=;
 b=UhyoxuAzK5WXYtjw37Z8bhqfgrDpPKVxoAkv0VDeMr+G6YM1HhE2Ok2SftEwBbJDR3HoweqPUXAUlZTvdprwFpcD3iBxh7B0GHAiSYR+OO7LEcc0OXLDftNOM4j3/rJ4LjTSJKookuxEjzzsVE7TlHwcEGwCx8w1Mx/DuFcGbnT8Osg9ePl36AvVhAsYr0LIxtHC99lvaaqs2u64CTcNIAj9Afq6CmS4zQzv4JuynCGAg5OKn/KrzUaM8S2JzAc94Gu5jVcffZZCQVSZhMSZ/WBub/EcrUY5zxSZ9f3mLYC0eiHP+NnOEYOpX/Vgs97W82WaRiXUsJiLeJBaVc0viA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8mHDJwyDRonkrBx++S3y9C2gollvhJWAuk4VehpLE+Y=;
 b=F6hCUt6tywtc6xvCDCxvYrU6lRKy3567mFDnMOlmWrfYoQN+i1CoAwlzlddsqlHQqJV5i/EXv8Ck/+Dpgp2dLFDhkz7xMXhY+l46QEpH1Yrakjcvc6LGo0Ii1nFzqUewxuiTUujSsUmZInlB0XufDpVqdfL0YU3nk9WYuHxLBYN1ynmjtj8iVQ3UjEP+iY5XuP5tQYDibWZP7dLpUnwbUIPG7SkFZgqC6OWseWZ/0Yzxy+JMlNGim2cy2z6oyy6NjNTUr9IEH8FOH8aqbaj3yEvU3bQfa8CcIf00RfgfZPwDeRl/jX4otDJvNuyb0eEx5S+7pCrkvlCksLD52dzE+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:43 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:43 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:05:14 +0900
Subject: [PATCH v2 2/5] PCI/pwrctrl: Add the Tegra264 iGPU to the generic
 match table
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-t264-igpu-pci-v2-2-e36cd85f4778@nvidia.com>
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
 Mikko Perttunen <mperttunen@nvidia.com>, 
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-ClientProxiedBy: TYCP286CA0286.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::18) To SJ2PR12MB9161.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 035a9dc9-dd29-4aec-2b85-08df51b37c55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|6133799003|261009223027099003|921020|22082099003|18002099003|261026140227099003|56012099006|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	bwoL8XipVA9M8QiktDIFJexmn0zvOhmYqC8qu5DB9RdJ2gRMo+AHoxkd2Gr8LVdD5N2BwQfqJScO4qdnAoKJFcF5zms0rEvzRmsiuVMkBic6Zj2pwGsfQ+Bu1ekOSzajQMFyceMYXmOWKuQZ/e07DhLfZovPQgC+JEo6q6c/njo7cl035IcEOxxkxVRUwFqJVBsnbjKAH4i7UQV+1Q0mSvJTooGQDPb+PRQOl5SzcvyWpLFXu2z3NZFVjXHKZ2ajUcg+k6HmBVzIALKx6b0CLUQg3Ja+qJa55NRlGNhiWAmTuliPWnPoF3V72TeXyfBAQbh9/4mFNZZLvVOMF6jgfUIR22QZFmC8/yNPMVvbAItrkdZeLtTnOe02J3FnvXgvBMHyiEBKHwd5LQCjxe9jBk/DoC46DVC85TpJUpsvokFEXxcmIBDdcfeYjZW8M0pcwTrhjmPPlxF+5UmGbm+VNY/IDKdX7Tnv/1ZOcBjqLzmpe5TDtBpr9nV/qZw6RezqU31/SUYJRQuFq1XDVxu9ZDfB7IfMkUG1Fh5dMkNU1fz9wliaX1jf/xUdaYeCws2Vgw2tAPAuYP8PKCvzrFk8spLSmCIkrEvKipgsXNhFlMWNIDX0LI2l3rhbsZkQvsRlipoNf6svyIP/UKGcwWnPeEB1LzX1XVgkkX9C0o0cnleZDKceADtr/xJ31jddKiFL22SIbGhgi581dLppG8nkGQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(6133799003)(261009223027099003)(921020)(22082099003)(18002099003)(261026140227099003)(56012099006)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXpmRDdUckRudHNkcnp6Zk1qUm1NME5ON1JPT1RvYnlsSXB4aVIrVE5xQjNJ?=
 =?utf-8?B?Z3dWZk43NXNLaThMQUR1QWpVTTE3a3psNVRWU2JjT0VOOTQ4cWRzeE45cXhx?=
 =?utf-8?B?a0w0K0VGZ2x2cUNJaEV1YUkxU1g4K29jNWQ4aDBvSklZMGdwb05GOTR3UVkx?=
 =?utf-8?B?T0Q0NWFwKzVaaXpJNE50a1hSN0c3MkZJTmt2cytFdlIva3ppbnYySWVZbmZw?=
 =?utf-8?B?RzEzRzRGOUNpZ3dwUkI2VlBxUUsrL2xMQXBjU0hVeHJKaDh3YTU0UXdNK3Ra?=
 =?utf-8?B?OEpyeFBKUDFhWjcyMGdZc2hVa0g3NGtNNFI0eWdDdXVubkFsVUxMMUxLaWd0?=
 =?utf-8?B?Q095NldKK1o0a0ZkU0g2aUY2cWprbnhpdjVEejh1Y1RzWDRHV0dCWDNrYVZa?=
 =?utf-8?B?blo3bWpVTEZaQ2craElEUml4VThQYjJWQjdMV0xMV2hwVUgyM0twakh4TWlF?=
 =?utf-8?B?dlFaRVRhQ0Q2UGFjcFMzZldkaXhjdzJvdEk5VSsvdFA0MWlKY3B5RDJKRlRV?=
 =?utf-8?B?WldhSEh3L0IxTlJxeEI2Z2pJNTZoOXFVN3BuY24vazJueFJRVi9tYWx6WHZK?=
 =?utf-8?B?RlJkNmxYNThubzlFNit2UElGb2R4QUtVRkY0VFM2WmhYWnZySTZBdkNTUms3?=
 =?utf-8?B?QXJLaGFLakk1VDlTbUpwN1h4cDBjcmszOW9rOGlwWHJBa0Y4UXdWMU5WS0J1?=
 =?utf-8?B?ZVNtSWtLdGdFd21rUDVDcWtvMzc5ZktFeEthVUJxWHRqWmszTkFvc0FrcVpt?=
 =?utf-8?B?K1ZqRzZkVzg2NkJIZ1piUldCaGQzN1hrNVFROUZrMldwRlhqeVpvcEZQQUJS?=
 =?utf-8?B?K3NFSHZzUC9TL2w2NTRrbmI5Q3R5d0hSNnpEUXg3SzlkNEVkVG1XcXllcUpX?=
 =?utf-8?B?SmlqbHI2WGtjSWNHSEV0ZmlvMnNXV2hlblVyWEpLRE9rS3lQdkVRMjViTjBz?=
 =?utf-8?B?ZnFWWHJvK1ptVXJRN1RaTXdhN2dtb0ZBb3B1Y0xGSTRacDJvQWZBRlJjYytZ?=
 =?utf-8?B?WjZIZVZBMnk1ZmhYbXBwdGdqc3l5WWpBNGk4RHZSYWZOclVHbFo2UStCNzRV?=
 =?utf-8?B?bkE4OVRDMTFuSUhsWVA1cVd5QlJsYVJJR3lRckFEUzZMczNzZk9qQUhQdnZM?=
 =?utf-8?B?WEN6WDV3Q3dhUWxOeUhiYUE5YVJvRzhUNWxQRHNlWGhFL1BRYVNWMjNJZC9o?=
 =?utf-8?B?aE9Ob0dqM0ZVTjJVQnlYWFVQYUlaRnNpeTM2ci9ERTNuSFJLQ2FNcms5NTE2?=
 =?utf-8?B?QWl3Uk9TNXllTEE0NU11bEpHM2lsVC8vZ0JmUkF4NEFaYUQ0b24rNEwxK2sv?=
 =?utf-8?B?dUlHL2JiaVRaSkZXZi9FaCswWXJjSWNsc2ZIbUlZRkgwMU5icmRWWGlpQ3Rr?=
 =?utf-8?B?ZFVWL0dPMXZPcjJsbXFMTEJNcXJncjJ4bnZHMWlCZnE5SE9uL3dKMFdZYjRv?=
 =?utf-8?B?d0lJcWVlNHB5VFFMR1RwaENmc2pWZEFuTDdwek00bjA4WU5NeWt6Q0U3c1hP?=
 =?utf-8?B?Y24xdFVGcHIxWWdoL0xFbnZKakV1R1NUalNtU3h2VzgrTGJnbVpjaXM4ZUla?=
 =?utf-8?B?bDB3cGpPUkhpTmo0Z1dTNTBOM1dnaHRtaGRLdGNsT3BiR3NSZHFPWDU2Wmpl?=
 =?utf-8?B?cFRLWWxIQThkMG5JNEc2NG1qQ3JVdUF0VDhOSXgvZlU4Ty9KM2xmSWE3UW5E?=
 =?utf-8?B?RUE3SjZqTU9XaFlGR1hzbUhtblR0UTArT3V2bmdiTCtZZG5zM1Y2R0JWUktr?=
 =?utf-8?B?aEllM2J3eDNUcGVrb1pCcitIUWdxLzlUWnBUS1BpMlExZ2FCWFZneWkxL0E5?=
 =?utf-8?B?dm9HRFpQWFhBanpyTHczWHNZUWZQNDJlWVdvRThSK0xNeFpBanlRbE80aGQr?=
 =?utf-8?B?cHVEL1NWWEhXbkFJb0hjc0pKaXlET21PNjRVdHZFV05EN0llbVNJNXdqRWZn?=
 =?utf-8?B?M2dDdlErZTlnQ0FoWTEyb0tmVlF5eUxYZmJLVENONi84R0c2Y2ZHM20vWlhY?=
 =?utf-8?B?UVFOTmFIdTFSOU8zd3dweGllSTE0Q0ZZeG8zaGNVd25LQXlpZDJKaG5IR2VC?=
 =?utf-8?B?VW41andDR2VXU1kyYS9CYmVNZlh4eFArN0dUdzNUenBqTnl6QmNsYVZiSzNB?=
 =?utf-8?B?Rm1UbUFRYmkyWDc2QXpNUzdERkdrZEdSTm9HTWhneTlQNlgydTV5cm5nSE9m?=
 =?utf-8?B?dzRkalFaQnFQMjBERnBJZ00rNG1hWnBNRG9wYnRQVEw2cnhPNWJqUkx3NFds?=
 =?utf-8?B?RjNFcGFjVFBkSmpnTmtmeVVtaVBiYkNrQkViWW1CQmtna1BkVkVIc3BuVnAw?=
 =?utf-8?B?dUhUam5RUFVQazBKYk8zUXV3cDlpekE0RWNhOTUwN01KdktZNWtZZy9qaGN2?=
 =?utf-8?Q?aBu5DNKpCSKGuDIpUqk101ELifsf0bqT0B4/HNar9HOCQ?=
X-MS-Exchange-AntiSpam-MessageData-1: BzkXpkOWJ6lAQA==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 035a9dc9-dd29-4aec-2b85-08df51b37c55
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:43.7903
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yttsl8IsM7NzLw6yEbjilXb2t/u7A+qDk6+1n37wzt32AWT6MI2fEWMsP24nXMPQvpkFQpToxHiqrV/cfU664A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

Tegra264 exposes its integrated GB10B GPU as PCI device 10de:2b00.
Its power domain must be enabled before enumeration.

Match pci10de,2b00 to let the generic power-control driver bind to the
GPU's platform device and enable its power domain before enumeration.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/pci/pwrctrl/generic.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/pwrctrl/generic.c b/drivers/pci/pwrctrl/generic.c
index 04aa52ef7fe2..9c0d3baafb95 100644
--- a/drivers/pci/pwrctrl/generic.c
+++ b/drivers/pci/pwrctrl/generic.c
@@ -118,6 +118,10 @@ static const struct of_device_id slot_pwrctrl_of_match[] = {
 	{
 		.compatible = "pciclass,0604",
 	},
+	/* NVIDIA Tegra264 GB10B GPU */
+	{
+		.compatible = "pci10de,2b00",
+	},
 	/* Renesas UPD720201/UPD720202 USB 3.0 xHCI Host Controller */
 	{
 		.compatible = "pci1912,0014",

-- 
2.56.1

