Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.83.148.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524419;
	b=1yPL/ZRHfhim6plYG3nOr7AEo0XiSq9R/qvog6JlUukEzr+FmPJJ0rWE2sMbJALZF9b8
	 sAQGTGaEOPvzmPsISYiiOfAIIhbbA+QZEzWRe3xvBxF5zEzsLTLMDFGW0Ib42VqaT7EcV
	 lP/faKAy2Ij7NTO7A12AdihlHOBBBERg+706fRwHG60fxUlaJ5whIZUEujT5Fu3crGEPd
	 Yky4pwAUzg3YKbJjsDR9oViDMpFU4+gLIDfh7oGsUvqUwqoXb0nUdEwVGfm8J7m7hIzT/
	 +5ozXB0I1Qkimqgq011xq2aU94fakIlXcV79YiKewU4cV36vxXi/Gr7ulCpASwHYYVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524419;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=f0p2XQ9FlLOz7QMCrc0h+koFcp5f/ZfXGrWarWRcdBY=;
	b=v/cdYb1wRWfVeHwwOQ5wspiDAMRJrAInGS5x7xvTRx0E4fBSRxt7OySh2bsZWlHp9bEg
	 3sTgxCNHlRNpfWF5cOFWGZPtPxQzHOf2lf7t5s8kL2LjUXALEa4DZGxESQtK7U/wxbwTH
	 ehbahivbpbFbsrAk+VnnWM7vWGmsU5SUlRAikeb1esxEFvt3VwVgz1Qe5xuNSm0blk1Gs
	 W+O0VNfP2FNMaNBOHJwkZ6DKjSyrm8u3QTioPk5kvtnRye2zB+mMGzhLkaLqU3USTxqv4
	 yZwq4omOy6l5rRHcdj2ngLytTDlanyHc4cni7IkTawXHcEyHKmL00lZxgzWMglWBjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=n5A5hGW8;
	arc=none smtp.remote-ip=35.83.148.184
Received: from pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.83.148.184])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF8E606A31D;
	Thu, 17 Dec 2026 16:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BF8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=n5A5hGW8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797524419; x=1829060419;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f0p2XQ9FlLOz7QMCrc0h+koFcp5f/ZfXGrWarWRcdBY=;
  b=n5A5hGW8hEQ5axGU2GXU6rMCBfe89sgFNR+jIm4BvTxBuCVEGyWrrNmt
   fYIpZLxQoVetYIscRruoWaX5jUeUU519eT6ARK54nnp3bspYDq6Mn+prz
   jxj1eYsZctA8sSKZpVdhp3I+avqMzEvdr1/e0suQdXB5cac0JOFj48cNz
   jFhQqMry8vh32KnplugGVJX66Z4Rx/HeznxevdAmFeew5+AxlnMT0NmZF
   0cVgZ9daXiewptIFHCNJ8xcqxJnkdQhwlAYsENmRg5e4/jTQ7ytOFiN+Z
   bOave4A3hHOxDjPuItsaj43TFxPj0GfxGjLLwuqwQUrrmZi3s9EKqHMzR
   w==;
X-CSE-ConnectionGUID: WXH77lEXRvWl6wheBUP13A==
X-CSE-MsgGUID: o9EKZ8ihT821/XloSb00RQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37083835"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-014.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:20:17 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:22758]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id e9b1559a-1ac8-4e52-88b5-ca24a6304fe7; Thu, 17 Dec 2026 16:20:16 +0000 (UTC)
X-Farcaster-Flow-ID: e9b1559a-1ac8-4e52-88b5-ca24a6304fe7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:16 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:14 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Lukas Wunner <lukas@wunner.de>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<manivannan.sadhasivam@oss.qualcomm.com>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, Zeev Zilberman <zeev@amazon.com>,
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH v3 2/3] PCI/PM: Let EARLY fixups mark PME from D3hot/D3cold as broken
Date: Thu, 17 Dec 2026 18:20:08 +0200
Message-ID: <20261217162008.4060010-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayLYXZGcceXwQGdg@wunner.de>
References: <20261216120436.3025160-1-avivb@amazon.com> <20261216120436.3025160-3-avivb@amazon.com> <ayLYXZGcceXwQGdg@wunner.de>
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
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Wed, Dec 16, 2026 at 07:28:45PM +0100, Lukas Wunner wrote:
> Could you try using a final fixup and recompute bridge_d3 either with
>
> 	pdev->bridge_d3 = pci_bridge_d3_possible(pdev);
>
> or maybe pci_bridge_d3_update().  (The latter is actually called for
> Endpoints below the bridge.)
>
> That would avoid the need for the no_pme_d3 flag.

That would work in practice, since nothing else calls
pci_bridge_d3_possible() between pci_pm_init() and the final fixup.
But its return value would still change after pci_pm_init() has
called it, which contradicts its kernel-doc ("constant across the
entire lifetime of the bridge"). Marking the device in an early fixup
keeps it constant from the first call, so I'd prefer to keep that, at
the cost of one bit in struct pci_dev.

If you still prefer the final fixup, I'll switch to it in v4.

Thanks,
Aviv
