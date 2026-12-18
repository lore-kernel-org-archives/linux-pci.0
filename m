Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602959;
	b=30F+x23TfS6qaEJ5rS49rVb3bnO3hayqVa6RmlalnGolP0QmOiE66XtXSTeB+HAhf5+q
	 90ofnf37TkLhROi7b/GkA8XLBqHRujVDiNDanbxREKJb6ZFjLkDHiYcyPWtSagf1seVry
	 u94bMueFf+tIVlD0wUpvgQDFNBLPeGyxVN2bm/0irxBj53HvfDq77D3NJTkXclJK1UuKN
	 kH7bIg33CZmRawc71H8hZzKgD1g7ezkTiHuHW0ngiFhVCJ4qEXWVZT9vehEovPFgLLe2j
	 m3tMfTPFSN0yeppJLxMvYamfNlc4glRfoBNU38dg6p2Iu3hU0/AFBn7Wwnn0gi4LUvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=hrAjccMQgz+6d4uNzXRJRfeTrL1qKusGQPJLQaQ6uW8=;
	b=gcVHRSGkSEPzZieA4i8zgiemZLcUExzLteuJy4riLcXWDsJ6WwUepOQoW5wxeyB/lxCX
	 9IZxS0YX2US46SvSBuK0eWo1TQV5JxHSdSqKc2LoyPrIxXKVhF+dtpycDabnsDXX1CSnJ
	 fnE4aMhF95KUY8h47BxxBP87r2scM2ztk+xOceE7pkiSO39CqIWcWASVSDD9+0hRunsxc
	 rcnmR76/2uiBPoNJOxFrnaUbDyuYtloopMhnVndBCx480LX14Nkikk0jR1aiTIaaGo62P
	 hcSKxWDJzk9683M90u1hMJ+LO+K346NrDvDBJVC1nPiX7WioCkyXstbbrR7iu+V6bxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=M0AeHNYm;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C85606A32D;
	Fri, 18 Dec 2026 14:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C85606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=M0AeHNYm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797602958; x=1829138958;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=hrAjccMQgz+6d4uNzXRJRfeTrL1qKusGQPJLQaQ6uW8=;
  b=M0AeHNYmJOLTP2m7zJvRhUANBbMbMuvL/Cm90U34UCFa7u2Z/TsRBycM
   AUJUN3hvGKhI9RUxAQLJXRaxu/4QuJPQoZHkugrm4Z7e86FPsc3BK+iwi
   kDc46JvebIJGpeEw/0VpcPUKMKOUrDwLdMEBx36Ri6NMe8pe0/K77Er3M
   oGkjdz9OGVR8ovJNonYkRJWenVwojsnMTyNhT2+XLdFe+BvW9MjlYD9rv
   GVLT0TQObVcBUgYQ95n9aaJqsg5C4tkPrZ/EP5zJy3kYpA/gFPXfdegEx
   NJHY5hFDwjX9Z5pKHZgWcyF/8zCVqsr8F5URxfFF13DZTVCw8iigDJ7vp
   g==;
X-CSE-ConnectionGUID: yYcJ3WqSTR+LMohKKb2qcQ==
X-CSE-MsgGUID: N2erXtLhRG6XVxOw0DQEcA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37335175"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 14:09:16 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:25187]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 2e16db14-8a8a-4022-a6a7-cc7764a6c99f; Fri, 18 Dec 2026 14:09:16 +0000 (UTC)
X-Farcaster-Flow-ID: 2e16db14-8a8a-4022-a6a7-cc7764a6c99f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 14:09:15 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Fri, 18 Dec 2026
 14:09:14 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Priyank Rathod <rathodpriyank@google.com>
CC: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, Shuai Xue
	<xueshuai@linux.alibaba.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>
Subject: Re: [PATCH] PCI: pciehp: Power on an occupied slot whose power control reads off
Date: Fri, 18 Dec 2026 16:09:12 +0200
Message-ID: <20261218140912.1903-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217185701.1397594-1-rathodpriyank@google.com>
References: <20261217185701.1397594-1-rathodpriyank@google.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Priyank,

Thanks, all three points are addressed in v2:
https://lore.kernel.org/all/20261218134501.3198-1-sieberf@amazon.com/

Fernand



Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

