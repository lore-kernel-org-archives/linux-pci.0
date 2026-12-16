Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423535;
	b=ypHEqgvsRB+NfG5rTDMNHsgVf81VIHOnv2/i6r+AYwXIkngf52Ff1stiZ6jY+D/UYXFJ
	 kdT1RrA3j+CquvxJmHVzcvCLvyJFBL/JZE2QXlLLV7Twdzqx70L7Z1cJMs8GoWKi8wm1E
	 Kg8fix1OLS4XBn3N/BpU5pMKHiBCIXzRExYhS4FOB4zHKm2mIyp3wLRm0Ixc4JjdybXY3
	 E6faYJu9TCUe2qpvnUnkt4/m5vF+AzE67noMbAZNy6a9fKYVT9opZbC/n3eKlCaJ42DNh
	 hOnYoRK+6FQI8AAUvCDKBUm4eIMz9m8f/KSCDFQQTTVLl8o6TOKRaVaZUwD4rhRrbHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423535;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=HU/lJiMjl+qYXdz3Z+7oRLSfbEUFUO3CE4jUgR21Pik=;
	b=GyDLoKCvr3ZESF2yayWFfezoVYe7/77WdNdAXl9XfEJYC/fWRHLXdJpg2hliiClFm3re
	 3Uj13o4DEaGFFQwdibbkFPLDDsR8XoZVzPilD9KrPp3E9EZGyz74PNIeg95PBGS/yo0KF
	 3igp+SnZ12Owhp4BvkH3TF9+Nn+q0nN5LpirJ4NQB2gTGAQ7TEXnN4P8SZxUYnFutZwcd
	 xhz631yxmtA0x5qZAPVU4+TgccsjdfcJfNYPp4LnuVDUrKWZqRdStJ2w4bOS15clWGznC
	 vfjQxe4F1N5kKnduOFSGA+3HsYrDft1f+8xWV53RSVZuskDOIzypVtAWHV2kIjYACzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=f1m99fVn;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB300606A32C;
	Wed, 16 Dec 2026 12:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB300606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=f1m99fVn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797423534; x=1828959534;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=HU/lJiMjl+qYXdz3Z+7oRLSfbEUFUO3CE4jUgR21Pik=;
  b=f1m99fVnI0RW7LNK9tYIF9vy+nHFcU4fZc5aK81L1PtzsY4vHTeTq0tM
   SHC5fWS7UaNQ0LS89Kj9TgfTlNH0IihuTP8/QZXqNKxFEEJp9efZLPm76
   GmXbvd/P5E/oRpZ2ydiKbx/mGt46ksRxeXbYyb2hxctuIpjlEJVR/gwwZ
   G8ljt/tfHweLsWXilWYCCxFg5PgmWTVNxX92tfUS0zWVyArgo3nvR1h8S
   R0dJFliIV5zl+7Kp417euwF7EhVs+nQJ8gv8JcC+7zw73+qDkJzawiILC
   Gopatjpt92m9cqhKgbBed6woshLWplLS5eU2LyJxVHpK14PVnlxqx7VO8
   Q==;
X-CSE-ConnectionGUID: cLw+K2VvStC2yNUe/s0wBA==
X-CSE-MsgGUID: Imb2Y7gnTEmJD2nWeHjPnw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37141797"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:18:52 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:2015]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.4.99:2525] with esmtp (Farcaster)
 id 45c55920-2846-47a8-b1e8-57b6ab3f3ad4; Wed, 16 Dec 2026 12:18:52 +0000 (UTC)
X-Farcaster-Flow-ID: 45c55920-2846-47a8-b1e8-57b6ab3f3ad4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:52 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:18:50 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjoern Doebel <doebel@amazon.de>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<manivannan.sadhasivam@oss.qualcomm.com>, Lukas Wunner <lukas@wunner.de>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Zeev Zilberman
	<zeev@amazon.com>
Subject: Re: [PATCH v2 0/3] PCI/PM: Keep hotplug ports that can't wake from D3hot out of D3
Date: Wed, 16 Dec 2026 14:18:43 +0200
Message-ID: <20261216121843.3037349-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261123182409.133044-1-doebel@amazon.de>
References: <20261116165110.2773301-1-avivb@amazon.com> <20261123182409.133044-1-doebel@amazon.de>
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
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Bjoern,

Thanks for testing. v3 changes the approach, so I didn't carry your
Tested-by over. Could you retest it?

https://lore.kernel.org/all/20261216120436.3025160-1-avivb@amazon.com/

Thanks,
Aviv
