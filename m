Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795898980;
	b=U5FX0ZORDdmb2LzFatUzaUyoA3UfRK1x8qWpBA9uNZAXDD/ABqukdjDFZvwlvy1nNQNR
	 gos7izGALXpGUJpgELNHx7OV6lorDqOyHEElCwyWcPIXhH9kLIqQ8Eims+i0DI5X2IFFt
	 mU+5g2RU1CzmRLQ+u9/RLrbyVcFGuigjBRFtYeyuKXfBxLu7b78tvvxlufZMKV03i+AFe
	 VoGQeLhZBtWKEqdsOuzla3zYaJvTBCT+kBLPiDwzyQEFiXR/CuFWqsK9OnYkcaeTlHzKx
	 iIw3nZzroEKPTtAYM7vBIf0cgi1yDTKCuqD+ksMxVHvkvidFDvRsLO9ru7+1UlTB9tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898980;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:Content-Language:From:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=2hAAKEv6KlZXMwT4FrgjeAON8iZgJiqzVecGrLma5FI=;
	b=tW+Lbrxrqgy8VcAtx39NwCLd0IOOPxLZQBwP8G10fL5yJ/0A9t1+CVHV+79FPNmtw8gX
	 D2P24L19BF2FoesQ3CniJ1VjdPeYp4PPMDTh6swTnvihi8pL5aVSB76vODKi/xWONAyY0
	 RsYxoFSqz64hxn7ETunczn9gwrKEEYWMbUfqULvhjYXRQNinIlZ3Hy9fCwpp0SbnxFPuX
	 qMXtw3TOT/TjepEv04IbyLdqbNpDqxAOL1vn/yXDxkPnG6Vi7mdvf/e8riFXekyKYvejh
	 kM7TngwiFSsNexw0JZK5HZ8kdpvxifRf/g5EVy9b9uitwM4x7fWdlnfFKwVnjMMZHtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ZszOwHT/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13981606A31C;
	Sat, 28 Nov 2026 20:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13981606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZszOwHT/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795898980; x=1827434980;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=JFKMNakz0a9pq4ggna85mgFOwWpjBwVNl4flzWZuhEQ=;
  b=ZszOwHT/Xul/631jcQm/STkXYf7UGnNcwtaNURTM8rgbmCBvrR6qs5FF
   pfUp5m1gafIn4lVAh6LziHyw6ygLow0ZmpJqAa3YHMHjODtZvRBsHqSpG
   cYPJpoRAS43PJUmnU/640cS6TQeTqgNxl9H1J2UlH7+dDGCAYpnyQUblP
   AhFdS3kGO2kiTSl69o4zm+E/kepnUxN0824VIIkRITv78enXsU3z0mUxd
   2IrmesF6mD6CNCA6MEORcm50UvAkltYcVTKGSyaQwOU51vZJI4EFrUhV3
   9haAkTBsbTjc4/3SakF7LIMbkOWTqUc8Rp/KNZWKkfwh7qqsDeVqx23XM
   w==;
X-CSE-ConnectionGUID: Hhk2DtISTr+7poFxaJMGZw==
X-CSE-MsgGUID: ViL2RHDWSzWAy6HY0V+JMQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4695163"
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="4695163"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:49:39 -0800
X-CSE-ConnectionGUID: gGFaiHVMSmKp8zOolvC15A==
X-CSE-MsgGUID: TyS4xBYvTbeJ5gawBgX79g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,238,1787036400"; 
   d="scan'208";a="14369924"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 12:49:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:49:37 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sat, 28 Nov 2026 12:49:37 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sat, 28 Nov 2026 12:49:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k9kvaEQu3O0hifXj5A8cQ3seyIKwCCxiMx5EBHLRFvh05f2aWs/KTXCpUVGQrE1UnVUDn6Rwz0epRULxpo6zakp7cQMm8BXjszduFIE3FDsBaJlh/Aefz5euPpYgJJXpciQ61gxoozh2B/oCvZciZWoLn/7PhLRIpoJ8x9azH0njDyGCp7dFEVq2aeaEXqpRwT6GVfPWVfqPT3ZGCJfQrKuabVukQYl6WgIw5Kiy9liLbtIUIGt1HZPhNEPeS1MOM0bMuiH8OKVJeYnpEboWVjCy16WVXRsdsNnqVxOIBkMjepynCkNzYo7WRbFEzHItUUbp4jwcTxwZa7Q7nBZNDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2hAAKEv6KlZXMwT4FrgjeAON8iZgJiqzVecGrLma5FI=;
 b=StcMy4gNVI4yPb70MAnJvYTam9uC6lacpyJlTUC3rgGZ7w7bFvgqRTzf+uTf3BWpkfZtJnireETHiiHxV23IpmX0tVKEfqLEf/UViCx1bJkLq6ZFOaujZV5LYe0GL6qJJEZtQYfMw0H9YYz1SLYgKm36EM5jJnFQYa+QXZAPmvPhom6nZJzcD6pgbD1M30a8kRTEO+ouatg3dViVEfZ8vDSAvcjeb504M1tECiXD0a1xeyL/fhL7cmzhdNN8qwlhqx4Bx9qN5Hfi+c/vWfonB50+rD3bYvIHXo+NuSGLjcpboyhkyNy+UyO5h04zwqPfRa5HTvHN00p+WlbXT/mmQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
 by LV2PR11MB422163.namprd11.prod.outlook.com (2603:10b6:408:3a8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.9; Sat, 28 Nov
 2026 20:49:35 +0000
Received: from MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0]) by MN2PR11MB4645.namprd11.prod.outlook.com
 ([fe80::5cb4:804e:bfb4:dad0%2]) with mapi id 15.21.0662.007; Sat, 28 Nov 2026
 20:49:35 +0000
Message-ID: <e74bed02-851c-4b14-ab50-f0396f50b617@intel.com>
Date: Sat, 28 Nov 2026 22:49:29 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net v2 2/2] igc: treat I226-LMvP as an I226 device
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, =?UTF-8?Q?Daniel_Via=C3=B1o?=
	<danividanivi@gmail.com>, <intel-wired-lan@lists.osuosl.org>,
	<netdev@vger.kernel.org>
CC: <anthony.l.nguyen@intel.com>, <przemyslaw.kitszel@intel.com>,
	<bhelgaas@google.com>, <linux-pci@vger.kernel.org>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@kernel.org>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <linux-kernel@vger.kernel.org>
References: <20261111093035.513635-1-danividanivi@gmail.com>
 <20261111093035.513635-3-danividanivi@gmail.com>
 <a2284c4d-8c30-4d98-8886-9d9f90bb9b97@intel.com>
Content-Language: en-US
From: "Kadosh, MoriyaX" <moriyax.kadosh@intel.com>
Organization: Intel Israel (74) Limited
In-Reply-To: <a2284c4d-8c30-4d98-8886-9d9f90bb9b97@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0007.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::7)
 To MN2PR11MB4645.namprd11.prod.outlook.com (2603:10b6:208:269::20)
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
X-MS-TrafficTypeDiagnostic: MN2PR11MB4645:EE_|LV2PR11MB422163:EE_
X-MS-Office365-Filtering-Correlation-Id: dc17d393-980c-4a4d-c1fa-08df4d911c1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026121527099003|261021121427099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: TEi0ABYdGiY6QFl3uXcxp5JCJvC5meX04mcd4gI0sGyT4KpcHWfpKtD2UH9yzU1v9pnI5ozO32M4lAZhWHZdUMaIrPj7Dlgq/iHRZlTyqy4irj+5AuO1b8LqbeyY4LOORUM6ArvJLHve05VIgFG1azaugtCNpFwzdwKbYk2U6wKkHWVo4uhiGrRKOQr4Naaro1P2JYek2iJm6rx4mppVLcKTu0psnVwQAbgh0n4u2g2d0SC5ccSHwIgRaxxzE65a0hp5GSSxJNkqxhcsIU1KxDKQoGfHgoYQp92XGWyyLVGH7Gcz7UCkId3e+36gmBcRyqTWJGu/BiPnpU4Ig9FURoOwhdO0GPyydttPJ0pXQSPH3yxAf2kmahAX1STn3rtLK9Ylr8XK2W8Dh0AJUcfxWpS8tLHv1CvYAR5ZDB0TTTnnHsHFtdpPF3C0PSpi/6p8UPMbof+yZTFnuZo0NUOKqX/2rdLE9VACylCMz96xZ0CN+8hTQBvlHr7Fk/d5FOPecBWeFZxOwTZDPnz7xWi+MJ3iPi1L6DZ1itFtPSwzR6Q6iTOd+TIP4WalQuhMiDBTTyKqF572WR2yqifLOlGlPgs7/Ft0MzSnpkhPsSyvDI4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN2PR11MB4645.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026121527099003)(261021121427099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MGR3dEFsZjBYNDhKUkhuSmN4MjJyZGloT2poMGh4WitOa1BhQWFUU3pkdTdM?=
 =?utf-8?B?L011VDdXNDlsWkJFVjNwV1pON2hHcXJWZzBNdDJGaW5lQXV1aTQybWFsQUlJ?=
 =?utf-8?B?VU9LT0M2Y0IyRi9mN1RQTVlIQ2pwNU5FZUdTM0l4RGZjeE9mTVYzRkZjdWxI?=
 =?utf-8?B?QjhWUURsTmRCN1NBSmpDQkx0VE11eVN6RTV1OUtVcUJUcERUOXBFUSthSi8z?=
 =?utf-8?B?U3BjVWdabUxqbi9zd1FBR0tyczk5NHVrMlJaWllUM3ZkbXU2TElDMDg4VlV2?=
 =?utf-8?B?R2FxUTFaNk54N1pnOER1bmhqbTJaSlNwOFBCczUwVFVabDBZYzVWK3JWZHFV?=
 =?utf-8?B?THpTc0E2cXhKa3VBcXVWR3dkeXpwNjIzU3BtODR6b2lKNmtaVUFCZkJqQWtr?=
 =?utf-8?B?ZmZZVG5Kb1luL29QYVZtelBnWGozemc4dlhIOXJleG5ISTI2ZGV1QWQyS29q?=
 =?utf-8?B?NFN0UzBZRHZDZE85VTlOYldSZktmdys2Y0M4Mlh5TWI0SUdHdXlLbU1RdGg1?=
 =?utf-8?B?LzR5MFZ0V0dqeTU3SkxJY2lEVEdiN2RpaWtmVjR2MlJmam5SeUFYcW9YTy9r?=
 =?utf-8?B?NkJTZG40MWFZTm9JZ0pFNHFPejhSYVNGNmpSME9UYytreUhDeUpMa0NCSUdC?=
 =?utf-8?B?bi93YXdHWDBxeXhzcFprYkh6andkSFptMnNuTktkelQ2dXF4ZWdVOVcyMlg1?=
 =?utf-8?B?K1o3a1ZaZXBFWm5JRnVITE9mWFF3UEJZWHpaRGdLN1lUenZ5YVpQaDhieDFC?=
 =?utf-8?B?aEh2Z3M4eXZtMTZHOU9nMUNmQWpsUS8xa2FyaTA0MmE3THI4UCttVStwU1Bz?=
 =?utf-8?B?VEZGV1Z6WlNrQmxYdDZVQVBDWkpOQ2VxdWVzZ0lpbjZvVzluaWhrTzlPQ2dM?=
 =?utf-8?B?b1VzZVhDNEdlamR2VFJ3MGhHalRuenFsa0VxMDZsZldhN0dwQnAyNlFhSndC?=
 =?utf-8?B?WU81ZHpuYnNXcGo3TFBUankzVmo3aDhyOURISXUvWlh0UVdycDlCS0RVYm9i?=
 =?utf-8?B?SVlTN3NGVjVGT2lsKzE0T09VOHpublozVURXemYwV0djSTFlcWo3eS84M2hr?=
 =?utf-8?B?V2U4WnZtMWNRWG5obzhLVGU4WE8xelNPVWpPWkE0VkNvUG4xKytLZktxakt6?=
 =?utf-8?B?b1NGeG9ibFd1amQrOU1CaHU5VFhqNlRKcHRqNHlERTFNNlFUc1Z5ZzhHNG5u?=
 =?utf-8?B?SFNVZVgvMi9IN2hyd2hYaHlid2orYk12cGcweEw3aWxTV3lDMzNzUnpMRm84?=
 =?utf-8?B?dWVwRkxSQURBdnpjeHRhZW5sQllXdm5ZdGZ2cXpTSW9pS0YzRkc2Z1ovN2p5?=
 =?utf-8?B?N08wZjA1WURqSmZDVy9KN0d1ZmNHcGlZdk80bGJjSHdFeEQ0RFJPU3NaOHQ4?=
 =?utf-8?B?WWxhVVpoYm9LZFBKUytLUWNibzNaanFMMDhMSkFaUEs4aFJKeDRUR0pNWkZr?=
 =?utf-8?B?UGFONW82Q1NPZm1Hd3NPQ0tuR1psUmdqUGhTRzFKSHpOaFYydkRWU2J2N1dx?=
 =?utf-8?B?bTZncVdwZnN5MHd5RC9pMmIxUnU1cDBabG5xQlpYeURsQm5UdjlYRWpjUkV1?=
 =?utf-8?B?TlplZVpVSkJQa3d5SEh3bzJzVHdTalpYYVNZOEJvTWFLNjhMR1JvQ2JhcjdO?=
 =?utf-8?B?R3JsVThmQjhUNHh6K1pScG56eHNYdHA2aUg3VHY5a1NsU3JCUzgwalI5SW5M?=
 =?utf-8?B?bmJibGl6eEpsQVBCT2Z1UHZWNGJLQlphVTZDdXR0bjJpSGFXNEZpVVMrcWx3?=
 =?utf-8?B?S1NlemVZY1JjYWFwRzlBM1pzVnNReHFJS0pjVzMwS1JwNm5vZUM1WXFaZDda?=
 =?utf-8?B?MGsyZnlwWUJNM05wcm5kWFVOOXE1YnEwUGdRTmVQQi8rS2k3K09aSkVWbWdk?=
 =?utf-8?B?UEx1L29VTWtEWjZhTzNnallMaGlocHZ6bzFFRjVIYXhDb0o3WEhpWVZZVGJy?=
 =?utf-8?B?b1c1RW5xTGhIZG9ocVZBQTVTdEdENjNIWU5nem9Sd2prZXM0NnZhUU5OV3A4?=
 =?utf-8?B?eE8zb0FJdnRwUVhnNWJmc0xhc09sU3lqQTNXTUhiUHBCRW1keXFuVUZlOWQ2?=
 =?utf-8?B?cjlWSTVJK3BQOURLZjFMdTdiQjM3M3RBV1RudU9UbDZncnpnRVVSdVRaOTFi?=
 =?utf-8?B?MzRDYnRld0NLY0JaSkNGS1h3YXY0TC9CclljOWpsdHpWb1ROMW5mSFU1ZFli?=
 =?utf-8?B?OG9NQzFSd1BhZXNNc0NUbThlRGc4RjREUjZYaFhsOVBNUURoNVFvaTJ4eHNK?=
 =?utf-8?B?U2MvRkMvaTRqYUx6RWx2bHpYaHB2MDJ3cUFrWWU0T1Q2bStYYzg1dEpaeWZZ?=
 =?utf-8?B?Y0ZYM1NRcnFnRXlvWkpESkdqVWRGME80L1NYZVorazYwNTRiTnZqUT09?=
X-Exchange-RoutingPolicyChecked: TKpAwXRFeLC0cqqed+FeS0VFDhIl3hji5AfydQ7Ap6W6Z3S8hEpjDGp/Mke+MUoE9hV1UDbmLQSTMQ85Yo0aHJcp28AngOabHvVxxPdbiguNiAQqYkPJmPHcf1UTnXimuOW+9RclniIpx8L9WxmOnos3dd/QEuBpwVi1zLUdLbSfGyKLZ8gXsER3dll7aTPmnmTO2FiSr45dfcgZijK2toGMy/tvjpdGYntX4twJDZ+gls1LQYVL7lJnuSFZEGBSYHG2tzwHA4T84hSujr6Bwal2M6doZJuS1wQzrIcbpCWauvH5Vh2ZilEsCZQm/EKejqGdhsJ4EAJ2uHNMuuhKPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: dc17d393-980c-4a4d-c1fa-08df4d911c1c
X-MS-Exchange-CrossTenant-AuthSource: MN2PR11MB4645.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Nov 2026 20:49:35.0382
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QQ2NHpRDRPylMndrrhVCSJ/z0UsFmBbioZGrbXUBjSCW8qQjBtepUaFeqCXDJ4xnS+EikrG4FuAHjEf94eGa+rn79/qegxvqkViEd6jEnQo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB422163
X-OriginatorOrg: intel.com



On 18/11/2026 9:09, Ruinskiy, Dima wrote:
> On 11/11/2026 11:30, Daniel Viaño wrote:
>> The I226-LMvP device ID (0x5503) was added by commit 8f20571db527
>> ("igc: Add new device ID"), but when commit b8897dc54e3b ("igc: remove
>> I226 Qbv BaseTime restriction") introduced igc_is_device_id_i226(), it
>> was left out. As a result I226-LMvP is currently treated as neither an
>> I225 nor an I226 part.
>>
>> Add IGC_DEV_ID_I226_LMVP to igc_is_device_id_i226(). This changes the
>> behaviour for I226-LMvP in the following places, all of which now
>> match the other I226 parts:
>>
>>   - igc_probe() and igc_io_slot_reset() disable ASPM L1.2, as done for
>>     I226 since commit 0325143b59c6 ("igc: disable L1.2 PCI-E link
>>     substate to avoid performance issue").
>>   - igc_tsn_enable_offload() and igc_tsn_disable_offload() set and
>>     restore the I226-specific RETX (Qbv full) thresholds.
>>   - igc_tsn_enable_offload() handles the FutScdDis bit and the base
>>     time as on I226.
>>
>> Intel confirmed that the I226 TSN functionality introduced by commit
>> b8897dc54e3b also applies to I226-LMvP.
>>
>> Fixes: b8897dc54e3b ("igc: remove I226 Qbv BaseTime restriction")
>> Link: https://lore.kernel.org/all/5d45a583-198c-467d- 
>> afbe-8f19398e82f3@intel.com/
>> Signed-off-by: Daniel Viaño <danividanivi@gmail.com>
>> ---
>>   drivers/net/ethernet/intel/igc/igc_base.c | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/net/ethernet/intel/igc/igc_base.c b/drivers/net/ 
>> ethernet/intel/igc/igc_base.c
>> index ab9120a31..6865fef40 100644
>> --- a/drivers/net/ethernet/intel/igc/igc_base.c
>> +++ b/drivers/net/ethernet/intel/igc/igc_base.c
>> @@ -447,6 +447,7 @@ bool igc_is_device_id_i226(struct igc_hw *hw)
>>       case IGC_DEV_ID_I226_V:
>>       case IGC_DEV_ID_I226_K:
>>       case IGC_DEV_ID_I226_IT:
>> +    case IGC_DEV_ID_I226_LMVP:
>>           return true;
>>       default:
>>           return false;
> 
> Reviewed-by: Dima Ruinskiy <dima.ruinskiy@intel.com>
Tested-by: Moriya Kadosh <moriyax.kadosh@intel.com>
