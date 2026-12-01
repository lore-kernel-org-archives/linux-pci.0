Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796109391;
	b=fLaohNZzTh+yKznjRkwb91uuvBWXDa9P5s1Vi4GZlz3X80xsBXF9/TGPogKktgQ2vPJg
	 jsL11CPjbli9+rGcdoH0f4w6GxE32+AuuJ9oOAcM8TN8fwnUK94PwxrTbzg34oNiuF20B
	 1Uei38+lQgEzMkCy6sMqiBBGSD0tXFnj1k76s5tymVjKENpxYAByRPIAXuJ3rw5cG4hhn
	 FSIMOcVDmvZxu4Ig4yUhwUCCrsh6Zpx1chhM3gnWPNWwHCMl1+4jhG3IEiItnMqwdHmIh
	 Y9bt1WpBwTPhiBvC5GbApcpCV+jBqMfwTak7xomElfBBWMXXAb/F6YUcimsOzhPKULA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109391;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=4X3qqQpQxw7M8wqbamQ1DUodi2Q7oAY4okNf+z8cWYM=;
	b=ZAaolsfPrZNx+gz47fLc4/QLcbNoPP844VIBm5SSBYg9Ul/mDsNVa8bHkdkzs1aZ72Gg
	 6KzGEMYuDioC4y778G7LzZ1agML7QyIB1jXZkq2ys39jX440IE1lOv0OCd3n6UYHvCauq
	 FOdTfUGiDW7oMdYdz4JwO5XbqSwyW01J6WLKV6sxx0IRd8+ZKfNLzP9WlKq/T/PBrQOSa
	 3OXASOTeQzNqlhWDDEGRArzzJ+D0xNJ0lBmpN0i0+mCgVHQuENSykS1dE40ggD7r6D5G+
	 JKYEIU+04Pt5WL+qLNClJ0CyIKx1wW/wnpLIbvijRjYwlJH8E16ffcM9Qpc/JeoWI4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HjT9NAL8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.47
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011047.outbound.protection.outlook.com [40.93.194.47])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9BC606A33F;
	Tue,  1 Dec 2026 07:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9BC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HjT9NAL8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pLgcO4e43OueFvKEN1sGDWz4UpCSroiASK0jIZyrlK72tgWrjG7UlOtCqk/x4WjCK/ByxLia9FWpsPNtEHFcZTsyI3gDp+tr+SDXo4WEipFvPnlKCoNlCHNS6w52kIaHbe4mwZZP0gU3QrkV1QDT+WSiKdIChEHpD4NcmHcog24PtyTaUsFWjc6GE53lro49hcnq9NI/1ssNIRkgL0XRW8ZTI8GRtEPrnYZUmMywmv88C5ZAQu+YC3jSAYKACd3y7LdKLv9IbQaQR1A60e9mVVoj7I7AOu/GNl9NMy3iToNWcjd/RLkU+LHjkhHm15ANnyQEnWslVgNbwvCp2MSZ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4X3qqQpQxw7M8wqbamQ1DUodi2Q7oAY4okNf+z8cWYM=;
 b=NnLvNAMbR/4+AX2xVouXcnhG5ukUyDXuGM1u0JSMNWRRgsKJJWHobWfRtSs5gWUilp54s56Srx6qh6qcw/Dl366BWF0nP3fPmtJF7fWvepvhlc+EomIMW6fhu9zFmTM1gJ1qXQad9/SdvkwCMTlxRklxwj77g1WscuXGEBMCcQauMUeDN/hDrSARbNoHBBondIWYVyWe+IVqTXboJJJ50ugmMz+F9igj+5z+ivQEh+aHAKgaIF51cBYqHsfW/bSd5Tt1LKDFUev5zTGzCgTCf6DKBPaiSs1Fxp2+K7iKNG2zIdGiDZ23lr9+rOYwxqAEbnLbAg8QfcIi0tiBgxau+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4X3qqQpQxw7M8wqbamQ1DUodi2Q7oAY4okNf+z8cWYM=;
 b=HjT9NAL8VHBmnDOb1CFlbWR8Qh3lLh9EPHsO+Tk/QPO8sG00roxROa/1rIJXYQ+hB2iK6ihXB1R9mmpyISsr/5t0WnKJZDe9UYH0y2b1s29jMc3hXFDJ+NlGFWQfw3DLX+MqHW9x+RW9HNXpSZVZ6KBl1x3LqH4F7RDQrYuac0VnSi5Fu3OIQX7i3o8fdsAe+KWdQSIeJ3qSeMTP4M9hnmqXs0imfn7S/2v/cERbz3Uu4MSQj512B8WheTnGflt7Xy64WcxpSkbb1x8yk5J6aqsxsfR6eK1LBeOvVF+uJo43w+drUD0GAPxHcEnOvmIfRWDMptsMbrR72+dSFyVG8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from MW4PR12MB6873.namprd12.prod.outlook.com (2603:10b6:303:20c::17)
 by CH2PR12MB4293.namprd12.prod.outlook.com (2603:10b6:610:7e::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 07:16:23 +0000
Received: from MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1]) by MW4PR12MB6873.namprd12.prod.outlook.com
 ([fe80::a338:bd2c:3a38:ece1%5]) with mapi id 15.21.0662.001; Tue, 1 Dec 2026
 07:16:23 +0000
From: Alexandre Courbot <acourbot@nvidia.com>
Subject: [PATCH v3 0/3] gpu: nova-core: gsp: fix the PCI location sent to
 GSP-RM
Date: Tue, 01 Dec 2026 16:16:18 +0900
Message-Id: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw7CIBQFf6VhLYZHbdWV/2FcFLi010RooBJN0
 38X6kZNXE5yZs5MIgSESI7VTAIkjOhdBrmpiB461wNFk5kIJhrORUudTx3t40iNMrS20ohGwWH
 PgGRlDGDxsebOlzfHu7qCnkqjLAaMkw/P9S/xsvuTTpwyyqza2VYLDY08uYQGu632N1LaSXzYk
 v3YItuNrFtpai2Uhi97WZYXo7R5dfkAAAA=
X-Change-ID: 20261127-nova-gsp-dbd-4f3d26be980e
To: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Alistair Popple <apopple@nvidia.com>
Cc: John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
 Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
 linux-pci@vger.kernel.org, Alexandre Courbot <acourbot@nvidia.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: TYCP286CA0127.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b6::9) To MW4PR12MB6873.namprd12.prod.outlook.com
 (2603:10b6:303:20c::17)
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
X-MS-TrafficTypeDiagnostic: MW4PR12MB6873:EE_|CH2PR12MB4293:EE_
X-MS-Office365-Filtering-Correlation-Id: 9c66e1a3-e59e-423d-0c29-08df4f7b0157
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|7416014|10070799003|23010399003|366016|6133799003|18002099003|3023799007|921020|11063799006|56012099006|261026121527099003|261028144727099003|261026140227099003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	tXO+iFe6gqlPrwzTRAz5spaR+Bf71g8iyZ+f6XTuQoL/EIflhz2lpQYnaK4u28F/wZfDq2/JfLUpgQoZUaBfq3+WCHveI83gNwya9IapVZllQdIPmuiqh7we87iHtA8ow4ZDpF462eHVjCZ9SSverwqt/SERRGXVvMbQbJHxIySzGyO6xJtdR0oFLvcmhakKR2BhmNorcik0uPKSwIrKHB0FlP8Tjx+q/0ncGeaoj4khZp3/DGDKPtPxmfBddixWjg8c/dh5fjt5YXn7vq5/svx/INqxWiN8pfn4AizUpv43GVwA8c7z7Pzm4QQKesL6lu2d3emTPjagOIH5z5gARTRcWsSSM72OjjeBpaPZZ2wEkiclMSbWSoPrjIYyu6KwHB5vi4D7/vRkStbCaLAFc5mx3FlfaOUHpRCSzmbe4d9jYoZ1vDY/nZRZ9DFG2O/8dwk+YCOiy6ZcAcRZJRnG7tj3+2AJlIpfOgMYcRCraQwanuGKQmAVEIhA/wXRU1l9tiHL48xqrxifC1ZY5hGvkJqFvXvmpPixd6ENUZuMwTr9sz5s1J2mc27z+ep2fOb3sWCKxjfy6zJ1ljv1VDdXC4BGYemQfLClg+6l9SBcVHqO3WcCcQZhHnjuW+CSu4IXLhaprrUvK7nPN7q+iiRHnBuM/ZEUCAFXSnHnFYDc2hYiOLtzfGEnL1WX9fl5aTF7rG3wfnvDO/G5f74RcniiNQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MW4PR12MB6873.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(10070799003)(23010399003)(366016)(6133799003)(18002099003)(3023799007)(921020)(11063799006)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?V2VwR3paZDFHQWFNL1lHVGF5TGxuMEI4akZHM0p6ZGh0bElqb25kTFBLQURW?=
 =?utf-8?B?WGIwS3Z1T2dTdkpxYng1VFN6WHhrbjdaanpmMzlkZ0pzaHBNcUI0ZXBxT1k5?=
 =?utf-8?B?UUx3eEdSR1VsaTFESUlib1pDdjZPWUQ4M3pwbmRWc0VDeHhteUV1ZEEweFJF?=
 =?utf-8?B?NGpuVk8vRmxXZVc1TGYyUWVibWQ5TzFKSUZOTk03YkFqVDZPRlVBNmRQdlRk?=
 =?utf-8?B?SklrTUl1bXowaUE5ZCtYQmg0UDEyRWtacmJHNnlCMmhxWjZ6QU5pUndwcFAy?=
 =?utf-8?B?Mndvb0wyNE9FVnkxUmV4QUo0d2x5SE5sMGIrS21KbjBxMTNydXF3d0crUXNL?=
 =?utf-8?B?Z09KT1ltdFcvSUQyV29FTHVDblhVaDVFK1VDc2VWRmoyMUdmNVUzOXd6bitD?=
 =?utf-8?B?RG1HclRIL1RhcklWUFlXWHgyWGMvdWlINGtrR09zSFNUUFNGNzl6TTNzaTZI?=
 =?utf-8?B?OGxHc2RFRTBnb05xbURMY09YNlNPRE10TGp1c09ZVFl2aEUvOHF4WkdiSUVL?=
 =?utf-8?B?cGVOL1VQNGg5bTZpbEhhaVdwa0VPOTlTK2ZJVThraFdteTRoZXBiTHdSeTN6?=
 =?utf-8?B?YSsrWmRBQnArNnpJdE5xbkZXR2x3TmxvRkVKOXl0b3YxYS9jWktBNStDTmNt?=
 =?utf-8?B?QVhzMSs3ZFpSQWJHT00yQzFuUWpvSDRGMjNLdTlhR3pMSU9GdTM4YzE3VHdv?=
 =?utf-8?B?VVdEWXBubmpPczl3b1RYa3RZRGtzSTBrUVYyZUhjUm92MHp2aXdBTjEzZmdG?=
 =?utf-8?B?Zi9FM2JuT1BLamFVVE54cG5xSitoZE45T0pYWFk1RHhMNGNKQ0NxWlRiSHhW?=
 =?utf-8?B?UjIyUTc2cjdzRDFIbDB1bWgraStnYUNsMnNRZ1ZyUnIxUjcrd2pydGNqcnQ1?=
 =?utf-8?B?VEtqNDJXTjVxUGNaTlRsdWxCSXVOWk9FUERWV3NLR0JUVGpvS0ptc2JaQU90?=
 =?utf-8?B?aXhhQ2g0Y3l3V1hBNnBtYS9wZTB6bUpPMVNHQUlNZmVobWIrQjMybmhUL2ox?=
 =?utf-8?B?SUVWVUF6amVxMXdwTTdMS3BSaFd2RGxOQzFQYWI1anB0elBFcXBOVmM1V0hF?=
 =?utf-8?B?VXhubE5nSEVwWU1NVkdkck1VV3ArZk5pdDVyZkpET2lNbTNHVmQyeTVVRkQr?=
 =?utf-8?B?bjU3b3dJTUQzeW8xTEtjMnBjRVA5YXZLSGtvUjNkMkU3bmZQSTRXQUo2czVZ?=
 =?utf-8?B?OEo1dlIvR3RYbWpLOVMrbk8rcWFVdFlSTlJFSVR6WnN5eVl1MCt2dXI3RVF1?=
 =?utf-8?B?elZRcm5ueXl1YXBhRDRxT2FJSm1FcEpuYkFPVmQ1a21UQ1NrVXpMNnNSUmFz?=
 =?utf-8?B?L1dvU0FnOUFpRHpDck5hUVU1Nm55Q3dsNGNmZkttbzlNZ2ZzMGxCZXJRR1FN?=
 =?utf-8?B?U1REdUZVamFJN1FBQkp2aFR5QjRnSS9QRERwWFgyTDhSYjN1L1ZRL003Tk9v?=
 =?utf-8?B?K0xhTk82dHdMTkdKTGJOeE51TTZZbGRKdFZFZThvZ0lyZjQyM2ZkeDVyb0tj?=
 =?utf-8?B?RkRWQ0xENkdXUllDUjN5VEFHK1dpcHdvSGhTczZtUWRWc2J0UG95QTZCSWoz?=
 =?utf-8?B?cXNuREJVeWdtODZicUQvaHN1WGRTMlBqWkNCTzhpems1bFJ4WmNDeHg0UlhY?=
 =?utf-8?B?ZTg2L1E5T3JWM3o2MUtNRWpKRUNrY1FzL0NGc0pOcDA2b3BKRU1hNVdSbngy?=
 =?utf-8?B?S0lvS21ObWVpRFZWMDRSeWRDVklOTlV5eE1ScXpEMUdFRTM0VnY2cjd0dUh2?=
 =?utf-8?B?SGlBK242aStaaVNSb2sxcjVuSG9BVmR1L2hlZlhmMWtXZHhOR0VTdmJZcFpz?=
 =?utf-8?B?MFV2enVQbmc3MkxUeUxXd0NUcWw0R3UyT2o4V05ENktseFVCTnhrSk1nOEt0?=
 =?utf-8?B?Vy9mNWwxMzQyWFpCSEdaYlU5M2NBMXh1bUg0ekdHdnRPYnIwbW1uUU1lc2pC?=
 =?utf-8?B?ZFArL3dJZHBod3Zld05mTGNmbFR2akMrUGc2Y1pERG1idStLMjd1N0VIV2pu?=
 =?utf-8?B?S1duUHpSRGh0czhxU3dPVEFibHdRYmVOWEpNby9Fd1pyUzdyYTdRejRpMlhy?=
 =?utf-8?B?bFJ6blJJK09RVm9yMWRDRS9sWFltZGhFTjIvZUtiTCtEdk16NkhaQU01TnAw?=
 =?utf-8?B?RHdWRWgrMWNvOTRrTmdrRFNSUXlDcW5xZ2V6NHJIdmJQOTl5V0I2K3NlSVlP?=
 =?utf-8?B?SW45ZUVvZzJuOUdDb1ZVTU1oNCszb212elAvZkdBcmpqcVZ5OVFLWFZkNEZ5?=
 =?utf-8?B?QXkrVER6SjlKZHB3RkpyVHBWdnBYR0EwU3k2bEpFVnU1Z3ZqcUpFcXA1ZUdo?=
 =?utf-8?B?Z0dqdjdWazIrQkNKMjJodTRDOTM0b1RLRUlER25GTHFBR1NCN1hDWExLSklm?=
 =?utf-8?Q?2AlcaTkTigkwFXCMLVNCifjrXltAbMpURO6mSResxpipR?=
X-MS-Exchange-AntiSpam-MessageData-1: jN9sqAwLd5fk0w==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9c66e1a3-e59e-423d-0c29-08df4f7b0157
X-MS-Exchange-CrossTenant-AuthSource: MW4PR12MB6873.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:16:23.3727
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2pSnE9rtfbRfUhXIwvhZ5aGbRg1hFXJxTlv+nOk9S19h2pev1+j2coFUO5Q0eLQ9od+tHCfPWYcq2jeix5s5xA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4293

nova-core sends the PCI device ID of the GPU (bus, device, function)
where GSP-RM expects the layout built by OpenRM's
gpuEncodeDomainBusDevice() (domain, bus, device). Both only match for a
GPU at device 0, function 0 of domain 0. Patch 3 fixes this.

Doing so requires extracting the bus and device numbers from the value
returned by `pci::Device::dev_id`. Rather than doing this in the driver
(and in every other driver that needs that information), patch 2 adds a
`Bdf` bitfield to the PCI abstractions and makes `dev_id` return it.

Patch 1 documents the constants that `bitfield!` generates for each
field, which otherwise trigger the `missing_docs` lint on public
bitfields like `Bdf`.

This series is based on drm-rust-next.

Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
---
Changes in v3:
- Remove comment redundant with bitfield declaration (Gary).
- Link to v2: https://patch.msgid.link/20261130-nova-gsp-dbd-v2-0-63473d4c2bce@nvidia.com

Changes in v2:
- Move PCI_DEVID mention to its own doccomment line and reword it (Danilo).
- Add `#[doc(alias = "PCI_DEVID")]` (Gary).
- Remove `devfn` aggregate field (Gary).
- Link to v1: https://patch.msgid.link/20261127-nova-gsp-dbd-v1-0-0fb5f7c2ce63@nvidia.com

---
Alexandre Courbot (2):
      rust: bitfield: add missing doccomments for associated constants
      rust: pci: return a bitfield type for dev_id

John Hubbard (1):
      gpu: nova-core: gsp: send the PCI domain, bus and device to GSP-RM

 drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++++-
 rust/kernel/bitfield.rs                  |  3 +++
 rust/kernel/pci.rs                       | 34 ++++++++++++++++++++++++++++++--
 samples/rust/rust_driver_sriov/pf.rs     |  2 +-
 4 files changed, 65 insertions(+), 4 deletions(-)
---
base-commit: 3adb5e862907afa3d6793e06b882937cce33e6d0
change-id: 20261127-nova-gsp-dbd-4f3d26be980e

Best regards,
--  
Alexandre Courbot <acourbot@nvidia.com>

