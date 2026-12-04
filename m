Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353551;
	b=GIJ4MjCieZJ7PaIKn/BPJvP5OGBiYJcHGaXJNW07u6KzyAza07V6q4YdG4pBzQf0qGmM
	 gU3ypmC1yNRp8MTS1y1qtjUkeDLF77m77XMk3Qr348bZs4JaA63Anbk17n4MaZ2ScjE4K
	 CsU3DtQmr7d9L8edEksruwOksftgVGT8y0os+v3/jIXiNB3aPxlDA2L4fGip8byh4VZad
	 krtrOrxXXq3KFBmY+7I+eS56sOSqnXo471fr8w9zvmF3iyICzL6OR+Q4Q72moPRfq2+8G
	 WbS0TSzJ6+Kfa1Udq8+KedFFks9i8eR1egHv+FFTFxAThMhhnJ+PUOIK7UJTs5R+Qnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353551;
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
	bh=EzAVIxQENdm0jvBA5md4HxlA402Z1SYA7c3K0GufhlQ=;
	b=Xe9McnlEthXiIXkG6Nb98X7aooRan2opoOvcATmzzs38djE8QNxYUT9Sf0sl+hAcOAwq
	 THNv/VBXhYS+0g2buu4iYXMG+K2MWr+IoqzD3g68A7Tg76Hb89EzLkQ8y1L9uYobGanBq
	 yx/vnSVRaz94NKXBD9WzidZF7JtkyzbU+0fIqa4Z4TLanYXjKrVOFOPRwdkedJi4igZ50
	 Moe8LRJcL9ulXMVq7aBpZi+StJvpxVxMAOy8wW0Tk6WeSVERhwwH1EF4Tk07zxvrjXd26
	 GbLsDQfhi5sWbZ1HnwDoWTOP8227Uy4cJkKArtR261CafxcuDpSFo1sukgSEsaZYhKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lytizM+a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.65
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013065.outbound.protection.outlook.com [40.93.201.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB56606A680;
	Fri,  4 Dec 2026 03:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EB56606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=lytizM+a
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hh30nVCjTd8j7fJRDmZeGplmiEjpkB3tyFJ2PhRfUcL35Gt2fhDUbcqdJ50N3ku31Lv6aAMyS08OAuyocPg2CzzRAUWzdcqod7CQtZYF+rMavWzaeOV8T8R6Q+kH3ih1HksfJiscMVv8f+C9dCwygNoNYfNIjF5g1lhaPQPnJdPAlGrrUyRRScDNyOWrpYkpb+CNM5iv+H9i08my8IOX2IALlfeH5eA+a9oSP/DQ01QyUB1AsVBzOa1SUBgMb+/xw7Z5MikpD8waGiKKf7MtSZcAfTmigVd9l73+tWYs+WDfdR3/iDJx1AEkaIBGNaCrYPKjn+v4y/qLN8Lk1ipENQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzAVIxQENdm0jvBA5md4HxlA402Z1SYA7c3K0GufhlQ=;
 b=j205b8XFHFONXALbGmzrYmrna7nTHipjG6WxSbI8rFB9eZN5AAOy8Cr3cIPzVH0nk87COwQ4Sheb/B0UZwcH9N82l7vfGNjTvzgup1pqyCRCoefnU6CZyUjegefjZFwPY7H60Gr+MZCtEuKBXwHrZJ5JEWCg1JIMMClTNowm10Oi2z7g9PPl00BEE0tjAfNY2PEWvJzGtOxrmFdm6QollHXFmWWbpqrRoni0k3fY9+RhM4Q31eILIKPQ6iIBuEmPcUAIl7orYKehKZOMPbgcivgHOBHfIWIQInbtam4Cb/+r/yrZ9xivkgBmzmnCzwJKbPnRjq+TcMXSrNa6pg6qnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EzAVIxQENdm0jvBA5md4HxlA402Z1SYA7c3K0GufhlQ=;
 b=lytizM+aAiq8j0u1sJdl5s3aZZvKlW2awbX8PFpH+kMfuCto7/K8dEzUMwblQXfUM2NN4FrUhZPhrfleNKAvKSQrF5xYioi2sEKK9Sa+2oU9qXe57di83/CFylVbArbTW6e4HXWzoInPB9SMIy+yRqkX+MFqsvn+1Jk+YmC4mJJAh1iPXsfppjuj/QSSTIxr/mg1XppWakJ2mp7CbDHs0YQDWVLvHj2YMfru2XU9rh4x6LLGtno8yZymNkDDJnwLYtcbwxlyktSs5TsR3ZhrMXNPum2n2f3qK16sna5zjcjqGYFgpda47c2dCFwwUzlXtQ50WF9jhzeCn7ca9anpsw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:47 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:47 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:05:15 +0900
Subject: [PATCH v2 3/5] PCI: tegra264: Power endpoint devices before
 enumeration
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-t264-igpu-pci-v2-3-e36cd85f4778@nvidia.com>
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
X-ClientProxiedBy: TYCP286CA0300.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::15) To SJ2PR12MB9161.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 23b0272b-aa0d-4320-b501-08df51b37e8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|5023799004|261009223327099003|261009221727099003|261009221227099003|261009223027099003|10063799003|261009220027099003|3023799007|921020|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	ndl6v6H/AJn9N2khGIboV2BS4HstRSU1O1QOkKjW60SKWLISsKKteIy4lW95/15rbUGFIxFVEPck+llQgbtflUx0Fnojcj9NRInO4mmxvgiSmW/5IQFm6DO0wBDdYaKp6emIBOtqmXnFGFsVTP5NNXP1fHQASpAtBOCPYn2eOAFhOKWhLD/5Gn0fBkpDXcjdlS97e0T6IIyTsernGgNRdo3uqlOc1BKr39FhEUFkS097OjOpFzXXhpNerBUB1y6OzkQArxJGhiLAuQs3f3qnQinBhIUkWUjS3SR1bnAU54JjgZd33oRAOiwItQqhwEN7oqTVd99DN2QNj0aqunyMzAwL02kvgfKFNEIj/pZlkHSPvuZaVJgn5QJnnywFOb3tQeM9FyeYPPFg2NnO8HiDaNYoew40M+DF04CTQgntIE4MOYHUxhl2pMXivktbbtAc7+t00k3v1r6VvZ68t6N7vue6f8NmZvjV0k1k+Sqktxm+2yvaB9QNlWMadtZmow4HrKrURJFDhxgnVn0MMqTjr9caWx/fBC/3C0M9CM/QzvGt/icPfcAlOiGqw3uJs7XUoabWr8x32kcGa9NHxniIOrxfAXsP3o5lrDOFSI7ZnN1Z9O6Y2brCiLGMCpPnvffqSi75uMr2RZdORTAl8TZOUJPMMpx1jixtHHqZZG+Mc2eSqJifWsYX/tY/q2jiW2dlAacOfVcCBK+cHcNJv60KMA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(5023799004)(261009223327099003)(261009221727099003)(261009221227099003)(261009223027099003)(10063799003)(261009220027099003)(3023799007)(921020)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZUt3bVl2dkIvL2tVaHRPS2V6RHFLZy95WEsxZWVPTE1mV0dNUW5MWjhjeENV?=
 =?utf-8?B?OHUyQXlVZWVwVlBvN2g4cVpkSGZDWndUYkJlMHRIM1ZVOFBGV2VCMG1DUlhE?=
 =?utf-8?B?UGRZeVJRdGVmbC9xbDN5b3VHUXNwVkhGUEQwbXdHVWMrZ1RsNDhEaXJ5d0Vr?=
 =?utf-8?B?a3VPejZPaXRnMm1URWJYNnc5Um1MZVJpQkFOd045eXNOZytRVXRQVTVZc2RU?=
 =?utf-8?B?NGZ3T29XczBkNWc4ZkU0ZVhVOVhzRkdRZ1QzR3F5WHlRUTdseUxzSVdQVmJE?=
 =?utf-8?B?UkVRVDZMa0R3bFhFZ3BqWThLRHJiN0ZwSDgvTWNKUm5wS2JqNE1IVnNhSVNz?=
 =?utf-8?B?cWhJR1VISzFxTHhjNU5WQ0J1d0pQYnVCOTBJM0NKUDRSVEg3WmV1RWlKTURw?=
 =?utf-8?B?VGFBWnBwNFlKaEVOU2hQRVJMYi9HOFJ1UHJVRk5WbmgrOUtFZWlGTWhaS20w?=
 =?utf-8?B?RkVkUlBLL2Y3WHBTaFhlbitGeGdibUg5TVdUR0NUY0prdnNtNDFvaC9Ma1hk?=
 =?utf-8?B?UVBGQ1VWY0xqTXBLSXA3dEdlaGt1RS9IbXNHQk1iSHlhL3Y5WkdHcHV4SEo4?=
 =?utf-8?B?cHNYRGp5MVdCNFc4QWI4ay9pOXZQNWEvSTZCVUk4TGFwcFNjc3dML09jd2I0?=
 =?utf-8?B?Q3Z6enVQbzFyU1lnM0VvWGlMUzVGam5HVnJQRzlGc2ZTelk0a2VaUFVFRWU3?=
 =?utf-8?B?c3VJdzl0akdMS09lZktQbHRKYmRiR2RjNTNoaStzeHNjRkZrbWoyaTZ5Wk5B?=
 =?utf-8?B?Y2gxLzF5YW8rdEtpVlNLOThFZGlzaGpxMUhQaS80ZmhlQU5FSTQxb0k1cmNv?=
 =?utf-8?B?Y2VMVTJSWnNBRk43dloramFGMTRBWTcvVmZVWFh0TmY2RHlwMlZBT25VZENq?=
 =?utf-8?B?VnBzdmM3eHFMYndYWERlMitSR3BvRW94ZVB1UlIrQlcvSGFubFloSUlmYXFr?=
 =?utf-8?B?NW13NFBJZFRpVyszdXU1NEhkdCtna05FL0UvS0ZUNzl0WWI1MDVoS1IySlVl?=
 =?utf-8?B?RGNabGh1SWFUS1FrdlFWcXZndFBCb2xrUmpnS0lJYzFLV1pjTjZkMVplb0Y3?=
 =?utf-8?B?c0NkUWZwcTRYdysxY0NrZU00SG9ZUzhzM0szaWsyM1grOGpRRXdqMUVjS2tO?=
 =?utf-8?B?eHJCeFdoMzl4Uzg2cFJNSjBDOERsZzRLbndrUEhmQng4MjNYcGVvaXhJa0RG?=
 =?utf-8?B?czBVM09ZZzY3Nlo5QUZJV05EWHIreDZWR01nejFyY2VKSytISGpZR1BMWSth?=
 =?utf-8?B?ZDA0c1JmMFE5UGJ5RTk4eHovOXErWmxWVnVLWHRUbVZBWjNNTUdteWQzdUdu?=
 =?utf-8?B?eXBJYWRabStJVXlBMlBBMlFQL3F3cFIvUEdhMENTNitqNU5nMFhzMFROUisz?=
 =?utf-8?B?ODBUaEJiVGkyWURKTTlvODJRR3NsVHg2c09GTTJyTWpHUWU4SlBwS2dTcWdW?=
 =?utf-8?B?L0VDMnYrNWxIcDUzVXlva0x3VHVScG85Z3o3dkZyaDZ3ZXZFR1VDVGZiSDRM?=
 =?utf-8?B?NWt2N1IwaHVPRVBZbUREWmhjRFV2QXN4ZUozMnVLZDZiZ2VBWGZpcStBdEQv?=
 =?utf-8?B?bWM4MS9qa0lBbUh2a3ZvVGRra1hIaW9PV1lLOG9MaENUZUVOMi9rbVI5aFdy?=
 =?utf-8?B?aWZUallrM1FJN3lab0g0c3Q3S1pITCszRHV3M2FHYjVzZTRSQXQ3RzJua1M3?=
 =?utf-8?B?QVd3NHV0Zkt6cXVCc0lnYkVEMTdWbFYrbWFjMU1VdlU4ajVyUUU5cEg5dGlM?=
 =?utf-8?B?bXYyQ0Z1SUZUVlMvRXpzV2YvamkrUWM3emliR2EzN2hMRlJCSks4YllMRWU0?=
 =?utf-8?B?eFgzMWgvYitOOWFZRWJuWmRxOC9Xak15MGs1SnlkRFRUQVRORU1LTFFucWcy?=
 =?utf-8?B?Qk8zT3pZZ3Jpanp1eVBXRitJY3Vaei9rSitQMzlROHp3ZWJ3SzBqdDF6eFg2?=
 =?utf-8?B?L20rMExEWVhyZDkxRVBWL0dxWjFYUXg5VVBYMEdoQnpDZEduNmh3UkVhSDNS?=
 =?utf-8?B?WnVldFAzeXBhY216UnNDM1o5TmMvSTVxb3MwSXZmd1FFRU9DVHpnRG9aS2JP?=
 =?utf-8?B?citaUlA3WmhUeXBFSElWN0ltMHU3NkdodjBrMEY3M213Zyt4OThSTlBrYU9I?=
 =?utf-8?B?SjNPeG9qSEN1WVE2SHUyUHJHdnFvdk9sY05Oek9WcGJDSVVxODgvanAwUmtH?=
 =?utf-8?B?QWVpcEhncCt0WFpad3VPZFNkM1pMcmtIY0ljZU80cWtnbUtPTkZiM0N2aWpR?=
 =?utf-8?B?YU5tWkZyUm1YRlB4dXBFOU91MGV3TUtNU2s1TW44U1NBVVhKekUxRlFLczZl?=
 =?utf-8?B?UTRVczJha25iUWY4MEg3bkdJOGZjTmpmZVEzcGZBVUVyM1NPNjNWRzRVNmRH?=
 =?utf-8?Q?xVIO6gs80tzcwBXVkWaeGefjGgoVYDXCBSAD56EZ8Jw0B?=
X-MS-Exchange-AntiSpam-MessageData-1: VZKY2MrBn4DnLg==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23b0272b-aa0d-4320-b501-08df51b37e8e
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:47.6607
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w9aUfctRcfIM3K3VDLHhu422ZWLtl9TU1EmMD7za6LEsEDzw3Gq5iOdpkTAlUo9tSwFZ2ZAdgmbVt/S51fuQZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

Add calls into the PCI pwrctrl framework to do required power sequencing
for endpoint devices before attempting to enumerate them, and select
PCI_PWRCTRL_GENERIC in Kconfig.

This is required for the integrated GB10B GPU on Tegra264 that requires
a power domain to be enabled before it appears on the PCI bus.

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 drivers/pci/controller/Kconfig         |  1 +
 drivers/pci/controller/pcie-tegra264.c | 22 ++++++++++++++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/controller/Kconfig b/drivers/pci/controller/Kconfig
index d246bbe37948..ab8cb1be28ba 100644
--- a/drivers/pci/controller/Kconfig
+++ b/drivers/pci/controller/Kconfig
@@ -261,6 +261,7 @@ config PCIE_TEGRA264
 	tristate "NVIDIA Tegra264 PCIe controller"
 	depends on ARCH_TEGRA || COMPILE_TEST
 	select PCI_ECAM
+	select PCI_PWRCTRL_GENERIC
 	help
 	  Say Y here if you want support for the PCIe Host Controller found
 	  on NVIDIA Tegra264 SoCs.
diff --git a/drivers/pci/controller/pcie-tegra264.c b/drivers/pci/controller/pcie-tegra264.c
index c97576ab4a31..1d65ed5d0381 100644
--- a/drivers/pci/controller/pcie-tegra264.c
+++ b/drivers/pci/controller/pcie-tegra264.c
@@ -17,6 +17,7 @@
 #include <linux/of_pci.h>
 #include <linux/of_platform.h>
 #include <linux/pci-ecam.h>
+#include <linux/pci-pwrctrl.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -391,6 +392,14 @@ static int tegra264_pcie_probe(struct platform_device *pdev)
 	bridge->sysdata = pcie->cfg;
 	pcie->ecam = pcie->cfg->win;
 
+	err = pci_pwrctrl_create_devices(dev);
+	if (err)
+		goto err_free_ecam;
+
+	err = pci_pwrctrl_power_on_devices(dev);
+	if (err)
+		goto err_destroy_pwrctrl;
+
 	tegra264_pcie_init(pcie);
 
 	/*
@@ -402,17 +411,23 @@ static int tegra264_pcie_probe(struct platform_device *pdev)
 				    "PCIe #%u link is down and not hotplug-capable, turning off\n",
 				    pcie->ctl_id);
 		tegra264_pcie_power_off(pcie);
-		goto err_free_ecam;
+		goto err_power_off;
 	}
 
 	err = pci_host_probe(bridge);
 	if (err < 0) {
 		dev_err_probe(dev, err, "failed to register Host Bridge\n");
-		goto err_free_ecam;
+		goto err_power_off;
 	}
 
 	return 0;
 
+err_power_off:
+	pci_pwrctrl_power_off_devices(dev);
+err_destroy_pwrctrl:
+	/* Keep devices registered so their drivers can bind before we retry. */
+	if (err != -EPROBE_DEFER)
+		pci_pwrctrl_destroy_devices(dev);
 err_free_ecam:
 	pci_ecam_free(pcie->cfg);
 err_put_pm:
@@ -437,6 +452,9 @@ static void tegra264_pcie_remove(struct platform_device *pdev)
 	pci_remove_root_bus(pcie->bridge->bus);
 	pci_unlock_rescan_remove();
 
+	pci_pwrctrl_power_off_devices(&pdev->dev);
+	pci_pwrctrl_destroy_devices(&pdev->dev);
+
 	pm_runtime_put_sync(&pdev->dev);
 	tegra_bpmp_put(pcie->bpmp);
 	pci_ecam_free(pcie->cfg);

-- 
2.56.1

