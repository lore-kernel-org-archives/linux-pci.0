Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797927198;
	b=eTi5E6+zzsnFpVnr1gpI0NpLa9waHs7kv7LO7BtIkjjpG9W80AueZEcC3Z033rLkM37V
	 RbZ73p21M3J1rBpMA2lGEq3lw3rS+2RpYJjp8KkK0Me2XpbV221WOzjdu+5jJFa1j1xQZ
	 efHr+IHbx+Ngo8PKjB4VyYe4JRsqklncI0C84lOpLBrkVc3hdC1IbQ3yi6BmfL0/j4am8
	 e8AbyRuqDGIUNsRF6g9RO0IafIveWl2EfipTy0SRG7hR6GCrR7MR9aEL50aTJhi5H6Jnm
	 gAKu4GAb75ri8EAUWPqgeF67b/9zWyKrOb3hlj0BG+ZEkzn/Zrt1aHvGjYa0OCs8ulA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797927198;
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
	bh=Mf2QZhbcHzxxP8mR2aAXt2nURpkm3pN54dlZedaKruw=;
	b=qTs2YMItWz8tuGJMdAaiIhctDvD0EvCfK0648WEkiqnTqFYC80LvnoB5h1TQw1UbI8B/
	 xmX8/PcniQz5ZWo9+ump0vaOaKPD3iJe+EZU1aRUiw6Ob6IuYGHHFSN8KpXQlzaSnXkUh
	 ynuZ9Qxmz10oNgoFhGrxzJSDRpa5V6li/VvEiFc2TlUkW1A6+Lhhl3AbUmellCQBJfW6h
	 RAwSa3y/IUIi+S2VGmfaj4QbNiB7qyFpX/ntH8gjIdCje5sDAjjtZ7FR9zsFKSIXhHzw4
	 TxYQb9zajWqSCrDamLSdilLHco3hTWQnnYv0VOwxpl+BeUkS1yCuK6OPmgO2V0cnGLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=szdouYHw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.69
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010069.outbound.protection.outlook.com [52.101.61.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51EA606A338;
	Tue, 22 Dec 2026 08:13:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51EA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=szdouYHw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vthr4pOlmSsyqbknuZKdnFL35YLSlOhqZEjqLk2FdDVvpA4LSZugZv5Tqn1ejp/ICFae4falNlU5GirKXDVrq/JdfIXTHxZN3XxAhcPx/S5/krVM2J5YN/b4iS1e3bDMHqSwvN0pBKyAl9ymrICAR750fpzCONPbw3k9kdynBXg6F2yVpDPgneai8C70/ExIZZW8wo4RA7MT4t8qpDKNtI4rx2cOJiRgJKVUpwZPlD64dlgvqm69ApLy7jR5okFz+WbtTKWOVi4+/+9R1a1FxhsL3wSOoEqEVImtgYU/tKLkSD+ZRB8nTOv/EBnHpU0VOalBnlhB6NVmDzg0NFAI0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mf2QZhbcHzxxP8mR2aAXt2nURpkm3pN54dlZedaKruw=;
 b=ea7JFfxxC9Y5dHwNtEj2LyXLr2yiXFAithtX4heKVUppmrmMWH2DwPlTJwgRlnq6KUP4mRtDh4tmMddRfodeg/uqGD3qcSmh3tzNU0tdimfudm3Mk9Ty4EEBR/0WwVO65NjypzylzJhwN0ZSaJnYfpeD/kxmdkqSjmhKXbk36XmT4LjSTRbkQshHIVJ1v7BlhBpn383cxDS/NEAA8eX4wlHYgmpZ0F9XhndAxJ7FEc/mQJQ7Esu5W8UoW2Mm/AW07IeMUaouuHrEhG65LXJVL/Hkd8ABpCdHaItw43wPmSOdO0Jd8C9Vmjbn5zMjufwMN9rviLi1DxwLFDExPWRoQw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mf2QZhbcHzxxP8mR2aAXt2nURpkm3pN54dlZedaKruw=;
 b=szdouYHw62xCBX91ZDAfJ03qQYpaVpCfrw6EJ26vGnGmSazP91BftRBVmos6awLfZyymA3J1ORDUW5cx0aS44TWeAhmQY8hnxJF6w2fH0bbt2JBO8apI8MiNzJ7NYkOm3WV60pakw8PKAeRbV6laP1PO8K4THAnFe3huRF36zL3Rjtc3ngp7c9QF7fn2uCVHxmRsjOEW6JlITJKwOTvgFFyGiTY7+YAauX3JA4+KvaJ0wbUnfvnYb75uQfo+AzpEh1BZqLdBcjBJ1NcITChl4Q4Tce7Tf5OEnDKAZxDiNYb8n9PT4GwVbhzVI0EehjXQohiwEDk8sHn1MTWAO9Uz1w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 (2603:10b6:610:302::6) by SJ1PR12MB6244.namprd12.prod.outlook.com
 (2603:10b6:a03:455::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 08:13:13 +0000
Received: from CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17]) by CHAPR12MB999224.namprd12.prod.outlook.com
 ([fe80::e6c2:bda3:91c7:9d17%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:13:13 +0000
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
	Kai-Heng Feng <kaihengf@nvidia.com>,
	stable+noautosel@kernel.org
Subject: [PATCH v2 2/4] PCI: Verify MRRS programming and retry smaller values
Date: Tue, 22 Dec 2026 16:12:52 +0800
Message-ID: <20261222081254.35582-2-kaihengf@nvidia.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222081254.35582-1-kaihengf@nvidia.com>
References: <20261222081254.35582-1-kaihengf@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0024.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::13) To CHAPR12MB999224.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: cd08af4e-6917-4ba2-8696-08df60036c85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|7416014|376014|1800799024|366016|22082099003|18002099003|921020|261028144727099003|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261022075727099003|261102130727099003|261026121527099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	xj/MFiq78irZ/gKSo53qOTCOdPp3XIQzpCWK5cBjeIJyMua7a6uMP1PXCmezcp5KdeJNRbkuAHXxZJ76gkOjvW9v86VlWpSxiO2a+k/bwNWLabdhF1LiSOQe5Jg+uneZWJURWS1Uiv/35H+NEyhIO5iSk0b3NiGRMbR4KJV4VhqXD9ZFRmGimt0IfWmWIolPKUGE4R6lJvt5oIRI8oORwJeCy35cBivE633Y0xdN2sJKLkBU/ykfJo0fyOvDoObtyKX5zUKMtkRMUOzi1AXdQrH+ZbhkndHNzvGLV/s0tEpIdlMdb+pgmdLKIU7nyfvRFenoyJr1INAPgQc4j15JRXp8S/Vcvoj/4/Dn2LNTJjsP9CFS2FmbLA7kllir2raEqsOK7DTR8nD89iXvPwsoqnf++75n7ybzDUPmtFc/maz9I7rXYsVX6eytZV9H0PskLrYNUUKwgKN9wv1yuNINNkLJKvulWZ2lL8avYePg/TdUsW3Yniu8wYHHvph58mpql3dLsVhcWE+KQCyeUdFsJ9JkCdnH4lINS4/8KgqndWaGdpYCiZrvhB3h2FGqKRuf87xfsY/uyhhW07nFxZa7EMACAyRLQaXEYZJUIc1gPIx5OieD0/M+6wmfFwFU1JyOOeacTC9gr8O+25FJCmVSZngx752elCiDxv2FDNsHYIZff1EpT9/JmIRsC2jnFQTPZafznIJacnq7hE4kxs6JNw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999224.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(7416014)(376014)(1800799024)(366016)(22082099003)(18002099003)(921020)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102130727099003)(261026121527099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?oeG8DAMDRZW52pySeaKpp6HlwTo2HHqzYrRWJ/sh0CwZHfJZ0cH0B308p6VS?=
 =?us-ascii?Q?qDQncXODV0v1jcmnv92G1CLstmxCQcPRTFwHSwVJpff+RlaxO9BtrU3mANxp?=
 =?us-ascii?Q?BBB30mOKFWGk2S/6jCAG/IyBaQb4iNtc1HMxpQHIxbjsFpNVm3o2ZMKm/t+U?=
 =?us-ascii?Q?zwKa9wm4mzgZ5b3xVhYLnJo9ZwoemD235P1jLA8F8KqePPZcKq0BzfznQnH1?=
 =?us-ascii?Q?hBcvOqD/3Q9oJeMKbWWWWtnTxJ6ftuwQizW9YQ9RlxuTTbGAA+OJ3eHGPEli?=
 =?us-ascii?Q?tip5O7gUNRNzmArEh4Df4XWhR8iwzyjrJDcmIJQ1zs38Ton6/4f4x4A+o3Ih?=
 =?us-ascii?Q?gW/dXj530Mx9lgyZtxj9rG6XFWhrxWj1hXGnKlMS9mc7M1BLOYxaQY5tLQFt?=
 =?us-ascii?Q?UsR35rpeYH6zPEpI4Bi3GczFsoesuurKng3V9pKPa5QvJshZpPKKxHr3zsPe?=
 =?us-ascii?Q?rzbn3qZhfCyONZSekcaWi7duxp1g2BzTe97hp+4ZMKXp+lVWeF7D9j6tvyBW?=
 =?us-ascii?Q?wrRTWwkpmH7Z4LbQe/9WShKCzVzQr4aI6KeWurRN10Kd9y6wiRr0npadR/yo?=
 =?us-ascii?Q?vvpM368rbD1QJn2qObwgd0/uvVn0c1HH8ro2NdMKLE5TVy9L/Tixtzs9Zsb7?=
 =?us-ascii?Q?M6WQdj3NEzCgWyhy3RNn+OUaqkCqax8PHKJZxlSPDmieDGC8v0zmDR6Yx1Ge?=
 =?us-ascii?Q?tKNyrXU3MteDvO8qQxF85FePZ/okpg6ZmWF5lqyYlSMBgxR9pOXM7Cn46zEu?=
 =?us-ascii?Q?hM9xjk7f4MkejHpXf3uqpwcbgQpoZ/8O2voSYlvuFBmMkpEGAeqDrzVW7+Ly?=
 =?us-ascii?Q?A7foequXurP/s3ZCxCFkdNnxTnuA2foiXGGssEiFkQN95hJ1287siLUhqhJ8?=
 =?us-ascii?Q?lVOUMaEEdLhEqsg+nwrWpW0reSdTBve507AbTwgTM2amBZNx02uIFWFifY/A?=
 =?us-ascii?Q?7X1g7qIlWoxZBftRpPPHo5o/lJZMIN6Z3rX8awJjc+vVhg1CdwJ89SeR1pFd?=
 =?us-ascii?Q?Y+IMkOO8Hleue6cL6bp4yX0k/osXSwiN5RqxQkFx1fVbaPQuXCCpiukfM+bT?=
 =?us-ascii?Q?Qgo+afafP7ssjFXJMk5K6aEEjr9CrAx7eodSRdHf09VMHjX9oHf2eR2d8qxg?=
 =?us-ascii?Q?+5y0tqIQGnssYwodpPj6MOBBfXEeCvmlsx6IOPq6bSajE/7OvojrWZpag/Vy?=
 =?us-ascii?Q?ryJ4dIdT4U5ayjfkUjRceWz+tvMvV2NXhuTkyYUIDMjHN5tWmaqwPK235W88?=
 =?us-ascii?Q?yVl+54KWXgTa5wEbr4U8vRqnNosILF9Ns60oUrfZQvTZr+Do+mwEkR4T1Cfa?=
 =?us-ascii?Q?1etySviMOfBKrAL4VMENvHGXbAMUkd3qjReWrh9bem8M6Wox8ZW/cVBIfJ5c?=
 =?us-ascii?Q?XtIx3wTl3f0tlnPwGUXeOBiJ4hgJAW9kObw4+bL/G3fjG5yRK8Mkz/1exguR?=
 =?us-ascii?Q?S4DSc68L4PDe/tK082jmD6rks+iMY9PF3STTl9W9gGH7NuEjsHF/vBHCGumL?=
 =?us-ascii?Q?VW5yINR4CKDdYY/9cG8fEB6XiUosw58VQo0Z8+/nSyOSONxDih5sIpf2aKYB?=
 =?us-ascii?Q?E8vrEqDRA2JPlhL+MZNcA65j7qU49AO1vI7nbXUMh8Rj+ytH0Xb/opxSEKTa?=
 =?us-ascii?Q?npcgF5XVTh9zq6OAoSksu73N1LEvOM1jm41CW3xqCl80u2QlGyRFvIlik+Av?=
 =?us-ascii?Q?3uHHrstYPgSKZ5gb+X6fD0MlEjVEBe/mEQNQWnT+CxmytYSfgFajzQgA6Z33?=
 =?us-ascii?Q?pVZXrCxe+Q=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cd08af4e-6917-4ba2-8696-08df60036c85
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999224.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:13:13.4438
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q5+UYbX05+8gycuBslWLomP8BA4GbXn3XkvdQFLiNsZtFi3OTlb96ney3peOWGmiMp0DhA+pCBihkKf3C/PDUA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ1PR12MB6244

pcie_write_mrrs() stops as soon as a configuration write returns
success. A device can silently ignore that write, leaving the old
MRRS in effect. In particular, the previous value can still exceed
the limit selected during enumeration. In a synthetic test a device
starting at 1024 bytes ignored a write of 256 bytes but accepted
128. The old loop left MRRS at 1024.

Read back Device Control and retry smaller MRRS settings when a
write fails or the result cannot be verified. Reject reserved
encodings and report an error if no safe setting can be verified.
Keep the existing MPS ceiling, hardware limits and restrictions on
hosts that prohibit increases.

Check for PCIe before decoding either size. For a conventional PCI
device the capability accessor can return success with a zero value,
which would otherwise look like a valid 128-byte setting.

Skip VFs during performance tuning. Their MPS and MRRS fields are
reserved. Retrying ignored writes to these fields can generate
spurious errors.

Separate the low-level Device Control write from driver policy so
enumeration can try each already bounded value directly. Preserve
the error returned to a driver requesting a prohibited increase.

Fixes: 62f392ea5b5f ("PCI: enable MPS "performance" setting to properly handle bridge MPS")
Cc: <stable+noautosel@kernel.org> # Retries require the preceding hardware caps
Signed-off-by: Kai-Heng Feng <kaihengf@nvidia.com>
---
 drivers/pci/pci.c   | 123 +++++++++++++++++++++++++++++++++-----------
 drivers/pci/pci.h   |   2 +
 drivers/pci/probe.c |  41 ++++-----------
 3 files changed, 106 insertions(+), 60 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index b5f42727ed0f..1f02fc1000dc 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5936,53 +5936,116 @@ int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq)
 	return pci_quirk_mrrs_limit(dev, rq);
 }
 
+/* The caller has validated the value and applied any topology limit. */
+static int __pcie_set_readrq(struct pci_dev *dev, int rq)
+{
+	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
+	u16 v = FIELD_PREP(PCI_EXP_DEVCTL_READRQ, ilog2(rq) - 7);
+	int ret;
+
+	if (bridge->no_inc_mrrs) {
+		int max_mrrs = pcie_get_readrq(dev);
+
+		if (rq > max_mrrs) {
+			pci_info(dev, "can't set Max_Read_Request_Size to %d; max is %d\n",
+				 rq, max_mrrs);
+			return -EINVAL;
+		}
+	}
+
+	ret = pcie_capability_clear_and_set_word(dev, PCI_EXP_DEVCTL,
+						 PCI_EXP_DEVCTL_READRQ, v);
+
+	return pcibios_err_to_errno(ret);
+}
+
+static int pcie_supported_mps(const struct pci_dev *dev)
+{
+	return dev->pcie_mpss <= 5 ? 128 << dev->pcie_mpss : 0;
+}
+
+/* Return zero if no valid configured MPS can be read. */
+int pcie_read_mps(struct pci_dev *dev)
+{
+	u16 ctl;
+	int mps;
+
+	if (!pci_is_pcie(dev) ||
+	    pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl))
+		return 0;
+
+	mps = 128 << FIELD_GET(PCI_EXP_DEVCTL_PAYLOAD, ctl);
+	return mps <= pcie_supported_mps(dev) ? mps : 0;
+}
+
+/* An unsuccessful read or a reserved encoding supplies no current limit. */
+static int pcie_read_mrrs(struct pci_dev *dev)
+{
+	u16 ctl;
+	int ret, mrrs;
+
+	if (!pci_is_pcie(dev))
+		return -EINVAL;
+
+	ret = pcie_capability_read_word(dev, PCI_EXP_DEVCTL, &ctl);
+	if (ret)
+		return pcibios_err_to_errno(ret);
+
+	mrrs = 128 << FIELD_GET(PCI_EXP_DEVCTL_READRQ, ctl);
+	return mrrs <= 4096 ? mrrs : -EIO;
+}
+
+/* Try the largest setting first and verify that the result is safe. */
+int pcie_program_mrrs(struct pci_dev *dev, int limit)
+{
+	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	int mrrs, ret = -EIO;
+
+	if (host->no_inc_mrrs)
+		limit = min(limit, max(128, pcie_read_mrrs(dev)));
+
+	for (mrrs = limit; mrrs >= 128; mrrs /= 2) {
+		int readback = pcie_read_mrrs(dev);
+
+		if (readback >= mrrs && readback <= limit)
+			return 0;
+
+		ret = __pcie_set_readrq(dev, mrrs);
+		if (ret)
+			continue;
+
+		ret = pcie_read_mrrs(dev);
+		if (ret >= mrrs && ret <= limit)
+			return 0;
+		if (ret >= 0)
+			ret = -EIO;
+	}
+
+	return ret;
+}
+
 /**
  * pcie_set_readrq - set PCI Express maximum memory read request
  * @dev: PCI device to query
  * @rq: maximum memory read count in bytes
  *    valid values are 128, 256, 512, 1024, 2048, 4096
  *
- * If possible sets maximum memory read request in bytes
+ * If possible sets maximum memory read request in bytes.
  */
 int pcie_set_readrq(struct pci_dev *dev, int rq)
 {
-	u16 v;
-	int ret;
-	unsigned int firstbit;
-	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
+	int mps;
 
 	if (rq < 128 || rq > 4096 || !is_power_of_2(rq))
 		return -EINVAL;
 
-	/*
-	 * If using the "performance" PCIe config, we clamp the read rq
-	 * size to the max packet size to keep the host bridge from
-	 * generating requests larger than we can cope with.
-	 */
+	/* Retain the MPS cap for performance mode. */
 	if (pcie_bus_config == PCIE_BUS_PERFORMANCE) {
-		int mps = pcie_get_mps(dev);
-
+		mps = pcie_get_mps(dev);
 		rq = pcie_mrrs_hw_limit(dev, min(rq, mps));
 	}
 
-	firstbit = ffs(rq);
-	if (firstbit < 8)
-		return -EINVAL;
-	v = FIELD_PREP(PCI_EXP_DEVCTL_READRQ, firstbit - 8);
-
-	if (bridge->no_inc_mrrs) {
-		int max_mrrs = pcie_get_readrq(dev);
-
-		if (rq > max_mrrs) {
-			pci_info(dev, "can't set Max_Read_Request_Size to %d; max is %d\n", rq, max_mrrs);
-			return -EINVAL;
-		}
-	}
-
-	ret = pcie_capability_clear_and_set_word(dev, PCI_EXP_DEVCTL,
-						  PCI_EXP_DEVCTL_READRQ, v);
-
-	return pcibios_err_to_errno(ret);
+	return __pcie_set_readrq(dev, rq);
 }
 EXPORT_SYMBOL(pcie_set_readrq);
 
diff --git a/drivers/pci/pci.h b/drivers/pci/pci.h
index f4761942d3ff..68d7292d51ea 100644
--- a/drivers/pci/pci.h
+++ b/drivers/pci/pci.h
@@ -129,7 +129,9 @@ bool pcie_cap_has_lnkctl(const struct pci_dev *dev);
 bool pcie_cap_has_lnkctl2(const struct pci_dev *dev);
 bool pcie_cap_has_rtctl(const struct pci_dev *dev);
 
+int pcie_read_mps(struct pci_dev *dev);
 int pcie_mrrs_hw_limit(struct pci_dev *dev, int rq);
+int pcie_program_mrrs(struct pci_dev *dev, int limit);
 
 /* Standard Capability finder */
 /**
diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
index b21f578ffa4d..6e7f683b6e16 100644
--- a/drivers/pci/probe.c
+++ b/drivers/pci/probe.c
@@ -2973,40 +2973,17 @@ static void pcie_write_mps(struct pci_dev *dev, int mps)
 
 static void pcie_write_mrrs(struct pci_dev *dev)
 {
-	int rc, mrrs;
+	int limit, ret;
 
-	/*
-	 * In the "safe" case, do not configure the MRRS.  There appear to be
-	 * issues with setting MRRS to 0 on a number of devices.
-	 */
 	if (pcie_bus_config != PCIE_BUS_PERFORMANCE)
 		return;
 
-	/*
-	 * For max performance, the MRRS must be set to the largest supported
-	 * value.  However, it cannot be configured larger than the MPS the
-	 * device or the bus can support.  This should already be properly
-	 * configured by a prior call to pcie_write_mps().
-	 */
-	mrrs = pcie_mrrs_hw_limit(dev, pcie_get_mps(dev));
-
-	/*
-	 * MRRS is a R/W register.  Invalid values can be written, but a
-	 * subsequent read will verify if the value is acceptable or not.
-	 * If the MRRS value provided is not acceptable (e.g., too large),
-	 * shrink the value until it is acceptable to the HW.
-	 */
-	while (mrrs != pcie_get_readrq(dev) && mrrs >= 128) {
-		rc = pcie_set_readrq(dev, mrrs);
-		if (!rc)
-			break;
-
-		pci_warn(dev, "Failed attempting to set the MRRS\n");
-		mrrs /= 2;
-	}
-
-	if (mrrs < 128)
-		pci_err(dev, "MRRS was unable to be configured with a safe value.  If problems are experienced, try running with pci=pcie_bus_safe\n");
+	/* Use the requester MPS configured by pcie_write_mps(). */
+	limit = pcie_mrrs_hw_limit(dev, max(128, pcie_read_mps(dev)));
+	ret = pcie_program_mrrs(dev, limit);
+	if (ret)
+		pci_err(dev, "Failed to configure MRRS up to %d bytes: %pe\n",
+			limit, ERR_PTR(ret));
 }
 
 static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
@@ -3020,6 +2997,10 @@ static int pcie_bus_configure_set(struct pci_dev *dev, void *data)
 	    pcie_bus_config == PCIE_BUS_DEFAULT)
 		return 0;
 
+	/* MPS and MRRS are reserved for VFs. */
+	if (pcie_bus_config == PCIE_BUS_PERFORMANCE && dev->is_virtfn)
+		return 0;
+
 	mps = 128 << *(u8 *)data;
 	orig_mps = pcie_get_mps(dev);
 
-- 
2.54.0 (Apple Git-157)

