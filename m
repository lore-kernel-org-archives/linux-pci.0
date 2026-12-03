Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796261258;
	b=0QYQYSwzwc1RQXT7bEhZuThRuYbtKzLV5PUoANzkgUHAyvDl6Yh/AGQqdhgvqSH/dhZv
	 pbJ8gHJrllge81FV2PE/IGtNjy+pPgDSCjpXb8/TilSKxouz91hoiEB+ULU+f+slpFjsc
	 7+vAFBFejfozX/jiMrA8sWfNrVt+qH8NJIxXZTzGT/5BNeOOqPFBFTjmUelAXNPnFLC+d
	 k1RVlewqYdTGCuuDTQYTHIjX0M5I7adyuRwPVHEqiOZpraUZwRkAkBlSaqnBwohQ3xADd
	 Q2LoU89RiU83SNV10H5+17gpLq0d9N8hXxOOT52uFRatuBBWPjXSDHaVnRN7lagck2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261258;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=gxMktuh9Zn6+CPVPJOTX47i4nU2wBf34f+f8TM1PN0k=;
	b=RBlWRHPkJHBHJCYZkhC4ipOU/X512cMwnCjTtqOwUTAoSTwqXQyq/GHdXVJ7qtzNq6o+
	 KkqC5+mcZIPOboyuc1RxNBfCaPTW3S+aU/UKfbddv9ELfi7WboXx3sXiq9jRZGjb6g11i
	 mUltN0VrH1j6RT3nkk5IYqJDgJQzfkZtc7/FwhJwgGtEb6b33A1E0nwYLsH7jiFUq1Mns
	 LSlMwRXOuDpqPgCOC5Wsf5o1z3fSh9tfs64GH+j87kz1K7u4IVUhmy1zvF8PA6LAV0Pd9
	 cdKQS76eq7hsBsupWaJtSvtdR7+akYAIHdPt8ejOme+WJU6GGRjxxvi0KrWeQlDCDiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cXvIX7Sl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.52
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012052.outbound.protection.outlook.com [52.101.53.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858B3606A330;
	Thu,  3 Dec 2026 01:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858B3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=cXvIX7Sl
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LEZizSEhf9jyPAHWM0fBJphWjn0Qf6bISqg+uzNwilh6i88wL9+ja0JoBMpi5IhQTA9parWJqKEfPH6ibgAVT7paQQFqjW6XVeYk30CTEG4n6bo5KQsXh0gdkSE9kVv+ggyKvw6h0Cxv6W6Oyv8444hC1L7wqxRiLhJ790A7p/gHsPGO+q0P96WisOhf9utyyrV0gKLXvMOp0kEapTJm/roghuvHz+0CATB+R6Cwfx5eaR65GjmuzCmesSVnNBHBoXLaEKJjcqlWimQdatJwgn3fD3xrQFmkIYdDJ2rf2nUC9jIuZknBog7a6WT9hDLElTESTS2G5cFsx6oNiVyXUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gxMktuh9Zn6+CPVPJOTX47i4nU2wBf34f+f8TM1PN0k=;
 b=QADZAcWdRgnp/cjuvuAiq0DqcbqL1W7tQq5UGMcRX6xEpPk6Rbpq/UBJ64aDIny0aYIWsP14D0E3xXMD5e0E823olPjM16pF7UGXF0ICADwAWSSIlT0pfSRZoQLCN6J+kwqGJWDUVtOUPXlWauJmdtKZrSROkP7zi4wVQQ9vDG6gpGTPOLH+bZMjovV0Zn3MD4JLTxU2QBXuYlWODqKGFXyvosJNzHOjI/orR+4E8dtvYadCmNAREUtK9nKqQdC5qbuYm1OL83F+t0nrICAD8NWbKwRl+pH0YUQf0R0mhLrPxYXPoX/xaL+gFsJGMBESbjzgb5NGMA4ljJtygDkzqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gxMktuh9Zn6+CPVPJOTX47i4nU2wBf34f+f8TM1PN0k=;
 b=cXvIX7Sl2F0G56aelhJHqFIHRU7A1w9L4cBRfI4V+BsK8VPchZR2pf8Lz/bvVhYQ+oVARa6a9ktudVB7K1uUGGsPc8SywvQ7Q72iNYM4un3gDa1UsWniBu/yY4TrEintmWzqmMQKBOgJvt8tX5O+vlzIjDCzFJl+F/+pFYBMLgKdsBUijKO0RrGZKZqICrMl6huWOjNdsH+l55/+jD2S3yjGZaDL6zG6+zf0Cuq2+t7XIGe/zJnC3DMhH+Mn//OHaR0Unf8+eSSTFXCtLov0QY553rwDbhkfiWBHM0PA1NAEna5VukkPF6y175PHNpq/KFE95ojdyjKKq+zJ2DVWuA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BN7PR12MB2803.namprd12.prod.outlook.com (2603:10b6:408:32::22)
 by PH8PR12MB8431.namprd12.prod.outlook.com (2603:10b6:510:25a::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 01:27:29 +0000
Received: from BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32]) by BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 01:27:29 +0000
Date: Wed, 2 Dec 2026 20:27:27 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Yury Norov <yury.norov@gmail.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	John Hubbard <jhubbard@nvidia.com>, Timur Tabi <ttabi@nvidia.com>,
	Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org,
	linux-pci@vger.kernel.org
Subject: Re: [PATCH v3 3/3] gpu: nova-core: gsp: send the PCI domain, bus and
 device to GSP-RM
Message-ID: <axDFf2f_caQBNcBR@yury>
References: <20261201-nova-gsp-dbd-v3-0-3ec5deeaed2e@nvidia.com>
 <20261201-nova-gsp-dbd-v3-3-3ec5deeaed2e@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-nova-gsp-dbd-v3-3-3ec5deeaed2e@nvidia.com>
X-ClientProxiedBy: BN1PR14CA0011.namprd14.prod.outlook.com
 (2603:10b6:408:e3::16) To BN7PR12MB2803.namprd12.prod.outlook.com
 (2603:10b6:408:32::22)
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
X-MS-TrafficTypeDiagnostic: BN7PR12MB2803:EE_|PH8PR12MB8431:EE_
X-MS-Office365-Filtering-Correlation-Id: 1961b09b-d16b-4772-cdc8-08df50dc985d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|11063799006|5023799004|4143699003|261009223027099003|3023799007|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	+bQtfKh4BokONSBfQxaFovXGsOE5WEFwVYbEyGWmjStZJVYQKslnOQ4vMCmSH2z60tBA46sxLAPtyqlhZvjWcsK+YnmUaTLYayp3pVS2jgYsIp/yXh30TBklFMt4+QFHXxOATTD2XHBndVb1jOLp/dAQqjsS6kkz9Y0bS7/kPM/LiBl+DV8HRkAdNjk2ep6daVHJB/+CYg5JgEkG/jx5SHD5RoTqHFJVpTUW34kTvUEXpBJaZsGjeyiLtJeTKWLKDGBiV58oGVv0wFiXihQH5ZOlPnbldER/MHbSkkhag71wgIIS9qywD3HRTytEM4Dk65d/O7tC32zEx9LDWvpr4qZ0eTIWy6B0wIpvE+vX0tw8xlN4XXVs/dcCZ/cxxSeV8U+qAEBJDfZtxh3an2ptSnNcnr1ajgtxLilNABPRNtYgI6d6vYjhWL6odlNqcdbezUDcNiFbRfR7HZnZwRWAnlEpOsVS80334axLLvIpeV+ICfmZK6qGbsxhgiejpwXCKtFEr77FksT17KWBof9RFCloxO7e/Oxmxwu2Z/zlCPE1Yb8zkEVTOGQSMOF/FJkIqQKOqLBy3VLBY8toh9LLUovFSiOUSUa9pUzF2/ZktJZA6syZyzi4vfFjDFCHYnjJqZpEleMBc0bCsW8fOKWD7vbihrQSs5eKXjEa6Z6kFIc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PR12MB2803.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(11063799006)(5023799004)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9dbVGwPcrqPoheu5o/z3yKZ+wzjo3osDEuGrU+mzcFWkBp0sGOgfAJO1fEiQ?=
 =?us-ascii?Q?y0Io40MG4UkWmHp8j5YrlmQQmxn7luo42aASW66QnpPpiCnqLRXqOva4LgIt?=
 =?us-ascii?Q?kVgzLyH3l5xrZ7rIjBGB2LDzr+9obKc5NxvpMqf/RXWaUvOZBKGcpERpnQ1t?=
 =?us-ascii?Q?6E89Sp4H2Wao7zgYDbAruD87ZhiWUo6eHaeK+yAYX0B6b+AHRimAdslWlBXH?=
 =?us-ascii?Q?ZpGRsnEU6pqKzFD/8uz5TpfxOjGWcbov1i1Ii0aawH5pzhLcNIKqZNmBa+4d?=
 =?us-ascii?Q?0vgiGcw4re+y+kNvGRcsqZzBINdlQXzDO248b9gdD2Xz52KQ3EqgswApmYdn?=
 =?us-ascii?Q?OciO5RpNtqDso+DQH+3dWEEHW0I0IyKxt5Dhpm0ttRVkS7Vm9dw5Ukx95M6R?=
 =?us-ascii?Q?OE0pCC6oZaZEFXiNpafF4Hs7QZrK9GCB4+IQuhHRHViiCzxFMxEne2f4IYqG?=
 =?us-ascii?Q?CFfZ69JITb8h46/N1UvjGY0wrG02jWTnz4vdTWWR8cSLJNLOyHgoY6RcfDJT?=
 =?us-ascii?Q?s6aGR8s2BLHD1WZyIY2hd5Q87tcW6NE7XkOJIr0Lm3JWCKsO+Ntmm4SLe5DD?=
 =?us-ascii?Q?jLQimwk0RnlEk4LSRO1jQwhd8lAoNHsEA3REERFrJ5KHUFCYvsskCJIQmKRt?=
 =?us-ascii?Q?/DZ+5VUtxcTAW5arNDYutYLuKwhKjOjvCZwJnJGOGtviWdyM2GXMvY8uZ4lc?=
 =?us-ascii?Q?3tQsjOcyBtrgrCheM3ISX5y0dZu0+CmZ0csu9ZWT7yzFt8LNxsCOUOgaZnFC?=
 =?us-ascii?Q?cD4xGoYoVf3V/wag6zGkjfDEPpVFgETO8WbKQck44FxPzjfR+BNl5lKc2QGv?=
 =?us-ascii?Q?QxenZvre6CsAP0vbBu7ylJ5eoYBlmX72CuVfBDO/IDeFeQFTdHXiVokf7jnW?=
 =?us-ascii?Q?37pbXpGzB72+qC5QrGcl1XGDg94nyAM7PTA89t0dAt7JEKtIt4/l9TXTVdRh?=
 =?us-ascii?Q?J9jSEANvKLoN+Ja7YhdYYZCwDp4sTJBwGSJnFUs4hBIQExeMvia9wa+CIKya?=
 =?us-ascii?Q?Vp+pEQfemik8tQfJao10oQMnoIO3oVDQn0LrSN6pOnSUp6I8N2KMuWgEiNzg?=
 =?us-ascii?Q?Gud57jmE0oE+NxTZjy5rYmD8ZmGRITJ9y0Gf++CI8SLNsB+vWoCOUheXN43Q?=
 =?us-ascii?Q?wFoQCmV0kBeikmTW9aSIYZ780YfLLdR0TZ3Ad6LE9h24teeYPdzMbCH0v7ug?=
 =?us-ascii?Q?0Yrh6VUaXevLi5K/5XzPq9QxtQTL2Js01x7bqQIYf0FQ75tBMZwWKOoPnKG3?=
 =?us-ascii?Q?lN2tdwVDram7+SZw4dzh8nASBm7cjrer3u3aNXvHcEZp4fPGbHBtjOoNHQbm?=
 =?us-ascii?Q?BraEIn3WpGs8bCf6oyUuqWOkn+LYsMsf46K2WFO+W6G5SWzoUtsa+kz9n22b?=
 =?us-ascii?Q?PcvYy/IC243jeJavlVG0XrlJslyKIIkXaSfffCeBsHC1MhXnFwc4Q+5FFmME?=
 =?us-ascii?Q?z4Ylovh5KTRVEDUbP9kS59QyceRRyAG7p2H2F97DEyGdQ+NsYqLNmN+U8G9K?=
 =?us-ascii?Q?n74v4C2zJ7gujMOjvpPVYIguOHVhuxYNXHTbRvucqo+oJIhwN3o/RDRM/YFX?=
 =?us-ascii?Q?UTKNfQPOmuH71oOX/p67VDdMQcvwFGiQIjCmhbsVr+e5D0WHaC9V6AKd1Phk?=
 =?us-ascii?Q?2QUaR1vlqlrdI6RZb5N9nde0LIr10eFBCmuWfejhEtLTTHezK2BB7nP4OKHG?=
 =?us-ascii?Q?MmEc5S56iivPFuNi/bJWLaUdPRhFikWFNh1j53d70o+B1u7QGJjuS8TyCIWP?=
 =?us-ascii?Q?oyYlqU0E74nEUEL4PcSLXxyHMOmh2oiqAYx2CK/RqRJyQNVEWXf0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1961b09b-d16b-4772-cdc8-08df50dc985d
X-MS-Exchange-CrossTenant-AuthSource: BN7PR12MB2803.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 01:27:29.1629
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: T8222aC6IOGL/hLWyKdeasenRUr9BingUXSeCkG3MfUGOhLz3fZBF4ZrFiq2K+MH1aJOJ6USXUKn5T6+EIIqrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8431

On Tue, Dec 01, 2026 at 04:16:21PM +0900, Alexandre Courbot wrote:
> From: John Hubbard <jhubbard@nvidia.com>
> 
> Open RM sends the PCI location of the GPU to GSP-RM as one word, which
> gpuEncodeDomainBusDevice() builds: the domain in bits 63:32, the bus
> number in bits 15:8 and the device number in bits 7:0.
> 
> Nova-core's system-info command sends the PCI device ID in that word
> instead: the bus number, the device number and the function number, with
> no domain. The two words are equal only for a GPU at device 0, function
> 0 of domain 0, so GSP-RM receives a wrong location for a GPU anywhere
> else.
> 
> Send the domain, the bus number and the device number instead, in the
> layout that Open RM uses.
> 
> Fixes: edcb134264f7 ("gpu: nova-core: gsp: Add SetSystemInfo command")
> Signed-off-by: John Hubbard <jhubbard@nvidia.com>
> Co-developed-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
> Reviewed-by: Eliot Courtney <ecourtney@nvidia.com>
> Reviewed-by: Danilo Krummrich <dakr@kernel.org>
> ---
>  drivers/gpu/nova-core/gsp/fw/commands.rs | 30 +++++++++++++++++++++++++++++-
>  1 file changed, 29 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/nova-core/gsp/fw/commands.rs b/drivers/gpu/nova-core/gsp/fw/commands.rs
> index dd658c5fa429..76f8d4a75562 100644
> --- a/drivers/gpu/nova-core/gsp/fw/commands.rs
> +++ b/drivers/gpu/nova-core/gsp/fw/commands.rs
> @@ -89,7 +89,7 @@ pub(crate) fn init<'a>(
>              gpuPhysAddr: dev.resource_start(0)?,
>              gpuPhysFbAddr: dev.resource_start(1)?,
>              gpuPhysInstAddr: dev.resource_start(3)?,
> -            nvDomainBusDeviceFunc: u64::from(dev.dev_id().into_raw()),
> +            nvDomainBusDeviceFunc: u64::from(DomainBusDevice::new(dev)),
>  
>              // Using TASK_SIZE in r535_gsp_rpc_set_system_info() seems wrong because
>              // TASK_SIZE is per-task. That's probably a design issue in GSP-RM though.
> @@ -378,6 +378,34 @@ struct GspInitRequest {
>      }
>  }
>  
> +bitfield! {
> +    /// A GPU's PCI location as GSP-RM reads it.
> +    ///
> +    /// The function is omitted on purpose.
> +    struct DomainBusDevice(u64) {
> +        /// PCI domain number.
> +        63:32 domain;

Same here. If you think this type of command adds value, just name the
field like pci_domain_number. But to me, dropping the comment is just
fine. It doubles the LOCs really for nothing.

> +        /// PCI bus number.
> +        15:8 bus;
> +        /// PCI device number.
> +        ///
> +        /// Note: this field is larger than the equivalent one in [`pci::Bdf`]. This follows OpenRM.
> +        7:0 device;
> +    }
> +}
> +
> +impl DomainBusDevice {
> +    /// Returns the PCI location of `dev`.
> +    fn new(dev: &pci::Device<device::Bound>) -> Self {
> +        let dev_id = dev.dev_id();
> +
> +        Self::zeroed()
> +            .with_domain(dev.domain_nr())
> +            .with_bus(u8::from(dev_id.bus()))
> +            .with_device(u8::from(dev_id.device()))
> +    }
> +}
> +
>  // Decode:
>  
>  // Should decode with UnknownKeyPolicy::Ignore.
> 
> -- 
> 2.56.1
