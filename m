Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927216;
	b=EkBbInQ4dRZuFr4/DxLyTVgk/HiPZHKdB3FIi/iawC8RrKo/y+wUZHseba9b43hy6Kq7
	 NArKLHX9E9PGmDRmnLDXvkyVBq6t9+ydgFqIsVPLrtT+VPD/dvIS9bas+P+YR6gn4aD07
	 ewtCJQMqhLnp6n3D07C7bfP/2NwdBRkSw7RNJ0fKi/H/n+OhekVkXsI4/9SS2S5s4Oh/a
	 11ICJejPFgR4XB5++vu1KsARc4c/WAFw9j5s2J2TEf8p4i4/V9yeZ+Bp13cGl8gcoA+Fs
	 d06Z4yZZiWAQyobnaYm+kao/mSq0q1TDsiUfcMBu/ZgE7mN1+g4Slls+TvSOjM5WnMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927216;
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
	bh=1NS6pG5VYi40ABKctcYjJiyCzA/CS7Ih7EG/r2KPumw=;
	b=u8E+cxdTOE4eECCuTbjbrJRb/MYjWBBcYU9WxQER4s86EjMbwyvkRkDXQKikroL3LKFI
	 icTUkiBoE8qhX1OBKJykFeFF0Xj5wL8wjzHRERnp1j8ghzWBLRKFuI04hVLHlUVba2t4Z
	 gbAJKY+pu1AlEUvuHLXBRSxGIVDcLa/Mnfh7+JygSXrt7AIXVqKLcx+DtuR0eWgE0DE+r
	 I3Wl77cuxoZMmy/14EadZ0bZ/Njk+9oR4LSJ6zSRyXjosLfTrAUigIThB05EQAWmYOTjY
	 hr5hg9s3QQN44K29/Eg5KU6AHNYopB85KAUZcdG7dP2N6hmKkae7QNvo0g+guBE5K1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=coklF+MG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.19
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010019.outbound.protection.outlook.com [52.101.46.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41759606A6AA;
	Tue, 22 Dec 2026 08:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41759606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=coklF+MG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sTrTA8X5DTbuywuvUaO+3i/o0/WOuas65pKUdb9clRJlIcQ3NpI2oQCwOs2RXL0qBlVcU1WIYqeRzi+vb+xs/5USF997D0cI/2aZA8yPveC2VPmyI1zFM5lfuAMxoNJTxd0JpKbmZ+JrHTGknuupnca1af8s1dYX5jKoRUHFIIfmU8HTHcpnEK+eBFGf9CGjv0UxhRPHu5tTEZ0hiN6y9U6j8+R1TGyzt8m8FGcj2ry769BWoVw0gqaC57m9vM5ZF4Ynjd9knP5Z9VbBxHXpY6BMkYwR34n8vTsVg2b7busGM6MJkwpszXBCPufVb/hPeLJIv7Cu33xffD5jndyoDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1NS6pG5VYi40ABKctcYjJiyCzA/CS7Ih7EG/r2KPumw=;
 b=BO6Fy9PBRiNO9YNoRM2oSHRkmO9t7Gze9FdIt/IUOel6ZrjMrm49kj9kNnCHBQMwghCsnBmsdOdLJ9rA/D/UZGY31QeX5SgyFDOjXO3JZTIoMs4mIyd9WQwGY3TWirptkde73omb9TE5EMMDmEk3zINN8l37VJlt+uumM5PbmOjeT/4I8TBTrabHm3PRdUYOvymiEQ+X/M+LVG+SSoqydG5Wjy6Fh2FfZMWb6Asez44j1MKFY+C6YIgfi4PUrnck+y9AfUsc7XXXle9YPmoyYC0V64/bECWCptOvDaLL514YwowzMvSIVhzi6ZpOW9mDIfrcTKyDvT4eCFIeB7P/lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1NS6pG5VYi40ABKctcYjJiyCzA/CS7Ih7EG/r2KPumw=;
 b=coklF+MGFMpuppTI+MdFK/iuKXoJ8n50Dn5Tpo7tpioogA12tDaVxI8Gc1T+HxoDJc67b5BTu4QbSdFvDHST2x6QWTG+UH0hZv5CtbFiFgNICZ3o1Fbnyxw/tHpbMjKQqqb5aO6TmWtVulA7JoWyH27A8EfBMu+vvGWS3W49f2RGg71QT1fGi7HXASPc7TkYGqIoya2FXGxwBJf8ckxC0kMllDWPUSD4vUq5mwZHrUpxfTwD5hqY4Y41xJEm7E8ecxAeH6da7pLYwgSsG6TkQQEV9qRBigWBwS78LVf+NFOgsNhGozoiqvSUO7ZHjXF/Puyb99/2iyb0AFo6Ab0/UQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:13:26 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:13:26 +0000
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
Subject: [PATCH v2 4/4] PCI: Test pcie_bus_perf MRRS tuning with KUnit
Date: Tue, 22 Dec 2026 16:12:54 +0800
Message-ID: <20261222081254.35582-4-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SIAPR03CA0002.apcprd03.prod.outlook.com
 (2603:1096:4:289::19) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 611ef4eb-3fe4-4779-30ae-08df600373fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261028144727099003|10067099003|261021121427099003|261009223327099003|261021123027099003|261009223027099003|261009220027099003|261009221227099003|261009221727099003|261022105027099003|261022075727099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	VO+pQSl1kh2tjqMjeAHo7caBMTucG1Fz6sUYRjkWOli7uFR2QJJWXsJASOBg8qmn+S+o71yIEY4FqiVqX6IhZGE3llF03emSsWYpBysCU1mjEEvHWq2HHVIROtjAiwJm9h5UdG/0dxjkc9cpgyfnZjqi/9zmuUEKzMV3V6Z4QJX/si8Uo+fkfEUNeSDDDeB8ZY9a2SlZXaBx1H+95FNrf6ctGccIlE5I09KEpBpUSJlWA0vp96QJZqFKAscFIAGLyoEOaofLGk/+aN5lzQCiVOrUgjKPg+HPXYquRbVTA95uClKMLOqm2CiJmROBRuhSnjIXtSYtg6y+BE0I+I5LcZJv+HTNXVrwNRHUeBRJdL5OPLIR2fnDw+aUFB/fiNHAKzmj789iSvP8osEmWpvMyRNjX6YJhyfFw6sNN8B5ltxgmAIZbECwe5WFphMyg3CVq/oOOY4teNZtvDOyIHrbQee2443cjpIkdql6XCC9T0cvUvxQFdAtnQykAAm+2gPynYyjKobauLImTfTenkep3Khs0POo+qEcZCPTnhHeMY7K1roVcGstASZlICC/DqovAbqvyiyDchwtMtnneje3Y0i5Z2owhNgBv3yBkdK4OoLIzkkYxA8KvrD6XVENtTLZVCYhNddJpyMpSJS564TIsxJ/D9zjNv7V+7tQpp/NaXDnOpbcTuZYU5ErARAm8UdEHh+PQSKncS+GE4cwE/017Q==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(261021121427099003)(261009223327099003)(261021123027099003)(261009223027099003)(261009220027099003)(261009221227099003)(261009221727099003)(261022105027099003)(261022075727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VQfAwnwVn8rSBgJQy01Kgu6fZkZ4zHsagG7zUuXYxTsX1eneYRyVvVi1vr5T?=
 =?us-ascii?Q?3TTjBT2eUodeBxlSrEaVolWBQk08lXcUUvuyehlgt36s9uM1FNlelEraIMMv?=
 =?us-ascii?Q?W/WnczyOBP6ALE/GF69YTTybB9q09XWz+FN/2H2sotL4hx5xR/alBXcUv9BG?=
 =?us-ascii?Q?7TgXEzTEArBNCtlNMB9kJdKNVcRvw42z1SkhqUlfIrgKjo2S3aN5N1YxtSJg?=
 =?us-ascii?Q?nNgDpMEJBQM4eHG0Oj0dS4C3AjQ7TaA75YekRZGY4zeT8CNiWp7BeQmTq+8T?=
 =?us-ascii?Q?IRTFjQmpmZsxbUybyz7E19DqiXkb79zc0xpwHZaPNOnQZ6n1N7NsNwWjQjHA?=
 =?us-ascii?Q?iGcZ6mm9SD21E6FUdC+sYZh5jY22zzx5INshaMwZBcJgITsfSD8Lehr6wdDF?=
 =?us-ascii?Q?3ltCaniQ59TH80LCfEYj3tJS1cRLDjefTxAvbT2kB9yysmwZDjdbhjPGSf9R?=
 =?us-ascii?Q?dhuhnUSe7RvH0oTLIZNvvs16Touexg6dbivuDYVvSH9a7T3U/XbHUKbjGqx1?=
 =?us-ascii?Q?Ij7n8Nf/keLXhN6h3lNJB/WYr7jbmILsArBmuzOHp/6XfoUeS88f4bE+YUj0?=
 =?us-ascii?Q?BUgKa3O2sMnV+0R1pz7Vc7FAuHPM7g+Bx0cpwOlnTxDWmED7IYywiCQrVgij?=
 =?us-ascii?Q?3OzkzJxLKIXswpLLfppyFOJ9/M4ocU7moQf4kHhoL2EYHi4g+NfkQbHsY5B0?=
 =?us-ascii?Q?POJQV8pEMBwr+pFHn6MWRP6kPSzQRqzKsHRR3B+N4sofscVvXypjwCP3IMQD?=
 =?us-ascii?Q?3cLhjENVaQWcliSg7sodwy+l7bM5JbztzcSKHAPNc/AyAm9jX0CvFuTqf2+A?=
 =?us-ascii?Q?fDnMwXo6BQkCYP7Y9Nt1RcJG5B9rZOQBSsreECGB0ySGEc3xj7DRAXMGc/XD?=
 =?us-ascii?Q?Z1+sKDVDv9LV1S7gpdGl60BzPMWURzmyjLYDwwLm7ELBrnbvGbzDqjky4g/Y?=
 =?us-ascii?Q?gbEpCj4DC+l4cmfJmYFlj/ZLUoz6MJxx7WsEZR/OlALe5fCuzxFjLsHGXkW8?=
 =?us-ascii?Q?9NxQjDo8QO2HRAUBALtQ+wcgjp3PqTi74Xo5HGVDCLr0PrMi6OhEpKC1KXqF?=
 =?us-ascii?Q?a3JcPkLbczT4eQpVND0mTtipSpA7p/5LKFxfbx9lYgHFjsyZ8bxmOTJP+M0X?=
 =?us-ascii?Q?Y4amId6syZ9XT4mmxn/fOO7EWHKLcTLX+GDFdrlp78T3OwtsdsiUnlVPls7j?=
 =?us-ascii?Q?TefiCobJ4UgQBo/XWXF1Dbhv99YgzihFTntV0yRjGkoRD6Hs+Gj3YhhZ5nNK?=
 =?us-ascii?Q?1oEmzvTwdYctIlcXmsRsTzUO2VHEKL4GwKm9xAs4yybRUYs920nIACC4XSJC?=
 =?us-ascii?Q?V+pYPVxzWgoPf2uPlbZJPkY5J0iIAMV0QJOLgq9gFYSSQ6QXcEiMsEz0ArT7?=
 =?us-ascii?Q?J7/P+NaBgZ9EfTNBG4BBjXmU3B1x7K1CKTK6MbNUzWy6Ef2OfiJxTg522fEl?=
 =?us-ascii?Q?pC2PEWANn3Hptg1vr+nqBtniHGf9e6cdmDPOB3qyCmKemg0nZTzazI7sQfZ7?=
 =?us-ascii?Q?CjIO7iUNOfIZmiQQat8xJRUvIHoYg37JsOX41abf8MNUvdfc4us/MTfgcuUp?=
 =?us-ascii?Q?VaH/QQ76AF7Li3TFofhutmFwQmUfnPyccyxezab2BCkuvPOkEPCKh51samDA?=
 =?us-ascii?Q?VhgdJ3kW6rtnbufi1Jd6RybSibaJYmuLezQ343E9QFs1tw+Gw0JmAG2XQkTW?=
 =?us-ascii?Q?PO+stRRtVtzlPANVVNQaFxUWosT7qoT3taHJpPoUCLwr9tqbPm0aX03HHxEA?=
 =?us-ascii?Q?ga3/3LtJSA=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 611ef4eb-3fe4-4779-30ae-08df600373fd
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:13:25.9789
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nbqhPn9TkKnAzcBpu7YV5dnTlyYRcidf8QJxo6KZE1aeLAKc8WupDO3XMt0tCia3h3b+9m4bYFt+UFeEouvV5g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6244

Exercise bus configuration and later driver requests using synthetic
PCI configuration space. Start with a 512-byte MRRS and a 128-byte
MPS below a 256-byte Root Port. Check that performance mode raises
MRRS to 4096 and that other policies preserve the firmware MRRS.

Pass the bus policy explicitly to private helpers so the tests can
exercise all five modes without changing the system-wide policy.
Use the public interfaces for the actual boot policy.

Cover VMD-like domains, switch and Function limits, a conventional
Host Bridge sharing a Root Port slot, SR-IOV, partial hotplug passes
and failed configuration accesses. Isolate the effect of Mixed MPS
with a Root Port configured below its maximum supported payload.
Test the ARI Function 0 setting independently of the requester's
supported payload size. Cover stale and reserved local MPS values,
the smaller driver fallback and contention with a smaller sibling
Function. Combine an unreadable or reserved MPS with a device that
rejects all requests above 128 bytes. Check that a missing PCIe
capability cannot be mistaken for a valid 128-byte setting.

Exercise both rejected and silently ignored MRRS writes through
enumeration and later driver calls. Check that a failure at the
original MPS cap still reaches the driver.

On hosts that forbid MRRS increases, check both a prohibited
increase and an ARI request that succeeds at the requesting
Function's own MPS. Model the BCM5719 chip revision register to
test the A0 workaround, later revisions and recovery after a
failed revision read.

Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 drivers/pci/Kconfig            |   11 +
 drivers/pci/Makefile           |    2 +
 drivers/pci/pci.c              |   22 +-
 drivers/pci/pci.h              |    4 +
 drivers/pci/probe.c            |   17 +-
 drivers/pci/tests/mrrs_kunit.c | 1046 ++++++++++++++++++++++++++++++++
 6 files changed, 1088 insertions(+), 14 deletions(-)
 create mode 100644 drivers/pci/tests/mrrs_kunit.c

diff --git a/drivers/pci/Kconfig b/drivers/pci/Kconfig
index 0c7408509ba2..7108b93d0245 100644
--- a/drivers/pci/Kconfig
+++ b/drivers/pci/Kconfig
@@ -271,6 +271,17 @@ config VGA_ARB_MAX_GPUS
 	  Reserves space in the kernel to maintain resource locking for
 	  multiple GPUS.  The overhead for each GPU is very small.
 
+config PCI_MRRS_KUNIT_TEST
+	bool "KUnit tests for PCIe MRRS limits" if !KUNIT_ALL_TESTS
+	depends on KUNIT=y
+	default KUNIT_ALL_TESTS
+	help
+	  Use the KUnit kernel unit testing framework to check PCIe Maximum
+	  Read Request Size during enumeration and driver requests on
+	  synthetic PCI hierarchies, including performance mode.
+
+	  If unsure, say N.
+
 source "drivers/pci/hotplug/Kconfig"
 source "drivers/pci/controller/Kconfig"
 source "drivers/pci/endpoint/Kconfig"
diff --git a/drivers/pci/Makefile b/drivers/pci/Makefile
index 41ebc3b9a518..59fecaed4fa2 100644
--- a/drivers/pci/Makefile
+++ b/drivers/pci/Makefile
@@ -41,6 +41,8 @@ obj-$(CONFIG_PCI_NPEM)		+= npem.o
 obj-$(CONFIG_PCIE_TPH)		+= tph.o
 obj-$(CONFIG_CARDBUS)		+= setup-cardbus.o
 
+obj-$(CONFIG_PCI_MRRS_KUNIT_TEST) += tests/mrrs_kunit.o
+
 # Endpoint library must be initialized before its users
 obj-$(CONFIG_PCI_ENDPOINT)	+= endpoint/
 
diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index c4deda816216..f35a4b1d179c 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -6232,6 +6232,19 @@ static int pcie_set_readrq_perf(struct pci_dev *dev, int rq)
 	return __pcie_set_readrq(dev, fallback);
 }
 
+int pcie_set_readrq_mode(struct pci_dev *dev, int rq,
+			 enum pcie_bus_config_types mode)
+{
+	if (rq < 128 || rq > 4096 || !is_power_of_2(rq))
+		return -EINVAL;
+
+	/* Performance mode assumes DMA reads target host memory. */
+	if (mode == PCIE_BUS_PERFORMANCE && rq > 128)
+		return pcie_set_readrq_perf(dev, rq);
+
+	return __pcie_set_readrq(dev, rq);
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
@@ -6242,14 +6255,7 @@ static int pcie_set_readrq_perf(struct pci_dev *dev, int rq)
  */
 int pcie_set_readrq(struct pci_dev *dev, int rq)
 {
-	if (rq < 128 || rq > 4096 || !is_power_of_2(rq))
-		return -EINVAL;
-
-	/* Performance mode assumes DMA reads target host memory. */
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE && rq > 128)
-		return pcie_set_readrq_perf(dev, rq);
-
-	return __pcie_set_readrq(dev, rq);
+	return pcie_set_readrq_mode(dev, rq, pcie_bus_config);
 }
 EXPORT_SYMBOL(pcie_set_readrq);
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index 6833ae9fb3b0..420c342d27d2 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -131,6 +131,10 @@ bool pcie_cap_has_rtctl(const struct pci_dev *dev);
 
 int pcie_read_mps(struct pci_dev *dev);
 int pcie_mrrs_limit(struct pci_dev *dev, int rq, bool bus_locked);
+int pcie_set_readrq_mode(struct pci_dev *dev, int rq,
+			 enum pcie_bus_config_types mode);
+void pcie_bus_configure_settings_mode(struct pci_bus *bus,
+				      enum pcie_bus_config_types mode);
 int pcie_program_mrrs(struct pci_dev *dev, int limit);
 
 /* Standard Capability finder */
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index f4499fb9fcee..6a074ac132bd 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -3017,12 +3017,12 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
  * parents then children fashion.  If this changes, then this code will not
  * work as designed.
  */
-void pcie_bus_configure_settings(struct pci_bus *bus)
+void pcie_bus_configure_settings_mode(struct pci_bus *bus,
+				      enum pcie_bus_config_types mode)
 {
 	u8 smpss = 0;
 
-	if (pcie_bus_config == PCIE_BUS_TUNE_OFF ||
-	    pcie_bus_config == PCIE_BUS_DEFAULT)
+	if (mode == PCIE_BUS_TUNE_OFF || mode == PCIE_BUS_DEFAULT)
 		return;
 
 	if (!bus->self)
@@ -3036,17 +3036,17 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 	 * to be aware of the MPS of the destination.  To work around this,
 	 * simply force the MPS of the entire system to the smallest possible.
 	 */
-	if (pcie_bus_config == PCIE_BUS_PEER2PEER)
+	if (mode == PCIE_BUS_PEER2PEER)
 		smpss = 0;
 
-	if (pcie_bus_config == PCIE_BUS_SAFE) {
+	if (mode == PCIE_BUS_SAFE) {
 		smpss = bus->self->pcie_mpss;
 
 		pcie_find_smpss(bus->self, &smpss);
 		pci_walk_bus(bus, pcie_find_smpss, &smpss);
 	}
 
-	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
+	if (mode == PCIE_BUS_PERFORMANCE) {
 		guard(rwsem_read)(&pci_bus_sem);
 		pcie_bus_configure_mps(bus->self, NULL);
 		pci_walk_bus_locked(bus, pcie_bus_configure_mps, NULL);
@@ -3060,6 +3060,11 @@ void pcie_bus_configure_settings(struct pci_bus *bus)
 	pcie_bus_configure_set(bus->self, &smpss);
 	pci_walk_bus(bus, pcie_bus_configure_set, &smpss);
 }
+
+void pcie_bus_configure_settings(struct pci_bus *bus)
+{
+	pcie_bus_configure_settings_mode(bus, pcie_bus_config);
+}
 EXPORT_SYMBOL_GPL(pcie_bus_configure_settings);
 
 /*
diff --git a/drivers/pci/tests/mrrs_kunit.c b/drivers/pci/tests/mrrs_kunit.c
new file mode 100644
index 000000000000..dd6dd82be895
--- /dev/null
+++ b/drivers/pci/tests/mrrs_kunit.c
@@ -0,0 +1,1046 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* Exercise PCIe MRRS configuration through synthetic PCI config space. */
+
+#include <kunit/test.h>
+#include <linux/bitfield.h>
+#include <linux/log2.h>
+
+#include "../pci.h"
+
+struct mrrs_bus {
+	struct pci_bus bus;
+	bool hidden_fn;
+	bool zero_fill;
+};
+
+struct mrrs_dev {
+	struct pci_dev dev;
+	u16 ctl;
+	u32 chip_rev;
+	bool chip_rev_read_error;
+	unsigned int fail_read_after;
+	bool fail_reads;
+	bool ignore_mps;
+	bool reject_mps;
+	bool reject_large_mrrs;
+	u16 ignore_mrrs_above;
+	bool ignore_large_mrrs;
+	u16 last_ignored_mrrs;
+};
+
+static struct mrrs_dev *mrrs_find(struct pci_bus *bus, unsigned int devfn)
+{
+	struct pci_dev *dev;
+
+	list_for_each_entry(dev, &bus->devices, bus_list)
+		if (dev->devfn == devfn)
+			return container_of(dev, struct mrrs_dev, dev);
+
+	return NULL;
+}
+
+static int mrrs_read(struct pci_bus *bus, unsigned int devfn, int where,
+		     int size, u32 *val)
+{
+	struct mrrs_bus *b = container_of(bus, struct mrrs_bus, bus);
+	struct mrrs_dev *d = mrrs_find(bus, devfn);
+
+	if (where == PCI_VENDOR_ID && size == sizeof(u32)) {
+		/* Hidden Functions can still respond to configuration reads. */
+		if (d || (b->hidden_fn && devfn == PCI_DEVFN(0, 2))) {
+			*val = 0x12348086;
+			return PCIBIOS_SUCCESSFUL;
+		}
+		if (b->zero_fill) {
+			*val = 0;
+			return PCIBIOS_SUCCESSFUL;
+		}
+	}
+
+	if (d && where == 0xf4 && size == sizeof(u32)) {
+		if (d->chip_rev_read_error)
+			return PCIBIOS_DEVICE_NOT_FOUND;
+		*val = d->chip_rev;
+		return PCIBIOS_SUCCESSFUL;
+	}
+
+	if (!d || size != sizeof(u16) ||
+	    where != pci_pcie_cap(&d->dev) + PCI_EXP_DEVCTL ||
+	    d->fail_reads || (d->fail_read_after && !--d->fail_read_after))
+		return PCIBIOS_DEVICE_NOT_FOUND;
+
+	*val = d->ctl;
+	return PCIBIOS_SUCCESSFUL;
+}
+
+static int mrrs_write(struct pci_bus *bus, unsigned int devfn, int where,
+		      int size, u32 val)
+{
+	struct mrrs_dev *d = mrrs_find(bus, devfn);
+
+	if (!d || size != sizeof(u16) ||
+	    where != pci_pcie_cap(&d->dev) + PCI_EXP_DEVCTL)
+		return PCIBIOS_DEVICE_NOT_FOUND;
+
+	if (d->reject_large_mrrs && (val & PCI_EXP_DEVCTL_READRQ) &&
+	    ((d->ctl ^ val) & PCI_EXP_DEVCTL_READRQ))
+		return PCIBIOS_SET_FAILED;
+	if (d->ignore_large_mrrs &&
+	    (val & PCI_EXP_DEVCTL_READRQ) > d->ignore_mrrs_above) {
+		d->last_ignored_mrrs = val & PCI_EXP_DEVCTL_READRQ;
+		val = (val & ~PCI_EXP_DEVCTL_READRQ) |
+		      (d->ctl & PCI_EXP_DEVCTL_READRQ);
+	}
+	if (d->reject_mps && ((d->ctl ^ val) & PCI_EXP_DEVCTL_PAYLOAD))
+		return PCIBIOS_SET_FAILED;
+	if (d->ignore_mps)
+		val = (val & ~PCI_EXP_DEVCTL_PAYLOAD) |
+		      (d->ctl & PCI_EXP_DEVCTL_PAYLOAD);
+
+	d->ctl = val;
+	return PCIBIOS_SUCCESSFUL;
+}
+
+static struct pci_ops mrrs_ops = {
+	.read = mrrs_read,
+	.write = mrrs_write,
+};
+
+static struct pci_bus *mrrs_add_bus(struct kunit *test, struct pci_dev *parent)
+{
+	struct mrrs_bus *b;
+
+	b = kunit_kzalloc(test, sizeof(*b), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, b);
+
+	INIT_LIST_HEAD(&b->bus.devices);
+	b->bus.ops = &mrrs_ops;
+	b->bus.self = parent;
+	if (parent) {
+		b->bus.parent = parent->bus;
+		parent->subordinate = &b->bus;
+	}
+
+	return &b->bus;
+}
+
+static struct mrrs_dev *mrrs_add_dev(struct kunit *test, struct pci_bus *bus,
+				     int devfn, int type, int mps, int mpss)
+{
+	struct mrrs_dev *d;
+
+	d = kunit_kzalloc(test, sizeof(*d), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, d);
+
+	list_add_tail(&d->dev.bus_list, &bus->devices);
+	d->dev.bus = bus;
+	d->dev.devfn = devfn;
+	d->dev.error_state = pci_channel_io_normal;
+	d->dev.pcie_cap = 0x40;
+	d->dev.pcie_flags_reg = FIELD_PREP(PCI_EXP_FLAGS_TYPE, type) | 2;
+	d->dev.dev.init_name = "mrrs";
+	d->dev.pcie_mpss = ilog2(mpss) - 7;
+	d->ctl = FIELD_PREP(PCI_EXP_DEVCTL_PAYLOAD, ilog2(mps) - 7);
+	return d;
+}
+
+static struct mrrs_dev *mrrs_add_root(struct kunit *test, int mps)
+{
+	struct pci_host_bridge *host;
+	struct pci_bus *bus;
+
+	host = kunit_kzalloc(test, sizeof(*host), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, host);
+	bus = mrrs_add_bus(test, NULL);
+	host->bus = bus;
+	bus->bridge = &host->dev;
+
+	return mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ROOT_PORT, mps, mps);
+}
+
+static void mrrs_tune_mode(struct pci_bus *bus,
+			   enum pcie_bus_config_types mode)
+{
+	if (mode == pcie_bus_config)
+		pcie_bus_configure_settings(bus);
+	else
+		pcie_bus_configure_settings_mode(bus, mode);
+}
+
+static int mrrs_set_readrq_mode(struct pci_dev *dev, int rq,
+				enum pcie_bus_config_types mode)
+{
+	if (mode == pcie_bus_config)
+		return pcie_set_readrq(dev, rq);
+
+	return pcie_set_readrq_mode(dev, rq, mode);
+}
+
+static void mrrs_tune_perf(struct pci_bus *bus)
+{
+	mrrs_tune_mode(bus, PCIE_BUS_PERFORMANCE);
+}
+
+static int mrrs_set_readrq_perf(struct pci_dev *dev, int rq)
+{
+	return mrrs_set_readrq_mode(dev, rq, PCIE_BUS_PERFORMANCE);
+}
+
+struct mrrs_vmd_case {
+	const char *name;
+	int mps;
+	int mpss;
+	int firmware_mrrs;
+	u16 mrrs_bits;
+};
+
+static const struct mrrs_vmd_case mrrs_vmd_cases[] = {
+	{ "firmware_512", 128, 512, 512, PCI_EXP_DEVCTL_READRQ_512B },
+	{ "small_mpss", 256, 256, 128, PCI_EXP_DEVCTL_READRQ_128B },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_vmd, mrrs_vmd_cases, name);
+
+static void mrrs_vmd_path_check(struct kunit *test,
+				const struct mrrs_vmd_case *c,
+				enum pcie_bus_config_types mode)
+{
+	bool perf = mode == PCIE_BUS_PERFORMANCE;
+	struct mrrs_dev *root = mrrs_add_root(test, 256);
+	struct pci_host_bridge *host = pci_find_host_bridge(root->dev.bus);
+	struct pci_bus *bus = mrrs_add_bus(test, &root->dev);
+	struct mrrs_dev *ep;
+	int mps = c->mps;
+
+	host->dev.parent = kunit_kzalloc(test, sizeof(struct device), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, host->dev.parent);
+	host->dev.parent->bus = &pci_bus_type;
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, c->mps, c->mpss);
+	ep->ctl |= c->mrrs_bits;
+
+	if (perf || mode == PCIE_BUS_SAFE)
+		mps = 256;
+	else if (mode == PCIE_BUS_PEER2PEER)
+		mps = 128;
+
+	mrrs_tune_mode(bus, mode);
+	KUNIT_EXPECT_EQ(test, pcie_get_mps(&ep->dev), mps);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev),
+			perf ? 4096 : c->firmware_mrrs);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_mode(&ep->dev, 2048, mode), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 2048);
+
+	host->mrrs_limit = 1024;
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_mode(&ep->dev, 2048, mode), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), perf ? 1024 : 2048);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_mode(&ep->dev, 128, mode), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 128);
+}
+
+static void mrrs_vmd_path_test(struct kunit *test)
+{
+	const struct mrrs_vmd_case *c = test->param_value;
+	static const enum pcie_bus_config_types modes[] = {
+		PCIE_BUS_DEFAULT,
+		PCIE_BUS_TUNE_OFF,
+		PCIE_BUS_SAFE,
+		PCIE_BUS_PERFORMANCE,
+		PCIE_BUS_PEER2PEER,
+	};
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(modes); i++)
+		mrrs_vmd_path_check(test, c, modes[i]);
+}
+
+enum mrrs_path_type {
+	MRRS_SWITCH,
+	MRRS_SMALL_UPSTREAM,
+	MRRS_SMALL_DOWNSTREAM,
+	MRRS_SMALL_ENDPOINT,
+	MRRS_ROOT_READ_ERROR,
+	MRRS_SWITCH_READ_ERROR,
+	MRRS_NO_ROOT,
+	MRRS_HOST_LIMIT_128,
+	MRRS_HOST_LIMIT_256,
+	MRRS_NO_INCREASE,
+	MRRS_VF,
+};
+
+struct mrrs_path_case {
+	const char *name;
+	enum mrrs_path_type type;
+	int root_mps;
+	int expected;
+};
+
+static const struct mrrs_path_case mrrs_path_cases[] = {
+	{ "switched", MRRS_SWITCH, 256, 4096 },
+	{ "smaller_upstream_receiver", MRRS_SMALL_UPSTREAM, 256, 128 },
+	{ "smaller_downstream_receiver", MRRS_SMALL_DOWNSTREAM, 256, 128 },
+	{ "smaller_endpoint_receiver", MRRS_SMALL_ENDPOINT, 512, 256 },
+	{ "unreadable_root", MRRS_ROOT_READ_ERROR, 256, 128 },
+	{ "unreadable_switch", MRRS_SWITCH_READ_ERROR, 256, 128 },
+	{ "missing_root", MRRS_NO_ROOT, 256, 256 },
+	{ "host_limit_128", MRRS_HOST_LIMIT_128, 256, 128 },
+	{ "host_limit_256", MRRS_HOST_LIMIT_256, 256, 256 },
+	{ "no_increase", MRRS_NO_INCREASE, 256, 256 },
+	{ "virtual_function", MRRS_VF, 256, 512 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_path, mrrs_path_cases, name);
+
+static void mrrs_path_test(struct kunit *test)
+{
+	const struct mrrs_path_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, c->root_mps);
+	struct pci_host_bridge *host = pci_find_host_bridge(port->dev.bus);
+	struct pci_bus *top = mrrs_add_bus(test, &port->dev);
+	struct pci_bus *bus = top;
+	struct mrrs_dev *ep;
+
+	if (c->type == MRRS_SWITCH || c->type == MRRS_SMALL_UPSTREAM ||
+	    c->type == MRRS_SMALL_DOWNSTREAM ||
+	    c->type == MRRS_SWITCH_READ_ERROR) {
+		struct mrrs_dev *up, *down;
+		int up_mps = c->type == MRRS_SMALL_UPSTREAM ? 128 : 256;
+		int down_mps = c->type == MRRS_SMALL_DOWNSTREAM ? 128 : 256;
+
+		up = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_UPSTREAM,
+				  up_mps, up_mps);
+		bus = mrrs_add_bus(test, &up->dev);
+		down = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_DOWNSTREAM,
+				    down_mps, down_mps);
+		down->ignore_mps = c->type == MRRS_SMALL_UPSTREAM;
+		down->fail_reads = c->type == MRRS_SWITCH_READ_ERROR;
+		bus = mrrs_add_bus(test, &down->dev);
+	}
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	ep->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+
+	switch (c->type) {
+	case MRRS_SMALL_UPSTREAM:
+	case MRRS_SMALL_DOWNSTREAM:
+		/* Keep the requester at 256 to isolate the smaller switch port. */
+		ep->ignore_mps = true;
+		break;
+	case MRRS_ROOT_READ_ERROR:
+		port->fail_reads = true;
+		break;
+	case MRRS_NO_ROOT:
+		port->dev.pcie_flags_reg =
+			FIELD_PREP(PCI_EXP_FLAGS_TYPE, PCI_EXP_TYPE_DOWNSTREAM) | 2;
+		break;
+	case MRRS_HOST_LIMIT_128:
+		host->mrrs_limit = 128;
+		break;
+	case MRRS_HOST_LIMIT_256:
+		host->mrrs_limit = 256;
+		break;
+	case MRRS_NO_INCREASE:
+		host->no_inc_mrrs = 1;
+		break;
+	case MRRS_VF:
+		ep->dev.is_virtfn = 1;
+		break;
+	default:
+		break;
+	}
+
+	mrrs_tune_perf(top);
+	if (c->type == MRRS_SMALL_UPSTREAM ||
+	    c->type == MRRS_SMALL_DOWNSTREAM)
+		KUNIT_EXPECT_EQ(test, pcie_get_mps(&ep->dev), 256);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), c->expected);
+
+	if (c->type != MRRS_VF) {
+		u16 initial = PCI_EXP_DEVCTL_READRQ_128B;
+
+		/* Start the driver request from a different MRRS. */
+		if (c->expected == 128 || host->no_inc_mrrs)
+			initial = PCI_EXP_DEVCTL_READRQ_512B;
+		ep->ctl = (ep->ctl & ~PCI_EXP_DEVCTL_READRQ) | initial;
+		KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 4096), 0);
+		KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), c->expected);
+	}
+}
+
+static void mrrs_mixed_mps_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 512);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	mrrs_tune_perf(bus);
+	KUNIT_ASSERT_EQ(test, pcie_get_mps(&port->dev), 512);
+	KUNIT_ASSERT_EQ(test, pcie_get_readrq(&ep->dev), 256);
+
+	/* Lower the configured MPS without changing the supported MPS. */
+	KUNIT_ASSERT_EQ(test, pcie_set_mps(&port->dev, 256), 0);
+	KUNIT_ASSERT_EQ(test, pcie_get_mps(&port->dev), 256);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 4096);
+
+	port->dev.devcap |= PCI_EXP_DEVCAP_MIXED_MPS;
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 256);
+}
+
+enum mrrs_peer_mps_fault {
+	MRRS_PEER_MPS_OK,
+	MRRS_PEER_MPS_IGNORED,
+	MRRS_PEER_MPS_REJECTED,
+	MRRS_PEER_MPS_READ_ERROR,
+};
+
+struct mrrs_peer_mps_case {
+	const char *name;
+	enum mrrs_peer_mps_fault fault;
+	int fabric_mps;
+	int peer_mpss;
+	int peer_mps;
+	int requester_mrrs;
+	int peer_mrrs;
+};
+
+static const struct mrrs_peer_mps_case mrrs_peer_mps_cases[] = {
+	{ "ignored_write", MRRS_PEER_MPS_IGNORED, 128, 256, 256, 4096, 4096 },
+	{ "ignored_write_larger_requester", MRRS_PEER_MPS_IGNORED,
+	  256, 512, 512, 4096, 4096 },
+	{ "rejected_write", MRRS_PEER_MPS_REJECTED, 128, 256, 256, 4096, 4096 },
+	{ "readback_error", MRRS_PEER_MPS_READ_ERROR, 256, 512, 256, 4096, 4096 },
+	{ "accepted_write", MRRS_PEER_MPS_OK, 128, 256, 128, 4096, 4096 },
+	{ "smaller_peer", MRRS_PEER_MPS_OK, 256, 128, 128, 4096, 128 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_peer_mps, mrrs_peer_mps_cases, name);
+
+static void mrrs_peer_mps_test(struct kunit *test)
+{
+	const struct mrrs_peer_mps_case *c = test->param_value;
+	int mps = c->fabric_mps;
+	struct mrrs_dev *root, *up, *down_a, *down_b, *a, *b;
+	struct pci_bus *top, *ports;
+
+	root = mrrs_add_root(test, mps);
+	top = mrrs_add_bus(test, &root->dev);
+	up = mrrs_add_dev(test, top, 0, PCI_EXP_TYPE_UPSTREAM, mps, mps);
+	ports = mrrs_add_bus(test, &up->dev);
+	down_a = mrrs_add_dev(test, ports, 0, PCI_EXP_TYPE_DOWNSTREAM, mps, mps);
+	down_b = mrrs_add_dev(test, ports, PCI_DEVFN(1, 0),
+			      PCI_EXP_TYPE_DOWNSTREAM, mps, mps);
+	a = mrrs_add_dev(test, mrrs_add_bus(test, &down_a->dev), 0,
+			 PCI_EXP_TYPE_ENDPOINT, mps, mps);
+	b = mrrs_add_dev(test, mrrs_add_bus(test, &down_b->dev), 0,
+			 PCI_EXP_TYPE_ENDPOINT, c->peer_mpss, c->peer_mpss);
+	b->ignore_mps = c->fault == MRRS_PEER_MPS_IGNORED;
+	b->reject_mps = c->fault == MRRS_PEER_MPS_REJECTED;
+	/* Fail Device Control readback after the MPS write. */
+	if (c->fault == MRRS_PEER_MPS_READ_ERROR)
+		b->fail_read_after = 2;
+
+	mrrs_tune_perf(top);
+	KUNIT_ASSERT_EQ(test, pcie_get_mps(&b->dev), c->peer_mps);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), c->requester_mrrs);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&b->dev), c->peer_mrrs);
+
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&a->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), c->requester_mrrs);
+}
+
+static void mrrs_partial_subtree_test(struct kunit *test)
+{
+	struct mrrs_dev *root_a, *root_b, *up, *down_a, *down_b, *a, *b, *other;
+	struct pci_bus *host_bus, *ports, *new_bus, *other_bus;
+
+	root_a = mrrs_add_root(test, 256);
+	host_bus = root_a->dev.bus;
+	root_b = mrrs_add_dev(test, host_bus, PCI_DEVFN(1, 0),
+			      PCI_EXP_TYPE_ROOT_PORT, 256, 256);
+	other_bus = mrrs_add_bus(test, &root_b->dev);
+	other = mrrs_add_dev(test, other_bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	up = mrrs_add_dev(test, mrrs_add_bus(test, &root_a->dev), 0,
+			  PCI_EXP_TYPE_UPSTREAM, 256, 256);
+	ports = mrrs_add_bus(test, &up->dev);
+	down_a = mrrs_add_dev(test, ports, 0, PCI_EXP_TYPE_DOWNSTREAM, 256, 256);
+	a = mrrs_add_dev(test, mrrs_add_bus(test, &down_a->dev), 0,
+			 PCI_EXP_TYPE_ENDPOINT, 256, 256);
+
+	mrrs_tune_perf(root_a->dev.subordinate);
+	mrrs_tune_perf(other_bus);
+	KUNIT_ASSERT_EQ(test, pcie_get_readrq(&a->dev), 4096);
+	KUNIT_ASSERT_EQ(test, pcie_get_readrq(&other->dev), 4096);
+
+	down_b = mrrs_add_dev(test, ports, PCI_DEVFN(1, 0),
+			      PCI_EXP_TYPE_DOWNSTREAM, 256, 256);
+	new_bus = mrrs_add_bus(test, &down_b->dev);
+	b = mrrs_add_dev(test, new_bus, 0, PCI_EXP_TYPE_ENDPOINT, 512, 512);
+	b->ignore_mps = true;
+	mrrs_tune_perf(new_bus);
+	KUNIT_ASSERT_EQ(test, pcie_get_mps(&b->dev), 512);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&b->dev), 4096);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), 4096);
+
+	b->ignore_mps = false;
+	mrrs_tune_perf(new_bus);
+	KUNIT_ASSERT_EQ(test, pcie_get_mps(&b->dev), 256);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&b->dev), 4096);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), 4096);
+
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&a->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), 4096);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&other->dev, 128), 0);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&other->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&other->dev), 4096);
+
+	/* Replace the Root Port and its subtree at the same slot. */
+	list_del(&root_a->dev.bus_list);
+	root_a = mrrs_add_dev(test, host_bus, 0, PCI_EXP_TYPE_ROOT_PORT, 256, 256);
+	new_bus = mrrs_add_bus(test, &root_a->dev);
+	a = mrrs_add_dev(test, new_bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	mrrs_tune_perf(new_bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&a->dev), 4096);
+}
+
+struct mrrs_function_case {
+	const char *name;
+	int root_mps;
+	int fn0_mpss;
+	int fn1_mps;
+	int fn1_mpss;
+	int expected;
+	int expected_fn0;
+	bool ari;
+	bool hidden;
+	bool zero_fill;
+	bool unreadable_fn0;
+};
+
+static const struct mrrs_function_case mrrs_function_cases[] = {
+	{ "converging_functions", 256, 256, 256, 256, 4096 },
+	{ "mixed_functions", 256, 128, 256, 256, 128 },
+	{ "absent_functions_read_zero", 256, 256, 256, 256, 4096,
+	  .zero_fill = true },
+	{ "unlisted_function", 256, 256, 256, 256, 128, .hidden = true },
+	{ "unreadable_function_0", 128, 128, 128, 128, 128,
+	  .unreadable_fn0 = true },
+	{ "ari_larger_function_0", 256, 256, 128, 256, 4096, .ari = true },
+	{ "ari_larger_function_0_fallback", 512, 256, 128, 256, 256,
+	  .ari = true },
+	{ "ari_smaller_function_0_fallback", 512, 128, 256, 256, 128,
+	  .ari = true },
+	{ "ari_smaller_function_1_mpss", 256, 256, 128, 128, 128,
+	  .expected_fn0 = 4096, .ari = true },
+	{ "ari_smaller_function_1_mpss_fallback", 512, 256, 128, 128, 128,
+	  .expected_fn0 = 256, .ari = true },
+	{ "ari_unreadable_function_0", 256, 256, 128, 256, 128,
+	  .ari = true, .unreadable_fn0 = true },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_function, mrrs_function_cases, name);
+
+static void mrrs_functions_test(struct kunit *test)
+{
+	const struct mrrs_function_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, c->root_mps);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_bus *b = container_of(bus, struct mrrs_bus, bus);
+	struct mrrs_dev *fn0, *fn1;
+
+	port->dev.ari_enabled = c->ari;
+	b->hidden_fn = c->hidden;
+	b->zero_fill = c->zero_fill;
+
+	/* Walk Function 1 before Function 0 has its MPS set. */
+	fn1 = mrrs_add_dev(test, bus, 1, PCI_EXP_TYPE_ENDPOINT,
+			   c->fn1_mps, c->fn1_mpss);
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 128, c->fn0_mpss);
+	fn0->dev.multifunction = 1;
+	fn1->dev.multifunction = 1;
+	fn0->fail_reads = c->unreadable_fn0;
+	fn1->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), c->expected);
+	if (c->expected_fn0)
+		KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn0->dev), c->expected_fn0);
+
+	if (c->ari)
+		KUNIT_EXPECT_EQ(test, pcie_get_mps(&fn1->dev), c->fn1_mps);
+
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 128), 0);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), c->expected);
+}
+
+struct mrrs_root_port_case {
+	const char *name;
+	int sibling_mpss;
+	bool hidden;
+	int expected;
+};
+
+static const struct mrrs_root_port_case mrrs_root_port_cases[] = {
+	{ "host_bridge_function_0", 0, false, 4096 },
+	{ "larger_root_port_function", 512, false, 256 },
+	{ "unlisted_function", 0, true, 256 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_root_port, mrrs_root_port_cases, name);
+
+static void mrrs_root_port_test(struct kunit *test)
+{
+	const struct mrrs_root_port_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct pci_bus *host_bus = port->dev.bus;
+	struct mrrs_bus *b = container_of(host_bus, struct mrrs_bus, bus);
+	struct mrrs_dev *bridge, *ep;
+
+	/* A conventional Host Bridge occupies Function 0 of the slot. */
+	port->dev.devfn = PCI_DEVFN(0, 1);
+	port->dev.multifunction = 1;
+	bridge = mrrs_add_dev(test, host_bus, PCI_DEVFN(0, 0),
+			      PCI_EXP_TYPE_ENDPOINT, 128, 128);
+	bridge->dev.pcie_cap = 0;
+	bridge->dev.class = PCI_CLASS_BRIDGE_HOST << 8;
+	bridge->dev.multifunction = 1;
+	if (c->sibling_mpss)
+		mrrs_add_dev(test, host_bus, PCI_DEVFN(0, 2),
+			     PCI_EXP_TYPE_ROOT_PORT, 256, c->sibling_mpss);
+	b->hidden_fn = c->hidden;
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), c->expected);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 128), 0);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), c->expected);
+}
+
+#ifdef CONFIG_PCI_IOV
+struct mrrs_pf_case {
+	const char *name;
+	bool multifunction;
+	int other_pf_mps;
+	int expected;
+};
+
+static const struct mrrs_pf_case mrrs_pf_cases[] = {
+	{ "multifunction_pf", true, 0, 4096 },
+	{ "single_function_pf", false, 0, 4096 },
+	{ "smaller_other_pf", true, 256, 256 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_pf, mrrs_pf_cases, name);
+
+static void mrrs_pf_with_vf_test(struct kunit *test)
+{
+	const struct mrrs_pf_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, 512);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *pf, *vf, *owner;
+
+	pf = mrrs_add_dev(test, bus, PCI_DEVFN(0, 0), PCI_EXP_TYPE_ENDPOINT,
+			  512, 512);
+	pf->dev.is_physfn = 1;
+	pf->dev.multifunction = c->multifunction;
+	owner = pf;
+	if (c->other_pf_mps) {
+		owner = mrrs_add_dev(test, bus, PCI_DEVFN(0, 1),
+				     PCI_EXP_TYPE_ENDPOINT, c->other_pf_mps,
+				     c->other_pf_mps);
+		owner->dev.is_physfn = 1;
+		owner->dev.multifunction = 1;
+	}
+	mrrs_tune_perf(bus);
+	KUNIT_ASSERT_EQ(test, pcie_get_readrq(&pf->dev), c->expected);
+
+	/* A same-slot VF has reserved MPS and MRRS fields. */
+	vf = mrrs_add_dev(test, bus, owner->dev.devfn + 1, PCI_EXP_TYPE_ENDPOINT,
+			  128, 128);
+	vf->dev.is_virtfn = 1;
+	vf->dev.physfn = &owner->dev;
+	vf->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&pf->dev), c->expected);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&vf->dev), 512);
+
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&pf->dev, 128), 0);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&pf->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&pf->dev), c->expected);
+}
+#endif
+
+static void mrrs_single_function_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *fn0;
+
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	fn0->dev.multifunction = 1;
+
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn0->dev), 4096);
+}
+
+static void mrrs_lock_contention_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *fn0, *fn1;
+	int ret;
+
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	fn1 = mrrs_add_dev(test, bus, 1, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	fn0->dev.multifunction = 1;
+	fn1->dev.multifunction = 1;
+	fn1->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+
+	down_write(&pci_bus_sem);
+	ret = mrrs_set_readrq_perf(&fn1->dev, 4096);
+	up_write(&pci_bus_sem);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 4096);
+
+	/* The unverified sibling may require a smaller MPS. */
+	fn0->dev.pcie_mpss = ilog2(128) - 7;
+	fn0->ctl = PCI_EXP_DEVCTL_PAYLOAD_128B;
+	fn1->ctl = PCI_EXP_DEVCTL_PAYLOAD_256B | PCI_EXP_DEVCTL_READRQ_512B;
+	down_write(&pci_bus_sem);
+	ret = mrrs_set_readrq_perf(&fn1->dev, 4096);
+	up_write(&pci_bus_sem);
+	KUNIT_ASSERT_EQ(test, ret, 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+}
+
+static void mrrs_ari_ignored_mps_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *fn0, *fn1;
+
+	port->dev.ari_enabled = 1;
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 128, 256);
+	fn0->dev.multifunction = 1;
+	fn1 = mrrs_add_dev(test, bus, 1, PCI_EXP_TYPE_ENDPOINT, 128, 256);
+	fn1->dev.multifunction = 1;
+
+	/* Device Control MPS is ignored on ARI Function 1. */
+	fn1->ctl = FIELD_PREP(PCI_EXP_DEVCTL_PAYLOAD, 6) |
+		   PCI_EXP_DEVCTL_READRQ_512B;
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 4096);
+
+	/* Try verified wider requests despite the reserved local encoding. */
+	fn1->ctl = FIELD_PREP(PCI_EXP_DEVCTL_PAYLOAD, 6) |
+		   PCI_EXP_DEVCTL_READRQ_128B;
+	fn1->ignore_large_mrrs = true;
+	fn1->ignore_mrrs_above = PCI_EXP_DEVCTL_READRQ_1024B;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 1024);
+
+	/* A failed local MPS read also leaves Function 0 as the bound. */
+	fn1->ctl = PCI_EXP_DEVCTL_PAYLOAD_128B | PCI_EXP_DEVCTL_READRQ_128B;
+	fn1->fail_read_after = 1;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 1024);
+
+	/* A stale larger local MPS is outside the effective MPS. */
+	fn1->dev.pcie_mpss = ilog2(512) - 7;
+	fn1->ctl = PCI_EXP_DEVCTL_PAYLOAD_512B | PCI_EXP_DEVCTL_READRQ_128B;
+	fn1->ignore_mrrs_above = PCI_EXP_DEVCTL_READRQ_256B;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 256);
+}
+
+static void mrrs_ari_driver_fallback_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *fn0, *fn1;
+
+	port->dev.ari_enabled = 1;
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	fn0->dev.multifunction = 1;
+	fn1 = mrrs_add_dev(test, bus, 1, PCI_EXP_TYPE_ENDPOINT, 128, 256);
+	fn1->reject_large_mrrs = true;
+
+	/* Preserve a successful driver request at the smaller local MPS. */
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+
+	/* A request already bounded by the effective MPS can still fail. */
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 256), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+
+	pci_find_host_bridge(bus)->mrrs_limit = 256;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+
+	/* Preserve the 128-byte fallback without a valid local MPS. */
+	pci_find_host_bridge(bus)->mrrs_limit = 0;
+	fn1->fail_read_after = 1;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+
+	fn1->ctl = FIELD_PREP(PCI_EXP_DEVCTL_PAYLOAD, 6) |
+		   PCI_EXP_DEVCTL_READRQ_128B;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+}
+
+static void mrrs_non_pcie_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *dev;
+
+	dev = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 128, 128);
+	dev->dev.pcie_cap = 0;
+	KUNIT_EXPECT_EQ(test, pcie_read_mps(&dev->dev), 0);
+	KUNIT_EXPECT_EQ(test, pcie_program_mrrs(&dev->dev, 128), -EINVAL);
+}
+
+static void mrrs_initial_read_error_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	ep->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+	ep->fail_read_after = 1;
+
+	KUNIT_EXPECT_EQ(test, pcie_program_mrrs(&ep->dev, 128), 0);
+	KUNIT_EXPECT_EQ(test, ep->fail_read_after, 0U);
+	KUNIT_EXPECT_EQ(test, ep->ctl & PCI_EXP_DEVCTL_READRQ,
+			PCI_EXP_DEVCTL_READRQ_128B);
+}
+
+static void mrrs_driver_no_increase_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 512);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	pci_find_host_bridge(bus)->no_inc_mrrs = 1;
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 512, 512);
+	ep->ctl |= PCI_EXP_DEVCTL_READRQ_256B;
+	KUNIT_EXPECT_EQ(test, pcie_set_readrq(&ep->dev, 512), -EINVAL);
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 512), -EINVAL);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 256);
+}
+
+static void mrrs_driver_ari_no_increase_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *fn0, *fn1;
+
+	pci_find_host_bridge(bus)->no_inc_mrrs = 1;
+	port->dev.ari_enabled = 1;
+	fn0 = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	fn0->dev.multifunction = 1;
+	fn1 = mrrs_add_dev(test, bus, 1, PCI_EXP_TYPE_ENDPOINT, 128, 256);
+
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+
+	fn1->ctl = FIELD_PREP(PCI_EXP_DEVCTL_PAYLOAD, 6) |
+		   PCI_EXP_DEVCTL_READRQ_128B;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&fn1->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&fn1->dev), 128);
+}
+
+struct mrrs_bcm5719_case {
+	const char *name;
+	u32 chip_rev;
+	bool read_error;
+	int tuned_limit;
+	int driver_limit;
+};
+
+static const struct mrrs_bcm5719_case mrrs_bcm5719_cases[] = {
+	{ "a0", 0x05719000, false, 2048, 2048 },
+	{ "later_revision", 0x05719001, false, 4096, 4096 },
+	{ "read_failed", 0x05719001, true, 2048, 2048 },
+	{ "read_recovered", 0x05719001, true, 2048, 4096 },
+	{ "all_ones", (u32)PCI_ERROR_RESPONSE, false, 2048, 2048 },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_bcm5719, mrrs_bcm5719_cases, name);
+
+static void mrrs_bcm5719_test(struct kunit *test)
+{
+	const struct mrrs_bcm5719_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	if (!IS_ENABLED(CONFIG_PCI_QUIRKS))
+		kunit_skip(test, "Requires PCI quirks");
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	ep->dev.vendor = PCI_VENDOR_ID_BROADCOM;
+	ep->dev.device = PCI_DEVICE_ID_TIGON3_5719;
+	ep->chip_rev = c->chip_rev;
+	ep->chip_rev_read_error = c->read_error;
+	ep->ctl |= PCI_EXP_DEVCTL_READRQ_4096B;
+
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev),
+			c->tuned_limit);
+
+	if (c->driver_limit > c->tuned_limit)
+		ep->chip_rev_read_error = false;
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 128), 0);
+	KUNIT_ASSERT_EQ(test, mrrs_set_readrq_perf(&ep->dev, 4096), 0);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev),
+			c->driver_limit);
+}
+
+static void mrrs_failed_sample_test(struct kunit *test)
+{
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 128, 256);
+	ep->ctl |= PCI_EXP_DEVCTL_READRQ_512B;
+	/* Fail the MPS sample used to calculate the MRRS path limit. */
+	ep->fail_read_after = 3;
+	mrrs_tune_perf(bus);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), 128);
+}
+
+struct mrrs_retry_case {
+	const char *name;
+	u16 initial;
+	int host_limit;
+	bool reject;
+	u16 ignore_above;
+	u16 expected_ignored;
+	u16 expected;
+};
+
+static const struct mrrs_retry_case mrrs_retry_cases[] = {
+	{
+		.name = "rejected_write",
+		.initial = PCI_EXP_DEVCTL_READRQ_512B,
+		.host_limit = 256,
+		.reject = true,
+		.expected = PCI_EXP_DEVCTL_READRQ_128B,
+	},
+	{
+		.name = "silently_ignored_write",
+		.initial = PCI_EXP_DEVCTL_READRQ_128B,
+		.ignore_above = PCI_EXP_DEVCTL_READRQ_1024B,
+		.expected = PCI_EXP_DEVCTL_READRQ_1024B,
+	},
+	{
+		.name = "silently_ignored_host_capped_write",
+		.initial = PCI_EXP_DEVCTL_READRQ_1024B,
+		.host_limit = 256,
+		.ignore_above = PCI_EXP_DEVCTL_READRQ_128B,
+		.expected_ignored = PCI_EXP_DEVCTL_READRQ_256B,
+		.expected = PCI_EXP_DEVCTL_READRQ_128B,
+	},
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_retry, mrrs_retry_cases, name);
+
+static void mrrs_retry_test(struct kunit *test)
+{
+	const struct mrrs_retry_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	ep->ctl |= c->initial;
+	pci_find_host_bridge(bus)->mrrs_limit = c->host_limit;
+	ep->reject_large_mrrs = c->reject;
+	ep->ignore_large_mrrs = !c->reject;
+	ep->ignore_mrrs_above = c->ignore_above;
+
+	mrrs_tune_perf(bus);
+	if (c->expected_ignored)
+		KUNIT_EXPECT_EQ(test, ep->last_ignored_mrrs, c->expected_ignored);
+	KUNIT_EXPECT_EQ(test, ep->ctl & PCI_EXP_DEVCTL_READRQ, c->expected);
+}
+
+struct mrrs_driver_retry_case {
+	const char *name;
+	u16 initial;
+	int request;
+	int expected;
+	int error;
+	bool ignored;
+};
+
+static const struct mrrs_driver_retry_case mrrs_driver_retry_cases[] = {
+	{ "ignored_widened_request", PCI_EXP_DEVCTL_READRQ_128B,
+	  2048, 1024, 0, true },
+	{ "rejected_widened_request", PCI_EXP_DEVCTL_READRQ_256B,
+	  4096, 256, 0 },
+	{ "rejected_request_at_legacy_mps", PCI_EXP_DEVCTL_READRQ_128B,
+	  4096, 128, -EIO },
+	{ "rejected_unwidened_request", PCI_EXP_DEVCTL_READRQ_128B,
+	  256, 128, -EIO },
+};
+
+KUNIT_ARRAY_PARAM_DESC(mrrs_driver_retry, mrrs_driver_retry_cases, name);
+
+static void mrrs_driver_retry_test(struct kunit *test)
+{
+	const struct mrrs_driver_retry_case *c = test->param_value;
+	struct mrrs_dev *port = mrrs_add_root(test, 256);
+	struct pci_bus *bus = mrrs_add_bus(test, &port->dev);
+	struct mrrs_dev *ep;
+
+	ep = mrrs_add_dev(test, bus, 0, PCI_EXP_TYPE_ENDPOINT, 256, 256);
+	ep->ctl |= c->initial;
+	ep->reject_large_mrrs = !c->ignored;
+	ep->ignore_large_mrrs = c->ignored;
+	ep->ignore_mrrs_above = PCI_EXP_DEVCTL_READRQ_1024B;
+	KUNIT_EXPECT_EQ(test, mrrs_set_readrq_perf(&ep->dev, c->request), c->error);
+	KUNIT_EXPECT_EQ(test, pcie_get_readrq(&ep->dev), c->expected);
+}
+
+static struct kunit_case pci_mrrs_test_cases[] = {
+	KUNIT_CASE_PARAM(mrrs_vmd_path_test, mrrs_vmd_gen_params),
+	KUNIT_CASE_PARAM(mrrs_path_test, mrrs_path_gen_params),
+	KUNIT_CASE(mrrs_mixed_mps_test),
+	KUNIT_CASE_PARAM(mrrs_peer_mps_test, mrrs_peer_mps_gen_params),
+	KUNIT_CASE(mrrs_partial_subtree_test),
+	KUNIT_CASE_PARAM(mrrs_functions_test, mrrs_function_gen_params),
+	KUNIT_CASE_PARAM(mrrs_root_port_test, mrrs_root_port_gen_params),
+#ifdef CONFIG_PCI_IOV
+	KUNIT_CASE_PARAM(mrrs_pf_with_vf_test, mrrs_pf_gen_params),
+#endif
+	KUNIT_CASE(mrrs_single_function_test),
+	KUNIT_CASE(mrrs_lock_contention_test),
+	KUNIT_CASE(mrrs_ari_ignored_mps_test),
+	KUNIT_CASE(mrrs_ari_driver_fallback_test),
+	KUNIT_CASE(mrrs_non_pcie_test),
+	KUNIT_CASE(mrrs_initial_read_error_test),
+	KUNIT_CASE(mrrs_driver_no_increase_test),
+	KUNIT_CASE(mrrs_driver_ari_no_increase_test),
+	KUNIT_CASE_PARAM(mrrs_driver_retry_test, mrrs_driver_retry_gen_params),
+	KUNIT_CASE_PARAM(mrrs_bcm5719_test, mrrs_bcm5719_gen_params),
+	KUNIT_CASE(mrrs_failed_sample_test),
+	KUNIT_CASE_PARAM(mrrs_retry_test, mrrs_retry_gen_params),
+	{}
+};
+
+static struct kunit_suite pci_mrrs_suite = {
+	.name = "pci_mrrs",
+	.test_cases = pci_mrrs_test_cases,
+};
+
+kunit_test_suite(pci_mrrs_suite);
-- 
2.54.0 (Apple Git-157)

