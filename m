Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679502;
	b=VXPafzpeKyUS5kyWGvSpamcK8Y/QAbJRC+MPTAnJEsyfVEyvOPLux5DmaBbUlhHOVC2a
	 uNblYgWV7wPNWCrY44AmrVzaxnTTM9knlk3shJJfvASuCxdSsnxM+FuU9WdDWf3rVxhl4
	 6JowY1m/1vThnhG/AZVm+IvxqsED38ZF5thWCpAtfj6niB/oEkh1pKBNQHKC/wezSqFK/
	 W3nYTHQMej3peJugtT2IdtCoWrm7DizCt/4aBlrhN9BJ3bFMvOThiPfuZpBE3B1DxEYSD
	 SMY8pM0DNbT8J3A6yzgViO218vh1qlJ0rP4uanLog1tcEODtR3mZmHiTrlnrleXDw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8w6fZyAPSsQvLNrgR/i/J5TwvXNFZO3C0FFmsJAyMJI=;
	b=NB/QGg1a4krsUqJSfbgL8UoxNhSsbfBE3SvmkazTa6HCXKZdtmCSq9OV7f6JySRdoNp7
	 harfIof/K+FPKHCt2HaeEP5ANuhMrbweVgMN++RQtcRFVU8vWZQMXH5LejObvZOBhE0Oy
	 O0qhzHRD4UevGOez/+5kKmVEZZHQhfWLoiI/px8J7Ob/MTFUU3fwVeHo9v9oZlAjRcWBF
	 wyZdzV/9MM1WgV34cGTw9cKeURojz/h51MR3YAHmlVKZW4X0SbnLkWfVBBFY4TQfRFBew
	 URDUkNM5Njn1iQlVoZBcjCnw+xzeuzIEmMQtunKymGa3D2nOcW90BWbrUAYTSJHd3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="IufD/dqd";
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D69E5606A31D;
	Mon,  7 Dec 2026 21:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D69E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IufD/dqd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679502; x=1828215502;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=8w6fZyAPSsQvLNrgR/i/J5TwvXNFZO3C0FFmsJAyMJI=;
  b=IufD/dqdkPO0CKFF8w1Kkp4MQ4uoUXv9KIxNz2NkZYIYzM3R7uaWISzt
   ViZPsF5FsfXkuMLCWBSvjHLHgPVmUg7NQS0M+Dxa2uK6ZKBJHzBLcYoYs
   0RbMvkX6tCAXHYNvNU3FI8jzMFLSmOTywKdNYktVIKl3DFtjTTJpoFK/L
   jULZmAH7qph+Fwinj3qbrgz3lVrBAlBPg3tVkQ2doDFrgcB0b4wSJ07RM
   4N53Uyp3tesRyzseDkJVAGzRKXb+piCAKAWONYjltunc98fCPex5D8MRd
   KWnWhxXH0HX6p9LNj/eCtkCNQ7yYKp+ZYleae6u3BbWA3rLSdoOz2PNS7
   A==;
X-CSE-ConnectionGUID: LuStdTXPTHGoOT0Yeo8o1g==
X-CSE-MsgGUID: PLu1qhGHSaqaP+9Mqk336w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5547228"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5547228"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:22 -0800
X-CSE-ConnectionGUID: 5YTEETIgSwSY2TQUfkNGOw==
X-CSE-MsgGUID: y3PH8jUDQgO6AvYcxf+fvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15057583"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:19 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/7] PCI: Don't log disabling an already disabled bridge window
Date: Mon,  7 Dec 2026 23:37:42 +0200
Message-ID: <20261207213748.2954-4-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
References: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pci_read_bridge_io() and the MMIO counterparts initialize a bridge window
that is disabled in hardware with resource_set_range(res, 0, 0) and
IORESOURCE_DISABLED, which leaves res->end at -1. The check in
pbus_disable_unused_window() sees a non-zero end and logs "disabling
bridge window ... (unused)" for such windows even though they are already
disabled and have zero size. A window that stays unused over repeated
sizing passes keeps its non-zero range, so it is also logged again by each
pass.

Log only windows that have a non-zero size and are not already disabled.

Fixes: 8278c6914306 ("PCI: Preserve bridge window resource type flags")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 536819e19062..65fd7def4beb 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1059,7 +1059,8 @@ resource_size_t pci_min_window_alignment(struct pci_bus *bus, unsigned long type
 static void pbus_disable_unused_window(struct pci_bus *bus,
 				       struct resource *b_res)
 {
-	if (bus->self && (b_res->start || b_res->end)) {
+	if (bus->self && resource_size(b_res) &&
+	    !(b_res->flags & IORESOURCE_DISABLED)) {
 		pci_info(bus->self, "disabling bridge window %pR to %pR (unused)\n",
 			 b_res, &bus->busn_res);
 	}
-- 
2.47.3

