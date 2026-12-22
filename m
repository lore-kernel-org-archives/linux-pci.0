Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927208;
	b=YFgalAlu88u1VnZr1fCJV8Ee3XpBPtj9homjY1i7E29v1ChqA1ibvtQWbEjiBxUIlQRn
	 Ij20W9yfU9Dod2mMnl5GWWZDcxlL8JLa0zW4qif2RjE7BpYZWvdDPKbdY/xThjP5qRL5E
	 oYoXsGrlTagnqm0AxJqX7sT9DtGFonmIc3FTXgH+gEaNADMUFV/I29gkmihAnmfTg8wp4
	 8VN//F8/7MKqWCpql4xh6rse0tKXT/kvAJho/mfC7siLnPJoMG0didjtSQNTRSQnab0su
	 bEQSc/G2XvufUB0/AQzZg4WmxvmI92D+TROTPDCjkgAqQfWpP/VCs71kdlqhzUSlFUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927208;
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
	bh=H40Ir4k2yZE8wopKuM6TCh9krk9hFWyBsdAUrpWUr7w=;
	b=pLYNjHZ/Q8QMAZLT+FXygDP/rIlh8nzunpng7jzQs7JNZ65ftSeG0faK11gE4c0mgxtk
	 lktXQTvOT1lbk9Ij9KxdcTrzZx5BiX7yRZZgV9mQmzL2/QNbOR3BcncvflCWHAy80p+Eb
	 nhjcmqorypZ2Ze2gnQDqsR74SkJqdpbpjkdJRMFOj5s+62eJOKrfy9gtnrGSFzwC0B9Vt
	 6HSeln3PO+5PcLX9xuSAyp9uNjJch1RTxou7Jh8TFjOT7jYdY5aQFvJdbtHijfa8mqW2p
	 d6rMfXHYs5Lm3qaldTuXLzmZY12gFTLvE2oJOwpH4fxMsL6WAu4lIQJfuhNMwimzlXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GLg93c4C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.46
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012046.outbound.protection.outlook.com [40.93.195.46])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B46606A6A7;
	Tue, 22 Dec 2026 08:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B46606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=GLg93c4C
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uulcOkdVu2ILY2LFhZM6PcGUTGlJ4ZKlf1fzuQi9su/xYiEF/91SFfaug8TJCL0GztoC3z/X8nUoLD7L3+/GvMo5IpVRRjYnNooAFIAzfEy+GCEx6dmHM3jwKgSpLTmxkNnoJXmWJFWRB8xd/u1A0n6U1lFcy+gIsHqRkZlt/xZExd++adO95WvRayk5/bWWGaOAPxmJUn0eheqHyI3j/EJQwjjrIRKpDxA8t/1OqyH0TyDX9oNxymRx8fUuw3AAL5hd3xYJTDq744XjEgxKBmJjzgLqAD312fJX4I+E42G4/GWkvIv90vVkpHMrCkGi/kJzhPK5gytZb3rdZ4XFRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H40Ir4k2yZE8wopKuM6TCh9krk9hFWyBsdAUrpWUr7w=;
 b=iSDY5ty4DB08+3JZNV2r0gOKkRjnp8p1TiYPOUx4mpAuzuVx2AiV2K9KSm8Obc/YKWM8o3l4OjF+BrrLWY1PSvQpCn1bso/kqKjWpfksXX7Pgq3n1d4pHeDTjzbTRkeqLykyySSRUwSJZkIcdPzmdCM7eJUMpwvAmTGqnIHp7GNtd8ChkWvbJ3gEYvYebfqtXu7pTrLaZ/uXOsRw/iY8liawzmwrFPcqb0zPyUvzzMzoW6r9lBVD7HoFj7dp5hX+f+uQ5myQ0eswbm6l3M+tXg6StbXylvf3P1SWDWFzkrbqxKiHAX12o2RBvVOrZBkbKx/WBnCXgArwGsCA9h/AOQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H40Ir4k2yZE8wopKuM6TCh9krk9hFWyBsdAUrpWUr7w=;
 b=GLg93c4ChvBHPskwd9scgcQB3R4LYEH+e7kW/TwI8a19cll/nKg/CXVgrlsqt3WZvckaHKFyRMSzuPutFpCKrxOp2w6quxOBcToSQYK0/8rBWuVnEXJPCk7tDXHdzcr8LPlFdWMV+bWMO2bAxzFF0tuBPip3H+DN6p50x2vsbtMPXrjQAZk52RRctlq4lA+6OnludTihvzHJmVslDs8+9FlJJjvKsv0g0pIqitL3rOiM6TBBOHY6aYdLWkf4IVFJjeUeMjODeffivGwujLPj8zeO0yyZPZe2Y6MyjLtMiOPqOrqOab5ZvEh9gVuuklAYyqy/MgSlWDLuvTm1DoLryw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:13:19 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:13:19 +0000
From: Kai-Heng Feng <kaihengf@nvidia.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rob Herring <robh@kernel.org>,
	Jon Mason <mason@myri.com>,
	Jesse Barnes <jbarnes@virtuousgeek.org>,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	linux-doc@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	mochs@nvidia.com,
	Kai-Heng Feng <kaihengf@nvidia.com>
Subject: [PATCH v2 3/4] PCI: Allow larger read requests on eligible pcie_bus_perf paths
Date: Tue, 22 Dec 2026 16:12:53 +0800
Message-ID: <20261222081254.35582-3-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR02CA0009.apcprd02.prod.outlook.com
 (2603:1096:4:295::14) To CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999224:EE_|SJ1PR12MB6244:EE_
X-MS-Office365-Filtering-Correlation-Id: d1b49743-4b76-4f2e-8a53-08df60037045
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261022113327099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261021135927099003|261009223027099003|261022105027099003|261022075727099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	DWD/bbo9Xcl/ToeNN36UZ9YFxClUnXV3rMFBDLVSpJ4Uy7w50ZRjhmJcHjCi1kAGIm3cXYsMQ0T251jU7Z9tetRH/Y0IZPXXrn3OseRfAHg1rdJV/69Kq7UbYcOt94ACdfZE+IaaehNddxT0OEaZrUIYVQq1U3HGyn4DRQ4NHXkXDnMNmpEcItVtIK89Um5q+EBl52TUxJZeMKuwve/HL48WWHA9i1cA3OB0Yd4CEzkVOvF/QnnDqLX1fYmgw220T60sjjSr2Rmz/3c/ZxI+ChZngMKqq0q6JTG5wqZ4XvfWDZvPh9zLJh8f5WR+nd/PGZKLndDkjE6d1cE36wS7rBFWLSJBuskXt3viazc0vp6ygNt8Q1ohuUbyjMkO8KNfXMYVrlNdB/Bf65keIP3BuLMUmXXsUk05G45ZgCfQriPn7+wO3xVFJZ43x6RnQXkI9tK565HglJn2zsPeVdQDI6CSkgzChEvIiCMZcNxzyRvEcHxsXB60lrQwfTrdz+vvXAR1nALRnDJ4inx8EtcwAaLRJ/LeevlwHZoF3wpE+UDiOpcA2WYzfhDabLUgyoeuePZh4tUE6SO2ZGLb5s/w9wcjKz6A3wuz3Mwyk+btqhQLXWzISZcQlQU3OommogPwvJ9Dw/QrLUs2umEUtgbjY3JNvwGHVyFThXG/i6XqEeStwPUUbikGTbVOY5FKeyUjdw1RqBRYQTqHhhJ54rC2MQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261022113327099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261021135927099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?NoEeSOfvLaYc9XbcskoK6r7yfVJKHTK0ZgMEADBWibq3eibmku+ufL+g6uYL?=
 =?us-ascii?Q?U2YG90UQ7Fbk5QgXPMxSt+QprEBApZRzxk1rJ/K6szg5FVAG1wTVUio7svyQ?=
 =?us-ascii?Q?nvUJ4ontn71CUIimyPxrEFX/DR/cht7gdGj4k7NmEpnuOyjEE17BSdVSmLft?=
 =?us-ascii?Q?Ms7ALrGR5viq5wuTU+7ElMQwEVmmafiHDfvahcTLpqan2f41nWJsnPojC8sM?=
 =?us-ascii?Q?gaZXBdYgwMN0DaM4OmGZoCrIuX69yi25lJVTFCC7tuGjzYiG8Wx4l3zil2/w?=
 =?us-ascii?Q?uWhw16Rspb5e9lQV+/COEDeXH8Lq0MVPHgk9aFoH5fCsNahsMfEaysrimZ9/?=
 =?us-ascii?Q?diERAmSYXqCbwOPOaSmS65GPiuK3NOAdux80B4cSoiMVR7zEK/woVQz/+5/Y?=
 =?us-ascii?Q?mdJ9RcIvzx5s1VmYbYX72Gx36dAc0ms3we1QihEqvJq4MmIsl5/gsk7UuD2e?=
 =?us-ascii?Q?Emk2OTtV5rtZTWiAkhOuTzx+25HK+7DbGwh0dSeDfSYje98c5eaXzDTWNTKW?=
 =?us-ascii?Q?1dVWjQwr2lu0Zz8tmKpPcC8xWjNMCEoZk89+M3ZJCQPE41D8hXFyK8exQ6aR?=
 =?us-ascii?Q?2vG1GhIBJCwOsJwxqeiUqM/4Ie2uzQ/xLzNK7KAQCYVow1utGZArabXQl4Oi?=
 =?us-ascii?Q?9FkcR54quj5kT2Yfaryur1KSvvw8cyoOkA0TU+vIfNDFWTW5YCi96NwKwscm?=
 =?us-ascii?Q?gZ7/DfU8do+a28DEmLHNVXOJBUq3pPeNMhaxVOPU67RAL23ds/fGRv70vQUP?=
 =?us-ascii?Q?lx/2txv0JDd/qr1Uu9l/0zfIUuI8P4v+z+s12o6aBgPppjkuhXDhGd1fKfoz?=
 =?us-ascii?Q?8WEracdCo3EMGwW6JfNgbO/7HI6GJRkNNH8qdf3xXW1RNghV7KVbrm3j2kVj?=
 =?us-ascii?Q?2vIEpDRVRw+QZl6qr1rL9zevZukwLIMtKmyHrW6HWeX1drRSGGsM0LZ8dynq?=
 =?us-ascii?Q?Eo5jHpBSGcS+3eNoIOoXYXK++5sCYqlsW0CkVQe3eln2UYmW8nfWtSaW7eBq?=
 =?us-ascii?Q?HaC3zjhDJ5HEan52dirWv/+fXQJha3p0teq93VtPkSYSJ6I9tZpK86KnuMow?=
 =?us-ascii?Q?lCgdz44pcfWv3HUDhvB3nJJlJzCsqfUVa6GjHKgjDCoTtchWGx2GXnraWCWl?=
 =?us-ascii?Q?T+Knf3RZron03H5CVmfOtN5gRBlX5wXVEIRSZbzjY6XscNK+QWO0xt1VNi5Q?=
 =?us-ascii?Q?KQkqMDzphlEmixBhj1NRA/dMnfVFNce5FK0ftWVUOJkvlzwv6BQ0oueMuSoJ?=
 =?us-ascii?Q?fv+19yWwf2y2svN+RihXSRVO2sWcrPoxgEWQYX74R1OduTrUiTuBOn70h9a8?=
 =?us-ascii?Q?EunZ/l/nHT0lKOKt+JvHoWPIGEqj7m6bYmXU8V7zZ0pGp1Qd7vh17A3ntAXj?=
 =?us-ascii?Q?mpqYdcxflB2rbvkvzCRqYXjnumkNu1AHfmarWBvAe8pgIr1FD1j9YUCqBU0M?=
 =?us-ascii?Q?gPYPQ7kWlIuZjXneB/+bSMnuvJ4sYj6xBbVkoR5rYX3Gm6vWqLm0g9bpU33F?=
 =?us-ascii?Q?j3qb2q+3bVbaB/GNMqptUw1FWwRLE+bLIiJuKcuexzK3yyKXdnW2h/4IILBB?=
 =?us-ascii?Q?jdB7ro+QZl34gqC4nN7uypBv48dwMdAINmXyYJFH9DmjX0AnQBN6wiVP+hnZ?=
 =?us-ascii?Q?PQ1UjvgPDJjF6G5gyoKz2vvIxx2vJWraJ7VzTy0Wa5IBYG0Ba6kmCG0xogU4?=
 =?us-ascii?Q?ZP/laVrn5YHdQy17rmI2YMMaWnAIqvHdiPDcA4iJnOuDrAwn3A0yvF7uQEq6?=
 =?us-ascii?Q?WgwLWpIPWw=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d1b49743-4b76-4f2e-8a53-08df60037045
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:13:19.6002
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Vu0NX2E4NFislzr/aIz8JNUwdiBiv4aLmwe/NFpQTgi6eR1zvwMHOVsdnIaM5YmsasjTKm/pALjbXDEX51S4ZQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6244

With pci=pcie_bus_perf an adapter can start with MPS 128 and MRRS
512 under a Root Port with MPS 256. Raising the adapter MPS to 256
also cuts MRRS to 256, so a 512-byte DMA read of host memory needs
at least two requests.

A Root Port can split a read into several Completions. Try MRRS up
to 4096 when every receiver can accept the largest Completion the
Root Port may send. Otherwise bound the request by the smallest
receiver MPS. This assumes DMA to host memory. A guest with an
assigned device also needs a host that enforces the physical limit.

Configure MPS top down before checking both switch ports and the
requester. Completing the MPS pass first ensures that sibling
Functions have been configured before we inspect their settings.
Use the live MPS on the path so an unrelated failed MPS write
does not affect this request.

Use the Root Port MPS unless Mixed MPS or another Function may
allow larger Completions (PCIe r6.0, sec 2.2.2). Bound an ARI
receiver by both Function 0's MPS and its own supported size to
cover a fixed receive limit. A conventional Host Bridge has no
PCIe MPS and a VF has no independent MPS setting. Stop at the Root
Port even when a PCI device such as VMD hosts the domain.

An ARI Function other than Function 0 may report a stale or reserved
MPS encoding. Use the effective MPS above to calculate the path limit
and report only the MRRS programmed for that Function.

Apply the same policy to pcie_set_readrq() in performance mode.
Honor smaller driver requests. If wider settings fail, retry at the
effective MPS or a smaller valid local MPS. If the local MPS read
fails or returns an invalid value, keep 128 bytes as the last try.
Return the result of that write to the driver.

On hosts that forbid MRRS increases, retain the requesting
Function's own MPS cap for driver calls. An ARI Function can read
back an MPS of 128 even when Function 0 uses 256. Using 256 for
the driver request would turn a successful 128-byte write into
-EINVAL when the current MRRS is 128.

Link: https://lore.kernel.org/linux-pci/20180123174821.GF5317@bhelgaas-glaptop.roam.corp.google.com/
Link: https://lore.kernel.org/linux-pci/20260814134547.23148-1-kaihengf@nvidia.com/
Link: https://lore.kernel.org/linux-pci/20260814140037.AF41C1F000E9@smtp.kernel.org/
Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 .../admin-guide/kernel-parameters.txt         |  15 +-
 drivers/pci/pci.c                             | 250 ++++++++++++++++--
 drivers/pci/pci.h                             |  10 +-
 drivers/pci/probe.c                           |  95 ++++---
 include/uapi/linux/pci_regs.h                 |   1 +
 5 files changed, 302 insertions(+), 69 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 62868c746143..bc496aaf8736 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5176,10 +5176,17 @@ Kernel parameters
 		pcie_bus_safe	Set every device's MPS to the largest value
 				supported by all devices below the root complex.
 		pcie_bus_perf	Set device MPS to the largest allowable MPS
-				based on its parent bus. Also set MRRS (Max
-				Read Request Size) to the largest supported
-				value (no larger than the MPS that the device
-				or bus can support) for best performance.
+				based on its parent bus. Raise MRRS (Max Read
+				Request Size) up to 4096 bytes for DMA reads to
+				host memory when every receiver can accept the
+				largest Completion the Root Port can send.
+				Device limits still apply. Avoid this mode for
+				peer-to-peer DMA or PCIe isochronous service,
+				which requires MRRS <= MPS. Use
+				pcie_bus_peer2peer when peers need a common MPS.
+				Guest use with VFIO-assigned devices requires
+				a host that bounds guest MRRS writes by the
+				physical PCIe path.
 		pcie_bus_peer2peer	Set every device's MPS to 128B, which
 				every device is guaranteed to support. This
 				configuration allows peer-to-peer DMA between
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1f02fc1000dc..c4deda816216 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5926,16 +5926,6 @@ int pcie_get_readrq(struct pci_dev *dev)
 }
 EXPORT_SYMBOL(pcie_get_readrq);
 
-int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq)
-{
-	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
-
-	if (host->mrrs_limit)
-		rq = min(rq, host->mrrs_limit);
-
-	return pci_quirk_mrrs_limit(dev, rq);
-}
-
 /* The caller has validated the value and applied any topology limit. */
 static int __pcie_set_readrq(struct pci_dev *dev, int rq)
 {
@@ -5978,6 +5968,190 @@ int pcie_read_mps(struct pci_dev *dev)
 	return mps <= pcie_supported_mps(dev) ? mps : 0;
 }
 
+/*
+ * An ARI receiver may be limited by its own MPSS or Function 0's
+ * configured MPS. A conventional multifunction device may use any
+ * Function's MPS to transmit or receive (PCIe r6.0, sec 2.2.2).
+ * Bound a conventional receiver by the smallest configured MPS and a
+ * transmitter by the largest supported MPS, accounting for possible
+ * later MPS changes.
+ */
+static int __pcie_mf_mps(struct pci_dev *dev, int mps, bool tx)
+{
+	struct pci_bus *bus = dev->bus;
+	u8 seen = BIT(PCI_FUNC(dev->devfn));
+	int slot = PCI_SLOT(dev->devfn);
+	struct pci_dev *fn;
+	int i;
+
+	lockdep_assert_held(&pci_bus_sem);
+
+	if (pci_ari_enabled(bus)) {
+		list_for_each_entry(fn, &bus->devices, bus_list)
+			if (!fn->devfn && pci_is_pcie(fn) && !fn->is_virtfn)
+				return min(pcie_supported_mps(dev),
+					   pcie_read_mps(fn));
+		return 0;
+	}
+
+	list_for_each_entry(fn, &bus->devices, bus_list) {
+		int other;
+
+		if (fn == dev || PCI_SLOT(fn->devfn) != slot)
+			continue;
+		seen |= BIT(PCI_FUNC(fn->devfn));
+
+		/* A VF shares its PF's MPS and has no MPS of its own. */
+		if (fn->is_virtfn) {
+			struct pci_dev *pf = pci_physfn(fn);
+
+			if (!pf || !pf->is_physfn || pf->bus != bus ||
+			    PCI_SLOT(pf->devfn) != slot)
+				return 0;
+			continue;
+		}
+
+		if (!pci_is_pcie(fn)) {
+			/* A conventional Host Bridge has no PCIe MPS. */
+			if (tx && (fn->class >> 8) == PCI_CLASS_BRIDGE_HOST)
+				continue;
+			return 0;
+		}
+		other = tx ? pcie_supported_mps(fn) : pcie_read_mps(fn);
+		if (!other)
+			return 0;
+		mps = tx ? max(mps, other) : min(mps, other);
+	}
+
+	/* An unlisted Function can still receive traffic. */
+	for (i = 0; i < 8; i++) {
+		u32 id;
+		int ret;
+
+		if (seen & BIT(i))
+			continue;
+		ret = pci_bus_read_config_dword(bus, PCI_DEVFN(slot, i),
+						PCI_VENDOR_ID, &id);
+		if (ret == PCIBIOS_DEVICE_NOT_FOUND)
+			continue;
+		if (ret || !pci_empty_slot_id(id))
+			return 0;
+	}
+	return seen & BIT(0) ? mps : 0;
+}
+
+static int pcie_mf_mps(struct pci_dev *dev, int mps, bool tx, bool bus_locked)
+{
+	if (bus_locked)
+		return __pcie_mf_mps(dev, mps, tx);
+
+	/* A driver or a VFIO caller can already be walking the bus. */
+	if (!down_read_trylock(&pci_bus_sem))
+		return 0;
+	mps = __pcie_mf_mps(dev, mps, tx);
+	up_read(&pci_bus_sem);
+	return mps;
+}
+
+static bool pcie_uses_function0_mps(struct pci_dev *dev)
+{
+	return pci_is_pcie(dev) && !dev->is_virtfn &&
+	       pci_ari_enabled(dev->bus) && dev->devfn;
+}
+
+static int pcie_effective_mps(struct pci_dev *dev, bool bus_locked)
+{
+	/* An ARI non-zero Function ignores its own Device Control MPS. */
+	if (pcie_uses_function0_mps(dev))
+		return pcie_mf_mps(dev, 0, false, bus_locked);
+
+	return pcie_read_mps(dev);
+}
+
+/*
+ * For host-memory reads, keep each request within the smallest receiver
+ * MPS unless every receiver can accept the largest Completion the Root
+ * Port can send.
+ */
+static int pcie_mrrs_path_limit(struct pci_dev *dev, int mps, bool bus_locked,
+				bool allow_large)
+{
+	struct pci_dev *pdev;
+	int type, limit = 4096;
+
+	if (!pci_is_pcie(dev) || !mps)
+		return 128;
+
+	type = pci_pcie_type(dev);
+	if ((type != PCI_EXP_TYPE_ENDPOINT && type != PCI_EXP_TYPE_LEG_END) ||
+	    dev->is_virtfn)
+		return mps;
+
+	for (pdev = dev; pdev; pdev = pci_upstream_bridge(pdev)) {
+		if (pdev != dev) {
+			if (!pci_is_pcie(pdev))
+				break;
+
+			type = pci_pcie_type(pdev);
+			if (type == PCI_EXP_TYPE_ROOT_PORT)
+				mps = pcie_read_mps(pdev);
+			else
+				mps = pcie_effective_mps(pdev, bus_locked);
+			if (!mps)
+				return 128;
+
+			if (type == PCI_EXP_TYPE_ROOT_PORT) {
+				if (!allow_large || !pci_is_root_bus(pdev->bus))
+					break;
+
+				/* Mixed MPS allows target-specific payloads. */
+				if (pdev->multifunction)
+					mps = pcie_mf_mps(pdev, pcie_supported_mps(pdev),
+							  true, bus_locked);
+				else if (pdev->devcap & PCI_EXP_DEVCAP_MIXED_MPS)
+					mps = pcie_supported_mps(pdev);
+				if (mps && mps <= limit)
+					return 4096;
+				break;
+			}
+
+			if (type != PCI_EXP_TYPE_UPSTREAM &&
+			    type != PCI_EXP_TYPE_DOWNSTREAM)
+				return min(limit, mps);
+		}
+
+		if (!pci_ari_enabled(pdev->bus) && pdev->multifunction) {
+			mps = pcie_mf_mps(pdev, mps, false, bus_locked);
+			if (!mps)
+				return 128;
+		}
+		limit = min(limit, mps);
+	}
+
+	return limit;
+}
+
+static int __pcie_mrrs_limit(struct pci_dev *dev, int rq, int mps,
+			     bool bus_locked)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	/* Retain the legacy MPS cap on hosts that forbid increases. */
+	bool allow_large = !host->no_inc_mrrs;
+	int limit = min(rq, pcie_mrrs_path_limit(dev, mps, bus_locked, allow_large));
+
+	if (host->mrrs_limit)
+		limit = min(limit, host->mrrs_limit);
+
+	return pci_quirk_mrrs_limit(dev, limit);
+}
+
+int pcie_mrrs_limit(struct pci_dev *dev, int rq, bool bus_locked)
+{
+	int mps = pcie_effective_mps(dev, bus_locked);
+
+	return __pcie_mrrs_limit(dev, rq, mps, bus_locked);
+}
+
 /* An unsuccessful read or a reserved encoding supplies no current limit. */
 static int pcie_read_mrrs(struct pci_dev *dev)
 {
@@ -5996,15 +6170,11 @@ static int pcie_read_mrrs(struct pci_dev *dev)
 }
 
 /* Try the largest setting first and verify that the result is safe. */
-int pcie_program_mrrs(struct pci_dev *dev, int limit)
+static int pcie_program_mrrs_range(struct pci_dev *dev, int limit, int min_mrrs)
 {
-	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
 	int mrrs, ret = -EIO;
 
-	if (host->no_inc_mrrs)
-		limit = min(limit, max(128, pcie_read_mrrs(dev)));
-
-	for (mrrs = limit; mrrs >= 128; mrrs /= 2) {
+	for (mrrs = limit; mrrs >= min_mrrs; mrrs /= 2) {
 		int readback = pcie_read_mrrs(dev);
 
 		if (readback >= mrrs && readback <= limit)
@@ -6024,6 +6194,44 @@ int pcie_program_mrrs(struct pci_dev *dev, int limit)
 	return ret;
 }
 
+int pcie_program_mrrs(struct pci_dev *dev, int limit)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+
+	if (host->no_inc_mrrs)
+		limit = min(limit, max(128, pcie_read_mrrs(dev)));
+
+	return pcie_program_mrrs_range(dev, limit, 128);
+}
+
+static int pcie_set_readrq_perf(struct pci_dev *dev, int rq)
+{
+	bool no_inc_mrrs = pci_find_host_bridge(dev->bus)->no_inc_mrrs;
+	int mps = pcie_effective_mps(dev, false);
+	int limit = __pcie_mrrs_limit(dev, rq, mps, false);
+	int fallback = mps;
+
+	if (mps && pcie_uses_function0_mps(dev)) {
+		int local_mps = pcie_read_mps(dev);
+
+		/* Keep a smaller local MPS or 128 if it is invalid. */
+		fallback = min(mps, max(128, local_mps));
+	}
+
+	if (!fallback || limit <= fallback)
+		return __pcie_set_readrq(dev, limit);
+
+	/* Keep the legacy requester MPS cap on hosts that forbid increases. */
+	if (no_inc_mrrs)
+		return __pcie_set_readrq(dev, fallback);
+
+	if (!pcie_program_mrrs_range(dev, limit, 2 * fallback))
+		return 0;
+
+	/* Preserve the result of the MPS-capped write used before widening. */
+	return __pcie_set_readrq(dev, fallback);
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
@@ -6034,16 +6242,12 @@ int pcie_program_mrrs(struct pci_dev *dev, int limit)
  */
 int pcie_set_readrq(struct pci_dev *dev, int rq)
 {
-	int mps;
-
 	if (rq < 128 || rq > 4096 || !is_power_of_2(rq))
 		return -EINVAL;
 
-	/* Retain the MPS cap for performance mode. */
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
-		mps = pcie_get_mps(dev);
-		rq = pcie_mrrs_hw_limit(dev, min(rq, mps));
-	}
+	/* Performance mode assumes DMA reads target host memory. */
+	if (pcie_bus_config == PCIE_BUS_PERFORMANCE && rq > 128)
+		return pcie_set_readrq_perf(dev, rq);
 
 	return __pcie_set_readrq(dev, rq);
 }
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 68d7292d51ea..6833ae9fb3b0 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -130,7 +130,7 @@ bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
 
 int pcie_read_mps(struct pci_dev *dev);
-int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq);
+int pcie_mrrs_limit(struct pci_dev *dev, int rq, bool bus_locked);
 int pcie_program_mrrs(struct pci_dev *dev, int limit);
 
 /* Standard Capability finder */
@@ -528,6 +528,14 @@ int __must_check pci_reassign_resource(struct pci_dev *dev, int i, resource_size
 int pci_configure_extended_tags(struct pci_dev *dev, void *ign);
 bool pci_bus_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 				int rrs_timeout);
+
+static inline bool pci_empty_slot_id(u32 id)
+{
+	/* Broken host bridges can return zeroes in the ID of an empty slot. */
+	return PCI_POSSIBLE_ERROR(id) || id == 0 || id == 0x0000ffff ||
+	       id == 0xffff0000;
+}
+
 bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *pl,
 					int rrs_timeout);
 
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index 6e7f683b6e16..f4499fb9fcee 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2580,9 +2580,7 @@ bool pci_bus_generic_read_dev_vendor_id(struct pci_bus *bus, int devfn, u32 *l,
 	if (pci_bus_read_config_dword(bus, devfn, PCI_VENDOR_ID, l))
 		return false;
 
-	/* Some broken boards return 0 or ~0 (PCI_ERROR_RESPONSE) if a slot is empty: */
-	if (PCI_POSSIBLE_ERROR(*l) || *l == 0x00000000 ||
-	    *l == 0x0000ffff || *l == 0xffff0000)
+	if (pci_empty_slot_id(*l))
 		return false;
 
 	if (pci_bus_rrs_vendor_id(*l))
@@ -2940,50 +2938,60 @@ static int pcie_find_smpss(struct pci_dev *dev, void *data)
 	return 0;
 }
 
-static void pcie_write_mps(struct pci_dev *dev, int mps)
+static int pcie_write_mps(struct pci_dev *dev, int mps)
 {
 	int rc;
 
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
-		mps = 128 << dev->pcie_mpss;
+	rc = pcie_set_mps(dev, mps);
+	if (rc)
+		pci_err(dev, "Failed attempting to set the MPS\n");
+	return rc;
+}
 
-		if (pci_pcie_type(dev) != PCI_EXP_TYPE_ROOT_PORT &&
-		    dev->bus->self)
+static int pcie_bus_configure_mps(struct pci_dev *dev, void *data)
+{
+	int mps, parent_mps;
 
-			/*
-			 * For "Performance", the assumption is made that
-			 * downstream communication will never be larger than
-			 * the MRRS.  So, the MPS only needs to be configured
-			 * for the upstream communication.  This being the case,
-			 * walk from the top down and set the MPS of the child
-			 * to that of the parent bus.
-			 *
-			 * Configure the device MPS with the smaller of the
-			 * device MPSS or the bridge MPS (which is assumed to be
-			 * properly configured at this point to the largest
-			 * allowable MPS based on its parent bus).
-			 */
-			mps = min(mps, pcie_get_mps(dev->bus->self));
+	/* MPS is reserved for VFs and comes from Function 0 for ARI. */
+	if (!pci_is_pcie(dev) || dev->is_virtfn ||
+	    (pci_ari_enabled(dev->bus) && dev->devfn))
+		return 0;
+
+	mps = 128 << dev->pcie_mpss;
+	if (pci_pcie_type(dev) != PCI_EXP_TYPE_ROOT_PORT && dev->bus->self) {
+		/* Walk top down to bound upstream TLPs by the parent's MPS. */
+		parent_mps = pcie_read_mps(dev->bus->self);
+		mps = min(mps, max(128, parent_mps));
 	}
 
-	rc = pcie_set_mps(dev, mps);
-	if (rc)
-		pci_err(dev, "Failed attempting to set the MPS\n");
+	if (!pcie_write_mps(dev, mps) && pcie_read_mps(dev) != mps)
+		pci_err(dev, "Failed to verify MPS setting of %d bytes\n", mps);
+
+	return 0;
 }
 
-static void pcie_write_mrrs(struct pci_dev *dev)
+static int pcie_write_mrrs(struct pci_dev *dev, void *data)
 {
 	int limit, ret;
 
-	if (pcie_bus_config != PCIE_BUS_PERFORMANCE)
-		return;
+	/* Device Control MRRS is reserved for VFs. */
+	if (!pci_is_pcie(dev) || dev->is_virtfn)
+		return 0;
 
-	/* Use the requester MPS configured by pcie_write_mps(). */
-	limit = pcie_mrrs_hw_limit(dev, max(128, pcie_read_mps(dev)));
+	limit = pcie_mrrs_limit(dev, 4096, true);
 	ret = pcie_program_mrrs(dev, limit);
 	if (ret)
 		pci_err(dev, "Failed to configure MRRS up to %d bytes: %pe\n",
 			limit, ERR_PTR(ret));
+
+	if (pci_ari_enabled(dev->bus) && dev->devfn)
+		pci_info(dev, "Max Read Rq %4d\n", pcie_get_readrq(dev));
+	else
+		pci_info(dev, "Max Payload Size set to %4d/%4d, Max Read Rq %4d\n",
+			 pcie_get_mps(dev), 128 << dev->pcie_mpss,
+			 pcie_get_readrq(dev));
+
+	return 0;
 }
 
 static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
@@ -2993,19 +3001,9 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 	if (!pci_is_pcie(dev))
 		return 0;
 
-	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
-	    pcie_bus_config == PCIE_BUS_DEFAULT)
-		return 0;
-
-	/* MPS and MRRS are reserved for VFs. */
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE && dev->is_virtfn)
-		return 0;
-
 	mps = 128 << *(u8 *)data;
 	orig_mps = pcie_get_mps(dev);
-
 	pcie_write_mps(dev, mps);
-	pcie_write_mrrs(dev);
 
 	pci_info(dev, "Max Payload Size set to %4d/%4d (was %4d), Max Read Rq %4d\n",
 		 pcie_get_mps(dev), 128 << dev->pcie_mpss,
@@ -3015,7 +3013,7 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 }
 
 /*
- * pcie_bus_configure_settings() requires that pci_walk_bus work in a top-down,
+ * Bus configuration requires that pci_walk_bus work in a top-down,
  * parents then children fashion.  If this changes, then this code will not
  * work as designed.
  */
@@ -3023,6 +3021,10 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 {
 	u8 smpss = 0;
 
+	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
+	    pcie_bus_config == PCIE_BUS_DEFAULT)
+		return;
+
 	if (!bus->self)
 		return;
 
@@ -3044,6 +3046,17 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 		pci_walk_bus(bus, pcie_find_smpss, &smpss);
 	}
 
+	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
+		guard(rwsem_read)(&pci_bus_sem);
+		pcie_bus_configure_mps(bus->self, NULL);
+		pci_walk_bus_locked(bus, pcie_bus_configure_mps, NULL);
+
+		/* Complete the MPS pass before inspecting receiver Functions. */
+		pcie_write_mrrs(bus->self, NULL);
+		pci_walk_bus_locked(bus, pcie_write_mrrs, NULL);
+		return;
+	}
+
 	pcie_bus_configure_set(bus->self, &smpss);
 	pci_walk_bus(bus, pcie_bus_configure_set, &smpss);
 }
diff --git a/include/uapi/linux/pci_regs.h b/include/uapi/linux/pci_regs.h
index facaa324bd86..4a6d0b94950e 100644
--- a/include/uapi/linux/pci_regs.h
+++ b/include/uapi/linux/pci_regs.h
@@ -508,6 +508,7 @@
 #define  PCI_EXP_DEVCAP_PWR_VAL	0x03fc0000 /* Slot Power Limit Value */
 #define  PCI_EXP_DEVCAP_PWR_SCL	0x0c000000 /* Slot Power Limit Scale */
 #define  PCI_EXP_DEVCAP_FLR     0x10000000 /* Function Level Reset */
+#define  PCI_EXP_DEVCAP_MIXED_MPS 0x20000000 /* Mixed MPS Supported */
 #define  PCI_EXP_DEVCAP_TEE     0x40000000 /* TEE I/O (TDISP) Support */
 #define PCI_EXP_DEVCTL		0x08	/* Device Control */
 #define  PCI_EXP_DEVCTL_CERE	0x0001	/* Correctable Error Reporting En. */
-- 
2.54.0 (Apple Git-157)

