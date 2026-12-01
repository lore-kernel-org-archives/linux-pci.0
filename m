Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796149170;
	b=1cZG9rRyiKEy5Qm0W0GmrA9Ev/AoQgltuhedrTQdgPChoZa3zAaIkAUqQZawjC5dz9Er
	 q+nW4mGtHtE8l6H+TNqu9TXZ5x55yNgsMjw5cfxlyasAH9z/0GJJIm9+dffbIoY3V1bRa
	 DiminlV58HjBQLoD6JsVRG3ASaoAGWsci/JROw5Q3Rh4CAHoe6nqeaD2JTB0ZKgjNjlgB
	 mypTvm0Oj88toNA82MYX6iQ4DJtOei7b3xwhkGrCvan71+L/OKU3+Eoik37j3l91UxwWx
	 2n7KiuxdRDNfcWAkfZvUt6OJ8+tZItG254KvdNE5yzYhRDqUIWw6Q0HRuLPV0A3K9Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149170;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=bT41MDFOtn4o9aunTr27u0qQjPNMMj9BhtWn8RkPwq4=;
	b=A3q8qRsqfM/mrCv2AhQiAt2jM7Wz//IlLqW3qXY3VH5Mcn8lJ2mxGD35AyplwCn7zKpr
	 Ct+Baqr7rlQMzpIPVddgEJ/iygOFY0hIzf7trL8jv4EYrhN8Gcy80tKGAXhxXb69TGbWJ
	 FqFyO5QeLvKe6CU+xCp9zjkeabhjoFiAn3nM0AczebnYrsDTLB9NKHbf25JIUwL30ecnj
	 RKARn6+zsyFBERTweGbtnjNqNb9VgajfMcqUJB4DMqamD5S6YpOK/U8BpJYi3I0XAgDTU
	 CLuVlV1bsmYzdp9Kp7/0+flQG9FOmvWpOxUbco438uEqsKEe0Stydoc2ga+A3+KGc8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nokia.com;
	spf=fail smtp.mailfrom=nokia.com;
	dkim=pass header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=bQxLbXhu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.43
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010043.outbound.protection.outlook.com [52.101.201.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9B1606A322;
	Tue,  1 Dec 2026 18:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B9B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nokia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nokia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nokia.com header.i=@nokia.com header.a=rsa-sha256 header.s=selector1 header.b=bQxLbXhu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fxzlD/WxgbmQ7iw9e5xYvLkL8cF4YRCPNaHI66kYvVjkTPLMAUzD9dwCjKBwGJVJdWvj10R3tBDov9DVFMCYTbowPN4FSUN+ht00ryW78Id0liSGq6vzWiL8lC7PEiM5ZIyr4+UBC0x1ipGmHfYRryoRWebjuV7JwkKPc6IpDopyxUL5y5mFMYVzyUOIGox3Zx2SNJ4wBSF9ukGwZWm33X5pi3zUjwWMLUYVUhwPWbILS8DRn3hxfpfBhh0XtFXDU20o9yMT9sS6G1BdLOM/Yrhr+wGls5jeePBPvOD5tGxSz3P+F9a12vdGIdYmgDWv38waMPmLCYyZTtR6Q0YsgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bT41MDFOtn4o9aunTr27u0qQjPNMMj9BhtWn8RkPwq4=;
 b=ConOu02Buv0aUR/WK8BsjwyirvQpPyVS3E045itsWfDQw6Z0A4FvkAVq1sRJ9hsaZvNGAGE6M05xHJB/XLTgu3Zy370/eLbNV/SZ0wTaYWG8Ie+MInIa7Lo8rKtIk9fEj7ceWOz9gIrpMeMYgQm5iCz3ReQL+CvN+NEwM24xlxiNrItn/zEldO/wj1fJHKB039bCg1kSBL7U3pcZphs0I1pSMuVdd6qo6zUc15G9JO87uKvXashbnDOaxBBbgGaIk/h+eNcjODhIVyekBlexnxOVOdpC91TV35pNo52SsTDeWvFwUtQGpnbAq1d+XDmu+iro8BSBfOcdSeNGiHIetw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nokia.com; dmarc=pass action=none header.from=nokia.com;
 dkim=pass header.d=nokia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nokia.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bT41MDFOtn4o9aunTr27u0qQjPNMMj9BhtWn8RkPwq4=;
 b=bQxLbXhupPCwLcBz1I5MBKIN9WRNZUPIaz/RMpdZmJ/xGh/1fV1x2izJgcgHGtOPHOSK861RuteI1qIi2xKyDIQ9URhi7s4kb1kkm5IQ2TEHfi1TIMQKHXFl6468pjDd2gxZAAP6JrKBIkwpChDs7ElHD7YkfpzYPYPONQd/7cRCT059GcmqO261fYBRN3Xn/o9b54DIFDLVF7l38b1TiATFIeU3X/q6QtCWevsWDqdSfRi//6rDPVzU8vqOJlWEWBP4r9KkIda23ZPBVOf2Oz5/Lh3PbnMTVfugYOelxIGKMI/LoZOACT0uFrGoXUKx+TND1aGeLufby0o+ldC8Ug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nokia.com;
Received: from BN0PR08MB6951.namprd08.prod.outlook.com (2603:10b6:408:128::14)
 by LV1PR08MB976409.namprd08.prod.outlook.com (2603:10b6:408:3f5::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:19:27 +0000
Received: from BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178]) by BN0PR08MB6951.namprd08.prod.outlook.com
 ([fe80::4dd1:e1e:56b0:b178%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:19:27 +0000
From: Anthony Pighin <anthony.pighin@nokia.com>
To: mario.limonciello@amd.com,
	bhelgaas@google.com,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	yazen.ghannam@amd.com
Subject: Re: [PATCH] PCI: Work around AMD erratum #1146 on Family 17h root ports
Date: Tue,  1 Dec 2026 13:19:24 -0500
Message-ID: <20261201181925.3256089-1-anthony.pighin@nokia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <773e190f-29cd-4502-ac8e-e4f91762d148@amd.com>
References: <20261201041109.2656367-1-anthony.pighin@nokia.com> <773e190f-29cd-4502-ac8e-e4f91762d148@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR18CA0033.namprd18.prod.outlook.com
 (2603:10b6:610:55::13) To BN0PR08MB6951.namprd08.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN0PR08MB6951:EE_|LV1PR08MB976409:EE_
X-MS-Office365-Filtering-Correlation-Id: 3d9c28f5-11b3-46a7-64e9-08df4fd7a2a8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|56012099006|10067099003|261026140227099003|261026121527099003|261028144727099003|261021121427099003|261102123227099003|261022113327099003|261022105027099003|261009223027099003|18002099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	atxDgj4a7UwCQ1fUb5swCKV4rs50qxkoW69IFhTX39EXdvdLV0G/TbjhkljIMZTK1/+1zKx6oZVBWMCSDAGSEmSy6lc8N2XUlyqkoZhF0rhkWWiRr+hVWo+83seGphE98ib8lm1nBcfN+zeBX28MGcps2YvYtbuarqktGeoHhOkZGUDtz3wu7OFPjZlSLoUqr4s8BGxyFKM3pJMOtn1lsx/cLrdpehWlzIOD/DjPpxHEWGqepJegOThin6SqBfXYJG4wFBtJ78JVxuDEDwS5+mBnt6kEieJ5VwHPY742I3238OfI8xULrNWvCuai70+35J1oE8Cq7LMVZvs8UGQnE36b4UZPbBOSVMjEkgmYTVeXUKwnbtMoU8MmKaJOiJPFEtl+/ukoap7GH/kN5In0my6GI15IDP0KmCAjqErKhSUbj+6JDMRosLY1b2HsNM/Iv5SZq3y+EJbCl5rVcFoD9ODCa6PFe3CG0BoiCtifaWmRUcBcCXcYcCZgxQwQJ+7IrgK9TbyPi+unCEnVYE32pxGi3hBo9HG+pe3PiCiXv5bHMObg6jEWOHAAZxQF9pEVgfFCSIw8LgcMe2xodeRah7iMR+MsHWYtoAONhz9aUCQ3bkwNyl+kkHaKnvtweXOhhepu6/Uq7e7HpTSHat6yNC3YWW5qCdJD7S5R2vHWB6Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN0PR08MB6951.namprd08.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261028144727099003)(261021121427099003)(261102123227099003)(261022113327099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ncn4PTDKFN7B94KAwYQbsat8VWp9capLvaKQyp5dSNroJLByGfI4CKGbLtHg?=
 =?us-ascii?Q?kiLoqjrVF0fc+n7OzO9uSa6X+Iqv9W1Rqf0dk+vPd+fMBTve+4dpiW+bBX/X?=
 =?us-ascii?Q?xSNWqAeldyXXJWl0iNxAxfgJkrmvbjpxT9hyGvZw09QzLF2oOWQBuatoa76o?=
 =?us-ascii?Q?l92pUV4x4uLYUnI8PgWGp2ztxUUmchV7Az1ZcLbOhIkRGCQEH5GvkssOVEaT?=
 =?us-ascii?Q?kp9909T0bvN0wDsSsbiPAFX2RsHg/RLmwAUTGF+BSO0/iowlJ+NJhNrq5xUD?=
 =?us-ascii?Q?oEVtRo7Z+qWseaSB2U2CWwHhmRgK8Mp/LVv+c9OScQ8ro4koIT/gzmcrZXjG?=
 =?us-ascii?Q?iwNx9PPlQF5c2H/UT8Umnfa0r0cL7JN2/iAtHGJL5t65fR5w2e0/zNKnhmyM?=
 =?us-ascii?Q?ldQOceEP/q2Dl/kPYn2cO+5gFELlDxivgI21vat0TewUWt13qrAnzu6wBfyN?=
 =?us-ascii?Q?yGec02A5FH/GH5wVUttP+NVfk04ELQ/UMBJcHQlRMM/PbkoHZzLH1CDsWGQI?=
 =?us-ascii?Q?uH0laKd0G36RovpTzonw78P6qqY0SV1NhPHnhVq1DKVG/+cmOzwHBDCAvKiz?=
 =?us-ascii?Q?D+sclcAlM4GBFQMZKbOTdbZ234NeuJ+o7hsItGTzQQxU6Lpnm4X47I4NtKYu?=
 =?us-ascii?Q?NDwTSP1/j5vdRNzA/wAtv1IQ3cjftcy4DxDNBQYVcE5jmSNcfs06foh3erzC?=
 =?us-ascii?Q?cv1Y5hNH1sjJtIKwMnf0ptkeEANWYeEmMCpUSOBQscgTketO7IZesCY+CiCX?=
 =?us-ascii?Q?wqTpB+C5W95zJYCEYzLn4d9cTHRuOYuQs3hPaxKvpalQed3WwEVoc6P7prKS?=
 =?us-ascii?Q?3SL61XWA3/R3iXSyyGrnPS1slFM/0FPLTOA4aA8EEW6FB5bg4/17qv3gDiML?=
 =?us-ascii?Q?Z17cjxGL55vPcqi2IuC3jdBG56Yae5W7bngHtNurAI7LikrAAFqDZkX8zF50?=
 =?us-ascii?Q?uJ4/5WG//GEkzZzM99JACHWVQYH6bPb5iQoyp8YxwXzaxyxwBxWo2iLD3rb3?=
 =?us-ascii?Q?Ooqy4HboD1yoSlprW8Gw55wkSs/XlCnUeQ/MgCCc/57ys2E/6vXGi2mX9z42?=
 =?us-ascii?Q?P0mTUIEkInSbvPPsUTGZ8xgVQtVo5kbmTmD+Ebqk+gVVfFtoTMSyZqMGsYrA?=
 =?us-ascii?Q?hO5p+KLdPCHm1Py2xwZ1SM8weMZdmWSezKOmwfcw/jr0PO5i2sUnP8PsUkOr?=
 =?us-ascii?Q?IllClhz9dOI0f+8tJGA6dIstw5g/UawTRJcgLhy59wPUh2Q++MM40cYeY2Mt?=
 =?us-ascii?Q?9RyDixqmalGwgdlxDuZ87X5g5/EX5Mx/H5eUkmt+BwKkkDcohaOTs4Gj+sqj?=
 =?us-ascii?Q?o3M6SBSUu7ss4ApQlSuIYAi8YlPEHkHuDUPiX+fFlK6g4wNDaSNgax6vMBKC?=
 =?us-ascii?Q?wEqHkLrSYqC0Di/fAOinju177WHazLxv+Ju2x7J3STznSTCp3/phGFK4GJVU?=
 =?us-ascii?Q?KiW6sOPJIVUH+pjz+5lBI3fcp4WQdWGSgqpgoTVTi8gRC+DZzAKCQbdxTeoz?=
 =?us-ascii?Q?0orgoRowp0kQklLhyss1b7sEOSC1nTBejoQnh92cZOfIDTihlOsIMRAaSuOU?=
 =?us-ascii?Q?WBcxgBxROEwsVqXKhZrX4FvZHMWGg/6VaXCfsmjPX3NW6MNKqQ3x4OZF5AYL?=
 =?us-ascii?Q?Kj8PAYzoVPcpW2N0GobamBJ4PAO3b0A8NzswmoNAsO0yspngD2v0DJP6aoOz?=
 =?us-ascii?Q?UZynwBpuS3xAponz0Y9JcsAZT/xI46yTSo+YET/zCkNOkeOQjcdZPLhqI61+?=
 =?us-ascii?Q?HIJPVncaU5Tl2BDB2mGtYtOkrKPwNc4=3D?=
X-OriginatorOrg: nokia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d9c28f5-11b3-46a7-64e9-08df4fd7a2a8
X-MS-Exchange-CrossTenant-AuthSource: BN0PR08MB6951.namprd08.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:19:27.7330
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 5d471751-9675-428d-917b-70f44f9630b0
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hPW334UpgiSvMWZEgEYKgQiCtKyl9BiXKZMWciRBx4PxVC+qmUYcVkhWBLgb689GVjuIxm0E3rCI6bbS3fRtp+Lkc/SRXS/oeWwwdorjUlI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR08MB976409

On Mon, Nov 30, 2026 at 10:17:45PM -0600, Mario Limonciello wrote:
> > +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
> > +DECLARE_PCI_FIXUP_RESUME_EARLY(PCI_VENDOR_ID_AMD, 0x1453, quirk_amd_dpc_rp_pio_syserror);
>
> I would think this should apply to a few more device IDs besides 0x1453.
> Is that all you saw on your 17h/0h system?

Yes. On our EPYC 17h/0h, all the GPP root ports enumerate as 1022:1453, and I
didn't find any other AMD root-port device ID that exposes DPC RP PIO.

You raise a good point though. Before I widen the match list, there's an open
question I'd rather settle first. The quirk keys on device ID, but the write
isn't safe on every part. On a part without the inversion, 0x0007_0707 would
enable the escalation instead of disabling it. I've asked for confirmation of
which processors are actually covered by #1146 (and whether any expose their
root ports under other device IDs). I'd prefer to hold at the verified 1022:1453
ports until they answer, since scoping this correctly may mean pinning on the
SoC family too, not just the root-port PCI ID.

Thanks,
Anthony
