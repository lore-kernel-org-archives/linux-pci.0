Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524409;
	b=t1jpH9u3ZHNf3cV80KB0V/m3qOefLaf2EHOU4g3nkK9USo4WUnpbc13/akXZ5zKdn/2e
	 HbQkf6aHSeVsc5mTLKnRENSyUHMKV4LN/MB9frR6PwW1UkHJiY+JblOPcpqgOeWoR1Vfd
	 1hsHl/ICA06Nd42EZ0yUaqwrQ6pdn+hdgFpUCZ7FJ2iHdgWjbek917NxnxGM+YhGFSsj5
	 SDHOeMojwTU9hR3JE4/9xxJmUJ9jk1oeYfr9sIIZC/AD8xLnY49j8i23hTLtLvFTBHW1K
	 wjcaw6iJfLfK/SB28ziQi0JnXnynsIo2t24Kz3RRnqKi/ODgoTEhhNfKX48Ysx9a0OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524409;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=xFv3l8oNcVxtHg2tm87QyrY/42pwyzlclTHiLjquC+o=;
	b=CLPhWPWWN6aN/rB8L68FP7z0YOQL51ks06MDPjIHBWo7FE76EdGuOZ4s9mWQurKaZYQf
	 cXiHyp4+qWqunE8SOPaFArt+0s4R4ctLB4y8YSi2/jlv2YtIhV6iIv490pdnkhbhHeEsz
	 2UXcuJ+g2iQe+Kt3ufIAqjii/p76nVof1qU9D/fbBmyX7hghmBJa48Z8uHRk77NQ8LgNj
	 ANv7ThbfYK63ugY6eUaYM4vmRYGWOmpm22mjcaxnmD4GKPWwV0thEmCvy6rhTfEbISo/A
	 bN89Cvc+ZSzhxzvA26IeTFapSPr1eHXjhei/UWTmr5bdq5RZRUjRK3soXZWWRrNV4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ci4vfFvp;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A79B606A689;
	Thu, 17 Dec 2026 16:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A79B606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=Ci4vfFvp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797524409; x=1829060409;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=xFv3l8oNcVxtHg2tm87QyrY/42pwyzlclTHiLjquC+o=;
  b=Ci4vfFvpn9fw28w8JBlWhAzH0caZLNakVKijdHLtT+fruGDed1CShd0z
   99S1EnFPZn3C74eYz4EHwMu6CSNZ9IHlhTdTQQmP87I3LHYM6gg9wk98I
   N77Yftz08VZJ4/YfhKmP82EL3eMnSbx/ZhnJqZmhqMpS5mbcJ+oOp43fn
   692qcXgS8kjL567ttxrrmzRD4b0OgqGD4Lh2ORLz8GGfKK4wPXs2v64wA
   MXUO6WOx6F/HQZS8fYSSxJ07SZjeRxmsge3UA9Wf3HpP9D+49hVRrAvzu
   zRRF4+rjAZGokZfy7Jk6fY91OEDtrEOUcudrVnNqkVHZj1ty/d53cOchR
   Q==;
X-CSE-ConnectionGUID: fiEH0ZcbSW2e6GAgZNQANg==
X-CSE-MsgGUID: FY18EjbCS1aSWDENDozjfw==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37286771"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 16:20:07 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:21885]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id e88b1dd4-0fce-40c7-92a2-edd3943aeb68; Thu, 17 Dec 2026 16:20:06 +0000 (UTC)
X-Farcaster-Flow-ID: e88b1dd4-0fce-40c7-92a2-edd3943aeb68
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:06 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 16:20:04 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Lukas Wunner <lukas@wunner.de>
CC: Bjorn Helgaas <bhelgaas@google.com>, Manivannan Sadhasivam
	<manivannan.sadhasivam@oss.qualcomm.com>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, Zeev Zilberman <zeev@amazon.com>,
	<linux-pci@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH v3 1/3] PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from D3hot
Date: Thu, 17 Dec 2026 18:19:58 +0200
Message-ID: <20261217161958.4059815-1-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayLXqjD6qCCPVuUr@wunner.de>
References: <20261216120436.3025160-1-avivb@amazon.com> <20261216120436.3025160-2-avivb@amazon.com> <ayLXqjD6qCCPVuUr@wunner.de>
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
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Wed, Dec 16, 2026 at 07:25:46PM +0100, Lukas Wunner wrote:
> Is this really pciehp-specific?  If a bridge can't signal PME from
> D3hot, it probably shouldn't be put into that state irrespective
> whether it's hotplug-capable.  It might want to signal wakeup
> for other reasons than a hotplug event.

You're right that such a port may also fail to forward PME Messages
from devices below it. But dropping is_pciehp would also keep
non-hotplug ports without PME from D3hot in D0, and change behavior
on systems where nobody reported a problem. For hotplug ports the
failure is concrete: pciehp relies on PME to resume the port on a
slot event. So I'd prefer to keep this patch limited to hotplug
ports.

> I'd drop the code comment.

Will do.

Thanks,
Aviv
