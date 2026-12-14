Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797246989;
	b=I2gj9OjY9qPJLVO39RR3kDQ060IkJPHrkLab3XspmcHil4g09DURbE+xYQNYcJUumGld
	 m5ZBzTg3BdK6WbY0oBkkrEH5R1ma3+oN7++vjFlMhRHJ460snXYYgx2EImTj05sf4OpTo
	 0OIj1fEYjX0WB75JWOmEbAdmbqitYX7YKil6roB0SWZhkom1kNtx12rfBMq5FpGhEOxy5
	 2BiVqyM+13FP4SkFDLiYoqgPcxpgCKZMoVxIoDHpYo5c/CaRbcSuPX1Tl5zFbkl9we1HN
	 c8z9jAkTs+ukzb5H6iv6drUuUJQ4bo+zxOVoiS936IOCidSVlnQ0hSl6LEBi5bIq9DQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246989;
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
	bh=Jfu+MC//7gml7MMZU48P/jb9n0KDko3aoZkFtmzIac0=;
	b=ezlpdIISvLlYGIWlK0Vi9HU8YLydI3t2JkQkg8p2Wy/MOvTjnsjVHgnIi/xIVLRBgzEO
	 JIJ1a8tWp+MAPUvV6XSC+uaspnnumy1o9J9TZ+MILBY8pV+Jyzg3BnKCbT10KjmSQStKk
	 i/ZBEzqwPrNaCN03fXWXIn/51g9oQZR9pQM+SPwPr+CLyRHA8EIhC1U2jWkivKcX0Becs
	 CWrHSu9MI+t/wYdxA5ZB9v+82rF8bkbSP+G/qz76fo2ilU302cF7295aEZsSTJo1MI29H
	 +mJLYpyuzgA4lqSomV/T7+IymwY9OJQevqcKgicpTJytJKTsA3qpMmQpc490BS2wl4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wRTNX1gC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.2
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010002.outbound.protection.outlook.com [52.101.201.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2625606A6AB;
	Mon, 14 Dec 2026 11:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2625606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=wRTNX1gC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=n9mbIv5HIeVp9rgpxDVxfHsv4sRSn/f41WvF48NQDPJumaviHDZtIMsUVvtaYx221tRLYIlRekUqkf/8AmKSSe72TJyGkoCoPn/RW8ckH2GT8Cec05ydpHzTg4xZMva/DNTF9MRDK2qhhY7gY9ek13pTUoUkyFmyv+qpjUf+kYW3VaTpDxle8WaeRgah8v4nlzOY1gqv4vcEmTaJracPwAGrjJmLSy+GAb9MXdLVTiQP7hZZAKIcFQn1Jabhd/MtbStEbIWPb0yHEujF0pORt6hyyD5dMk+LbOV1wqSr6LzcP761N8+brhyoua0wyumVkvHo7dIGTZC6Gfwppg5uLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jfu+MC//7gml7MMZU48P/jb9n0KDko3aoZkFtmzIac0=;
 b=UaSo2Rxci7TJqEtU8qX0y13CVoP1/8jeHRSz6uetqH72W04Aj68iw/2Kjh7FUAZ/0Qc8fV/juK5na+d2GTUCXtLXee5uSJE3i+9HQCQrPnWw9Z8ZFsEIVPS/Fn5ouG8T4stM9z+wruMmx6swYwkIB7iW3zWdAL5bz9aVeK+1ERHb1HyHWfIf+ZGV32jZb0Kzr8aWsKPXmMkrA1YN/qQxNSTbhrwNqbMg03WzWldCjsDZSyd9+iHe7RcWwXh3cYLEh0uD5s4xndbGuvYCLHU7hrvv6K/5NxTFuwraDP+6ED2fzNZA/EHUu3NSPhLkRCRcGkr2VFdVTz20y4j/34bqzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jfu+MC//7gml7MMZU48P/jb9n0KDko3aoZkFtmzIac0=;
 b=wRTNX1gCqnwtUJiVry3uTWeZYF+WSEoZU42NijZB8+mJESYCBy6gZjZhF32+xzxb5SKd/E3rDFejSMATk6J3FeACTeKdVpN+WsRl1TpUDmI4xs6+/FSgIAAwEr6mOfo+7bTOQkUXpVr0L4Kwo1pNf+sQciEwfI210/CXC+VKfYs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS7PR12MB6311.namprd12.prod.outlook.com (2603:10b6:8:94::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 11:16:21 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Mon, 14 Dec 2026
 11:16:20 +0000
Message-ID: <ec8edeb0-1ed2-43db-9e00-13e10278c8c8@amd.com>
Date: Mon, 14 Dec 2026 12:16:15 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
To: Emily Deng <Emily.Deng@amd.com>, linux-pci@vger.kernel.org,
 Bjorn Helgaas <bhelgaas@google.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, HaiJun Chang <hachang@amd.com>,
 linux-kernel@vger.kernel.org
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261211085901.1051266-1-Emily.Deng@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0100.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cb::14) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS7PR12MB6311:EE_
X-MS-Office365-Filtering-Correlation-Id: a3bc5109-d0b2-4b44-646f-08df59d3adc0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022075727099003|261026121527099003|261009223027099003|261021121427099003|261102123227099003|261102130727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	zxhp5Rd1d8uLrVRmLdNsjYdpNGTMRycScFgkr1dZr4ewrWT18OLDsjHHsWNioFmdpDb5ACn4YwkGPPkDJeIuMDweEaA0BF/UKfU4c2+4fdMvitsWb/xUt4xGaDLoSAQceiJOP27sYObf3qOo8r48nj+fSEpXirH95uyn1+arDUgf9sDBeQra61nQAGJ29BBp7O/mUDySoAXL4BWe7uj2XY0Rhh3f13SrT7FEW2+AcoOVKsj7J7/aHWbj4wiTULKYsj/cTIeeKfFjPIkcjb6qb57/Ld6tp6sKxfwZvY6jWS7PA6xODGJNW2pNMScXex1sMM8eKny3HoOLBFbsVTAbZ1Xe5uGp/7EfHyLrkchznyLrqU9JegZT2Oda77wGydvrWoGmlIpoNlPG7W4GSiEUwZQIxjLHfFf4//y3Vz2iKKjvnEIyGsz7nIAz5Q8qAeDfjYfWBFuW0GM9BUqgxLBThZ8fa/GmOuM7aDOirsjMbV8CvMr/tDwHIZKG5/hWRce7c1KpaLWcev/yb6mhxBO8vkFX2bc0/whU23xtDx+cDeEHrl+YxRLOqoKZ3KecCZIgmCPzU7hkXQ1vNvVTDsI34nbemls4zAJ1btTexG9wqEQmw1a7TehICnt7B1U+w3RlyVH9AV5qIDMk4KA09LEDko4ZSiR4nLfJQQCx/GYaDp0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5685.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022075727099003)(261026121527099003)(261009223027099003)(261021121427099003)(261102123227099003)(261102130727099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RldDSjJPUWRzWUJrVGJ4ZG5qMnBtOWh2V0J1ejZIZDVCTXNYQmxJc2U0cUZi?=
 =?utf-8?B?emQ3V2QwQ29KSDk1aTFNLyttREdVTWh6L1VlNnloa2NJZG5JOXRsbjRqYkJD?=
 =?utf-8?B?NEFoNEtqb09LUk5QQW1iRHRITGI0ZE9ZWHFrS0RkVzc1WGRXRmpXU0w5R1h6?=
 =?utf-8?B?bWUrVDZuSS9hMTFWSHViS01wRW9FTWdpMk82MFB2V0ZiTFcwNkpEaWxsdU5l?=
 =?utf-8?B?UTI2MCtMT2U3RGJkM1oxbGZQaUMyMlAvRHRCbGxQejJobGV3d1NIOGlBN1dL?=
 =?utf-8?B?OFZtV05USFNLQ2NTUGVNeXNFVW5BTkovclV1SExrUUZlNzVYc3E2NU9Sc3JG?=
 =?utf-8?B?ekV1dFdIcHlLa3o3VTNpQVgvcXVGc2JNZTMxUTE1dW8wTURucGVMWTk3bmIy?=
 =?utf-8?B?TktENHJtZTRkeGNYdmpGMGVoZG91eSsvazhsMy9IUCtKNGlIZjVOWDlVc25n?=
 =?utf-8?B?SE40Ym16S2RjRm9zMEFvaC9uR3BDc0FDSWxlMkVYTHV4SXlTdXBrdUVzUXNX?=
 =?utf-8?B?NnY4SUhndGpodWQ5MnpqU3RSMi9sUVBhemdwMzBENnRqYzdtbHAyWkxTK0Zm?=
 =?utf-8?B?dlB2Y0Q0T0d6UTNOZC9jaGdxaCtmWW5Oa0J4U1MxL1lOQ3ovVldSTHY2SHN1?=
 =?utf-8?B?SnhUSmFyaStKMHZ0Q1NSU2E5MU94TEwrSjg5a25uVnpiMWlYZ3JFbitOY3g5?=
 =?utf-8?B?ZWgwc2haeFZlYW1McW9mVkEvYnNBSXVib2hrbVZBQ3lBRDltUEl0MzJKYkR5?=
 =?utf-8?B?ZlJleVNaaTBLM082MDRFbmZvUE9lbEpiL1Q2bVJuRGJ1dXdwVVppSG9zajNh?=
 =?utf-8?B?d2pXSkwrak0yNFowM2F0SVZ3VkdrSFhsMzBQTkZ6aFUxc3VtUkFKSVVYS3N3?=
 =?utf-8?B?QzN2cCtBemtxUkdpNUMwYkpiOFRJbEFGeDZOdmF6M0FlMXV0YU90VmNqZVRa?=
 =?utf-8?B?UzlqUC9EazJEK0kvT3dERGt1Z1Z0WVRja3dxSURTdm9uUnc0TTFVU0hSQVEy?=
 =?utf-8?B?OHdEbmxOWnFJSCt0WFNVT3o2cU5NbnV4Tm0xYnpBUGN5SFlZZlB6RVg5Lzh1?=
 =?utf-8?B?Z2p0a0ttRE81VnJCNnhnN0VnUmVkazdiUTlsL2NrZ2FRQzFkd1hGMXdzdkRs?=
 =?utf-8?B?ZVJjQURaQ3lTZWZIWmduS1MvZXJrSzFkSW40VlpNRDNuendIcTkzbmQxK05N?=
 =?utf-8?B?MVBxaFlzam1VcGlPeGp2QlQ1UCtSbFdDTkNwbDhTZXMxd29lalpHZnlQQUxH?=
 =?utf-8?B?Rm81QUxURThVdHliZytWdFJHSTM1U3BVUktrYWNTQWRrdXdCUGt6NmRLWmN3?=
 =?utf-8?B?UmYwclpUQzlzTmo2M0o5THFsUzZXeW96R0JYUjNFV0dGaDBIOGdxN3BnUEhE?=
 =?utf-8?B?RFl6eDFWNWh3dVAxRWdUNDczWXkyTE5VY3lWSjJHVEczeGQ4S0V4NCtIOHhz?=
 =?utf-8?B?SWEyL1M3RFZPSm5ucG51clpwQndUc1FYNXFJRHZ1Vkp3a01zcFltcGNkenBY?=
 =?utf-8?B?NkZJbnplakVqWGJ5ZkJkdzRJWkpiREdoWG4ydDUzQTVpelJ6YlpKME9SWlQz?=
 =?utf-8?B?NkdLOWRsRDVXVHZnb0NtSFlqZXVwWWVKaWFuZ29tWWo2STArOXF1UEFRRk5C?=
 =?utf-8?B?VDFhUkJ4MFlxcXd6Ymxab2Zka1k3cW5kV216RTdhRzVSVkNHc1ZwYkhQL3hB?=
 =?utf-8?B?elZVd21NQ3pYOFp1VkFabC8yRWZDMmwrWER0YWplVkYyWXd0bThtQjdBdjUx?=
 =?utf-8?B?VFhZWXR6U2pQOE9DY0F2RVhNK2JaSjNtQm9FTTBralRvNkZYUFYwVk8xV3NB?=
 =?utf-8?B?ZzhKR3phTkdVOUs4YWM3b2FiVjRUeG1aNkM5YUlESVhadThscEJja0FDUDdR?=
 =?utf-8?B?UlBlZ0ZmeWNiWFljdDZnb3BEazNURlRqcDVXRXQvUDhyN2VDaDdLS2FCc0Zx?=
 =?utf-8?B?cUFoYWM4bmNRZ0JtQUV0NjY5S0hSVjI3THpaazEybWpVZHFtbmJsOHlWZVo2?=
 =?utf-8?B?OGtHU05LOHRLVzlSbm85ZkVRWlJOZWFVVEV5dFd2UnhnMHM4RG45RFhhcWdi?=
 =?utf-8?B?NXQ1NXRsWDl6UDhRcUdIZ3VKQW5kOE44SVNETHJVZDg1VXVzcnJQTTN5MzVU?=
 =?utf-8?B?amhOMkdvZ3hOWkt6NHB1ejZaeEp3N3pLeEJkdDRoRHM5S0RBOHdkN09zYkVu?=
 =?utf-8?B?NjR4SDR1ZzNPY2FHS3hyTkkrQVY2QS82MXVNdXBOT0VtTWk2Mk8zUzZQclBT?=
 =?utf-8?B?ZFVnNVRxRTdvNTlyZ1VmbllqbS9ldE5NTG44SCtSc1MwRG8waVZRYUhxUXEx?=
 =?utf-8?Q?KcUcfmzDMNGb6Ven18?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a3bc5109-d0b2-4b44-646f-08df59d3adc0
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:16:19.9720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ir8CKxQQIjYKvzvnftAavfQUApimLoRLszBALvxkw0nh2YaLWWxCw7UloQm8qvGi
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6311

On 12/11/26 09:59, Emily Deng wrote:
> Modular PF drivers that call pci_enable_sriov() need to clear the
> per-PF VF drivers_autoprobe flag first so newly created VFs are not
> bound by the host driver. The sriov_drivers_autoprobe sysfs attribute
> exposes the same flag to userspace, but an in-driver enable path cannot
> rely on that race.
> 
> pci_vf_drivers_autoprobe() already implements the update for built-in
> callers. Export it for loadable PF drivers.
> 
> Signed-off-by: Emily Deng <Emily.Deng@amd.com>

That is not even remotely a valid justification for the change.

Please send this out as part of the patch set which actually starts to make use of it.

Regards,
Christian.

> ---
>  drivers/pci/iov.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pci/iov.c b/drivers/pci/iov.c
> index 9d408fb8ac25..14133afa7d20 100644
> --- a/drivers/pci/iov.c
> +++ b/drivers/pci/iov.c
> @@ -1133,6 +1133,7 @@ void pci_vf_drivers_autoprobe(struct pci_dev *dev, bool auto_probe)
>  	if (dev->is_physfn)
>  		dev->sriov->drivers_autoprobe = auto_probe;
>  }
> +EXPORT_SYMBOL_GPL(pci_vf_drivers_autoprobe);
>  
>  /**
>   * pci_iov_bus_range - find bus range used by Virtual Function

