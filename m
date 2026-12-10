Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887814;
	b=voBoImKcEgEVjWoDBQNMkYz/r8gAMPV6VFsyTjyoUQTk8Cs2A+ulFeSieZvqbzAenTBZ
	 qVktwqzeQIfMBm8z/sfo4mRslGIKGZA9XAnfKOja0fNQJQzS39qXO3moBYNSzzULteB6R
	 MCKrSyaPcv8PAAhmUdFFK5zP9JpQWCUkbZFwzT5CuRmnxB2kicYe0M6kddUA7leUgQcgk
	 Vju/68+p38OAgRZMZH0epzWpffm4ApR3fDrQ5DkWipbldVlhimqhsSMP80r3ncI6WkJnc
	 qfM0GKnisSolycI96NERm+g3oLmnGQZQH+twi159lDdxlsr0PxipZCp/JaQ/EmaNFHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887814;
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
	bh=0sVs3b3azFghteMJzDfdIVZSYIYIokmCDmPOg+jKyd8=;
	b=5G0bMz6s4cqsZIe7fL8FObj7/geV/ir0ZU/eLLJSG2NJQdQsoG77hNdmRJaskf05kPRQ
	 hNX30i684W1qMYxCG/6T/tHW8660CbPBJpWCrGxmrFY6eeyxweAs63Fao8AQVAvSrez4K
	 KGfsbPnVBrH/KnFJmGj4+GQ1SFWPdqk0lpyTwUaosU3WOSx+CRazB6uKQR+Sn5u3UCJqa
	 eQCQu8wrAaby1++GG1/Zbo5spji2hX1JF+GiMSrASFnrMfP0i0Gv7HreLK0VNfreB7cuQ
	 kynziYga+MQVuqhTDZVcGTF4qenQ8flxUMVIVWU37naHM7IAR6o6qOZQOabUhhk/S1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b="gA/eOe/Q";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.122
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11021122.outbound.protection.outlook.com [40.107.74.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4915660A263E;
	Thu, 10 Dec 2026 07:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4915660A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=gA/eOe/Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J0hqorsE/q3pD0mYVM3DoslKugiKldShRm2eSsytIILjfPdGXBz8eghl0Dm4C7IAI3E2RyIvtrg72I9GJ8a+4Cm6BTvSmbEORK6BYJ2/o5p1W3hW6+0Qm7rIW7RvbKaRrun4OcLaHYNXd1Iehb4UsGBWeGsy1XdmsLdU4gZIiUMtqmovAF2RIK5jV/lC7+7Q9t8Mob1Wf1mC+VQ1xyBqC/DQgyvCiret/ram9YQVwuwtbptDtwRM4Iv2fmBPzYYsvdQLSWOoy8dtbrwOLVY2z0ENW/DUn+cvoARFQ5Z7BRShTCaVGdhxWHv1phASGSfyDnzoDXudv3Q/3safNfjnLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0sVs3b3azFghteMJzDfdIVZSYIYIokmCDmPOg+jKyd8=;
 b=Xb2AajadYmtdn1FxktTkB4OlGNX0qlalLqDQ3cP0JlG8wCUiEYyyNyNTW7tgebipoUBDQKvrT/qOman+/yOKdYRT9MLF60bsBHgFWatmXLtPnxIPk+AgEF+GPse541mJsXZjVZVJz4ySNdgbRB8bYyWUIDCTV16jePaZz+PgnJ2v4vO1bVaq3ZqC0fGcIYYfW4GdcEv6pd3OUnTvfuL47FqhDlO5lD0eAIrgGfAGmFPH7T5PbDNa0TN6js+0NyI54zmjkPDVzreTD4VeIPPAE19/IpE0AtFfo33eMKmpxQiGysFJxsYEKMTZnW76SX6qYHLL+0ciuaEpSM2Xg1zZQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0sVs3b3azFghteMJzDfdIVZSYIYIokmCDmPOg+jKyd8=;
 b=gA/eOe/Qwh5US66bZWZg7ukYeIj14aJuYEf+epRJmhmlN/j6yu5QpiUDC+Uqp0KVxbUofMGeLcoF0vVS5yJXrS+hgOyhPM3yzeMmh1HSmOQDg3W5lHDBRNuBtlCZSYljqsf/cvlPaS/pm8w92R6d93LZ0ZW2Fkk3f3PR4WgPp7E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by TYYP286MB1787.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:f9::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 07:30:11 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 07:30:11 +0000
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
Subject: [PATCH v7 13/17] PCI: rcar-gen4: Route Root Port AER to a virtual Root Port IRQ
Date: Thu, 10 Dec 2026 16:29:47 +0900
Message-ID: <20261210072951.3662349-14-den@valinux.co.jp>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210072951.3662349-1-den@valinux.co.jp>
References: <20261210072951.3662349-1-den@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0297.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:3c8::20) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|TYYP286MB1787:EE_
X-MS-Office365-Filtering-Correlation-Id: 3154b6f3-6b79-4d7e-a205-08df568f6ca7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|366016|23010399003|376014|7416014|1800799024|56012099006|5023799004|6133799003|921020|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	QT2I6cciQl92Fs2b7SN0Qr5xXepYkHAQULzp26lJ1mtVnaV8fL8AZpeyTPjVKziBH+E6Oeg918LE4tBsnbFPesCDPjMCFA1WtgF21Kp08ADtmXKEDGx0N3hXcBGcZq0AZTRiVcioMmPW9cc068Jb3ciDvkBldlrKE6Fayd+iJ43trC2v5Ka19j0J74xJmjC72xFXtV5EYnPyRNlijnuoBDV/Znks1xJVKQ4yb7jxxXDDGVhBekhPyLbt8HXpUF5t8oWkzBjf00vOEpL1NGV6PC6dBWkgjIETBX/+/wQoMiktovQ3lXC2g+H2WZ9mDXKUVYoU2bb9QbQZQ40NBDk9c+/V6icfD4QP/7QYO4Ulw4u3OBk6l7lKNRcGDJksOOsDxLvVrfyUt+PZa5FaiZWu7EAwFdeZPFbvkeDi6jtggT6IcXMSdSyAfzGEiecbP4Z+h1ilHqoy1Ui3k/aCeAhRz5dqLiKJL2XNA+2957oU3FkXMfHy5hdJe+u9eoKeUp5ANJnBAofuNKlr1VrQgZbdogfUBhvpOZwarO4JZGtjBpNpGHF62y6CkE/X3IM+iyHL9C8wMP1Y+Twm8+CXpwkR35Mho2fdT0CCyUbkOx3YFH74VYk3pH5BrfTCnUjXC+xLWxB80CGkkZ9SPtwzDk4q0LmO/ac3QN7uss1xOGGcWtxjqVDLDN90jqwi2GLc9cvPD8kPpVLR7J+oVTj14Zj+ug==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(366016)(23010399003)(376014)(7416014)(1800799024)(56012099006)(5023799004)(6133799003)(921020)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8mErxDYiwHwsjBMHD92NdKP01Vkk6U0dZJhup1Ss6FwwtA4QvGZpHxw9Fp7V?=
 =?us-ascii?Q?uhh4Q0ELtsLBfSUmgTMXDJx9944IZXl2wEYuN1Sx2WQ8V8AfKmLRnPqNwcVL?=
 =?us-ascii?Q?SPILmlBWD2Mvs+ynx4WvWS2ARr0QK/DRFmkR9PIvA0u3tVtkUS8yaf4Ugesv?=
 =?us-ascii?Q?7nZ5c7V8cxw3NsToDYPSSor023fFGWiPFwg9aCBDDGV0FpPivqSDt4RcsRmT?=
 =?us-ascii?Q?GFrG/AjwOdk1JbsyWRVh3gbpASocFitjjvXTRy4U0e33V+QA6Zu/3NiNuSqY?=
 =?us-ascii?Q?0zHl6VuFfMkicelJrSA5uMrEZH6JXORM51+t1fZP2oFEX2/bA2HkxHca54Su?=
 =?us-ascii?Q?ElxIZ8Ni0iqYY/CBeXvXH1fZm1/Ldw/jDaBpDQWvW0C4EruindbyFZG4IhNP?=
 =?us-ascii?Q?82qhfHa80vnudnUBgX2XG3RuTuP8WLnXRVjzDLn+XOePH3WXL1ynJsxHrPQm?=
 =?us-ascii?Q?OzXunTLCGIoe99vA0hv/fHqjs77NbfG2uTUhb3K8khqPG4v1XBqRU9pwiT9u?=
 =?us-ascii?Q?ERQGThwqldGqrb8rfgHAUIAAoEURvnG16a8Erxq1X9cBp86aZIPUQjAbGLY7?=
 =?us-ascii?Q?c+axbMivMVb66r049EFQV/kJ6opyUODLWcD2vgJGc98SZyjDx8MhaONTCtjd?=
 =?us-ascii?Q?oHM+e0brkroAP7g5VyuE6PuNhPk1vWBjsrxTm/Qmhjk145KXWyoD3XrGcZCW?=
 =?us-ascii?Q?yE2NnqTYlRFMPknk8qnBR9/6l8XLoZXGDIVRF58assK1OZk09JGHqK1q38ml?=
 =?us-ascii?Q?ICe/Ti4bSL46Tx54fpbajAobeKfpCG0PYSvyCIOjBGBExchMOLuvQYAjASd2?=
 =?us-ascii?Q?rbfaT76VlIKDr/TKB9fRrGWNGTBFVJ+LyWa5kEc1GsuEI5OHuwaeoXj7NEvv?=
 =?us-ascii?Q?NxHY6dX0wqWvDMD3OYYT2XAK7VPr3TTzbPLCOg/SQbLDzw/RTgNXICUhdOoR?=
 =?us-ascii?Q?y4ajTAFKFnmHI4DGdVrVAWjlR+bV9wqdUcdRROFXuq7w5EqHrZ/wY0ZGFoGr?=
 =?us-ascii?Q?7sv7oyWGtrNI34jFOV3T4OWDlU28wWmU9fQAIqARkAl/yOmNvFHkf+66KMT2?=
 =?us-ascii?Q?jxkPjmcUkueueW99ctfw8Rz7qvSoWnzgL+av3szfV3zAkMOabVMz6tz6u4Eh?=
 =?us-ascii?Q?3ZZ4V8TNPM6ewtrq3pj/yt5M5jmdAhFo6VVwAFO1Datd/cGK9P03rFR9M9qk?=
 =?us-ascii?Q?UqIX8SOEP6HwJN3iEPa3On8qoywZqIUOBtie5VkBEh7WIkD+oOQiwoOzg+G7?=
 =?us-ascii?Q?XmVY3z6sPoe9SqvHl0W+e1wko/VT2338b3i9rshKVYfJehQPzTvznMJMEqHE?=
 =?us-ascii?Q?Pdo0IITlixVD0IUxHwsn+7fwixbPlKuKEdRVw7S1f/yR0611IIsqOcLyYRh+?=
 =?us-ascii?Q?0LJq1Qv7XfISZi4eWa94MKx0oCJ4Q2LXQFEN4Ulm5wRwS40atluPqXrR1OPZ?=
 =?us-ascii?Q?rqkWOMKk0nP15vn+nt4PlnwOGMoiB5XhVDCEojZjr8WhOQP7AInBEFQ8GgxS?=
 =?us-ascii?Q?nXppiIdrOiK87uzHm3Cbm9sC10Mnk7wa7j1+o2ngQGAlr+9vju7kjFtESsGG?=
 =?us-ascii?Q?lcYYG2NHrB208FoXRc6Xfo2EgKAm6u167ZITtfgOuF2dVS5+Z3UvabvrRY/a?=
 =?us-ascii?Q?NMz8twoo5+RYSEqQe0jAoyaYjZflns5iEDoE7NvHxpTrIss/XaWtzHZlwXxK?=
 =?us-ascii?Q?Edg7nR0ko33B5d8kujSgXzvCeoERaNn2qXlLe6LT/JLaKGOYwFsVQMsnMUaj?=
 =?us-ascii?Q?mvBSzFoptjOLETBC3glE9zExXiE7Ku9+YkXC2UtdiVC4GnNOmh2f?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 3154b6f3-6b79-4d7e-a205-08df568f6ca7
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 07:30:11.4014
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v9T1iF0wXBheiJPKbHM9Pm4kmRXFirV0MoeZpHvxS1sETDuMhUd8DGw/ZY2cCStivEazESnqaULAy8VzOoZ9rw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYP286MB1787

On R-Car Gen4 SoCs, the APP block exposes the Root Port interrupt
signals in PCIEINTSTS0 and routes them to platform IRQs: AER to
intreq_pcim_lperr, and PME and bandwidth notifications to
intreq_pcim_sub. On an R-Car S4 with GIC ITS, a link retrain set
LnkSta.LBMS and latched PCIEINTSTS0[23] (cfg_bw_mgt_msi), but the Root
Port's MSI never fired while endpoint MSIs worked fine. With iMSI-RX the
Root Port MSI capabilities are already hidden, but its INTx maps to
intreq_pcim_sub. Note that even before this driver took over the IRQ
with rcar_gen4_pcie_msi_irq_handler, the port service was unable to
request it, as the DWC core used that IRQ for its chained MSI handler.
In either case, iMSI-RX or an external MSI controller, Root Port
interrupts are not delivered to the port services.

Hide the Root Port MSI/MSI-X capabilities so the port services use
INTx regardless of the MSI controller. Do this in the R-Car host setup,
which also runs on reset and resume. Use a virtual IRQ to deliver
notifications from separate platform IRQs to the standard handlers.
Route AER from the optional "aer" interrupt. DTs without it remain
supported, but Root Port AER stays unavailable.

The APP block may still receive MSI-form notifications because hiding
the Root Port's MSI capabilities does not clear MSICAP0.MSIE. Handle
these alongside the INTx-form level signals. Clear the MSI-form latch
before the AER handler clears Root Error Status, so a late APP clear
does not erase a new notification.

Check for reset requests before dispatch: on S4, DBI accesses from
the port services can hang the host immediately after link down.

The next patch also feeds PME and bandwidth notifications from "msi"
into this IRQ, so both parents may dispatch concurrently.
handle_level_irq() calls irq_ack() before checking whether it can run
the handlers. Keep the APP latches set while the IRQ is in progress or
disabled, so the level parents can retry through the reset checks.
This avoids losing notifications without a raw lock around port
services that take regular spinlocks.

Signed-off-by: Koichiro Den <den@valinux.co.jp>
---
Changes in v7:
  - None.

 drivers/pci/controller/dwc/pcie-rcar-gen4.c | 213 +++++++++++++++++++-
 1 file changed, 210 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-rcar-gen4.c b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
index c8523664ed69..82b82e1d7531 100644
--- a/drivers/pci/controller/dwc/pcie-rcar-gen4.c
+++ b/drivers/pci/controller/dwc/pcie-rcar-gen4.c
@@ -14,10 +14,12 @@
 #include <linux/io.h>
 #include <linux/iopoll.h>
 #include <linux/irqchip/arm-gic-v3.h>
+#include <linux/irqdomain.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
+#include <linux/of_pci.h>
 #include <linux/pci.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
@@ -59,6 +61,11 @@
 #define SMLH_LINK_UP		BIT(7)
 #define RDLH_LINK_UP		BIT(6)
 
+/* Root Port notifications routed to intreq_pcim_lperr ("aer") */
+#define AER_RC_ERR_MSI		BIT(29)
+#define AER_RC_ERR_INT		BIT(27)
+#define RP_AER_MASK		(AER_RC_ERR_MSI | AER_RC_ERR_INT)
+
 /* PCIe DMA Interrupt Status Enable */
 #define PCIEDMAINTSTSEN		0x0314
 #define PCIEDMAINTSTSEN_INIT	GENMASK(15, 0)
@@ -68,6 +75,7 @@
 
 /* PCIe Interrupt Status 0 Clear */
 #define PCIEINTSTS0CLR		0x0340
+#define RP_LATCHED_MASK		AER_RC_ERR_MSI
 
 /* Port Logic Registers 89 */
 #define PRTLGC89		0x0b70
@@ -133,6 +141,12 @@ struct rcar_gen4_pcie {
 	struct work_struct link_down_work;
 	/* Allow Root Port event handling after enumeration and until teardown. */
 	bool rp_events_armed;
+	/* Virtual Root Port INTx shared by the port services */
+	struct irq_domain *rp_irq_domain;
+	unsigned int rp_irq;
+	bool rp_irq_enabled;
+	/* intreq_pcim_lperr ("aer"): Root Port AER notifications, optional */
+	int aer_irq;
 	/*
 	 * The controller needs reinitializing; the APP interrupt sources
 	 * stay masked until a reset succeeds.
@@ -565,7 +579,7 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 	lockdep_assert_held(&rcar->app_lock);
 
 	val = readl(rcar->base + PCIEINTSTS0EN);
-	val &= ~MSI_CTRL_INT;
+	val &= ~(MSI_CTRL_INT | RP_AER_MASK);
 	/*
 	 * Note that rcar->rp_events_armed is not checked here because device
 	 * removal may still need iMSI-RX interrupts after Root Port events have
@@ -573,6 +587,8 @@ static void rcar_gen4_pcie_app_irq_sync_locked(struct rcar_gen4_pcie *rcar)
 	 */
 	if (!rcar->reinit_pending && pp->use_imsi_rx && pci_msi_enabled())
 		val |= MSI_CTRL_INT;
+	if (rp_events && rcar->rp_irq_enabled && rcar->aer_irq > 0)
+		val |= RP_AER_MASK;
 	writel(val, rcar->base + PCIEINTSTS0EN);
 
 	val = readl(rcar->base + PCIERSTSTSEN);
@@ -675,6 +691,15 @@ static bool rcar_gen4_pcie_handle_link_down(struct rcar_gen4_pcie *rcar)
 	return rcar->reinit_pending;
 }
 
+static void rcar_gen4_pcie_rp_irq_dispatch(struct rcar_gen4_pcie *rcar)
+{
+	/* Recheck reset requests after the parent's status read. */
+	if (rcar_gen4_pcie_handle_link_down(rcar))
+		return;
+
+	generic_handle_domain_irq(rcar->rp_irq_domain, 0);
+}
+
 static void rcar_gen4_pcie_link_down_work(struct work_struct *work)
 {
 	struct rcar_gen4_pcie *rcar =
@@ -769,6 +794,162 @@ static void rcar_gen4_pcie_rp_events_disarm(struct rcar_gen4_pcie *rcar)
 	cancel_work_sync(&rcar->link_down_work);
 }
 
+static void rcar_gen4_pcie_rp_irq_mask(struct irq_data *d)
+{
+	struct rcar_gen4_pcie *rcar = irq_data_get_irq_chip_data(d);
+
+	guard(raw_spinlock_irqsave)(&rcar->app_lock);
+	rcar->rp_irq_enabled = false;
+	rcar_gen4_pcie_app_irq_sync_locked(rcar);
+}
+
+static void rcar_gen4_pcie_rp_irq_unmask(struct irq_data *d)
+{
+	struct rcar_gen4_pcie *rcar = irq_data_get_irq_chip_data(d);
+
+	guard(raw_spinlock_irqsave)(&rcar->app_lock);
+	rcar->rp_irq_enabled = true;
+	rcar_gen4_pcie_app_irq_sync_locked(rcar);
+}
+
+static void rcar_gen4_pcie_rp_irq_ack(struct irq_data *d)
+{
+	struct rcar_gen4_pcie *rcar = irq_data_get_irq_chip_data(d);
+
+	/*
+	 * handle_level_irq() may skip the handlers after calling irq_ack().
+	 * Keep notifications latched if the IRQ is disabled or in progress,
+	 * so they raise a parent IRQ again after unmasking. The descriptor
+	 * lock serializes this check with IRQD_IRQ_INPROGRESS.
+	 */
+	if (irqd_irq_disabled(d) || irqd_irq_inprogress(d))
+		return;
+
+	/* Clear APP latches before the service clears Root Error Status. */
+	writel(RP_LATCHED_MASK, rcar->base + PCIEINTSTS0CLR);
+}
+
+static const struct irq_chip rcar_gen4_pcie_rp_irq_chip = {
+	.name = "rcar-gen4-rp",
+	.irq_mask = rcar_gen4_pcie_rp_irq_mask,
+	.irq_unmask = rcar_gen4_pcie_rp_irq_unmask,
+	.irq_ack = rcar_gen4_pcie_rp_irq_ack,
+};
+
+static int rcar_gen4_pcie_rp_irq_map(struct irq_domain *domain,
+				     unsigned int irq, irq_hw_number_t hwirq)
+{
+	irq_set_chip_and_handler(irq, &rcar_gen4_pcie_rp_irq_chip,
+				 handle_level_irq);
+	irq_set_chip_data(irq, domain->host_data);
+	irq_set_status_flags(irq, IRQ_LEVEL);
+	irq_set_noprobe(irq);
+
+	return 0;
+}
+
+static const struct irq_domain_ops rcar_gen4_pcie_rp_irq_domain_ops = {
+	.map = rcar_gen4_pcie_rp_irq_map,
+};
+
+static irqreturn_t rcar_gen4_pcie_aer_irq_handler(int irq, void *data)
+{
+	struct rcar_gen4_pcie *rcar = data;
+	u32 status;
+
+	/* The line also fires on link down; reset requests come first. */
+	if (rcar_gen4_pcie_handle_link_down(rcar))
+		return IRQ_HANDLED;
+
+	status = readl(rcar->base + PCIEINTSTS0) &
+		 readl(rcar->base + PCIEINTSTS0EN);
+	if (!(status & RP_AER_MASK))
+		return IRQ_NONE;
+
+	rcar_gen4_pcie_rp_irq_dispatch(rcar);
+
+	return IRQ_HANDLED;
+}
+
+static int rcar_gen4_pcie_map_irq(const struct pci_dev *dev, u8 slot, u8 pin)
+{
+	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
+	struct rcar_gen4_pcie *rcar = dev_get_drvdata(bridge->dev.parent);
+
+	/* Downstream devices use standard OF INTx mapping */
+	if (!pci_is_root_bus(dev->bus))
+		return of_irq_parse_and_map_pci(dev, slot, pin);
+
+	/* Root Port uses the virtual IRQ (always INTA) */
+	return rcar->rp_irq;
+}
+
+static int rcar_gen4_pcie_rp_irq_init(struct rcar_gen4_pcie *rcar)
+{
+	struct device *dev = rcar->dw.dev;
+	struct fwnode_handle *fwnode;
+	int irq, ret;
+
+	irq = platform_get_irq_byname_optional(rcar->pdev, "aer");
+	if (irq == -ENXIO)
+		irq = 0;	/* old DT: Root Port AER stays unavailable */
+	else if (irq < 0)
+		return dev_err_probe(dev, irq, "Failed to get AER IRQ\n");
+
+	fwnode = irq_domain_alloc_named_fwnode(dev_name(dev));
+	if (!fwnode)
+		return -ENOMEM;
+
+	rcar->rp_irq_domain = irq_domain_create_linear(fwnode, 1,
+						       &rcar_gen4_pcie_rp_irq_domain_ops,
+						       rcar);
+	if (!rcar->rp_irq_domain) {
+		ret = -ENOMEM;
+		goto err_free_fwnode;
+	}
+
+	rcar->rp_irq = irq_create_mapping(rcar->rp_irq_domain, 0);
+	if (!rcar->rp_irq) {
+		ret = -ENOMEM;
+		goto err_remove_domain;
+	}
+
+	if (irq) {
+		/*
+		 * Dispatch the child IRQ in hard IRQ context, including on
+		 * PREEMPT_RT. Enable it together with the "msi" parent IRQ.
+		 */
+		ret = devm_request_irq(dev, irq, rcar_gen4_pcie_aer_irq_handler,
+				       IRQF_NO_THREAD | IRQF_NO_AUTOEN,
+				       "rcar-gen4-pcie-aer", rcar);
+		if (ret) {
+			dev_err_probe(dev, ret, "Failed to request AER IRQ\n");
+			goto err_dispose_mapping;
+		}
+		rcar->aer_irq = irq;
+	}
+
+	return 0;
+
+err_dispose_mapping:
+	irq_dispose_mapping(rcar->rp_irq);
+err_remove_domain:
+	irq_domain_remove(rcar->rp_irq_domain);
+err_free_fwnode:
+	irq_domain_free_fwnode(fwnode);
+
+	return ret;
+}
+
+static void rcar_gen4_pcie_rp_irq_deinit(struct rcar_gen4_pcie *rcar)
+{
+	struct fwnode_handle *fwnode = rcar->rp_irq_domain->fwnode;
+
+	irq_dispose_mapping(rcar->rp_irq);
+	irq_domain_remove(rcar->rp_irq_domain);
+	irq_domain_free_fwnode(fwnode);
+}
+
 static int rcar_gen4_pcie_enable_device(struct pci_host_bridge *bridge,
 					struct pci_dev *dev)
 {
@@ -854,6 +1035,13 @@ static int rcar_gen4_pcie_host_setup(struct dw_pcie_rp *pp)
 	if (ret)
 		return ret;
 
+	/*
+	 * Root Port MSIs are not delivered. Hide the MSI/MSI-X capabilities
+	 * so port services use the virtual INTx IRQ.
+	 */
+	dw_pcie_remove_capability(dw, PCI_CAP_ID_MSI);
+	dw_pcie_remove_capability(dw, PCI_CAP_ID_MSIX);
+
 	msleep(PCIE_T_PVPERL_MS);	/* pe_rst requires 100msec delay */
 	rcar_gen4_pcie_host_perst_assert(pp, false);
 
@@ -869,6 +1057,8 @@ static void rcar_gen4_pcie_quiesce_irqs(struct rcar_gen4_pcie *rcar)
 
 	/* The MSI status lives in DBI; keep the handler away during the reset. */
 	disable_irq(rcar->msi_irq);
+	if (rcar->aer_irq > 0)
+		disable_irq(rcar->aer_irq);
 }
 
 static void rcar_gen4_pcie_resume_irqs(struct rcar_gen4_pcie *rcar,
@@ -879,6 +1069,8 @@ static void rcar_gen4_pcie_resume_irqs(struct rcar_gen4_pcie *rcar,
 		rcar_gen4_pcie_app_irq_sync_locked(rcar);
 	}
 
+	if (rcar->aer_irq > 0)
+		enable_irq(rcar->aer_irq);
 	enable_irq(rcar->msi_irq);
 }
 
@@ -945,6 +1137,8 @@ static int rcar_gen4_pcie_host_init(struct dw_pcie_rp *pp)
 	if (pp->bridge) {
 		pp->bridge->enable_device = rcar_gen4_pcie_enable_device;
 		pp->bridge->reset_root_port = rcar_gen4_pcie_reset_root_port;
+		/* Route Root Port INTx to the virtual IRQ. */
+		pp->bridge->map_irq = rcar_gen4_pcie_map_irq;
 	}
 
 	rcar_gen4_pcie_host_perst_assert(pp, true);
@@ -1003,10 +1197,14 @@ static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 	raw_spin_lock_init(&rcar->app_lock);
 	INIT_WORK(&rcar->link_down_work, rcar_gen4_pcie_link_down_work);
 
-	ret = rcar_gen4_pcie_msi_irq_init(rcar);
+	ret = rcar_gen4_pcie_rp_irq_init(rcar);
 	if (ret)
 		return ret;
 
+	ret = rcar_gen4_pcie_msi_irq_init(rcar);
+	if (ret)
+		goto err_rp_irq_deinit;
+
 	pp->num_vectors = MAX_MSI_IRQS;
 	/* Reserve an iATU window for the generic PME_Turn_Off implementation. */
 	pp->use_atu_msg = true;
@@ -1018,7 +1216,15 @@ static int rcar_gen4_add_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 	pp->msi_irq[0] = -ENODEV;
 	pp->ops = &rcar_gen4_pcie_host_ops;
 
-	return dw_pcie_host_init(pp);
+	ret = dw_pcie_host_init(pp);
+	if (ret)
+		goto err_rp_irq_deinit;
+
+	return 0;
+
+err_rp_irq_deinit:
+	rcar_gen4_pcie_rp_irq_deinit(rcar);
+	return ret;
 }
 
 static void rcar_gen4_remove_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
@@ -1026,6 +1232,7 @@ static void rcar_gen4_remove_dw_pcie_rp(struct rcar_gen4_pcie *rcar)
 	/* Cancel recovery work before removing the PCI bus */
 	rcar_gen4_pcie_rp_events_disarm(rcar);
 	dw_pcie_host_deinit(&rcar->dw.pp);
+	rcar_gen4_pcie_rp_irq_deinit(rcar);
 }
 
 /* Endpoint mode */
-- 
2.54.0

