Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887811;
	b=h1scc5JAmKyTi3rfI6Mp/Vtf8nEZ8bw81qsNWX0xZWt9+IA1KZOqyppGH5sj6+6detC7
	 +I2VLG2szDEKPvd1EKMf4l1xf7V1buuQdTihGc8nvJejtO/6+4RXAC61x6ibrnktbZA/D
	 yjoKyXkn6LTl1zYPunT9rknLgf0YRVusClAKCfjAiG+120PpW6Aq4JdhRYC+bBHcLRfU/
	 yXZdQBJJ+/sxZo+BLhzzLj2woE6grRKsMt94wcsAgpJMxS2VIUGMrf8w81QiIYCywB5Jg
	 1S9zx7AEeaRFqhgVliseFnes6RMdprniyPamzxjfftfLYO+SevYnyNLienSk5rnyHYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887811;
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
	bh=l9cFo7tG63mrr5AHib3s9CiNVUdJphaBLAQA6NSbnGc=;
	b=aEUlEj70ZbdWX1ffiRG75wczkpN+cotBa+Vk3gg1L1fpxCb+jx5uiicc1eNYSwllLt0k
	 7CMMTnYne53/tqCZvFCFQPpt9eZE70FYhe6T0OnXAF6/8lIBzDvLcLcP7Br8pk26tixO4
	 wXvkJank58lP1A5QtcFd5jpBbi44HpA8lOSMOBGy2yiy4Dkp2zL4mWXC0URi2CG6VovDY
	 BLzai0VfvTswe6uBCsDP/OsQh+RZHk+n+0poLa7JVUluLSRYfJpTObrU6LC21VVKzZyr2
	 oIvXE2daoMQ2HZqWxPHqrN/gZq5GnjBrnAUk69fAhaUaI5E3+jX0vDewRcEcwXCEL1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WBfKT9Lh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.137
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021137.outbound.protection.outlook.com [52.101.125.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0ECD606A6B1;
	Thu, 10 Dec 2026 07:30:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0ECD606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WBfKT9Lh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YSVgGXeczCUhbVKM6JbiZZcrdHseQRNbkrhJ3BNKl/bRIR4jxbwt7Y81zWG4c5fnsY50TohSiK1sPW8UKLLIWOW6OiQ01seFZ7ZhF1q/nvw8didauZueko2C0T2iDek4T3Ie0allMoFRFCjebs4YwsKyzEvNX186Ott0I1M0Nt7M90587wnkr1MYZl3UTFg8FeH/614qbTKJwTw9tA5McGY8Nk/3I8wFGUSZi7A0CfeIlUS4dpDm2g9w0Auc+0731Cv/9JppAtWgLyVHpSJVDHjaQ0+iX/yqTFB4fCP6KaSLpR69vNWb/Y3nAPPdtp5+VAQCiUmune2N/QHIgwXZ1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l9cFo7tG63mrr5AHib3s9CiNVUdJphaBLAQA6NSbnGc=;
 b=FGar2vPZFHY181O4CXUJKOPHOZT4UQcCaqad+vqunn0l8dstRt341YEsgL+3gW7+Naibd0zknsMzUDWRCgSp0BU91RvxVSictdAfLdZNQ2dQs3Hto78i/PXH+KJae9IyqPle8sP2I/eVLD8IbXFCQG8DznxGGos9E42rXMXkRUXvcSNkJ5Dz11FTarHo5Bjnpb9d6phPwTgYMoz3tsXyER6v9SnFubhaArEHnYe3tQ1j9ED9xWII8SjsumQsGI2+32yFm8rNuPEofuSWwPLhptlAmLvHqT/UHfpLT60++SHwAYJwN+3Ai9jmk3nlTJ4Gs+VwIPYmBKkItsYlpy/g4A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=l9cFo7tG63mrr5AHib3s9CiNVUdJphaBLAQA6NSbnGc=;
 b=WBfKT9Lh+s6wBcn20ZpG5s2PJHalNwbWOapS4p6ZcWtpDp5ttXSTxQ4EHxCAmA/DAWNCRuf+eNUZ+yCHy4EHCoEBbLd9dFPcYV9sP79JOIaQPRA+XaDRyqtR9oFzV1jAow1NQPAQ+1x/emBrKJZDCprc/Q7VMfBmo+uo2lMqjR8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYCP286MB2146.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:158::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 07:30:08 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:08 +0000
From: Koichiro Den <den@valinux.co.jp>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>,
	Shawn Lin <Shawn.lin@rock-chips.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>,
	Jingoo Han <jingoohan1@gmail.com>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Niklas Cassel <cassel@kernel.org>,
	Wilfred Mallawa <wilfred.mallawa@wdc.com>,
	Serge Semin <fancer.lancer@gmail.com>,
	linux-pci@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 10/17] PCI: dwc: Free the MSI domain after the host .deinit() callback
Date: Thu, 10 Dec 2026 16:29:44 +0900
Message-ID: <20261210072951.3662349-11-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6PR01CA0039.jpnprd01.prod.outlook.com
 (2603:1096:405:3bd::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYCP286MB2146:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d203b1d-d189-4f5a-f6be-08df568f6aed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|10070799003|1800799024|7416014|376014|23010399003|22082099003|18002099003|921020|10067099003|56012099006|261022105027099003|261026140227099003|261026121527099003|261021123027099003|261028144727099003|261102130727099003|261009223027099003|261021121427099003|261102123227099003|261026135527099003;
X-Microsoft-Antispam-Message-Info:
	Chqe/gpeOOXXIEO1MKD/tpDMGZMgr9G6u0Jw+hxm0mawtIKsyyxHFfbXD+v5fBbBU9rNGYq1MamArew3UWOrxXZqxwhA/ud5T/lT0vucGpiE5aOcDMXrd9Sq690vq6xpdrQj1eRB2hUQ8zbOAFIlbhU0ralvkKlR2gI+NOxLEXPB/m0EqHEni7Is9JO8GM9Uu7pwu/7/BsurxU9TSKZzgedA4IVR9fBMQ9070AZOxCNxllM//d55I1sNMaXwdBvOy8z16yprOtzHJ57z2rndQZlpMkOHVlO7fekts36NP+IbgJ2kicfpjxT8A/p3KmEitbM3Ioymbntje03NoyYvxfdtwP7Bwh4Qa5R+zu+nqCZKd7a2oTD006TJdSh4TdFuoUzG1dYOdk1myq176z+JJghW2yH8CbYng5vTzZbQs6B9a0Eu3KNRTBbCxmzirhAMZjKaZLfSg0y+VPyslroIpKhGZ7JA5dl08rYdGK4FDncSImpoFFsY/m9eP17bCG+v91nqrZzlMMXK8a2bveg1+OPY7gFhh2SSMrtDbwk88nCuh9CxXT1vhl+5y0N86CVUdoeVzXJrbn5jWjkXm1g/TAWCJVWlK8eWXY1pqoBBz2Yas7XfBd/eIf/08bilQQxCGoEo2a2+1NGs28tBH/NF0YJ3nJRQl9kcr23TAPxo6eo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(10070799003)(1800799024)(7416014)(376014)(23010399003)(22082099003)(18002099003)(921020)(10067099003)(56012099006)(261022105027099003)(261026140227099003)(261026121527099003)(261021123027099003)(261028144727099003)(261102130727099003)(261009223027099003)(261021121427099003)(261102123227099003)(261026135527099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?SoyxkjEVqPuggAZ4iD8RL7Ybi7raeevJif+AgFVRCgo521RuXUGy3ZYnZKq7?=
 =?us-ascii?Q?XlZnKpr/FmekquhzN2AKJH+4NhmFUCI8zu+UJWlixf+bd+I0/usathhM5mnx?=
 =?us-ascii?Q?dcQkfW6llZQqMOENZhHp/UvIT9UreyPnRNfEJMr+hcVkxUZmkdJZ4oqPP9gT?=
 =?us-ascii?Q?5dKEd4DdazizdlCggO+nuf4BrAg/e68yF0eCjzaqXjYqmnKeBQYNIj/B+I1V?=
 =?us-ascii?Q?YGX9y4lTkgLVqp2m9CleS2zM2/TBEyXcFk3WSy891Jm1q8yvPk650NR5HA3n?=
 =?us-ascii?Q?C5bvQIXm0/5AuhT6XD91d0Mye11HGVNXg4N7j9lFo5mtkfrkP/wutRyMwAwr?=
 =?us-ascii?Q?it8ZhNC2+NJFE6FCzpvD7ApdeOyPO/Optl6R6J62NOCvVLRdUCD9xrQWxjtV?=
 =?us-ascii?Q?TXjZ8GPd89AnOxgU8JnPOlW2Tug7+8ZBCt6nPUeQPNNc20uLSRoSYyqTjIqe?=
 =?us-ascii?Q?On3sl6nxM3wCxjYZh8bbimu9nYUoMMKr3GQjZU6pik5mHXpwLmmCD+x/rxuf?=
 =?us-ascii?Q?WvtcBLOC7dCCOHgJH8J5iUUKJnmrf4fC06Ubwt93j3FkaNOFoMKgOEo1j3Ry?=
 =?us-ascii?Q?6X/ImrXJZB2SqzF65ovXf3NO2rS7eUTWA9orqpud+8oSjy7aUwNJlxrJo4mw?=
 =?us-ascii?Q?TsNFOy+SccjFBE4eEdG+yCFU8dNCkT2xXArNkpIGJ79K559RzAO9Av9QpD8K?=
 =?us-ascii?Q?7Zv493wfqs+GhnEvJcCnho543uVpKSc9lRvvsueLl4Utye0cX07kbDLgosSX?=
 =?us-ascii?Q?cvZrjqfx37C9LzRm3UigoDff68JMKo5HXW9CsPqNBJ12DREVAguGieq8AapN?=
 =?us-ascii?Q?TVIWicm4OI2yWK0X4/wPZaGRMzXO+1RT0M4SeOx6DmYWvFTmPMWSm8pWlVUP?=
 =?us-ascii?Q?tPQOWiXJQqd0TkCP9advg23iIQx3KAOABqzFAMxvsSdn2/ZH6RAUMwvqmAJy?=
 =?us-ascii?Q?ZqrcUNG0Br1J7LwaVt4KYqtKi/knx9LrG8zyUTrZPQ4WjyBNzfu9raaqcmOq?=
 =?us-ascii?Q?KnctGt1O0zq9hIYoz3jo/RI1sg+Q2HHqnwsiMZhUcyqG/1oRpHvK0LuKHx8g?=
 =?us-ascii?Q?/5xux3Qbj9fKgCemvb8x8Jv5UGJeyl7ROwWYOjj+yhUyHLC+ZcGxu6bNGMWd?=
 =?us-ascii?Q?LrIbya0VmmS8BXpeHmFTmLR5mNXBwTJK6+rjKhM1Y2SAmA7zvQZJihp09asg?=
 =?us-ascii?Q?fu0zTBQbiOe63khadahX7uOz1IeEe88AzNGkVRyykKqSTorJMCpfFaTqjiZu?=
 =?us-ascii?Q?pduOdEHlLaf01X8tSa6EABp0cIzzYA681vwLiwyEMttNBJwqZFruELlahQQ1?=
 =?us-ascii?Q?Y+2o/Pd+O+34FxNuwCyhoBF55gCDKRnu7dC3Pgp7JNd1YejUcrFqVDahx9IH?=
 =?us-ascii?Q?ZIgVn9ULafWjhW3+MhbCLlHUYHQ3ztvVVlVaMqLQKFmg4e7xsy/hCYT60CpH?=
 =?us-ascii?Q?mfopeL/AIZIv8blDeqFGAKNOOdwQWejxkPkx3wu6M2E+7har8gPO4S4f8qCF?=
 =?us-ascii?Q?Ec06Z6vs1bolwztkrUUE7Rw4n/qDPCZqxNYaC5Csavqm83A47DStJrfdUtlI?=
 =?us-ascii?Q?VPJBJxbv5etsmNgYxxlwsBlHl9Z1ZnnTGPkXVIhHHJihh40cPPc98GZoG86r?=
 =?us-ascii?Q?IxxVIlBEdP07sQ5Kdz+XP+9e7r+FkKqL6Nk0I0DAEO5Yp6vg/dNy+g4Qrq6+?=
 =?us-ascii?Q?lqy8nHYveyIl9I4NZQKJBxr5SlG6IWCZZn1B8CzmfsMHky2srGIFR6dwQhDa?=
 =?us-ascii?Q?0YdiF7ClEBnhyptAy30XnY+jJDLkrkSmIpHLxENx6bhXfHVn/FEH?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d203b1d-d189-4f5a-f6be-08df568f6aed
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:08.5185
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CuPqF+X6DcoWKDD2GVBVTd0cCZgtKvUAgjclBKrcR3R/OVI0CXWwCHqPmoIcaa1PuacDq/akWKFUcT1qSRwmQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB2146

dw_pcie_host_deinit() frees the iMSI-RX domain before calling the host
.deinit() callback. For a core-owned parent interrupt,
dw_pcie_free_msi() removes the chained handler right before the domain.
A glue driver that owns the parent interrupt and demultiplexes the MSIs
itself through dw_handle_msi_irq() can only stop its handler in
.deinit(), after the domain is gone, so a late interrupt can still
dispatch into the freed domain.

Remove the domain after .deinit(), in dw_pcie_host_deinit() and in the
dw_pcie_host_init() unwind. Keep removing the chained handlers of
core-owned interrupts before .deinit(), which powers the controller
down. Clear pp->msi_irq_domain when the domain is removed so the unwind
can tell whether it exists.

Reviewed-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - Adjust context for the base tree, that now includes 294623423f6f,
    by reusing dw_pcie_mask_msi(). dw_pcie_remove_msi_handlers() is
    dropped.

v6: https://lore.kernel.org/r/20261127031145.2521228-11-den@valinux.co.jp/

 .../pci/controller/dwc/pcie-designware-host.c | 28 +++++++++++++------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-host.c b/drivers/pci/controller/dwc/pcie-designware-host.c
index c86d34c79473..748bcd7677cc 100644
--- a/drivers/pci/controller/dwc/pcie-designware-host.c
+++ b/drivers/pci/controller/dwc/pcie-designware-host.c
@@ -248,11 +248,16 @@ void dw_pcie_mask_msi(struct dw_pcie_rp *pp)
 }
 EXPORT_SYMBOL_GPL(dw_pcie_mask_msi);
 
+static void dw_pcie_free_msi_domain(struct dw_pcie_rp *pp)
+{
+	irq_domain_remove(pp->msi_irq_domain);
+	pp->msi_irq_domain = NULL;
+}
+
 void dw_pcie_free_msi(struct dw_pcie_rp *pp)
 {
 	dw_pcie_mask_msi(pp);
-
-	irq_domain_remove(pp->msi_irq_domain);
+	dw_pcie_free_msi_domain(pp);
 }
 EXPORT_SYMBOL_GPL(dw_pcie_free_msi);
 
@@ -648,7 +653,7 @@ int dw_pcie_host_init(struct dw_pcie_rp *pp)
 
 	ret = of_pci_get_equalization_presets(dev, &pp->presets, pci->num_lanes);
 	if (ret)
-		goto err_free_msi;
+		goto err_deinit_host;
 
 	/*
 	 * Allocate the resource for MSG TLP before programming the iATU
@@ -664,7 +669,7 @@ int dw_pcie_host_init(struct dw_pcie_rp *pp)
 
 	ret = dw_pcie_edma_detect(pci);
 	if (ret)
-		goto err_free_msi;
+		goto err_deinit_host;
 
 	ret = dw_pcie_setup_rc(pp);
 	if (ret)
@@ -701,14 +706,16 @@ int dw_pcie_host_init(struct dw_pcie_rp *pp)
 err_remove_edma:
 	dw_pcie_edma_remove(pci);
 
-err_free_msi:
-	if (pp->use_imsi_rx)
-		dw_pcie_free_msi(pp);
-
 err_deinit_host:
+	if (pp->use_imsi_rx && pp->msi_irq_domain)
+		dw_pcie_mask_msi(pp);
+
 	if (pp->ops->deinit)
 		pp->ops->deinit(pp);
 
+	if (pp->use_imsi_rx && pp->msi_irq_domain)
+		dw_pcie_free_msi_domain(pp);
+
 err_free_ecam:
 	if (pp->cfg)
 		pci_ecam_free(pp->cfg);
@@ -733,11 +740,14 @@ void dw_pcie_host_deinit(struct dw_pcie_rp *pp)
 	dw_pcie_edma_remove(pci);
 
 	if (pp->use_imsi_rx)
-		dw_pcie_free_msi(pp);
+		dw_pcie_mask_msi(pp);
 
 	if (pp->ops->deinit)
 		pp->ops->deinit(pp);
 
+	if (pp->use_imsi_rx)
+		dw_pcie_free_msi_domain(pp);
+
 	if (pp->cfg)
 		pci_ecam_free(pp->cfg);
 }
-- 
2.54.0

