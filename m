Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796353559;
	b=1pdo4bFtcD9amL0Fi13kA5aYx6n/6hsDaKOMxP8Ol163EZ2wYAWJFynzEGswwcD88UhW
	 p+mV2HItQsxeCOlA5xklKnhy5W6PkecbbAQB7lnMvhzDwindL6IuaVoVqACl/IGvrgEaX
	 pXw7205NuV+ZeHYUD1naW4mWhBneigvKinaeZr9wWXs/as9t/e3sPvReoGUTI5PJevsUP
	 B0O6EyGyWJzT20ocM9VHCPAHyPjVO+tpuu+2bpz+cE883nfhPIaQHmZtKtRdhXQP16eCL
	 4swb+tdtLipX+zMPTJOXrDZyrlNQkz4U610Vxz8HD1IY9I9YrO07TxFyOlyOQy/U3ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353559;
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
	bh=d43fmDWfizWBX0C3XT7JZ/TEwF12Hb2i7seHvlR5gNE=;
	b=rd1niyJzSDlx6IYkdSNsdIHrGEEIIKw5UDl7EN3coULDJQlnFZrQSiRyklUA5AxEOMfI
	 2olTH5YaiA7qr958xN2g6ty2g2UdPQ+gWROG/GJaMqEXnNIBqUXZ+qMecachbPHcg6HOM
	 UG/g1Jt2lIzpq+BLMGKwOnQvJplG/OV7afPvy3QY4cxM0NeG6h9WABlcPIr5sM4/LiqDf
	 Hz0gwPcOJGMVfdJWzXd5DrPirN9AhSF+/sHEbeS2slE95iSZzxVU78p9J27tzWkaC5BUl
	 ExWxOB6KPWeq/m7GNA5t7hQDG/rDbKmgd8j0MtrtBlBR/2DwnJbjDFHfVmNWgrZL2xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bl+pFsVH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.26
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010026.outbound.protection.outlook.com [52.101.201.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB366606A336;
	Fri,  4 Dec 2026 03:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB366606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=bl+pFsVH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xZArCmQAjbGjsm7JGxp9T8bN9PxeTnS6u+WFy/kXN1G25g+OcU1cIGzHklZBPG9OFTR+Fptf+z0q9j3jcqqYuA0C3EhxoUqzyp/um+/Yn12/3J4cxCDUMB54A1dLa1q3F/xcSWSj5SWvDoud9k/WFInX+Lr7Eq1K6yFee4JnSRvusxS96xz9zpCsqr9O70NWRhmCeNAo9gCucjl4xVHMaUv66od621wcyyJP8L87EXI9bIqHQf62kOJ51S+NDNSVK+1VDVwAygiNWMzfBFa4AhTaVvkkA/paszMJX2uZ3h6c9kR8PQzOh4LA4xt0Z24lw22lphjJ31SQkMpkYiKKwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d43fmDWfizWBX0C3XT7JZ/TEwF12Hb2i7seHvlR5gNE=;
 b=DVREvZlerqJ/Bm3J97MI123kapg73zQ4LpsqhH5UQjNQaW7MeBeGIdvjzmmkW+Rrhh3OGqtYhpdQfjr1lB6zICBApLwnKknvIcczqg53IZh5WsY/LvLBv1Y+TxMJnQMVsEmG8hRhH5Jae9z9zHhjfcb22GBMknaBnKO2mgL4OJuqKzWcKg6VWN0o4+udGUWjMY65b2ZaxcpbmDyKm+Jp+LGSBP9sYa8zRiYw8GaInnLPS9REcrJU9TJXkRCRW/X90Ka4QCMOmVWQ5FsjtvAINoUkGdN7h4Zn1QzpsvKAk9jWtf5Ab68ELgfh+Ozzvr0tgQvpj/zrIgCWHGqZh/5Tig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d43fmDWfizWBX0C3XT7JZ/TEwF12Hb2i7seHvlR5gNE=;
 b=bl+pFsVHn+cf3pLCLpUw97qukF5YwLBopdPnRWUW/6qcEocp8uaaNOUHNQdiClnlrzB+Ggz93qeWWSshQ6y5Vd8bXp9X6kPe2sb4SQyLvUA5xf4ROrqHmkZlRbg8cOpzwYqPWpkKzZ2dqpiG0tqHkp9UzjJ8qhuclFdiBp+MsNBxVXLkzIcmaUDODfcMqqVLKV+LbwSP96rUtpipD1mVyq5gOWr6PjW29HNx4iQbjGwAxojXGXmcS2GdgEv4mDP88bLTVTSvNtAvVz6qjNLGHpdi2uBxxG8LzzXkbuV9jIfhtty/Tfvzrm4IUiziKNIbRHT2KVoxyAQfoO7k6F9GPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com (2603:10b6:a03:566::20)
 by MW6PR12MB7070.namprd12.prod.outlook.com (2603:10b6:303:238::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 03:05:55 +0000
Received: from SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017]) by SJ2PR12MB9161.namprd12.prod.outlook.com
 ([fe80::d9d1:8c49:a703:b017%5]) with mapi id 15.21.0662.012; Fri, 4 Dec 2026
 03:05:55 +0000
From: Mikko Perttunen <mperttunen@nvidia.com>
Date: Fri, 04 Dec 2026 12:05:17 +0900
Subject: [PATCH v2 5/5] arm64: tegra: Enable and mark the Tegra264 GPU PCIe
 controller as ATS supported
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-b4-t264-igpu-pci-v2-5-e36cd85f4778@nvidia.com>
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
X-ClientProxiedBy: TYCPR01CA0178.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::19) To SJ2PR12MB9161.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 62b846a9-02f2-416f-62c7-08df51b38339
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|1800799024|366016|376014|7416014|11063799006|261009223027099003|10063799003|921020|22082099003|18002099003|56012099006|261021123027099003|10067099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	CNd2m05Ypj5a6+9sCXxzu6cBtJKkcj/uESrmKRtDHj1FmbWQPnHWecg5pYcfyRRKtdy49afMUdQzVxb2BgavgxHrxYACWJ5NHDcisD/jOHanpupiB0QWmwX+Oi5Ogm3aWZEhWMaghgqJ5hqalAAQ2kAlPFg7YNDMwXexFqmxsX/or04SEeSI4RkwIYnfRAIjN7zWZ1QSmvHsVM3qru1CDy40kOdCFbVFvNHN+WUQvrP0r58xmbk7dCkMLddV5k2UHllUk3TA/W1hn/3sYM+9JSKefb25shvojcWRivzGqG3PaWEebhlQpAgl5hdjhMRGgab+OiwC8JP7N866+Lk47YSAQsqR3k/MZ/DKHlbzaDumX9TUrVE23U0U3bZAFyvx2a0qRqsB+PjI5m8qI+5T5lpZ4BwBh8PB+Ed5ovlPw4b3ABcH2+DjkalK+IlxwSPrc+D+sFmkYmLANclYnR4Ddayc6H2WPoPhRHSSHrYiwdrdbbuI30Ez9FShSW6XYC0w9t/rOm+Q+H9Wccmy5P6chgnv4Wa3BIQ620YiLJyHpFBDGj3dK/9xfMUULlenGd4GOSHeFDI1JJPMONv8+GXcB3vN5l3t81E6W0NtgACmM9eh6Ro2C2ShWKM40bypLCRwx8izLQF+PmeJaMMfxUow1DakoX4YxRaw02VSIgKuJyLrTorQuqXc8gv4El5NZU7W5sIC3O7IORk3s9fQqYpTFQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR12MB9161.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(1800799024)(366016)(376014)(7416014)(11063799006)(261009223027099003)(10063799003)(921020)(22082099003)(18002099003)(56012099006)(261021123027099003)(10067099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?UW9JajVIZDQ4K1gzZWZxK2VMSFJDWUY0SSs0dnNKdWNnUTVZdVYxSGMzSlVZ?=
 =?utf-8?B?clR4MnN5MGljSXJuaytZS3R6YkN1R2pINVRCMWVzTUYyWitDL25WTlh0RFJX?=
 =?utf-8?B?a1BscEdXMTBKRU9Tb0lobndJbDRRa0NZTDJkbXkyRW1RTkhLa3RXcFV6RDg4?=
 =?utf-8?B?RmlBeHNEdXBUZ1c0cDJKM0hiNkJKeUJLZXJGajVpdmZFOFhtNWlmbTNQa2F0?=
 =?utf-8?B?V1FOeDUzcS9mZ1h2VHF3LzJKdDA0TVhLMFJIazN4OUtGblFwcVp5c0RYSDNr?=
 =?utf-8?B?NFFSQkpXa3lDdGVUejB2anB2MXlNUDlTb2g5aFF0cGhVOEdGbmlIQVZ6YzFO?=
 =?utf-8?B?R1RBNmdDY2hoWkRQSExXaVFmdUZRL2dnbFQ5K0YxNVFFWUtjSDE4NGcxV3Ns?=
 =?utf-8?B?WnN4Z1BSRld0V1FRcnczZU9hWE1NbXlYeVBWYnU1ZlFoaGcyU2hPVmVscXlj?=
 =?utf-8?B?ZDFUM3VBQnQvTk05REMrZkFJUURBeW81c2dIaWFzREJhd0RQOVJkdmdBTmU2?=
 =?utf-8?B?OWpQZTNuQXMveS84N1l0TVVSczFwMG5ETUNDcGdDenVzZ3lHTmxzQXVKT2Zn?=
 =?utf-8?B?OWk4TE95c1VTUjhnc2U0djFkeFhyWVk1VTRRMTFDY2EveHdXMGc2cHNkNnF0?=
 =?utf-8?B?T01aNk5HZVFtMlBlUUJiMnRxTEdvTUJaU2ZOdnhWckRwWTJtYk0xNTNuRlBD?=
 =?utf-8?B?a1o4SWdmWnpsTTI4RVRBNVl5NEVzTCsvUXpadFBBeTJXUVZxeVVvSHd2RjIw?=
 =?utf-8?B?UENLQnhtcEk4ZFBGdW5aanQ1VUNDRldocGFUUlN2VlhubnFGdnozYlJCblVT?=
 =?utf-8?B?ZEVVRkZ1OE5NK1JmVjdSWXhLVHNHZ2cyUWMzZklSUEpMUE9KMXl1OHNjNEFl?=
 =?utf-8?B?TjFDZjlEdnUrK3BVOFp4OGE3UlZ3bnlHSUxzZkdNcXB2enVqZVdsaTg1SXV0?=
 =?utf-8?B?amhlR2o1R0N4elFsTDVrcFBhNldKSWx6MUFuZWZzMkdGcFVPaWt5Nk9VVEVK?=
 =?utf-8?B?MXk1bDQ2cFRoSko2YXZuUU5wSjMrZHNKa1c3eElhVkdBUnAyWkpPb0JvRWVy?=
 =?utf-8?B?MTRROWZoREVRd1g4TkxhUjRhN3B0cndnTEVEeEs1NjRMVGZzdEdDT2V3bm9i?=
 =?utf-8?B?YlRIZUNTTitDZGw2aGdERnZXVEdRTlhXWGFTTjJzRWl6S0lmejVSZWVsY09V?=
 =?utf-8?B?M3NKYlBPcDhSdTg0L1FLU01DeDdQZGx6eHhybFdWeW1OdmlKN2s1M3dZZm94?=
 =?utf-8?B?ZXBGbVNQaEVyRG85Z0VwQ0tnRHZVTmlWME1ma05vbXRzemk5cDJvQmF0Q08z?=
 =?utf-8?B?ZGs0ZXo2ajBkamNHbVRXbGNIZzJDV1JaNHVrWEp3STFkbTg3a1dhMUJuM0ls?=
 =?utf-8?B?WHR0OXNDc2J4bWVQK0pleERhOFBDYm5hYjY5bldwZUFJM0NBWk1lQ0gweWdW?=
 =?utf-8?B?NFJDQkJ6QVp3ejFNK3NlN0UveEhtZElocFpRT2lycE1uOWcrZ1UvajM0Y0Zr?=
 =?utf-8?B?bWFFWVE5WGJwTE1rMWpkOHE5azl4ZzZSSzZqRmVyRGxKZ2hMWjVWUXF3TTds?=
 =?utf-8?B?OForc1o3SjE4RGtnRzhSVlZsa05aQWZYaml0RVRqWSt5bEtua25GVzlOWjh6?=
 =?utf-8?B?b2wyQjhrS2RUUVNGWFdSS05kcFkxOWtib1AvbG5nQURQUUlTelhjRmlTYThu?=
 =?utf-8?B?S1pGVkJLUjN3UGxJWHBMRUVOekc3cjV3NXd4ZzN4Z05Tam0wd0pqL1FNNTgr?=
 =?utf-8?B?TFRWajdKVzhGTEc4OUJVQ2tORktibUE4RitiUHM2OHZ6b0RYajRuc2w1R2ox?=
 =?utf-8?B?VmkvaHJ1Q2RtVGY4dHNrclNNcllRdFJVa1o4dWdDSys5VWlEbGg5bFlmLzhq?=
 =?utf-8?B?TFBhWTBSUFVkT0RBaVp4Sk5xck1EaHc0ZE5FU2crZkY1UUdqUnlmUlhQV0kz?=
 =?utf-8?B?eFREeC9pOFY5RXIzenNGM29jVjBaY0hHZVRWOFBPOEg3WTBkS0Q2dkJOeFFm?=
 =?utf-8?B?NnJsT1NDUUgxWUFpWnFRa0t3L2VHWGptNkRQN2sxQ2ZDWDNuZlM1b1NCNi91?=
 =?utf-8?B?SVNtc0ZGQkMySjF2d09oZ0hpWmllbmFDL0c5MUgvbUwzVHNibmNiUHY1UGg2?=
 =?utf-8?B?L0xKZGh3Q3ZuNVRlQ29SVlpFbUd6bkJGRHpYNng1MVRwcTFTUWpJdWpHSkEw?=
 =?utf-8?B?ZVFMbTYyUzlzbDhMb2krTVAyZzBHZGxGYm4wVjdkWVVxclJ2WjVZMllTSFMr?=
 =?utf-8?B?ZkRuZzVVOUNoVnV0WlJnWjhtT2JOOG15bGczQ212VGVyTUdRL2wyb3JkWWVq?=
 =?utf-8?B?VEtObEpJZkd3RkJ2eFd6L005dWFPTWZLR052ak14WFFMcmw2Z0hselNMVDJ6?=
 =?utf-8?Q?ISiu5baP/oSYzMJYoIQilVWg5RJUxJaMMxWOjjbZXzVMj?=
X-MS-Exchange-AntiSpam-MessageData-1: YJCAyS8FA/xUuQ==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62b846a9-02f2-416f-62c7-08df51b38339
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR12MB9161.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 03:05:55.3648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: t2S1u0gyUL+F+zXUg6wFOxglr7jB4hmpw4cGorqM+q3h25qe7U/9xie2k4X8WzEi7cN4pR+/2RFhEJWx3Dl6sA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR12MB7070

PCIe C0 connects to the integrated GPU and is internal to the SoC.
Therefore enable it directly in the SoC device tree file.

At the same time, mark it as ats-supported -- the GPU issues ATS
requests and this is required to enable their handling.

Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
---
 arch/arm64/boot/dts/nvidia/tegra264.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/nvidia/tegra264.dtsi b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
index 4c8b320ecc40..9f39b5c52a01 100644
--- a/arch/arm64/boot/dts/nvidia/tegra264.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra264.dtsi
@@ -3580,6 +3580,7 @@ pci@c000000 {
 			iommu-map = <0x0 &smmu2 0x10000 0x10000>;
 			msi-map = <0x0 &its 0x210000 0x10000>;
 			dma-coherent;
+			ats-supported;
 
 			ranges = <0x81000000 0x00 0x84000000 0xd0 0x84000000 0x00 0x00200000>, /* I/O */
 				 <0x82000000 0x00 0x20000000 0x00 0x20000000 0x00 0x08000000>, /* non-prefetchable memory (128 MiB) */
@@ -3587,7 +3588,6 @@ pci@c000000 {
 			bus-range = <0x0 0xff>;
 
 			nvidia,bpmp = <&bpmp 0>;
-			status = "disabled";
 
 			pcie@0 {
 				device_type = "pci";

-- 
2.56.1

