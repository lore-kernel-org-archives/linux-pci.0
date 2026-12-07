Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679494;
	b=2HQRBZe+44clawaH+jduBtvcGo9r9fxSTQm7scnbIlgASFuVcnTzVs6mHglrWt1r49wY
	 AhprFfQcOTTD2Of/YGRDWziLghMT1Sv4ZE6fMWABkC/ulI3fjm/u8uv09hn7bkr6SGxjy
	 uy4FXKtfPA/Gb1IpZ927OJbfDr6V6v+6E5qS1wdwFbYGa0IceP4WS0P1cPrhRda8JOI6X
	 VdvK90DRoiSaogykIEpLItOGrC53IHOSHByp8s9tr352Nthy4elNcgTJlTO6rVUAKz+pK
	 iNCqCDsbWAnaFjFA/sgSHzH+DU52fxn8Dm6dP3kqB3NjzumdHXtYD9cUYIpVXXyyK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679494;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=wiFKBxW78eDJUToX/0bbrd2BFYc6XdtneY4F/8ifZfU=;
	b=gBfPYFY0trfwy9DNnvedosrWSxaAs99Xnn4MfQpBB88Q7Wwt9ahyVsONSaBfbyS2hD2w
	 IJnWycvYbN+95w0wS2cKo4Q/Qbr6mv89vzueKPHUEtyx+sN0aJEUPuQrcsjcRXCtPpJ6H
	 4W7YjcuNRXgLbmfiKbdViwXtYco9V5c1AUGMy6Ei0q5BQJ1VV+YW5eh4loz03UcAau85t
	 FkAYFA+L4nsJmhqGUrTplef8R3Zr8GeIQTOtbM7OTbrowBV262/A6MJDay9N1FhOaXV3V
	 RfiwKyb1zANLOwsuXpsQ2et6OPOocSEJnRPrEyrZhTt4mh+XepTTaqUbNq8JDnSt1eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mw+d07Vn;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D018606A334;
	Mon,  7 Dec 2026 21:38:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D018606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mw+d07Vn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679494; x=1828215494;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=wiFKBxW78eDJUToX/0bbrd2BFYc6XdtneY4F/8ifZfU=;
  b=Mw+d07VnpZNvV/R/ud8e6VtoTNRxFODWomk8g06lTv4CuR1HDkkwdk8K
   x3txiUnHSgEuQhVaHG1kEt1vGeplik3IVlsjAwcNNDYyhGOc6bM7WkCeI
   0la8zvggz2s8u826c/6aSg90tEZAihGw8I+qtFD+jgPWy6RB3dK5Ibp6H
   2Wp2WSbSc7gWgVBSBgMnOLuXIKuLzb8LLnsJQwDrmkdbadOZ22zXLS5wJ
   cShea+hiHMYJYMUMcj7yl4Bdk51kIzWGiQbKtcAiJtxNJGB/BeheR4koj
   ARQlv3/CIwl35p4gQBMq7xh32/0d0UQS6hXFXwMvweFfvDCRbN8xwudnY
   g==;
X-CSE-ConnectionGUID: 8QFkDF1cQpmFwbZPHi6Ofg==
X-CSE-MsgGUID: hOdL4RuLQ8qTr4+cJ7swxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5617861"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5617861"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:14 -0800
X-CSE-ConnectionGUID: Z5Rp3cxMQ1G6TA1oO4dGBQ==
X-CSE-MsgGUID: 4oaDZDNURea53WlvmTCoYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14946106"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:12 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 2/7] PCI: Add pbus_disable_unused_window()
Date: Mon,  7 Dec 2026 23:37:41 +0200
Message-ID: <20261207213748.2954-3-ilpo.jarvinen@linux.intel.com>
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

pbus_size_io() and pbus_size_mem() disable an unused bridge window with
identical code.

Add pbus_disable_unused_window() for it.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 272d43b96022..536819e19062 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1056,6 +1056,16 @@ resource_size_t pci_min_window_alignment(struct pci_bus *bus, unsigned long type
 	return max(align, arch_align);
 }
 
+static void pbus_disable_unused_window(struct pci_bus *bus,
+				       struct resource *b_res)
+{
+	if (bus->self && (b_res->start || b_res->end)) {
+		pci_info(bus->self, "disabling bridge window %pR to %pR (unused)\n",
+			 b_res, &bus->busn_res);
+	}
+	b_res->flags |= IORESOURCE_DISABLED;
+}
+
 /**
  * pbus_size_io() - Size the I/O window of a given bus
  *
@@ -1126,10 +1136,7 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 	}
 
 	if (!size0 && !size1) {
-		if (bus->self && (b_res->start || b_res->end))
-			pci_info(bus->self, "disabling bridge window %pR to %pR (unused)\n",
-				 b_res, &bus->busn_res);
-		b_res->flags |= IORESOURCE_DISABLED;
+		pbus_disable_unused_window(bus, b_res);
 		return;
 	}
 
@@ -1363,10 +1370,7 @@ static void pbus_size_mem(struct pci_bus *bus, struct resource *b_res,
 	}
 
 	if (!size0 && !size1) {
-		if (bus->self && (b_res->start || b_res->end))
-			pci_info(bus->self, "disabling bridge window %pR to %pR (unused)\n",
-				 b_res, &bus->busn_res);
-		b_res->flags |= IORESOURCE_DISABLED;
+		pbus_disable_unused_window(bus, b_res);
 		return;
 	}
 
-- 
2.47.3

