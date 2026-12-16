Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797392874;
	b=LnfO/trNEauMGjHAFhOZKGGBm1Qkuv9+J9ANxRvpa8Qls3olx9WhyRRoLKcs3jFiXwQa
	 yscPUYgwEA6Jfz7ICLnDIvhzMdHfCMUYdXlyuf0rW/LRZLdKwBEuCALgIpRKE6CgFsNDV
	 8dRajenaxpzvkPwwYaTdhWP1a849pujSyNqZC5y6Nx+mO0h6LeNlZZHtSCg+gMBU6CmbD
	 O0Tpvdgbd7KYVigLn5m+Ut8pIWB898nt55HPEqX4gUT8AT2k+d/4MGuiMf2tae/Qt0Z6B
	 GAezs2Lo9ERCxMCJb5GPUBtyFYVvQCZxjHQcNaLpIVlZ6Gn1BXAQmnTq9+xKbowgsSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392874;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=ufqNBAdrqDv/N1pNEpZJhxkwY84IQVb+KPWyMCVE4XA=;
	b=UGZnF/F419fQhunP9Lk7cbuoFYrEe8SAGlp/5TYWH1saUrWfpu902wrCHx9g2xSyYGKo
	 3gzvMAjOEakm1QOcH/eOQFCVPQur+vzEPwU7E6Pcl9LZEzDJWklsSnl+uP8sqCY6AEl1W
	 pKcLnFe0ghJ3OqkDQWO9omgMMi5e6CS6x45BiMz/oLcvF90/nY1pN9s9jQMCN2pD5FAzz
	 FkIeHsO1gLMOX9O3Hcm5SAdVYkjlwHhfBoQo7iNEKksFzcVaqYP7hKv+SH5IKM8gx7S6l
	 kvyEnYAfsWLbBr4hmC1r62rLPjbnVin50yAz7vre1R+wNqI/me9rGTZBbh2bSWDa6yw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUyV4iPU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.2
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011002.outbound.protection.outlook.com [40.107.208.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C17606A31D;
	Wed, 16 Dec 2026 03:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1C17606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=sUyV4iPU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N1mVxUDORM/NMTXm7plen2q7TAgADVLXadOKGGr1XuwutlOTqBCez4sIqggZcqfOv2UiIvhvRGC9Z/xQwFQxmzA5p6F38AEMFoAHXCExYkw0ajYLm7Aggr0mj3X7mcUVN4ucFGwymHBejHqp6UinK+54xK5AR8Ix2DzRPrgyJu/yTPDlun6U1eV0M4L/NHT4S44FIIGbJdvKCtQabA+ny6Bo3TWj3mmBBVztq1lGoGBc03o62ikLLq1r/KEQszGdc2w4NTSua+EiukYaxONmNAVBQojV46n/wwyYYMndMaEiKF9i3DlYtagyVqKtSlRhj/ag1cgbZJF3b6rIixDEcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ufqNBAdrqDv/N1pNEpZJhxkwY84IQVb+KPWyMCVE4XA=;
 b=tBJfdvRnRc+houNN2gOUvM/SM73wG5wP/0oban56ENm8AmGpg4ZfSDpI47vRE15IOpPGe4VDFEtin/TMOjcN1ftm4elMhpz9YxiRdw+PrnSW+DyxWHfrn1uIPFg+WJ/2J3zbtyM2x4yGTVKtsIesumhwPs47YecLn23lkbrcJoRQlDYQsLhJhNg8zK4D0WzJcxB4CLE3X6mTBNAPfRALFwAG5cNEwvcRm3ho9QXspMqeaKhHNqJ4sZiFG05l0X8P1gPbvz8OmYlRIX3f0pbYij33+Tpn2JlZcLkCY4afR4loGclKA1FW1VnqGVHfKbnJg2EoFVpivF6xopmrvzDV8Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ufqNBAdrqDv/N1pNEpZJhxkwY84IQVb+KPWyMCVE4XA=;
 b=sUyV4iPUe+DDMl2v7Iuu8uCUiv8H1NclrOvGjzFCRM1UaH6pSpXY6HgBUbAIaA25qElPEehzremnYNaQxao0vH5lrnDRqQZBcvw9Vg+pieVuB4SnsByRgZXfRbOoJmQLo1dFC7c95XfegrCogZjoFgXAQ4be+2Te+oVh3p6YWcwBFpSSwEvWUyhWksJBfSkrIBj4zYTUmh7EmYoFkOl2X8TK7z+aM0HmIChtyfYEz7AtQsQ2NHEiCnG1CAk5N+tmAUqg0YEy7+KjSsZ+7wdyE4Hqg0pvl28UQ2cHgI2XeQY8zn2LAOu2vkoOG2OvHnKhcNlMEWkgWKELu2clExPQVw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by DM6PR12MB4267.namprd12.prod.outlook.com (2603:10b6:5:21e::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 03:47:50 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 03:47:50 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-pci@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, Bjorn Helgaas <helgaas@kernel.org>
Subject:
 Re: [PATCH v2 2/5] PCI/pwrctrl: Add the Tegra264 iGPU to the generic match
 table
Date: Wed, 16 Dec 2026 12:47:45 +0900
Message-ID: <glWq5G7ATxaOblpqdczcTg@nvidia.com>
In-Reply-To: <20261208233306.GA1611055@bhelgaas>
References: <20261208233306.GA1611055@bhelgaas>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-ClientProxiedBy: OSTPR01CA0022.jpnprd01.prod.outlook.com
 (2603:1096:604:221::12) To SJ2PR12MB9161.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SJ2PR12MB9161:EE_|DM6PR12MB4267:EE_
X-MS-Office365-Filtering-Correlation-Id: c9430775-85df-4878-c3fd-08df5b275b1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10070799003|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261028144727099003|261022075727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	1vT3I7o5rJlQMHY+AC7Etkxm6uO7wBDXmx0YzKnBm9aBvflBo/BlHpvm/cMB95LmY1nWmmpbKi28PP5qF3FIdXilqR/fQIcqbk3zM6+HbOWQQzdK3UQfmQrU0aZ4/gOaI9h1Ld0OS/X7kLhGoRKTSx3cGusMbwUQ5KZB4cqwyPO94Q8vLehkTcxeMk5eWeA8RLzK3r5sqkHLerkyrhOKsEtnHg3RXmX3pBYnRrwIbEYLhpXoKxmINQochOKPRyjfkxm1MOV2OQ63D8/0tVHxTaTryD17DJP4RFEMP41mZ8PEgwifQZTqL1S8lh1jBjASZE5PZXKpW53ks3BlplTK4Ci+drU4q5cDnzwn1L01jQAtnBVaMqbwpzL5xsNIKdW8XCTS6kBokDLqQMi5g8igD9fo8OjkyQ6LTKK/nzZKt1wrKJnEkAXnyedLlf4J/Q6ap804v9/2DSM2q0S1CXyn8LFVcu8kdlxNRFgTRnzptGRveRUUELcU1Rvo00a/LYWq1MTOIp5+afaxuRRRa94gAVs/FCKisCwtitdMn7EjhlwL2bQN4xw5iBq8bzN4kMgJeLjNHWGzcFJ1ppRJ3A52w1f2k7Ln/cyJdivqrKUe++mq7KygZhJqWeC3ASnq6Ocr7uiRqaOVD8P6Nh8PyIUZH4WOk9kuxoBO1UeHebkg2Pg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10070799003)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261028144727099003)(261022075727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czV0akZzakdScG4vRDhrbWpBTFhqcUh2eWZ4NDU2TFhmSzlPdjJReFdXNW45?=
 =?utf-8?B?UGNTdHZjOXB6NVZLc1ZPMHNReksrYkk0UzJHSUpWRlV0QkNZMk10ZnlNeVFB?=
 =?utf-8?B?b0Z6M0dtbDFIN1M4c3BZazA2K3Jza1ZQTDlaNHkzMk9JSVRCZ3RYWE11L3F3?=
 =?utf-8?B?d2JLVmJIZHBhZVRPT0RZMHllSlQ0NXIwbHlaZnZQc1VRTTBJSmNraWRCSlRU?=
 =?utf-8?B?M3dTK0EyTVpMdkJaRTg5ZW80Q0o1N2hpaHUyT0JtYnIzRWhaNXpnbzhFYmls?=
 =?utf-8?B?bUFhNXc2ZmpvMUtWcTFUK29pUjNBQW9SMXJOaUVGdE9iL1M5WlhxNHZXWE5j?=
 =?utf-8?B?VWt5SE1VZnI0REJValN3RVZpVWdDRlZyNm5EbGt0NUhCY01KTVVCNklYS2cx?=
 =?utf-8?B?ZUYzSWFJamt1VEd0TEdNQmNpQUVjM05KcDQ1V3NxNDZwWTJkbFByZWFPVGJJ?=
 =?utf-8?B?RVRIeG9Fc2hpdlpKQTYrWWlGUWdFM1VsaGs5dDdxTlN5ZHN1WkU2cDltUzBP?=
 =?utf-8?B?QVZVV1k4U29oeWVHcVJmdVgyV01XVzBSSmFidHJkQzlWb2lGSXo5TCtnZGZ3?=
 =?utf-8?B?czZiTmpKNG1nVWlqNEtQL0RjZFRqZENISHhEUVBRTUhlVCtsWXVrVlc0d1pX?=
 =?utf-8?B?R3BubXhUUjhRcXRRTm9LTU5QcUxoTDlMRlgxdk5pbUF0TVYzTnRZRnR0TExG?=
 =?utf-8?B?eXJtZFJuL2tUNDIzaVliUzVuaURZSWVlWVJnMHA0cG9jK0YrVnRPZEc3K0o1?=
 =?utf-8?B?VnFqbmx1VGNidGdFVGU4eGVVZjVGMDJJNDRqZXFqWW9MK0dKY1VVeWUrMEJS?=
 =?utf-8?B?M0lQUTgrM2tQelZnZkxHWk1FZVZxNUpBYjNvYkN4R21CQnpuTHJrUHUwUlQ0?=
 =?utf-8?B?SkthSzg3bHQvZnNTajd5SU1pSGVNb1N2ck9PRGlBaHdTOHhDY3VKVUFVODhL?=
 =?utf-8?B?WjA5ZjlHa203L3ZxSEQxdlNESlFldDQ4NkxhMG5iMHhjTTZQbEJEM2EweDll?=
 =?utf-8?B?VEY4aDZvbmQ1eFpsZGx0OWZRR0tsRUc1WTZaVFk2Y1ZXQlNqbVl2U2FuZmpP?=
 =?utf-8?B?akJac3NXQXRndXlYSDh2REdlUWM1Si9GWVhxVlQyWTJIaEZXakk4U0VWNzdv?=
 =?utf-8?B?MVhRTTcybkJmbmFDNU9HVVpEQ1lUeFRPM2x2SjRxbDIxRE5QRjdsYXVjMzZL?=
 =?utf-8?B?Rnp5QjBkV2pxVmlxdGF5dG9wblYwbkVZb1JYSDAreGpEd2drcTZBSUpIR285?=
 =?utf-8?B?bnJtY2NaK1dqeUNsOFpZdEswQ0RRNXdCdDJzN0JqNjhtZERxRGtuWXljTEpz?=
 =?utf-8?B?aEgzMWRid1VnVlRITEd6eXBwSk4xb0hHQUJQQ25zcWdSRWxHd1BDOGRzZHpa?=
 =?utf-8?B?S3JlRWlTL3g0bmRuL014S3Z5U1lwajB5a3l4VnE2czdVenhGRU5SSmg0UjNj?=
 =?utf-8?B?L3hKUXJCUy81QXNUOVN4VEFLZGt2RkZCbTJxMi9pVnlUQkhYc0dTL01rWCtr?=
 =?utf-8?B?VkJWeEhyWHB6NGx2MWRmbDlSMVdNUDlwd1VqVFFuUGphbnhPelRGUjBsa0wr?=
 =?utf-8?B?alVJNEMvT2dKcWFRNlZTRnhCbTM5N3FTR3UwRnFSSVJDakVKUzJlc0V2S1NZ?=
 =?utf-8?B?WEE0NmMzVURrUDhYRm5VQ2hoam5aZ0lzcTRtdyt4WWpwejhGdThxTUVKd25X?=
 =?utf-8?B?eUFvUjVqbGkxbnZKZ3RieXhvZFgydVdzUm42bGV3UnpjRzczSDVUeGtzdTdv?=
 =?utf-8?B?Rk0xOEFnaTk1MGR6bHJsSmNFUUpCK3lZc3dqR1NDOGNBUWhzK1JqZGZ6TFRo?=
 =?utf-8?B?K1Y5UVMyY0ExN3ZZa0FTUEFTYXVmWEJxZlNweTNUc3VVMkpFSlRGSzBDVFAx?=
 =?utf-8?B?dGVLcFZFNmRyMko4N1NHQXl6TzJwK3ZiWDZqUjcvK3E3eXBOdi9YOUpWQlNL?=
 =?utf-8?B?ZnJrTlBhQ0NhaWE1N2YrUXBxMWRnT2paMFZFT2Ewa1lNektRMy9hRm9mci9O?=
 =?utf-8?B?RTRKbmFPbTJWUVFoQk9aNHZkZXl6eGxUR2J2eUh2ZzlZd0l1OXFPZmp5TFZp?=
 =?utf-8?B?M29idEFJd1l2VGNXSHJhU2VVTnMrcU1sKy9ZMDR3TGJzcnRvSWJlYytNSXhX?=
 =?utf-8?B?QzI0bjkycmcyOTF3c1Z4Q1h3THY1ZkRveTRoNkt6ZHZVMm51VmVVcTFyU3p4?=
 =?utf-8?B?V3Fsa3BzV2VGNFdKS1U2RnRtRzErRmRZRHIrYXN5TkVTTFQxSjdZR0VmSm1M?=
 =?utf-8?B?OGlrMHZidTlLK3ZiVzNUVlg4RVZ4TmMwUEFSTUV1ZHBKdEI0WWtMb3ZtZ2FP?=
 =?utf-8?B?SklNc3psZHVKdFhZbzE4bnM5Sk9EUjB5L01FWTNkUGh0dThabEF6M0xTa3or?=
 =?utf-8?Q?vpJxITLgCteM7w3lVGG8K91Fvm9N4aFlo+BQghvPamg8X?=
X-MS-Exchange-AntiSpam-MessageData-1: y9oCN/Y04rU1pw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c9430775-85df-4878-c3fd-08df5b275b1a
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 03:47:50.2780
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: J8ARA8ro6eptzVwaLJwfS5hNBW3mz3prgyF5LWhCs/+nXl78i2RbXJLhLypWoDApwmWlXXzm5Hv+V4TNZfJmlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4267

On Wednesday, December 9, 2026 8:33=E2=80=AFAM Bjorn Helgaas wrote:
> On Fri, Dec 04, 2026 at 03:27:42AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [High] PCI/pwrctrl: slot_pwrctrl_power_on/off() lack power-domain
> >   control
>=20
> Will wait for resolution of this...

Yeah, this looks a bit tricky. The fundamental issue is that AIUI the=20
endpoint is supposed to be accessible until/during the controller's=20
suspend_noirq (and during suspend in some cases?). Genpd works entirely=20
based on the device hierarchy. I think the only realistic option is to=20
be able to opt out of that. I'll look into it.

Thanks
Mikko

>=20
> > --
> >=20
> > commit 1bafcd2e006741d3689d96eb13759cb82bf489d9
> > Author: Mikko Perttunen <mperttunen@nvidia.com>
> >=20
> > PCI/pwrctrl: Add the Tegra264 iGPU to the generic match table
> >=20
> > This commit adds "pci10de,2b00" to slot_pwrctrl_of_match[] so the gener=
ic
> > PCI power-control driver binds to the Tegra264 GB10B GPU platform devic=
e.
> >=20
> > > diff --git a/drivers/pci/pwrctrl/generic.c b/drivers/pci/pwrctrl/gene=
ric.c
> > > index 04aa52ef7fe2b..9c0d3baafb95e 100644
> > > --- a/drivers/pci/pwrctrl/generic.c
> > > +++ b/drivers/pci/pwrctrl/generic.c
> > > @@ -118,6 +118,10 @@ static const struct of_device_id slot_pwrctrl_of=
_match[] =3D {
> > >  	{
> > >  		.compatible =3D "pciclass,0604",
> > >  	},
> > > +	/* NVIDIA Tegra264 GB10B GPU */
> > > +	{
> > > +		.compatible =3D "pci10de,2b00",
> > > +	},
> > >  	/* Renesas UPD720201/UPD720202 USB 3.0 xHCI Host Controller */
> > >  	{
> > >  		.compatible =3D "pci1912,0014",
> >=20
> > [Severity: High]
> > Does binding pci-pwrctrl-generic to pci10de,2b00 break the Tegra264 GPU
> > across system suspend and resume because generic.c does not manage powe=
r
> > domains?
> >=20
> > slot_pwrctrl_power_on() and slot_pwrctrl_power_off() only handle pwrseq=
,
> > regulators, and clocks.  TEGRA264_POWER_DOMAIN_GPU is therefore powered=
 on
> > only as a side effect of platform_probe() calling dev_pm_domain_attach(=
),
> > which leaves genpd's noirq sleep callbacks hooked to the pwrctrl device=
.
> >=20
> > On system suspend (s2idle or mem), genpd_suspend_noirq() ->
> > genpd_finish_suspend() -> genpd_sync_power_off() powers off the GPU dom=
ain
> > while the PCIe link is active, because tegra264_pcie_driver has no syst=
em
> > PM ops to quiesce the link or retrain it on resume.
> >=20
> > Under s2idle when the GPU stayed in D0, pci_pm_resume_noirq() also skip=
s
> > pci_pm_default_resume_early(), leaving the cold-powergated GPU with
> > uninitialized PCI configuration space.
> >=20
> > More broadly, because pci_pwrctrl_create_device() registers the pwrctrl
> > device as a child of the PCI host controller, implicit genpd noirq
> > callbacks cut endpoint power before the parent's suspend_noirq quiesces
> > the link and restore it after resume_noirq calls slot_pwrctrl_power_on(=
).
> >=20
> > --=20
> > Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-b4-t26=
4-igpu-pci-v2-0-e36cd85f4778@nvidia.com?part=3D2
>=20




