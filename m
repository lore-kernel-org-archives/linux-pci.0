Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401521;
	b=zOLVMpSxyGRqQVDRZGFM1KlJqrtg9MEmwukuG8ylSEAocgmGfz9M1CvUItdctP1JDS67
	 aqC0xtVaZlIOYy0sOjUHyj7D2WHSwOCCPaVwxH2TkVFF9l829AElxPGH3vfsTK1YVxUVh
	 qCysZj0Ggok83J4dA0v2pniXYYay9YwCJZNLyQKpxXKL8dUBb2DYdc9V99ANjgKERXXdR
	 +PpevkE/DivifOOGYLqg59I2v+OS8YutTkZI0Qx3qdOMTsaX+4rP2/81jddB46qRtnhC2
	 DZh+PzU2uu/QUM+OFU5nSXTjg/x8emcNec3fN03hie16aQ5mm0UQCDPAhjt2uNOwCLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401521;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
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
	bh=grKekqH00oSvhpeQWkKMyKbqL7us4U8+JzMSR0gNoX4=;
	b=HTWPL86OMe/+il8xrxMpE9zUE22ckVISsrcTn6Z14HUzXDTxJumn1GZdLEN3HBdOwHjp
	 SrJFXwJItePmDCW7IL7IsiK5WiSJVBlB1GGLdq007nAUxaSVkJAomvHj0EwpVNYw4maoo
	 9ofJXeTa3iHZU25lwUP/0zZXlQ5wccWRiOUnRCtPagvo/ByMf+qhialvRJkcHAjiMmewr
	 stm58Pa25vCCK/OB87UriwUwB6F5qwA2U5SjFhr2OQZ/gJZkoj1rSpAILa7OZjnpzudTF
	 /8zs7YK+Fsxl9JtwjcTMIIVt9M8h90DGsRKh2Mqc/Brp3rH9FtHMNRH2fp5nHawncxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b="eVIGc/o7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.28
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012028.outbound.protection.outlook.com [52.101.43.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B1D606A322;
	Fri,  4 Dec 2026 16:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B1D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=eVIGc/o7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q+Gvw+u5iaIRtUsmNgMS1pwo4vWXL48aqXDj5N4SNgFSJKtOs8gzQjcNZMaArlHcg2HI8bAH9AOfskW64Vs4XLsAMEV/pepaBMxE04ZwUR7hRhL/t66IwqPTVT75hY5AnxGmxaWWTpan46MjmTYu37TGgd6CxPrLurieIa5vcRpyOsh/QQKrSx4FOz+jMB0HYZz9aI7VjCWdtktuN7LOHMp7UFGPoCyiy81doW3BCJFTyLjEU+WPRIoUCizqwbyO+OJcNmtQwo2GBEZdnr8nwzTW1H+/IjBeG2wu9C99jeCBA7tD/ShKsOAYGPpxcU3wAwzlEOWVSB42GVBdIp8TpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=grKekqH00oSvhpeQWkKMyKbqL7us4U8+JzMSR0gNoX4=;
 b=wETk//zCTCL0GYO+6fztx10oGUHFkGGi2+j7l3j146MA3DAWPa91xwgR8DWccv40hIfOB0BaWoyTDtdnM6Y/oxbOhn2yBksL2dJ7OF2pwrwdcqg2zej4pROuOrBzOJvH3OLM98fRMz/AS6XVSmcAN6jZRF4XiNIa6HVG8rVCim5eBoB3EffuBKO/CTzkRwKUPIqAc9g6RKngM9dCcPGXpMaHmn6cMdM1dKagk+ihnySYeFu1NO4VEFZ/SUC+axn7QDKAIRQVtsED5RMr5uUgz2jHQUEWvO0CmKdCVvKyCQXShKyXKQ5qvrarVIgm0OJH5ywxjChf3q8ZGtZO4l0EMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=grKekqH00oSvhpeQWkKMyKbqL7us4U8+JzMSR0gNoX4=;
 b=eVIGc/o7VNr68oK0xaYJU1600RBEMim3V0UvyW7XvZhz38HCyS+akkrf53wSNPmlP9agWltePb/CiDwzNZCiH6Cfnq5VkCVmIz2lYZXPp3B3oSo/qWDOil3SPSLAG6A9HRCp2L/Mn8yVRxD1mJBjSnmsJ88wJoNWFivWKcgVCHT1hGrtgKLsw4mRc5PpLTucU8HRbatEu5kQ4aHDjtKCwMvA8QBdaP2Q+Sji418ryTMgU+iQTPn3DMbvzBa7Ej1PQfrrqzSQ/nxZt76GG+oJrllMFO+f72gD7sK6RD3nFVLqUvwQ4CglbbYokf4+pLroqqeS92R5GzKqhABlDJWzSQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LV3PR08MB8863.namprd08.prod.outlook.com (2603:10b6:408:19e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 16:25:16 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 16:25:15 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Mario Limonciello <mario.limonciello@amd.com>,
	Mario Limonciello <superm1@kernel.org>,
	David Laight <david.laight.linux@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] x86/PCI: Work around AMD erratum #1146 on Family 17h root ports
Date: Fri,  4 Dec 2026 11:25:12 -0500
Message-ID: <20261204162512.2350887-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204160204.GA1054818@yaz-khff2.amd.com>
References: <20261203145647.707695-1-anthony.pighin@nokia.com> <20261203145647.707695-2-anthony.pighin@nokia.com> <20261204160204.GA1054818@yaz-khff2.amd.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CH0P223CA0002.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:610:116::21) To BN0PR08MB6951.namprd08.prod.outlook.com
 (2603:10b6:408:128::14)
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LV3PR08MB8863:EE_
X-MS-Office365-Filtering-Correlation-Id: 0bf59705-8e9f-4476-8299-08df52232d67
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261022113327099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|261102123227099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	jXY0aEvpVVnsGWukcjsN/bn7ufv4NEFdwrvTHpJhOiqcrZgkTHtAWW1981d2b+YK7Q2rLZ4w4npfifnQXkqDlpi5CiODXLpbOlJuQRFKr9d14g1m7JEmSfSll5fwxEtwqXEvytELLRgdaYkXPcPKyBmAVUNLMnct0b4TTcLQAXe3aIbO89l+D5oGVzil5IOof2rL3kR2zb9RbJceDtSmNrN3aQ7PFO4lgePj683dDQRF5FVABm3w7ziVvs/Yzrr0g7mKi6pXENr71hRFtB61nmtWyoDovbsQeyQXfBsBvNyQZY+FcimsMPZMYJeNn5jJMm+Bx9+GX3ao2BWjrT4ylndP05plCZvFRuaiLOIbMZNd8AG+mpvUycSTOUYnWOASaTMkIuvTOGL7HSejZhImheuvAY4KUV/Von9uYI+I3qb3db3h6NeM997z3OWlKAKifaJbGYNwHwBzci0J/gPFU1rwmZ0Wifqnqg8nciK8LmBf04wEqYU9GRAJWH0heQlYOEri969rsDwWEIP5gkk35IK0o9y0PynZXsqK1QD/VkKmDShmBTLF3KnvFftjU82JikrzG5KmjUmn2cZr76fjJsiRAYexJ2/ETdEUPPvb49X2/PFmRBHWi52vu79Abk7d
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022113327099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(261102123227099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QBGF8Ny35mtyxrl05iH8CKXN1JbqXrMp/+owmmNLKDy9xSyNBwJiZE+arfYf?=
 =?us-ascii?Q?/fr845SHZIKTmb+PKnQ+fHCW27zgMlYKaqfElC6WbFCXmCd/6zUyOKHJAtpB?=
 =?us-ascii?Q?8abidi/CVnlUjZf59Ln5VP8BXnf0Rl96Q2tTHZx4hLxP6vHu8YsU27i+8aB6?=
 =?us-ascii?Q?otFZhyQMnQqwtty0VMZi++IPAsmKv5yt3cF3pa6Vn/kK9YjQUCxWLjgEmPBj?=
 =?us-ascii?Q?dVeyhOdTPLGcgec8jA5UThWvbWbTAzYzFozLTaDp/WvT/b6PG2RdeRy3lMZj?=
 =?us-ascii?Q?w/sgTthhc/NKXrbkO3p1fD38gSjqnnOwSH8LXGaVSwI5pd2Nd2FFG4cp6SMV?=
 =?us-ascii?Q?i/T0g8kkITz+7M5eK7YH1DJxqAr088q0GJG+KPU1CRPaZ+I9lJdBxGaUhYMo?=
 =?us-ascii?Q?GKNnFfSmqiB4GmU8hSPLrDrYlcTY/xLgYtRHIlDYkq9bF0ELwd2PuPUUWV5c?=
 =?us-ascii?Q?915pQFzL5AcGPka88Rgh79WFc/NNO46DIUgN2cHk4V3NZFgkI2mUvEBodvaq?=
 =?us-ascii?Q?3LC5aZEUE75ZjTpVKwYHUVXJWmYyT6m4RxvhWqcrAl0xTJprcqZLmbLMyasG?=
 =?us-ascii?Q?yZE/f/KqGYYwITGOsLMJFIdkjDjMN4t1LQp2wu/ty5r02NXYaYSAIrdes4k6?=
 =?us-ascii?Q?MTWraexj1ubPw3XSweleux6vdYqV+N1hcM/KOZgknYaJ7C/LmFYujLJW2Cf6?=
 =?us-ascii?Q?7zqg0/RiHc/xVlKqmbOBSERRqK4YCFip/ab9Fuk/SF3Xrm339tHSKOcaCnHp?=
 =?us-ascii?Q?85p1ZTk3Q0aBQA+Ljuoamjipn1TlDXpAlm/4fCQxNUKwRwaC/6RTEoe8cH7R?=
 =?us-ascii?Q?gjE1gI9RlYBKhyesyUktWi6zUJI3gV8Ds+sJf4ConrWLo3T//zIny32mhsFH?=
 =?us-ascii?Q?91Pmvusbjzml2o0Tgz+6MHLuRAnyE7Htkjp/3TUPB0fo9HTM1icbYzUIZco4?=
 =?us-ascii?Q?EDW38c/yA2kpOJsT6mCpLhninqlKRY2FztxIBYCz/FIZRxdOUzoIgAT7OuVx?=
 =?us-ascii?Q?cTFvbHFmvCwbmcjBoPN5NXHkGSnDQiMjYrwCd6k+jicpx9G6nByrh7H157w9?=
 =?us-ascii?Q?7qQZl/sONZWZ/ojDEGdmHuf5SPEWSk9q5AAA2X/nlFqXu+5b/47X0bU4pHcx?=
 =?us-ascii?Q?boDz0wN13SpdkxJn775QT8uiQeTUxRLSMEP7i2DSO3qJtwlWcDsWiCvV8F9G?=
 =?us-ascii?Q?JKLqhIYL0hIuwfgd+Fghi551CP0pPoGEGRtoSj/Dnfa8UwLTNVzL/U66A2M9?=
 =?us-ascii?Q?wInlvpngHTRTB7WffThT4wCT8bgBZyzJzlDHX5FwyYb2kIZm5QoX+Y3zG9d/?=
 =?us-ascii?Q?94ki6kYd91JH+SVwx8tX0uXN5y5BPHCNbM1jQ+MHbWA1O1/m6H6bNg5APEdB?=
 =?us-ascii?Q?RNPFVzz1LD5rsGLNrYKGWquZXNBqQdJu8NhM2SpDea+v+MBAsU6oP+LKKPb/?=
 =?us-ascii?Q?6rTbEuWWA1RrlINw+jBZDvM4kKNXXI/GXOT7YoQo5QlO7IC0PdrrKE3u9UmA?=
 =?us-ascii?Q?rAACQ9hnBlFo5FF9+7CLhm73M5bfGoeGFz171KlgN3yk82jYCritZwHlWvUl?=
 =?us-ascii?Q?nyfZoq5KKUY14EGb9VmJUe/a9JiUEttIFbLEkTLDvW4+uslU45i+RFnfpE4a?=
 =?us-ascii?Q?cRMfhDNDt9vqQgEnR9wmO8a4TIyAFO8tf/rGPVy2yYfCf/WbBdBnPZGZsPMO?=
 =?us-ascii?Q?PIFq+ERbv6Xzn/Ir0sNkqyeRTEXaXVQPcontQIJ4JLDOh1vKitf8XG8+Q02s?=
 =?us-ascii?Q?Pf0Jetfx7g=3D=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0bf59705-8e9f-4476-8299-08df52232d67
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 16:25:15.0782
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tQphAJykiBFCmlLhxZg8nJy0JZEploh/fiHue6F7PcIwMnSrKdGaadgkXnxBjuRkWCDUeg8Eh9aQSkleUfOoHSNX69mFPrJlKbzJbEThPTs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR08MB8863

On Fri, Dec 04, 2026 at 11:02:04AM -0500, Yazen Ghannam wrote:
> On Thu, Dec 03, 2026 at 09:56:46AM -0500, Anthony Pighin wrote:
> > With the register at zero, a config read to a root port whose link is
> > down (e.g. after Link Disable or during an endpoint reset) completes
> > with an RP PIO error that is escalated even when all RP PIO errors are
> > masked. When that coincides with MMIO to an endpoint behind another root
>
> "...even when...masked"
>
> This refers to "RP PIO Mask Register", correct? Can you please share the
> value from your system?
>
> I'm trying to reproduce this behavior, and so far the masking prevents
> escalation.
>
> So I just want to make sure the commit message is accurate.

Yes. On my system, firmware leaves the RP PIO Mask at 0x00070707 and
Severity at 0 on all root ports, and the kernel does not write them.
With the mask unchanged, the reproducer survived 120 seconds with
SysError at 0x00070707. Setting SysError back to 0 at runtime gave a
sync flood within seconds (IOHC SYNCFLOOD_STATUS 0x100).

The trigger is narrow, which may be why you don't see it. Config reads
(about 20 per second is enough) to a device behind a root port with Link
Disable set complete with Cfg CTO. They only cause the sync flood while a
tight MMIO read loop runs to an endpoint behind another root port of the
same PCIe controller (an I210 in my case). Config reads alone, slow MMIO,
MMIO to on-die devices, or an endpoint on another controller do not fail.

This first appeared after commit 4d909bf1a53e ("PCI: Refactor extended
capability search into PCI_FIND_NEXT_EXT_CAP()"). Its extended capability
walk no longer skips disconnected devices, so every walk after an
endpoint reset issues hundreds of config reads behind the down link.
The fix for that [1] is still pending. It removes the burst, but not
the underlying exposure that this patch addresses.

You're right that "escalated" is my inference from the sync flood. I
don't observe the System Error itself. If a v4 is needed, I can reword
it to what I observed.

> Question for the maintainers: should these details be left to the commit
> message rather than code comments?

Fine with me to reduce the comment to the erratum reference if Bjorn
prefers.

Anthony

[1] https://lore.kernel.org/r/20261019165159.1268120-1-anthony.pighin@nokia.com
