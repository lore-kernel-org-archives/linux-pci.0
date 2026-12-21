Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868986;
	b=NqBtKHm47t1ty4WZ/laQXiqaRBtbjE7KjXUcT1L6lJ4qFI1ExfdPwkrju06tGV3aam4L
	 yZD6D/rTVw0XNheCGVAqQtNhnB4TEy+JZtrRYj74J4yExdNFwqMtVW4KYQzw3d2Wg6e37
	 hbwFBSZDdDJ99xOzIDTCkyTefMDjUQ+5Z1XrNgDipRpEfRNLG1XAzRjOchVDEbw7xDX8W
	 4gBG5+rw9o7V+nnK4KS7yFbTgY5gCksqNdG+wCF6BrtOYt+sDbba6YRu0U0LDq6c24XL9
	 qqMj0SC0xWdKj2MkMk+cijD7dfNKB4vYPeXjLXIvhLBymtKT5Ku2hqX1geALAzx8Rog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868986;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=2oeW52k2mYTA9W7QFmQ7cR2KzMMiHzxiQWhDfXb7+ws=;
	b=vXN2+zYyPPQndNXLYB55Fm7ixOuFF9+PQ9Lw6oR/tOJgRkvLfDIKC9BtDRr48yVy8LjY
	 1DCC07UuWkSjpdObnOG0ncJmGKWAPn3qt6BKYaDaNGQn0Ic5LoXejwNnFYxLb8vf/lX0d
	 k3y6bB2gsRm4Ti0Tk/79+jyKCVVcsiZqfC2I/UozVSHLc7HsIEoUZ5zxwd0ypeJSAB80e
	 KRGS22K4dP7lNXP19o22DZHbxsOYuTVZpKpcdSMgtzM9tpqQ7Ue4HAWRVr15fAVks3kbB
	 ROJUKADENd0vWF4gJnRw+Mgze2VKavvohhNsnhFzi/WSuHkyFJYyxB8Z55a8GBdvhqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NPavYfxn;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 589F7606A333;
	Mon, 21 Dec 2026 16:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 589F7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=NPavYfxn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868986; x=1829404986;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=2oeW52k2mYTA9W7QFmQ7cR2KzMMiHzxiQWhDfXb7+ws=;
  b=NPavYfxnuwRjACLG3z4GcuxpO4B66NhF86RXr3Il5toEOa03H/gGRHOb
   0/nyBBVQC+J/tiQbRE9ymDH5R9Cj4GfkEs7wHWl4fwrubTOUuj4rACK4E
   NE4ISwkNSRMvb1AmmUiUUZMLyDwQEliMUdOosxYRTL1YKyP7z3L7GrNvm
   dKos3mrr4WXriS8EyBsKF0CJzs/hCfREaI+3fQ9ktGIvzihVbGvTc3YHQ
   +UT0QpaaUVr+PP8gclepWrgv80WBieZEiwQGpEhh3qPG+CToTVndtRD98
   ZVn1gfrRJJMxAf7CSJ4+ATZeJUUyQQ0+4JGdkjybw9XMueQDl3ywPzzOC
   Q==;
X-CSE-ConnectionGUID: S37wLUgUSTus6mxHGJ2Enw==
X-CSE-MsgGUID: cpdjpQ7BT0eeUOoeXwftBQ==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37632070"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 16:03:06 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:12972]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 9f354b88-21fd-4459-8c75-737f20b7efeb; Mon, 21 Dec 2026 16:03:05 +0000 (UTC)
X-Farcaster-Flow-ID: 9f354b88-21fd-4459-8c75-737f20b7efeb
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 16:03:05 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 16:03:03 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Priyank Rathod <rathodpriyank@google.com>
CC: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Shuai Xue
	<xueshuai@linux.alibaba.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>
Subject: Re: [PATCH v2 2/2] PCI: pciehp: Remove devices below a slot whose power control reads off
Date: Mon, 21 Dec 2026 18:03:01 +0200
Message-ID: <20261221160301.23546-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218170035.1261019-1-rathodpriyank@google.com>
References: <20261218170035.1261019-1-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 17:00:35 +0000, Priyank Rathod wrote:
> Sashiko's deadlock report on this patch looks real to me.

Agreed, thanks.  v3 adds your suggested -ENODEV check in front of this
patch, so a port that reads all ones no longer reaches remove_board():
https://lore.kernel.org/all/20261221155332.92609-1-sieberf@amazon.com/

On the TOCTOU: I kept the check under pci_bus_sem.  If the last child
goes away after it, remove_board() runs on an empty bus, which is
harmless and already happens today for a powered slot with nothing
below it.  Taking pci_rescan_remove_lock instead would self-deadlock,
since pciehp_unconfigure_device() takes it too.

Fernand



Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

