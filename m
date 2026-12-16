Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423524;
	b=oh2xqZReEiKulg3ZIvTkzQGLJqt7se34yhuXXcgSMcfT4xHnKZwuJbBN5Cnt8rUpPV2C
	 /84AHNuhZCOIMFdVdxD27maz1pGzbCMcTQJlLEcWdMxF8aFsbZhmTxpkxRW0qTEPVG4ef
	 U6a1ZVJqm1dUNaLMvX0v0tma083YqGQWpLz5s3ruAGR0pLpDUk1iQs+uo/25Sr2PNgK24
	 HplKnzbedb2ZEe7OJ5UVO4LWENGUZLrECYd4YZ6q27CnD9g4k+LqQbHgLJFz9UzbXZy+0
	 YbAzMoDPc65ePmz6jc8Lu4e4xOgQY5Qm8z5ThspWrwIdIWtVLT1ElFJ1UTK3RXxZQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423524;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=k5uYlKahSSoKYoaXQ3A1gzbCIpRyJ7VT/4iQqtMlQLw=;
	b=e+C7VX6qGQG1glkAzkllRNmwlx7/a/izNt9tvV5xL7nL8qCBDol738M6h1+ENExR677K
	 TpGXOqkmTcuC7HDY8IKGG5Gwdr7dYawdUtJsJiErLsBMqRls10BAdXwj+qKklJIYNqN54
	 udeD33xW4RWinDprU3Rtu/a9igmmiNc+/w2r2lViN119xwuMZDacsm3LgbmdMu1rYUz97
	 ttxErmclFyjNVxNXeGsNp+Jfp2uf9KkWhZRV7qT1jL9o6p3FGsKDZZcCRJUDu8iih5v0b
	 mAzqEfLTotER5AEWBAkgN+2I2Uc2qv0XjM9YevYt5X3k0/pjayk4+dfkLusPqfs2Hyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cTXPaieg;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D20606A32F;
	Wed, 16 Dec 2026 12:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3D20606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cTXPaieg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797423523; x=1828959523;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=k5uYlKahSSoKYoaXQ3A1gzbCIpRyJ7VT/4iQqtMlQLw=;
  b=cTXPaiegDJ5hg9K7/SRxwlibitjw+lHdFcQrkPaQt5FI3sxAJ1GcWIOL
   B0Kxst8Bzymk48NB0r6EwNzSb+WaQD4O0+BHrwHCuQFUZAuGhZfKdJ0xN
   8qm5GthcfapdqXiNcui5otYVe9rGI6qlafujSRy1dupMLJBmLMwmkkhDL
   7F+84IrH40c8W1orgTZgFq91PZJH/gUm0/1lW/UVN3nri/huwKTlMIrC8
   daBBvhCDT3diS/oiCkvgcDkMEng34521x/+UeAuuD7uUJkLuDFPCHY/ww
   oYlcpeikotIc9CXQgSqxNU9a9l5qPiEf1Jxgl0yRNxb9RZ14ucuOr7y7Q
   A==;
X-CSE-ConnectionGUID: kIJ6DnKeRRuV9s2z4mBIdA==
X-CSE-MsgGUID: nEKXS3kVRqGPKY2UpE2EWQ==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37057456"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:18:41 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:25330]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 6ac251b1-52c8-4da5-80f9-1568ba40ebaf; Wed, 16 Dec 2026 12:18:41 +0000 (UTC)
X-Farcaster-Flow-ID: 6ac251b1-52c8-4da5-80f9-1568ba40ebaf
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:40 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:39 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<manivannan.sadhasivam@oss.qualcomm.com>, Lukas Wunner <lukas@wunner.de>,
	Bjoern Doebel <doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>
Subject: Re: [PATCH v2 1/3] PCI/PM: Honor PCI_DEV_FLAGS_NO_D3 in pci_bridge_d3_possible()
Date: Wed, 16 Dec 2026 14:18:32 +0200
Message-ID: <20261216121832.3037227-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <e80768e9-b906-4381-9ba5-4d8afc877524@linux.intel.com>
References: <20261116165110.2773301-1-avivb@amazon.com> <20261116165110.2773301-2-avivb@amazon.com> <e80768e9-b906-4381-9ba5-4d8afc877524@linux.intel.com>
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

On 11/16/26, Kuppuswamy Sathyanarayanan wrote:
> This ignores quirk_plx_pex_no_d3(). It is the only other quirk that
> sets NO_D3 on a PCIe port, and it is a FINAL fixup.

Thanks, good catch. v3 drops the NO_D3 approach, so this no longer
applies:

https://lore.kernel.org/all/20261216120436.3025160-1-avivb@amazon.com/

Thanks,
Aviv
