Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423507;
	b=0qNNdrB0fn3TvWX7HUFOb+8XzYr3uIZp/aQtAWVDsevB84TqBp+Sh2gaSI34elaFNxD5
	 BcyOMVGlUs/O728ydVd4BAnCbfDxA+eW0YFRPPu2tkd+6GHXEOTXMOV2MsrVoYf1U5U9L
	 ZfZ7kBL+zGN7W+0s6yqjNKX00B2crROzu6OoK+r9BUkSqvHqmnzmDZ2pNspquUKcHqX8s
	 V19E/HPrIaFWE8+5uk/vlMUtYvHvjndPU/HLGDSfwpyiowUDt8VZQB1PjJlZf78wYpB/x
	 MDKdK10/wIjr1XAz0o0BZ1bL5VZ96oHbVPDsNh82j4dcnQlPwiX41WkCTh0Ngs4Drsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423507;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Spg4hN3T4unM9Hqq07oGRF4IyL5Kqwb12aQVHWVct+o=;
	b=Vo2LTca3QZ9cNr/MF+K5LiiVNKgIz/HIyKXpMcux5IjRBtSxYUbNYbhpXCS9fzUkl7Af
	 6Fer0Q2YZ4UqaZ5suOdl1MoiloksAObNn/980riVlKTPPAgpEBvx0hn7JBp79rShWl+Rk
	 PzvyZ8h7nIi10OIiZyn8u9SWBfEp8JH5wDtcua+EqF47aLYZynidGgTMv4JjbqQK+0XsE
	 /N0jIMfEnQgTpTjqdb3y04aBs3A9OKw31is4BRe1bKR4GH3ha28psNimr9hcPjdWTZRAp
	 5dEJuiI5yvi2y8pdUqobokSXJCphUF16XBfkuWlT3NCyNAwpmBgR4Fyc7MlRAbnPB0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=a3BbTDcw;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 888EE606A31D;
	Wed, 16 Dec 2026 12:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 888EE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=a3BbTDcw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797423507; x=1828959507;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Spg4hN3T4unM9Hqq07oGRF4IyL5Kqwb12aQVHWVct+o=;
  b=a3BbTDcwlcukRrN22sO1th5ftdSZqGc2FhaV+ki70mpeE0vjl8Jgv1mm
   Zh3xBDDEDllJ6FyLWPGE0fPU3dmaDBAYYsmT4xQ7PVBLGwfqoQ8x7I7SP
   /inbrfCo1issniEFANUu9Yj/ugTfBi5kJiARvG6J1DmhIDuPfZgWpsA/2
   JuPAglt9/AMvsdfPX0Zs5DcrvDjJl+l337fs5ZO70S03gWYlnAatB6CDZ
   2O+B2paHC+rl9Hu8hocQ7u9vfGx8vkW1/E4AXr6f5QMU01V0iPXTxHsoJ
   BQ2rtzbUVElA3e72+ZsBkDVUeIrttoBCtmQE0gnOdU7//dMBNp5AT671m
   Q==;
X-CSE-ConnectionGUID: +/YkCwYnTm+wLeVL0ucDug==
X-CSE-MsgGUID: O9qqAOznRlWRwCtIRbN4VQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37105809"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:18:25 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:23701]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id bc091ed0-c41e-4789-a4ce-b1f0dd1bbf23; Wed, 16 Dec 2026 12:18:24 +0000 (UTC)
X-Farcaster-Flow-ID: bc091ed0-c41e-4789-a4ce-b1f0dd1bbf23
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:24 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:23 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Lukas Wunner <lukas@wunner.de>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<manivannan.sadhasivam@oss.qualcomm.com>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>
Subject: Re: [PATCH 0/3] PCI/PM: Keep hotplug ports that can't wake from D3hot out of D3
Date: Wed, 16 Dec 2026 14:18:16 +0200
Message-ID: <20261216121816.3037013-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <avs3XRxXT7BtbZse@wunner.de>
References: <20261115171831.1498006-1-avivb@amazon.com> <avnqWd1gVH-i2Jkk@wunner.de> <avs3XRxXT7BtbZse@wunner.de>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Mon, Nov 16, 2026 at 06:03:25PM +0100, Lukas Wunner wrote:
> We cache the power states which support PME in struct pci_dev::pme_support.
> Have you considered just modifying that in a DECLARE_PCI_FIXUP_FINAL()
> callback?

Thanks, v3 follows this idea. A FINAL fixup runs after pci_pm_init()
has computed bridge_d3, so pci_bridge_d3_possible() would change its
answer afterwards. Instead, an EARLY fixup marks the ports and
pci_pm_init() drops PME from D3hot/D3cold when it reads PME_Support:

https://lore.kernel.org/all/20261216120436.3025160-1-avivb@amazon.com/

> Please wait one or two weeks before respinning

Sure, sorry for the quick v2.

Thanks,
Aviv
