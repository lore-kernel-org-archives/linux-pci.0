Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796457677;
	b=PIGQLzCthxCgzN67oq0lMHzGYeQ/kkJcefcw5fwup5Ndi/cqZf+PZTYkssT5dfeZT0qC
	 8RlnFjb/F1/vxq97yRC6AxFRqg9YrwhoroEw1MP8rLiIOmWiwkhb33OVWGr9id/KzGCg+
	 fSB+eoAudbox6TaA3J/ym9lT3bXxxvhS6JGhqbrVdacpLnO6dTSlXxfoTrFi6liy14RZw
	 E/EBYtRuS9FPsh4zeTAH8uEjzjVgAK28Urn52pE5upTjbLA00oR+YOSbVLslLZC2hdv4R
	 l7g+4XUAWgm2vAhT1p+V7oJmuNBOezSVJ80UpBRcoQH3msa1x9DsEXmYiQgiwMLs58w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796457677;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=bdBT2XvHWNR4ylksHTzgBmaBhtQ7PCQwIBNv3tCFxDk=;
	b=eQlTiF48TC2uoaTL17brjnC3j6PLIx5AmiLSDyKfzhSR4UEEKD7/dAlbkGlQ0SVp05rw
	 N/j7iSjFIbKUsrJ/NjWKIXJYgWpCbwUdfR9P2XGFZDkcQ7JZUzN+D+UpgEDmNxc0EgkmY
	 bTys23jwg2HwU2OoSMIFfQwr2Wrm2hkd+arGh1cQtviEXu04m70kRwaAxKc5r677orU4g
	 fNsC7J8hrxkxZboZULcGn+CWaztAuNebXk8e/In5o0vh7wYhCchcMSD5R3+Ajrn+Tr0u+
	 eVNWtmYPeLBit51EpsbckjqFKKH0VlEQuRhB+mlgR999sDj/DfaWuOFxDR6yWpOTJUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=klw6zESO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.2
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012002.outbound.protection.outlook.com [40.107.200.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E62606A322;
	Sat,  5 Dec 2026 08:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E62606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=klw6zESO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=M2TqUcRP3MMwKOJdlBKrtfUYLdV4ZnTQEiveeR09tsCdyGYXucLpk/KJbVZKOQksbWWsed2/w6rcUxDg7cv4g8B56U5L0xFtn0MyP6ra8gD+ccTXs9TOUKwK3430Ewqe5wE68vD59qnrGRo87UCF0fPCr8MAUxM12Fqc1cWAKVpBR3C2pM+1ilhydx2h/w5yGFye6cTR1jVY8uGsxCnPSG3alnuyoH+FbqIRoeQYzxtFmoJzc9Mllq4bZPZMg5Qs95aq2QlB6Kfoh7oGIghqpSmE7VqxKdANhcz70c+h+GiUMRggU1FptZZid6jxK4q7xCQaqsuNRAMvxQm0jwIaiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bdBT2XvHWNR4ylksHTzgBmaBhtQ7PCQwIBNv3tCFxDk=;
 b=kXu4NiNUlZfI5MDzitDlIFuC48QGDC0FIL+Fe9U6NiWYD0NAr2yoYmLRAdW/LiNn+hLn32Tr+mneuQ/a0VdwwyunzC8oB1hL87YIqWEpKfUMeuqIKsWR/eCbF3EgMqC080MWrEoreNXWrQ+qiMH458aJ9ZjHx1m3fBGvxy/Cl1NaeAKdVjW6o9U/UQTkHnLxrKCr25gXGnFe0kYDLMH5LCohi3GN2yz6onNqFiyiRQIId6Rzou1YMC7+Z+K7mklNOtUixBN7Ph9kq4Sxh+iswqhVp4aERqWMInCctAfHfFBFJ5rhtF8OWoHWbXUDb2V9fqDdTsFhW1L2YfcqNx8Z6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bdBT2XvHWNR4ylksHTzgBmaBhtQ7PCQwIBNv3tCFxDk=;
 b=klw6zESOVHwI+22j6E5VyQJFYP93XFo/x7g1+VpE6Tk2aulM/PN6gcYd2OiQyeMRE9qyUXf5MpAPwl43bnMIMHJNxwHnai8EK83FRHUAZbh6AxWPSEGAHV+JgMLpza4CJMc7aQKwgAbOAuYi2LUpAAYIpWCOziMp7EPeODEQuKOLQxg5lR++YhJFL/dFCG4ELoWUajQ9zqL/SLVVbIUZE0A97yEWQjADqFXxbhv+RoQuJHvY0DSQGefHFBt8E4l7UN7gR7Z4n89ambCIo9pRa7kI42zWYQ7um3XvsNhTGgyPSW/tYWY6CYGrlhySDGRAkcAvO7JL3dmxmv9i6KPooA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5) by BL3PR12MB6523.namprd12.prod.outlook.com
 (2603:10b6:208:3bf::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Sat, 5 Dec
 2026 08:01:13 +0000
Received: from LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522]) by LY0PR12MB727857.namprd12.prod.outlook.com
 ([fe80::843e:82cd:41ca:f522%5]) with mapi id 15.21.0688.011; Sat, 5 Dec 2026
 08:01:13 +0000
Message-ID: <5aabc226-25b8-401b-b90a-a6029ef977a4@nvidia.com>
Date: Sat, 5 Dec 2026 00:01:09 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v17 12/19] PCI/CXL: Add CXL Device Reset sequencing
To: Li Ming <ming.li@zohomail.com>,
 Alison Schofield <alison.schofield@intel.com>,
 Bjorn Helgaas <bhelgaas@google.com>, Dave Jiang <dave.jiang@intel.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Ira Weiny <iweiny@kernel.org>,
 Jonathan Cameron <jic23@kernel.org>, Vishal Verma
 <vishal.l.verma@intel.com>, linux-cxl@vger.kernel.org,
 linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: Joshua Machauer <machaujo@amazon.de>,
 Alex Williamson <alex.williamson@redhat.com>, vsethi@nvidia.com,
 alwilliamson@nvidia.com,
 Sai Yashwanth Reddy Kancherla <skancherla@nvidia.com>,
 Vishal Aslot <vaslot@nvidia.com>, Manish Honap <mhonap@nvidia.com>,
 Jiandi An <jan@nvidia.com>, Richard Cheng <icheng@nvidia.com>,
 linux-tegra@vger.kernel.org
References: <20261105185917.2667656-1-smadhavan@nvidia.com>
 <20261105185917.2667656-13-smadhavan@nvidia.com>
 <568d7c66-eb67-4369-8b15-5ee923471881@zohomail.com>
Content-Language: en-US
From: Srirangan Madhavan <smadhavan@nvidia.com>
In-Reply-To: <568d7c66-eb67-4369-8b15-5ee923471881@zohomail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY1P220CA0029.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::11) To LY0PR12MB727857.namprd12.prod.outlook.com
 (2603:10b6:408:3ba::5)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB727857:EE_|BL3PR12MB6523:EE_
X-MS-Office365-Filtering-Correlation-Id: f1b2f330-6a8b-4f90-af02-08df52a5ee22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|7416014|22082099003|18002099003|921020|10067099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	ja3RVGRg+BB56bAoWEVm2jdO0Zgdi3tDfY8gZUAMT2ietjWOqFlaiNI8N2sNtRG0/UCMRFhU/4nU+EXHehDy7E8+BfNWtE88TBbNrl6vUQl2f/s/7Iy5JwD6T3Op2iZyCuHaD9LlZUMtMyQBjTfcbFjfRnCNcX1XtywhSl7KWfBWhY8zN8r63bAUGX/kDz5qYM5nYDptLH8wBYvj11b5sFC6ASOiw4AKUp69uFGUjlju0nERW1h7oA7Ke2RT0igkbEF/S4bMFPEbx4/hcVnEu+jLPPATyWnuI60J1JPQN3HjrQycXSoV8ZGl29K7i+QI2fb43il/M1NtGqRZxc28YhC5zaNCbcmpfY0F0Bh5suWy30h/UmdpXri7gPjvx1bWCkXnx9uEvmBOlHxagVeP9A05uPDst6Uexn9Qv4srQQYOFbNEFQhSDZn7orLRaGU4RbkBO/RfrLIw0S3HoBNItQGzeReW1y/2KduaQTlGio0Ov9SMzeCGSqWXxgIh6ooPySR7Y/ta7Jlu4MDHPTI7qjTbhH4MsWFfixV7bo6+c1l1YR2QaGpubDRWSU8r5cZ0ml6z0Hvk2oEWHbUfMcFGA3zrfEWim2Yc6pQtBasriSEDVs21CVoA2FdrwD8dFMwT6slHbauGmVYBczZ/5K1MncAfnYDibKXhyjxnfQlSGKKC5K58QgeGnJCLPGowYF8ky0mps2h6LSJvR2lKqM2OfQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB727857.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(7416014)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VmVibEtjaDdhV00xQnBJRjZtSnp2RTNHK2tiZThtMkxCRGYrM0hRcXFGUG9y?=
 =?utf-8?B?T1dzUUJwdEVCcXRzMDNxazVoZEVDV3dvS0hSOWdtOENBd1BsQmtHWll5VFJB?=
 =?utf-8?B?ZXcwRkpMM1JZQTNiWTQ0a2I3cHJaOGl0dUFQWCtZUVlPME0xcGJCY1hhTzg0?=
 =?utf-8?B?TXRHUkEwcmc3Z2RvMXdQY3EvTzU4OGszNlRHT3UwQUQ3MWtwTDNrQ0pzeSt6?=
 =?utf-8?B?bFlwT2czOGRvd1hlVWk5L09DTFR4RDNCc3dNbHA3dUJpZmlNU3VURDZIdG9X?=
 =?utf-8?B?R0JiWjlMSjVVdkxJWExSQjVJOTM2TklQNVdWRDNCc0ovb3ZFcTgwcWh2Z2p6?=
 =?utf-8?B?bEVEVW1aYjlkV1d5Uyt2T0lBMUlEa0QzMGxVeWh0VS95bU5ITk9sMW9NakN4?=
 =?utf-8?B?V3FmZWQrS3Jab2JtQUFHa01MMncxakJkUjIyTUFMWCtsRFFZcEpaR2RKdUpt?=
 =?utf-8?B?dW83ZUtRK3ZYUFRvbFlDK21rQ1JtVExiODNyTnpjWFp6WWl5ZzdzYlBqYVpB?=
 =?utf-8?B?K2tSMDM1a21OajVMUTJyeGh6Z1lPV2FsbUwvaGZwUG1XOEVZcGN5RDhjRnBL?=
 =?utf-8?B?cjNTSzE2YVVyOUdjUXB6NzlDSlVoWVpiU1dVUS9LZFVDVUxhcUFnYjVZVWRs?=
 =?utf-8?B?dlZWTFpuZyt3NGhiZmF1K1V2bGRxRmZMZWQvVU5zMnhOUEVZMmVPVko0ekdH?=
 =?utf-8?B?STI4SHptYnQ2eW5BeFQ4aWh5REZCcjFjdzdVcS9MSHdQNkdFRXcraDRBTVQv?=
 =?utf-8?B?dGdQREdTaklsYUxkOEpjaWp4bkQ3eGJaV0pKQXIxWlFycXJORFltR1phQ2tB?=
 =?utf-8?B?Sk1vR1BIbmlRcXFvUVV3Kzl6QWtrcDN0R1lIbDEvUDVlb2FyaXlxeTRqdGVK?=
 =?utf-8?B?c004V0g4QzliVUNaWElQQ1QvUDN3MUErdzJIcUNMRmlCaXBCUFJnSHY3Rk9B?=
 =?utf-8?B?NTRKWUhCanZCc1Vldnd1WWd1c0dvemJDcXpwQUt5ZEhUeTVmd0ZlZDROSEc4?=
 =?utf-8?B?dHFjNUNJckhNeitkSkRvUEhiZ2lRQ0FyR2c2bG15c2l0ZUlaRFJ6N25RRUlz?=
 =?utf-8?B?UERteE9ZRHNYVlViNHRIQzBoaWZxcmNoU1FBVGZWZEdXL0RJaFdFK3V0RndN?=
 =?utf-8?B?VURLQ3BrWmVMcUtsV3dRWUxvVDhWSmw2Ym53dGlDcFdKb2hEaStJWktCVlJ2?=
 =?utf-8?B?cG1HUzc5cW9YODZTTjJFanRUWEh4K1VhWmtpNW5zUWZCVDRwVmFSQ2VDa0Fq?=
 =?utf-8?B?ZUpUR1JITGErS0FBelBhdXNNdENLZHh5Ui83R01FTXlKYS9VVzlNRjRZVi9t?=
 =?utf-8?B?Y0RNcTZaZkF5NW52UUp5Szg3Skx1djlQczUwNDZXeUJXeGYwaUpzbXlRSWxS?=
 =?utf-8?B?SnV1dnZMWU5FbWt2UWs2NU1yZk11eGRUSkZTWVR1R2wxNGJwOGxiUDBxK1NU?=
 =?utf-8?B?VDYrVWNCbTN0SlVGNXUyUzhKaWdHa1lpRERZT25OWS84U2F6VDZWc0Rkc3c2?=
 =?utf-8?B?RTJrVGt0cloyakJBT1NRZWpFVlA3WHZuUGVVbUZaY05jOThNeW83T1BQVE9u?=
 =?utf-8?B?cGxnM0ZwNDUrVHIwNTRKbzIzQ0hpUW9vMk02MDJUNWg3ZUtCdGlrOHFaV2pK?=
 =?utf-8?B?Q0t2cjVwVjMvTWh1VDhTZjFCQ0g0R3IySzV3eFhaZ1ZuTjRFanZ1VE5ubVlt?=
 =?utf-8?B?TkpuWDZCcHZVc2RRR1NIVm41dzVMVmpkYlpmckpqL1k5YWx4S055aGNiN09r?=
 =?utf-8?B?cTEycEZvSW9Zcm04eDJpM0x0N1lrT2VyTmQ1ODVQTDZ4SzBzRnRLMTFCdDBC?=
 =?utf-8?B?Y1d6bjJLbW5TcHJHYjJmN3Q2WUpiRzFSVlFlbkRGcDM1cUlkK2NwcWVEdjM4?=
 =?utf-8?B?RG5hQVFFNWxXNFFLSWx5YTBuaWVZVnVreUc5NWJLdHgrK09hM3FyU0hLcnlt?=
 =?utf-8?B?TVB3d1QycGdzVUQ4c0toRUVjQ0hON1pEdVEzc1JmZFZ2ZnBSR3k4OEVJK0pu?=
 =?utf-8?B?UDA1Ly9zY1ZCeHd4L2hESFJwdFFad1BKSTZUT3FBWk9PZHVpY2d0dGk4SEdN?=
 =?utf-8?B?WWt1Nk41OFkwTlFrU2l3V3VTVzRKM2RQU2ZjdEJmSFRrTkJIT0cwL0UrbFFT?=
 =?utf-8?B?Z2I5eHQySStuQXExT3k3cXloUkdwOEYrbGdJK2Yrdk5XcnBiVGpUeEZlWGxo?=
 =?utf-8?B?RnNkSHFLQ1pOQk8vT1g3Q1U4SDdKVkphaUNlVVcwSzkwVm5Kc2FnaG04bGRv?=
 =?utf-8?B?VkRoUUVyd1Z4by9rdXlCcFpOWmhSc2VrdnlDaVJEaEsxcWFXNHMweXZENkYv?=
 =?utf-8?B?bnI2YmlMK3BIN2llSW5zRUpmWjZoRE1nTUhOcVZrQ01ib1Z0WmlqZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1b2f330-6a8b-4f90-af02-08df52a5ee22
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB727857.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 05 Dec 2026 08:01:12.9661
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /Vv1MBk6NNDSvv/FAalyJ2j3tG/sKflwJJKSv51KTVHVo30CioAxPjbKiWPblSrFBAjNr++KVJXjTqmpRtUqmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6523

On 11/10/26 6:29 AM, Li Ming wrote:
> There are many instances where we use pci_read_config_word() together
> with PCI_POSSIBLE_ERROR(). Would it make sense to introduce a helper to
> wrap pci_read_config_word() and its PCI_POSSIBLE_ERROR() error handling?
Hi Li Ming,

Thank you. v18 adds cxl_pci_read_config_word() in patch 11.
It turns a failed or all-ones read into an errno, and the cache fill and
reset paths now use it instead of open-coding the check.

[1] https://lore.kernel.org/linux-cxl/20261205041453.3946529-1-smadhavan@nvidia.com/
-- 
Regards,
Srirangan
