Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796098673;
	b=jReCJmR7ElFELPg8sLy40+82RjduJMNQQRo1R9nr3n2GfQ4SLeS1FLfIynULEi1VGCzc
	 VMkGw/ZoqXMZ7/xONCc4M+NcQBSXJixclB8QoXBfk9Ov3wigq8Hd/2IogywaUMEpgnZnV
	 w3kW40EKm93eiGTcLJOBDwRU3ZgHi5OAkNuli+QS8mIarHXse7GGsoinmoJr849cmxb3O
	 tPg9UtcQyvnvWfZS4HsyzcR+zVXQPwChKqUDOjAnA7ozlFjjz1m3e7FiRSC8hwGaiNJe2
	 jG1GIYL8xo4uioTJMOWQmQveukYmUnXq5WbiFezPnGnuXd4meYB2A2A0DmzaQfqCM+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098673;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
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
	bh=TwId3B+NQfLybp6mZthJEzSs7ZSb7/7n8Ql7z5Ftm6w=;
	b=tIRi+DsMtzyAXLHc9lJ+G2RgUAsSa5JXxihKdN2UExwo/ZgvIpgTHU8/KhzpkRt0N0bZ
	 VYD/GlrcaSjgmXJxKGk4wz37i/JS7IGeLpHB9x4EtZueFSGTH6ADqZW8mdOa8EQ71Q/5k
	 yQtsSG4JJKQsCQvwP9UFcimhSZrEAiH7GLkElcJb50aqNNsHCWkNZIp2W15RJ1Za1bGze
	 9RnUJhqdjoVqYNv8O16PhKwxMnORnvWgUkUJOCqqiIi2XFwwIAQPuOtFL7s1a84IdGB2E
	 JODWHfJOFaTmAifRlwMBTMc6+5QXbHD4AkQviphVLRFHQwOXyPlldH/SsAc2muoCTZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S4m7RwEK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.56
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011056.outbound.protection.outlook.com [40.107.208.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BC5606A320;
	Tue,  1 Dec 2026 04:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30BC5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=S4m7RwEK
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bcYC/KvOSt+8v9yowGWz3o21Amg45jQGpgDWeiAFwhmKo8WckHi6goQGYHYnDc9GNXqzL7yoXNnhWo4BswCJ3pbEscLhXtZCDkYJqbnhrFCi4ypu95kuL0UkTPoKRxZlDfboQII6l9Zc+gKBhIUM+o5Ez2uNFzj2DaT6F5vKiP66WxF1iLPpsa115TDwf+9vSgksbUSE7R0aiI1Dc7vbVZWWELS7VkmIPgoI0/eyx5VKctOXLETxom/DbUFFWesK+KR/McPolmswIGJDPXGqVUV6N/eSvQ9WCBK+1DFzexmnodCXPNAWcoyptME1NGLCJKpljBnTClBv+ZCBJYJ3Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwId3B+NQfLybp6mZthJEzSs7ZSb7/7n8Ql7z5Ftm6w=;
 b=THC1eWasWqKT/yJ3iUoug4RYvjRUiJrifN/HkKRuJb/Rhm6qAP3rRUWUush3v1FyMyoNEDSbgwlDwX627YJ8a98LMvt0aLZVErbGsHq8oxCBzcT9Y72DSlscj0Ach4HThhNkAkhlsCdFGT3FPxHy013JGeHkz6j2ZZ0Re8j8vgaYPrufKmg8NDVIg3GX1HR+8+EYRVk4DNALtpf0UghDDDsOtdFXp8LGIzwpzPt7VvoMgih/3W/ch5e0MtxiLmYMuelwQOMqeezthaRWuU0a2gCGHZgaO+F56ZRSacty6cdZTWlEUrkYc7SG6fwPBe0CPwpPaZ27vIk6DTCgdXXVTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwId3B+NQfLybp6mZthJEzSs7ZSb7/7n8Ql7z5Ftm6w=;
 b=S4m7RwEKyfjQelJhPAkNrL1k3U30GLuRIK21tymtm5DmS9N7t35hIz7BnDqnXp30PNVeLa6NqAnXuyNpgb/PKvMN1TiQd2GdLdI8Upy+Bl2kQJU+tC1gG7TPJmQ4k9Z+IhFbjr9j2PyRoUrr6kyDkALk9IgK7KpCb3x0E92Rd+M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB9174.namprd12.prod.outlook.com (2603:10b6:510:2ed::9)
 by DM4PR12MB6399.namprd12.prod.outlook.com (2603:10b6:8:b7::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 04:17:47 +0000
Received: from PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc]) by PH7PR12MB9174.namprd12.prod.outlook.com
 ([fe80::eaaa:b430:ba9:5dc%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 04:17:46 +0000
Message-ID: <773e190f-29cd-4502-ac8e-e4f91762d148@amd.com>
Date: Mon, 30 Nov 2026 22:17:45 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: Work around AMD erratum #1146 on Family 17h root
 ports
Content-Language: en-US
To: Anthony Pighin <anthony.pighin@nokia.com>,
 Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Yazen Ghannam <yazen.ghannam@amd.com>,
 stable@vger.kernel.org
References: <20261201041109.2656367-1-anthony.pighin@nokia.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261201041109.2656367-1-anthony.pighin@nokia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SA5PEPF0000049B.namprd11.prod.outlook.com
 (2603:10b6:80f:fc04::4ef) To PH7PR12MB9174.namprd12.prod.outlook.com
 (2603:10b6:510:2ed::9)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB9174:EE_|DM4PR12MB6399:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c803388-bcc0-4a55-ea49-08df4f620dde
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|260925021311599003|56012099006|260925022911599003|11063799006|260925021911599003|261022113327099003|261026121527099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261102124527099003|261009223027099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	SChrXDB+9kd1qWdHkBYwgNJukXqo3hlY6GuhYhHduwfFi3atxongTke/MhrrJ1ExVUJ18yEYEmCZNY0zl5Myd5sgZJcFbzMc//2xq9EkDSrYr1bWRAOmRzJHRxCJ7rIAXp/oayvb1qs0geQI9Ac9/CgpTPmgVbuncI7uza5rD+r5rU0Ue8LGyU+dNMnwFnll20C20z2N6rciR9AHdX9WHkSLtzXZPAYJNuHYS6iGx77TuLdr8wmpr0vChJuzjmjIeZiIEr4l1tsJefCdXV90srsQGjg5lFKsv7pnI0fJsHCdfUhvAck+oyuJjWtGhEuplY2jtaHOwEYfFRW+/R/oI8nCTrR4b42TWUIFQwOmkqBQLsd1M8JSFBMMKudIzunNwTDg9RdVDo/F3j2M66nQdT7+Ke9Sl3WCCVMTqTXzArglnm5UxOGlTeF/xi84mPNFp+0ZVleyOX2lujHZI/DQAKtCtr/evbSr8gjfvOH91+QyxeYX49ygeQTNo92Vvsqr0tq5LWZCcdCnUAsUo6l+wSO5Vvr1m4XCjOpYQ27qdGdT20yB5V131Y87dv48rkFMqb84nUjbv2UD6e6lCz41bkBKPunO9OT9D0U+xyDVkvcJsbZ63UbObsNQIgYUju6c
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB9174.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(260925021311599003)(56012099006)(260925022911599003)(11063799006)(260925021911599003)(261022113327099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261102124527099003)(261009223027099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZnIzc2NNUjczRUdXbS96aVFYVG9qREtydzNxNzZZdkdwVGpVMVcwdEx3WWhx?=
 =?utf-8?B?YTM5NkV0TkY0VnZnS2ZzWTlJejdDZ2FkaTNBdmFZNzRaOEhXSEg0dWRvY0U4?=
 =?utf-8?B?amlDMGt5N0Y2elpCVU1LRTV5cjNTVlVsYU5ValdJR05YTXJ1aGJGWlA5QWxY?=
 =?utf-8?B?K1Y5VlFLSkp5eTdXRElaUDU2ak9xanpjNE1kNjlXMzFyUk1vaDQ5NTFzbGZw?=
 =?utf-8?B?ZEozTm04TW1sRDlnYUJxV1JzR3ludWFyK3JvbXNDSEQxNGx3cjlwZDVDVFRo?=
 =?utf-8?B?TXZDR3FRendHTmYycUg0VTFKZjd5VFBzZXFzNlZUd0pKMUc5WWh2YktYM0Yx?=
 =?utf-8?B?cmNIcSt4NjVSQTZ1TkdPeS9iK3B0cllSelJ3Rmp2WmI2ejI5VGMxTktvRkNN?=
 =?utf-8?B?clhpUmtZTGJRcjRzamljRG5vTTJzUXVIZDJJa2RnVENXSDE0U0o0amtpRHpu?=
 =?utf-8?B?NlNDMmtqZHl0OGVIUGYzdWJxV3kxaG5sZXJOSnM5M2gxaExvUFg1RHlzT1I1?=
 =?utf-8?B?RW9SWHR6R3NFY2pkeTFkckxaWGNBV2NhTElkWWZjSit5NHdMZkhWMUF0cFc5?=
 =?utf-8?B?TWg5bFhhRklISzl2cStteGVhc21WZWh6NTVwdGpEdWN6cndQVGtqanRuTmps?=
 =?utf-8?B?YUh1NnpjSHNZMWxGWWdYSjdFSW5zdjBONGRDbG53bGppU0FkWWJDVFFCSHBx?=
 =?utf-8?B?MkZ0a2xTd3dPUHkzd012ZmdIT1pDQzNsWENPbHJJeTlBaHVUOWU0M1FnL3k3?=
 =?utf-8?B?eWFNNGNNbTlKYUZHZUk1YUdBNVpoNkNEYTZZWjlYZW1TVUkrSllTaDFYTk9i?=
 =?utf-8?B?cHdWMGt2V0hMV2FKd3ZsZzVxbDV3eEl0cHFkSTZvdXlxNUkrNnJ3Ym00akp3?=
 =?utf-8?B?ZklTdXdjTm95ZG1PODRJTG9ZdTYrNkE5a3pSTG85M0FMWEwrU1hJVnRQeFc5?=
 =?utf-8?B?U3RWb3JPVVpxNWxkZHdpREt0TDBpc2tYZ3NFRFFvUWs2YWJhT2ZlbSt5MGFs?=
 =?utf-8?B?ZHlRVVBLNlJHZHNyOFVvdkdxbWlrbmdCQ0JHMUpUZkIzejVvdkFoLy9yWTBX?=
 =?utf-8?B?UERBaWRqSXVjZUhOOFM5dFFJalRLY3gzWkhwTDV2SGtFSUd2ZU9sZzFPK0lK?=
 =?utf-8?B?NEhHSTZzSkV5RjhFYnBiT1R0Wk5zUVBvSFc2citXYnViZjNkOFBHcEFWMFRa?=
 =?utf-8?B?bWw1M2E1WUtYY0RYdzhXRkhHdklFSGpFeXJtUFAxK2lGYXBWeDZVcXhMRE5k?=
 =?utf-8?B?WmppSi8zZGVrbzJiME1jQjhNSTJnUC9FOTd3Rk1JbDRZc25yUldKWjA4MVMr?=
 =?utf-8?B?cW5Fb3NFSmMzYUdOYmlobG1vN0UxZCtnRzBYZjZPSUpMSFBwYWZKd0QzWnd5?=
 =?utf-8?B?dHhMNjFWQXEreGc4UngwYXpUdFd5eXpob0hBVThIZkdnRlNadDN3RDdKaXVR?=
 =?utf-8?B?ZVg2N0tMOTIzbUJYNHAxb2g4Q1JQMU5IckxBUHMzUklzYlY5RjBmRFhsQVUv?=
 =?utf-8?B?cFlDK0tuQXZka290dktad21zaFdJcVVHK3dpUjN6YjF0S3VOdjJkRmtZZExU?=
 =?utf-8?B?WUszVEtrb0V2bVZEcWMySHdvZ3IwVjZET1RJT3NLdTB3ZVNUSmNKK0s5Mldj?=
 =?utf-8?B?a3lqUWg1dk9qclBvWWNaaTM2WTdabDg1VGhLTVBXN25TQ2hCY2U3aDZENllX?=
 =?utf-8?B?Qkg1YXc2WFRMbnNWbWZnKzZyU3ZmM0ZpdCsyMlJvSERuYW9EUVlENXA4RVll?=
 =?utf-8?B?V0JucW1UZWdVeU00TGtWd3o4MnIvT05ObXYvWWJjMFNYekN6M0lhWktiMGFO?=
 =?utf-8?B?TWh1NVJlVGFLNTBlVU56WW14aTlwNGkwOUE3OFhYSnZqdUtYbzlTL2U1bHZI?=
 =?utf-8?B?bVExOHVJQlhhNFdsMUhZU2pTRWVnY0lJRkNPcE5RK0N0cVkyWk9xUGo3TUVG?=
 =?utf-8?B?KzNwSkhFNGEyakxtdEVzeTludWNqdkJYa3hDMDZoZEliRUlWVlMyYUtydzMw?=
 =?utf-8?B?WmNFZHBzQ3FQSTQ2VFlpeU0zVU9FcGtlcHh4empnMlZtVUpKZWk1Z1BBNnNt?=
 =?utf-8?B?dVhUSXFBUG8rRjZLTG5UZm1WWWk0cG9RbGlYcjduQ1ZHdTV1Z3VoTWIvT0pN?=
 =?utf-8?B?VkxpcTQ3V0ZibTNZUE5wYTAyZ3pwb2V6OXBMVlU1V1NXbFpMUE9WTFB3UmRu?=
 =?utf-8?B?Yk1tdnpBYm9lRFdlM2VHUGJkYklONTdsSUdXNmdKUk5EdUN2SlNqblJXMVYr?=
 =?utf-8?B?MDA2NldRVGRKRk45bUpZN2R1TUROcDhydnVnZVNlOUhXMFpubW05QmlUdGdM?=
 =?utf-8?B?ZDRNM0RDL2JtNTVLUERqalVXNG1yaUNEMm9FUyt5MWpmcktJeG1Tdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c803388-bcc0-4a55-ea49-08df4f620dde
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB9174.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 04:17:46.9263
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: m5MfkzFFfuZsW7Fz3MK8jt2od0AqTZjQSZDa8RXmwyApUA6R7p+OeMyx+uXGihpNqpxb3X7sTmKNHjzxMIbGMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6399



On 11/30/26 22:11, Anthony Pighin wrote:
> AMD Family 17h Models 00h-0Fh processors are affected by erratum #1146,
> "PCIe DPC RP PIO Error Reporting May Not Function Correctly". The RP PIO
> SysError register in the DPC Extended Capability has inverted enable
> bits, so its zero reset value enables System Error reporting of RP PIO
> errors on every root port, and the processor may mishandle such a System
> Error. No fix is planned. The documented workaround is to program bits
> [18:0] of the register to 0x7_0707.
> 
> With the register at zero, a config read to a root port whose link is
> down (e.g. after Link Disable or during an endpoint reset) completes
> with an RP PIO error that is escalated even when all RP PIO errors are
> masked. When that coincides with MMIO to an endpoint behind another root
> port of the same PCIe controller, the system takes a data fabric sync
> flood and resets. With the workaround, the same reads return all-ones
> and are logged by AER as Advisory Non-Fatal errors.
> 
> Apply the workaround to root ports that implement the DPC RP Extensions,
> at enumeration and on resume, since the DPC state saved across suspend
> does not include this register.
> 
> Link: https://docs.amd.com/v/u/en-US/55449-PUB-1.21
> Cc: stable@vger.kernel.org
> Signed-off-by: Anthony Pighin <anthony.pighin@nokia.com>
> ---
>   drivers/pci/quirks.c | 24 ++++++++++++++++++++++++
>   1 file changed, 24 insertions(+)
> 
> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index 7f1f47ea2ee4..9b7512776870 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -6550,6 +6550,30 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0xa73f, dpc_log_size);
>   DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0xa76e, dpc_log_size);
>   #endif
>   
> +/*
> + * AMD erratum #1146 (Family 17h Models 00h-0Fh Revision Guide 55449). The
> + * DPC RP PIO SysError register has inverted enable bits, so its zero reset
> + * value escalates Root Port PIO errors to a System Error that the processor
> + * may mishandle. Write the documented value to disable the escalation.
> + */
> +static void quirk_amd_dpc_rp_pio_syserror(struct pci_dev *dev)
> +{
> +	u16 dpc, val;
> +
> +	dpc = pci_find_ext_capability(dev, PCI_EXT_CAP_ID_DPC);
> +	if (!dpc)
> +		return;
> +
> +	pci_read_config_word(dev, dpc + PCI_EXP_DPC_CAP, &val);
> +	if (!(val & PCI_EXP_DPC_CAP_RP_EXT))
> +		return;
> +
> +	pci_write_config_dword(dev, dpc + PCI_EXP_DPC_RP_PIO_SYSERROR, 0x00070707);
> +	pci_info(dev, "AMD erratum #1146: disable DPC RP PIO System Error escalation\n");
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
> +DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);

I would think this should apply to a few more device IDs besides 0x1453. 
  Is that all you saw on your 17h/0h system?

> +
>   /*
>    * For a PCI device with multiple downstream devices, its driver may use
>    * a flattened device tree to describe the downstream devices.

