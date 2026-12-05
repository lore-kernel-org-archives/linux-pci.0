Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.240
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796444496;
	b=fclAtW1SHAsI2RRBCmdDtRUfyqTgGv7TfxT5xISjHjpNq/QuwwtnAISJQ7A6PhbPvzQs
	 cXXenGmOyjcjTX/T3vAMA2t2CVYBLh7bMk+i6GHLULRkMrFHXrl4E74IGKYc4/XscQ7+b
	 EMKhV7720wm88Ji7pU19DqDlA1NVrJNHQDFCpTNCAsT5RKfzexXLnsoTBqDjExKL6weqw
	 WUBNgP6sqxxDYe50VkPaEyUoySNtR4JM9p45c4EvGmP7cOh3s8m4K4giDztnlm4ANNZaC
	 vjBYki6MBhpOEtr58HMSOAxyqnaTKhMKvF9aZCPqBT6fov9zmuo53s/Mr3RSmLRqlPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796444496;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MDID:X-PPE-STACK:
	 X-MDID-O:X-PPE-TRUSTED;
	bh=nhI8r4yh9D5HbfjHoI71+diwNVakvyRhxrO1YPdL1ro=;
	b=lDxBrruz7BE+wst1uCwNmHQX1mB29fqL10Wscxfu7wfC9EbMRjBIc4iWEQuAOGanhbug
	 HAs9zyebiinS6JoPZgDSapa9nxhHfRalOUoV5tt24Hk60hNmWNQHFn3aOTK1C5PsKDang
	 QzSuU1HEsvk6EGP6r8uzUWphHL36I03tgUUjpwPCRHjd0MPTlWBRU2Ur2aUdnsgZl84el
	 JxF4BaG9udXcbjzPoEXsRiKefCwr1aIzQxZdKXyQZeCarml6vEAfoOIe0gwj3G6YqeXaN
	 XWLDHGm7UlpY4xfQ7f69H51BNPAQvfPicTDcI9Z1qqYKrU0QeUkV9+SkiyGVlN3d4ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=lamco.io;
	spf=pass smtp.mailfrom=lamco.io;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.189.240
Received: from dispatch1-usg1.ppe-hosted.com (dispatch1-usg1.ppe-hosted.com [205.220.189.240])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE68606A683;
	Sat,  5 Dec 2026 04:21:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE68606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lamco.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lamco.io
Received: from m0423796.ppops.net (ip6-localhost [127.0.0.1])
	by engine.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTP id A0CC180060;
	Sat,  5 Dec 2026 04:21:29 +0000 (UTC)
X-Virus-Scanned: Proofpoint Essentials engine
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11020087.outbound.protection.outlook.com [52.101.46.87])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-384) server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mx1-usg1.ppe-hosted.com (PPE Hosted ESMTP Server) with ESMTPS id 717238C005D;
	Sat,  5 Dec 2026 04:21:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b3rmXhNoXtjst6JuEcCwqgCtTJbcphYrHeCOjfyHb8+KDw6+8KsiB1ruY/mffzBqOo3Zavsn+GMw7UYWlf1Ls6tU5po7xfrSqg8KElCTxcF/BFa6rrlznV7iBGUK+cSUwhOsQ1yKlVA0A3gGB5jkaiOLypdNkct6tv0ljTuLmGZ7hAcH90QSzilm7QSuytiCor0CUVa/5KEsh4EzHvjQ/gN2mujr1Zy+7ec2KKEolpnJiglQp0QcrXEd9jFCbXQM0kVU2d5yh3MJ4TacfHjUNUmyp78g593nXNFglKM4+U/1bdlvgqgObVcly+R0WLG2VkeWLTlLf5uuTW5P8ErdKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nhI8r4yh9D5HbfjHoI71+diwNVakvyRhxrO1YPdL1ro=;
 b=fm3dVKAwEQCRNzFJFaa4B8zuBKGsZfOmvLiEn9UfmC35dgZjapWu4YHO3irUrecc3h/mlgbeqdAI6+3u4Z6G+/axv2FjUwe5SXD8wIUqsir5+v9YZgSbyMSPGKl8vVj9rYudKxGzI7Yu1k39VbjiJrbg3QXLlXSpRcttudlggQP4ytbnOkeDfGMK15d81RSF2MEm77KIqArahXqFVFlYpWwmhHsLJQtG/fSzIaHpkg2jHk1DkRCq0jtWx9BObA7xjiFPPoJ05CPu+iNj+EjmB63G2VFU2deNV0+HdQ8QpBKISy7qGZLSeYuERdmTmZqtgd4Uj9vxkzJil4UPlr6yiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=lamco.io; dmarc=pass action=none header.from=lamco.io;
 dkim=pass header.d=lamco.io; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=lamco.io;
Received: from CH0PR07MB9822.namprd07.prod.outlook.com (2603:10b6:610:190::5)
 by LV3PR07MB10496.namprd07.prod.outlook.com (2603:10b6:408:23d::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 04:21:25 +0000
Received: from CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0]) by CH0PR07MB9822.namprd07.prod.outlook.com
 ([fe80::87f5:6b57:7b0c:97e0%5]) with mapi id 15.21.0662.007; Sat, 5 Dec 2026
 04:21:25 +0000
From: Greg Lamberson <greg@lamco.io>
To: Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] PCI: Don't move a window's start when it holds a
 non-power-of-2 resource
In-Reply-To: <14697f43-d43b-886d-7cc9-36f96c3f100d@linux.intel.com>
References: <179619168710.49678.17788537403657229665@lamco.io>
 <14697f43-d43b-886d-7cc9-36f96c3f100d@linux.intel.com>
Date: Fri, 04 Dec 2026 22:21:18 -0600
Message-ID: <179644447830.19858.10719557155639455044@lamco.io>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH2PR02CA0010.namprd02.prod.outlook.com
 (2603:10b6:610:4e::20) To CH0PR07MB9822.namprd07.prod.outlook.com
 (2603:10b6:610:190::5)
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
X-MS-TrafficTypeDiagnostic: CH0PR07MB9822:EE_|LV3PR07MB10496:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f585ffe-209a-4f6a-1c31-08df5287395f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|366016|23010399003|376014|4143699003|5023799004|261009223027099003|22082099003|18002099003|260925021911599003|260925022911599003|261028144727099003|260925021311599003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	LphorqjHGdAND9kocyweVdvoo3y10QZZ+l1j5rCubqi9CdmtP42IR3qAZdxzFNX1etMhYnUbeU+LAnJlpYBmPBat8BvJZrDtufd1pKPAcyMPMjH3YVcNlfYaSaJ3VDgNBishgjRm0+N5lQfMsx4aRy4F+r5ljuOohwoZCyTz9uTOU94+rrXTv5FoXCL5TeUD2oRbWcGOGkVy3xvVRxpX9lxxOw3hW4ObKWHanZRryURyHi5wCjDcPoEJsycVhsByxgGoK97RZn2GRgsewYPO0en9Cx3sHr+zU+7hDjB+87gfUicrzPNai8c7jaTz/M0rF+JCtsy/1jBMMFH3qqVmo0rbeYF2VTTMTl+4Zey9v3lTD0yRN4F51PVFdXYUZMohPcrt2VOPPFoeWV8JpfBBReGJPG9KIavpMsZ5gajHFDn+L94K6+SPcMn18zYVy8065iek1iYkv9e60yoHCfOba3XDULaSb0A11SURBYvTqOpcZUJUhetJxgcSBrNrUP6bTd0Q/wqclrD+fnHHfP/pFNprPuE5kz19kNdfPGylKe4uMrYgJ0jpmfwO4nGSXP4ghy1MB7lwLIaqYD6yzPRes6kHX0ondpStcYTMfWhUdKWff9ZAgGWJJAV3e0l88V+N
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH0PR07MB9822.namprd07.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(366016)(23010399003)(376014)(4143699003)(5023799004)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925022911599003)(261028144727099003)(260925021311599003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cVpEWWFqMnVwYUF2cG1jOUxyYWpBSzNKNktFRWlQeEJrMTd4SmRnNW5PWEF3?=
 =?utf-8?B?TnhZTnJBSjd6QUJKN1RVSzVlN2tkRTA4eUlIM3dxRVpRem0xalY3TUhNRWVv?=
 =?utf-8?B?RmFVUU8rRDM1UVFKQ2YxZEFZZFE4VmcvbFQzVmtJTEZycVlKZHA4WkN5bXFF?=
 =?utf-8?B?OWhWSStXMGVYTWF1bDNLa3JDWUtNV0cwM0RNbEh2am5zd3ZmeWw1a0kwcE5z?=
 =?utf-8?B?OVh6QjRmZHlVdW1Rd3RHR1BvWXE0WHdQVTNsSVpOU2RBWlZCTmwvQWZ4enMv?=
 =?utf-8?B?UTUyUXZCbStaak9KZnhUWXdXUk00UTlydmMwUDd3emNWeWlIVm14REN5Q1kx?=
 =?utf-8?B?a2h6Zjk2QnRHdndHRjVZcU9JRHBQNDJCT253L3NNNWRyZUx1MGN3UmVyTDY0?=
 =?utf-8?B?WGZWeEdlejRnU1hPL3NrTHFVMTEvS3ROVVh1SXB1R3JncW10eWNLMVY1b0xP?=
 =?utf-8?B?eFNDalY1dGdXTUFBNTJEbEg4SGxWZVRtaDZSTWJEUWxROE1OYS9SMWV3ME1E?=
 =?utf-8?B?b2R5Z1FVaTQ2Mmk4SjdnSGJkNTJIa2xtbnU2NGhyQ0MyM09QNVhEVitKWGgx?=
 =?utf-8?B?V24zQnR5ejErQ0RWMThRVEZhYjk5K3Y4RnVlU2ltanN2Wm8ySTJaVUQ3SUxQ?=
 =?utf-8?B?WmpPZEJjZVZ3dEtzTXI1THJNNVJQRmhzZGFmNkFhTzFqcnZTZ0N2V0dIL210?=
 =?utf-8?B?dmtkeDQ5NkZ3dlBqTzRmQnBKakJtMFc1YXdsNUZPbSt4M2dndlRmUDJ1MVNw?=
 =?utf-8?B?T0l6eTZ4VEd1RU5tK0FvRzNuZVNaK2NFRk0yMk1jL0ZvRlF1VFovTG1OeUk4?=
 =?utf-8?B?VjNEekVKU1p3MDFoazl5bHUvbXJMTXN4MlVzc2dXa20vOStXZ3ZlSUgxNk4y?=
 =?utf-8?B?WkZMSHBFajBCVXd1NXpjUW5FL0g5Tk9iQ082Q25abW1PRFdsdkdvUlBWTGdh?=
 =?utf-8?B?MHZ5OTNULzNXZ0QwYitsRTA3LzZnalRUbXBGU3dZQXVyQkp2WXExRVk3NFlI?=
 =?utf-8?B?aTFVVTZNMmpSTG9aNG4yQzVyajEyWThlam1Lb3FYbEtNS0R5RVpMODcyUEpD?=
 =?utf-8?B?SDU0M3dGSER6aThrRUcyb0pSa1JpT2pBQjV6YVRlQkl2cHM0TDN6NGdjSjZo?=
 =?utf-8?B?VithSFVVazhWZmRkbVFUZndEUGVuRTg0dUpBREEvSTM5blJ0R0ttMTBQd0lI?=
 =?utf-8?B?L1UvWk9aejJwd1BYd1pDMXhSMlpWOHE1UDN6QWc1emlDN2dJOWw2WStzaHYv?=
 =?utf-8?B?d3RDSk9mMm1LYmFyRG1vMFJONS83YnRXU1E5YXVmZVNLYWNyMVk2OUpwcndW?=
 =?utf-8?B?YUZJOUlHbSt2WkdicUtPOWlDaDZsMVdMNkVFOHJvL1NMRGlySkp0N3FCcnZP?=
 =?utf-8?B?eStJY2hJTDI5d295YnVCYytML0N5d3FoL0ZuNFgvUkdWd0NLd0oraXV4ckU1?=
 =?utf-8?B?SUxXa3lYQXdVelc0clQ3Uk1CRW5NdVp6ZmxDSmJYcGFLUWw4NGQzOHhCbThy?=
 =?utf-8?B?ZE40cW83clNsamR2NU4yY3U1Nk83RmlGbjZDVmRnTzdmS3NCRFZPUlVyYnZq?=
 =?utf-8?B?WUhoUG4xZ0kvOVdwT2NqWWFzWHJRYnRHNU04bTVlUjNmY2VVWG9yQWxvdlcw?=
 =?utf-8?B?Vnk4UERtWU9Sd1hQR0lLdW15aWFxWGhvZnVoWk9xZFZQQlRrVzdlenk5aXpv?=
 =?utf-8?B?aEpJT2s2SzZKUm1rV2tMT1NqZTFWdnhoTEhQeC9La21hTEFibllxdjNGMVF5?=
 =?utf-8?B?TEdnejg1OTZlQWc4dXJXWGw0WURZQVNOZWM5NFk3RjBpN1V0Ky9OQTMrdXBT?=
 =?utf-8?B?c2p3Yjh3b1BWWnJ3MzIzK1NZZXVsNHEwWWhGOTZjbFArMmtBUmRnTzdsZ1NQ?=
 =?utf-8?B?WUZwVExBL1hxZlJRYmM1WllONllBVjlGSkVMZS9DanJhTWVMdW1ud1diMjh2?=
 =?utf-8?B?RHhTWXFVRFBpekNTa1lrNUYxdUdQenBQSDM5OUk4WWluSFlNNHd1UVUvMGVy?=
 =?utf-8?B?SGtMbjVZQk5oRy9XSWZBdUZIeVR4WEZhVkdpN1l1TWJ4dEpuaEdzMEJCK0NT?=
 =?utf-8?B?SjNXOWhKWXZ4bW5waVZyTDZrQWF6VkhjbHJ5OEwvZzdqemVjMkFLeXV5Wis3?=
 =?utf-8?B?RWlMeklCSmxVMUJXUzI2TThWQ0k1djc0aGsrc0M4QjBsVk5vRkNLT0dZM2FW?=
 =?utf-8?B?K0oxbHJibm9KYk14WWphRnRMY3NmVjgyOGZ1aUV3a0l4c0kyd3ZFNExYajR2?=
 =?utf-8?B?eWdvbTIxcmtWUTZzM2N5UDZCSXcyY1gwSlM5ei90R20rMmlUazRUOXc2NThG?=
 =?utf-8?B?ZUdWSlBDNkFSeW1KRVpFaFlWMkZQV0U3VjRlalJHTEphMEdmeGw5dz09?=
X-Exchange-RoutingPolicyChecked:
	i/4pKQI5WhG8zVwiDGFtKT2q4a8Q2Y/MfDxEJSDdejfhK1EMFzSYU+NlrQ4n6k/+8WkGET8gEw5zDYtzRRUtcv4BU/ma9tDdAK03TAb9LeX2HEzAY2eA0tuCS28vF7RseoRhWmdAmewGaG9p5kTNAdZVgWe4EtBIKRpoVSKiTaj4ZLzuDp52OphgWjZNZ/rFQIkI/3UmPIX8F2beyI8GNsJ7d/A6AnIUPXWoNuDlHxA2/TwMuVD0yjOUMfX4BXPJrvyChU6ol1phKo7vta9/GPQCMk/TAO3AusN1QJuE/XuC3UhhKYc3mIM10iaiLro2QGHivYg82mk441PprnMs/g==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	/mo+9EcGSCS/I0NfwNfmm3lM2tr85YAouhMhTgs4FqvckSD2w7EbyY9sD6h6jT3cDF0irGKz8XlsWEuiShELMkWRSxBCugcSREeXU0DmFvLunxi4NTeqnS/VwEMdXnXYkX6s8xKnOCbLT/VMpwUQMek2uK7YsOgX8N+NFbSdhq/eYuyNqj8FzT5weKiaFN8FnX79cqbM9tA5R+2mWbtAMstZtgBJZj6wzULVdUWOL7Qtz5wRGKW1wQi91+DNgrn3O7wwBWvxDI4yORQI69eACzW/uELrlqj75r7chSPc2go8N0YQiRmb2RE6WBMVlnRHPoTtYhbYojvIdlWx2WmE6hDTfDilGKQzyOg3VjKMsiFus8uUT4UNXYtBVAoiiXYJ2qtZgGPhUY4sYrbG6bKvFdJIgp7ecToRMmZLaPhzt+X87IxqNFZTFLb1tbtg82MRtQM6x9+kG05TwEefaRyYcLJ1vBvveSVm6DiHa3lCYenNFtgcdFyMbShWmSP53yI+eBpAzJ7V2l8AhYItrGd+ruzQ1lp2bc0vLXr8GihSbWa4Cdd6AwWd1MDGxS2DgJoIvGo3x+hfLsSHZW2jCP4OiFcxMx8ePsuc/EmSFNnTnpM=
X-OriginatorOrg: lamco.io
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f585ffe-209a-4f6a-1c31-08df5287395f
X-MS-Exchange-CrossTenant-AuthSource: CH0PR07MB9822.namprd07.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 04:21:24.8975
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 41970caf-9d15-4ba7-bce3-02b104df56b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QRAZhsPDHnmNFGezURYjeio79mPbu2mIA3oRf7DWmOQpfeZLeHjlvLQQT/Q83dc9
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR07MB10496
X-MDID: 1796444489-mjxrXLLZ8m0D
X-PPE-STACK: {"stack":"usg1"}
X-MDID-O:
 usg1;us-east-1d;1796444489;mjxrXLLZ8m0D;<greg@lamco.io>;d5d2f66e84e8b4dfc0a4e4ecd43d31e5
X-PPE-TRUSTED: V=1;DIR=OUT;

On Wed, 2 Dec 2026, Ilpo Järvinen wrote:
> Have you tested if the PCI resource placement generalization series v5
> fixes your problem:
>
> https://lore.kernel.org/linux-pci/20261106134341.39493-1-ilpo.jarvinen@linux.intel.com/

Yes, it fixes it. I applied all 14 patches of v5 to Proxmox's 7.3.5
kernel in place of my patch and booted it on the same machine. All five
VFs come up, VF BAR 2 is assigned at 0x9a00000000-0xa7ffffffff, and the
"not enough MMIO resources" line is gone. The B60's windows now sit at
the top of the 64-bit root window rather than where v7.0 puts them. The
other devices on the board bind as they do on v7.0, and the log shows
no new device errors.

The Genoa report in bugzilla 222074 made me check one more thing. This
board's firmware marks 0x1860000000-0x18801fffff, at the bottom of the
same root window, as EfiMemoryMappedIO. Nothing was placed in it.

There's one thing I can't explain yet. The first boot of this kernel,
a warm reboot from v7.0, hung for several minutes at GRUB's "Loading
initial ramdisk" message with a frozen cursor and left nothing in the
journal or in pstore. A power cycle then booted the same kernel
normally. The command line has "quiet", so I can't tell whether it
stopped in GRUB or early in the kernel. I haven't tried to reproduce
it. I'm mentioning it in case it matches something you've
seen.

Tested-by: Greg Lamberson <greg@lamco.io>

If your series goes in, my patch isn't needed. Are patches 8, 9 and 13
meant for the v7.1+ stable kernels? If they aren't, my patch may still
be useful there as a smaller fix.

I used Claude (claude-opus-5-5) to build the test kernel and check the
results.

--
Greg
