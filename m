Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230011;
	b=mGIlmD2VfiEqQuyLbWPcw/2MK2QN8XycQA0dCpLXb224mWXibymphQGMFp89GQKKxxzR
	 a6cf0YcuILSK5Cmk9QxoyNezUju6OUb+anCCJf1ymzhf0H6cpuMdvtdmCI2OksjT8e0AH
	 Fl0UL6HhRa6+t13Lex1r1seD2ASU88YTLSupNwhaEw0msXlAFtYrDxBugfWfR01emIYH0
	 2H7vIU187YJhMjTbOJSuGVRJ+rnyzLpIz4Z5TsjdNRMchJy9Ydx2aOMi9nrfydZYFo4tJ
	 Fd/5KiN+pp9ILqKHN6fdxeYRbyjWGQZsjuz350WuX8w3Hvkrq06P2V+5RMhQLddGN2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230011;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Content-Language:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=vcQ922VtJ+nTRRQzJDoKoNlE4ck3MtwEEC2aE0qlJfg=;
	b=aifLFxzt0HXLo+hYwopZhzUHJ9wED7tuST5h792MhEsTcLNNdkhpIXL2Z3xtQBgUsBB6
	 6wLcKsjeGnZU7N4/G34OhxgKd9m5hOsWfCRFn9vC94Mp5ix3gHdjNyBYXKmiK+9/tBP2+
	 3C0xBfhm3X2wWRfyQJ1T7lP3/yiUvwv+iqbqvSYOWOMaLCrQ5fEsLCQ/D932i3htBjHI7
	 j01Vx8E+7/l+mqPM7VnqMDp2uwvtC8vVN1GOsvbWYVeXFeKY6bFIydpgyr34MQFhjj3uT
	 QKIf9QsOfGgENydVDL6v0FlbVpbT1Q5Gfz8Bps4RCefwMSvaOsSYo1Lw+JoWFTco9yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cjAgRso0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.67
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010067.outbound.protection.outlook.com [40.93.198.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA25606A32E;
	Mon, 14 Dec 2026 06:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EA25606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cjAgRso0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x727pf/mxKcoIBMSgdhOhPrwD1hiHns9aaJwLmUXC6EnTG21JdKezjNry0tAHZSo72F8BCk10woHdSmztEB7r5fUGHgK+OndTdHZtHwggBPBG5jRVVX45J8qlz86BGrd4AE6h1hhE+YaVIG/shbF9uY8rA5qVP3DM8u8NZf9/36u8t2RfZTXNhQowCvGPDqRTYo04mwEYzT85EzHRqfI0UZLzXzEFVTQ/7aPI0fUw7yIYGmZ//fpqgSBvE2UhlCSFxUOoVYeakZGDc8nFMeYf8pr0HlNC1766xufnc+HXU29Eg23D/EwCEeZAtFTY3coBgvBWV42WhyEGtut1qPb/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vcQ922VtJ+nTRRQzJDoKoNlE4ck3MtwEEC2aE0qlJfg=;
 b=sVyOl8lr5RXt68jbA3zIK+FSOojOzdisBUQeJj1AGOtiLQrRGTvGWu6I1ZvykprATidM489JcxwOVXLo4np37i0FlmIY7rL0ucdp0oqW/Uf7kRljxd86hLIZdvtWV0ycBsKA6zje7RJk3ZnDdpYcES3IIcmkRHwpf9DL3RF/oBfyTQ1YI7zUgU4E6y7jhTL7L50uC8aVb/0IwWZR+FSbcpw6lQu/cN0cLRmP58Lv/B2SDUOudPLeDykGVbxSR3Q+DYgVDghlOLMyCGii+q+KOYL5SPNkdeVCowXiEwcOwFoWdfwiufxvFqhBxpR+U85UQPVRWwJWFAxiC2JFZJktnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vcQ922VtJ+nTRRQzJDoKoNlE4ck3MtwEEC2aE0qlJfg=;
 b=cjAgRso00gac5y47N1e18NJseP5JGmrzbRwsq3mltS0ijgkm16nq/xMcrFXVsvi3UHp3JXMnGHEHjslgPDM7mLQIbyOgv3N3M4QNaIhHOIyLsq8GTDqVJiRuGQwIqEe49Z3wfql0VM4HBK1dgwX8+I7bxbTZ3cmK5F1Qgm9YPlQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB561602.namprd12.prod.outlook.com
 (2603:10b6:207:128::13) by DS7PPF487A92A28.namprd12.prod.outlook.com
 (2603:10b6:f:fc02::944) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 06:33:28 +0000
Received: from IA4PR12MB561602.namprd12.prod.outlook.com
 ([fe80::6dee:f9cc:36d3:b7c0]) by IA4PR12MB561602.namprd12.prod.outlook.com
 ([fe80::6dee:f9cc:36d3:b7c0%5]) with mapi id 15.21.0688.010; Mon, 14 Dec 2026
 06:33:28 +0000
Message-ID: <543323c8-a9cd-4fc1-a714-c99a9c3899d5@amd.com>
Date: Mon, 14 Dec 2026 12:03:22 +0530
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: gregkh@linuxfoundation.org, arnd@arndb.de
Cc: linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org, devegali@amd.com
From: "Gali, Devendar" <devegali@amd.com>
Subject: [RFC] misc: PCIe driver applying a DT overlay for AMD FPGA PCIe
 endpoints
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PNYPR01CA0035.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:25d::16) To IA4PR12MB561602.namprd12.prod.outlook.com
 (2603:10b6:207:128::13)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB561602:EE_|DS7PPF487A92A28:EE_
X-MS-Office365-Filtering-Correlation-Id: 9736f643-4451-49f9-8630-08df59ac29c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|261009223027099003|6133799003|18002099003|261022075727099003|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	L/+wHgsB+zusxanFlfSw6iz0923s/pN2zEw9MU46Dz1wzdSn6zNWk/LQM3YwnY73CiKjyr4WOhFknY5Qe7lKSlx39eeyq54zBW9R0+rfYUz2FnsQSCHtmjaO2FSUVRkFpzhLaCqhx+DTn2+N3h5ng98gy7Ks402QUMcUGSiR7n41w3uFZzIMdAkhsGzMburnyL9b5mzvtYELr5XWFrhZHuZwgfxIMjYSvD0n3YrDRYZ4QCmHNbtTdmFCoe3X1Z0Psr5ZPg20qsyXtB9j1rnEtI6fKYyYTyQ8M7LJ6EVyP5k+CXBm7B02KV7/yhQnp/M7tBRvvQ/Y/QtC2eGe8X8KIYTJQTgp1AX4LsDLL2BYpwa9irCjHBMB62+DGWB6+PooJVmzuLlfvx+rFkPBCL3jFydF20xKbgFYLU7vANpedZI6c71wGjmVqex8LUcVPhC+xTqgapZu1jqY3vE4pVCeFsveq5fhcK7Xyv2U/QDbuu0lQrXOk/ZJbV3ayrkez0G3VcQnoTsR33MYiN8Qc+Q6Ij1Hn//tfgY/URnFY8DyM7ah8+v4ptJZg91SNAZQ22f2dPXTvVsEUJGs8tchakabyZKJxqqJc6wLwg9f0FgY89YojFsL1SvXHfPfSnG2jHiMKmho1BTxwx+hVs5Uw7zTT9VV51GCNffXIX/XYr8pScY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB561602.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VHJvUGpZMW1lYkFzYlZhWEFSMTRBeWhITlhCdFRzbTZFMEZrdmgwWVlmckdB?=
 =?utf-8?B?dWtCRTg1OFRTS3g3R2pNaWo1aUdhOHo4SkIwL2NnZS9DV0RMRXVnUnh0cW1V?=
 =?utf-8?B?bEpVY2wwSTNTWEdIZUdpVWROZ2hEcHhaRzZETjYzMzR0TFhremVwUXFCelU2?=
 =?utf-8?B?M0ladWVGcDVnUTVjNitCS3dDeUdVcnNBS3d5bEY5OUorQysrQUJyOGRPQzZH?=
 =?utf-8?B?TytqUHdNaS9CLzlNNmVkc2FpSXpMWGFrVXJZTkJOdHVqWHIzVUxEaXRZSEhk?=
 =?utf-8?B?cnNhcXB5U0E3bFd0dWNTdUwzMGVrT3U0THQrcFJ2S0MzVllZZElnQW0xRjdX?=
 =?utf-8?B?ZGJpSXJPQzlEU0VRQjRoT0w0bTRDalpGdXc3bk02T2o2OGw4V0x0YmZ4SHlP?=
 =?utf-8?B?K2lCNmJZZEpmNGZMd0tjMnBhcVdoTEx5ODJmUFBRbzdFcXNuUktuOVhzc0M5?=
 =?utf-8?B?WHNIdFEvZGRuOWM5MjZjRGxRODgvMUdWejZ0Y2gvb1pJcTZCb3lqMnRPYzhm?=
 =?utf-8?B?OTBlTzdEMGo1RzZCSFkzYWNpVUphWEFZYVJiSjlXWkJERnBxUk4xWDcwcW5O?=
 =?utf-8?B?UXk0Mld1Ty9ValpjK3dsQjY2bjdVYVJjVWhXUEpBRS9rRU83SVZlUXBJclZD?=
 =?utf-8?B?VU02Nlp1Ti9leXRFS3g3dTBYYUpqazlVcXBIOFBhenBVTTRQTXRHNHEzSkc1?=
 =?utf-8?B?U1l1UFVxUzQ1Q25PT2lvT0IrRmVPczVGK3JGeGZHR04zQk10ZENJMWhqTnZ3?=
 =?utf-8?B?SnBnSWRpanlKT2pYM2I4ZmJPV2VkVWNNc2RRbjI2Vng3VVBCalQ0ZVl1UEo5?=
 =?utf-8?B?Z0VZN2FuM1BydG12dVlzWE44R05JSmJkZTFLWGYxNU14OTlkSjdJOHV6aEcy?=
 =?utf-8?B?M1NPWVBQcG5FQlRBdlBkOE9ydkJJWUloNWtTMmhxdzkvUDNqQjFwak52dzBC?=
 =?utf-8?B?UkZybjdhNlpPSU5WRzVLOU9LS0k0d0p0bG5sVXVPbG9IOTQ1T0l5QVh4RnRQ?=
 =?utf-8?B?Y2ZhWEhtTnBMTzZ4ZlRZa1JXNkJ6QWdURExscytweTIvMDBKMkZCNVduV1o1?=
 =?utf-8?B?S25nN0Z2YWhmalFHMzUyYUtNTHFieHVtWi9wM0FwdDhGR3ZlamdTc3dZVkY2?=
 =?utf-8?B?QWZYVW1LNitVb0dIMFVZQjNJbUxBSENUdXFSY2V6bFl0U01zRFVUZWdFa25x?=
 =?utf-8?B?T21TQ1Vaam1Gck9KdU54eHNVRlpnaEJDRFJhUysraS96NFB1RWdEWTJyQUdu?=
 =?utf-8?B?VjFoWlVFL3pscU5mUnFRVTBXb240WVVwb3FlclcrdlYvL1F4aGtLM1dOM04x?=
 =?utf-8?B?V2xPeStxWjR3QXlMdWdNQkZhbkNRWFZlb1lidEUzMDNWbzVsMkh3OGRqTEFn?=
 =?utf-8?B?OTV5VDMrekpoUDNOQVBPL0NmNmtBVmhBK2d4ZzduV0JFT2ZObDFqRklNd2lx?=
 =?utf-8?B?c0dudjhvcmRjdk5YWGw0WHpYTVUvUjFoWFJtVDdkZ1U4VnNqSVRWaUhsRW1F?=
 =?utf-8?B?L1NyS2ZEYnU1aWVNUjEyempHdHBrbzVVVkR0dmpWSWczQ01EdXpZVkJjTFFj?=
 =?utf-8?B?eEhBV29DT0l0dGsvVUdqc2FaeWFwNnFqc25NOFJ3OCtxN3FYTFVtcGF3cVNU?=
 =?utf-8?B?QmxCVG15Y2Y2MHZmR1JwbE5hOS9tNWhBb25ITldLWlhabmVJamdFQWZvcWk2?=
 =?utf-8?B?VVJuQmN4K3BXUzF2QVhRd2lhRHZYNHF0RUJSd0lNMVpKL0Z0QnU5WUpXYXc2?=
 =?utf-8?B?L05VYnJmL1VrTEhGV2dmSWowUGdLdFZRajJYNUVqL3d5T2hnYVBHbU1qek9Q?=
 =?utf-8?B?N2wvekRnRHJmYWlDOXJ4ZDR6c2ppS09ZUnJoVm45alZYSEd0T0RsM2NHODBp?=
 =?utf-8?B?ckJHTXlVTU91YVowemsrWUxOaFNZOUVoajNmUzFqNnFMV1hiMjRBKzFHb241?=
 =?utf-8?B?RmY0U3FKK0dQRk9POGxnL1RNcmoxWi9zbWNhbGZ4MEpxMnVrNEo1YVhYNkYz?=
 =?utf-8?B?cVp5N1FaUGtJMzkxdUFaMjB2Z1VSMGdva09QakVBTC9ra09UVXVxNDY3bGhD?=
 =?utf-8?B?b0hMNmo4bEtseG4zS1czZTc5MEFKcnk1TlQvbDh5YlRxTDgyRjJsd3NEdnRK?=
 =?utf-8?B?TGtxVHdiSXdqM1dhc3B2ZkUyYjl6MWdNSi8ydkRPZVV5NXV0MTYva3c4Qk1z?=
 =?utf-8?B?cG42TGNMQkxjenlVSCs3WGRGN25xZHVCbmdXN3ZhQUxhZHZ2dkxnNEI2RURX?=
 =?utf-8?B?bmpCWndIQTJ6Vjg3TlpOWFJwck1mMGZYajFYSDdDdmtheHZkWTVGc1RrV0sx?=
 =?utf-8?B?U0hiNXNCNVEvbHBKWnpqSUphN25iWENPNTQwZ0VwU3lPd1o2S05ZUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9736f643-4451-49f9-8630-08df59ac29c2
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB561602.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:33:28.2694
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gDg2GAiYL2NeDgUgRrthGG/pjuJf9tM4V4apTRa+w8H7LZrvEZMZB+DwxjCvNsSSsDFsUIBcGXb+nYOSKWfYuw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PPF487A92A28

Hi all,

I would like early feedback on the design of a new PCIe driver before I 
send patches. The code is ready, but I would rather settle the 
architecture first than iterate on a patch set built on a model you may 
not accept.

1. Hardware and use case
------------------------
The driver targets AMD FPGA PCIe endpoints. The endpoint exposes a 
programmable-logic (PL) design containing ordinary memory-mapped IP
blocks: DMA engines, Ethernet (1G and 10G), video pipeline (CSI-2 Rx, 
frame buffer), GPIO, CAN FD, I2C, SPI, I2S, UART and SysMon.

None of these blocks can be discovered through PCIe config space. Their 
type, register offsets, interrupts and clocks depend on the bitstream 
loaded into the FPGA. The peripheral registers are mapped into a PCIe 
BAR window and are accessed through the BAR-to-AXI translation of the 
PCIe bridge.

The goal is to reuse the existing platform drivers for these IP blocks 
unchanged, as on a ZynqMP/Versal SoC, but with the FPGA behind a PCIe 
link on an x86 host.

2. What the driver does
-----------------------
On probe of function 0, the driver:

a. Allocates MSI-X vectors (up to 32) and exposes them as a
      linear IRQ domain, so overlay children can use it as interrupt- 
parent.
b. Gets a device tree overlay (DTBO) and applies it with
      of_overlay_fdt_apply() to the endpoint's PCIe OF node. In order of
      preference, it comes from:
        - an xz-compressed DTBO in BAR1 (a BRAM in the FPGA),
        - an uncompressed DTBO in BAR1,
        - a reference DTBO embedded in the module (fallback only).
c. Registers fixed-rate clock providers described in the overlay, so
      their lifetime is owned by the driver and they outlive their
      consumers.
d. Calls of_platform_default_populate() so the children bind to their
      existing drivers.
e. Installs forwarding DMA ops on those children.

Remove does the reverse: depopulate, unregistered clocks, remove the 
overlay, free IRQs.

The BAR-supplied overlay lets one driver support many bitstreams without 
rebuilding the kernel. The bitstream carries its own hardware description.

3. Questions
------------
Q1. DMA identity of the children
      The AMD IOMMU translates by the PCIe requester ID of the endpoint.
      The overlay children are platform devices with no requester ID of
      their own. Their DMA has to be issued on behalf of the endpoint, or
      the IOMMU would fault.

      Currently I register a bus notifier on platform_bus_type. At
      BUS_NOTIFY_BIND_DRIVER it sets forwarding dma_map_ops on devices that
      descend from one of our endpoints. Each op (alloc, map_sg, sync,
      mmap, get_sgtable, ...) calls the DMA API on the nearest PCIe
      ancestor. It works with unmodified child drivers, but it is
      invasive and I expect it to be unacceptable as is.

      Is there a preferred way to give platform devices behind a PCIe
      endpoint the endpoint's DMA identity?

Q2. Embedded reference overlay
      The embedded DTBO describes one particular bitstream. Is it
      acceptable in-tree as a reference/fallback, or should only the
      BAR-provided overlay be supported?

Q3. Location
      drivers/misc, drivers/fpga, or drivers/pci?

Thanks for any comments.

Best regards,
Devendar G
