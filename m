Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679488;
	b=MUJioLdU7ToiMKz6CPL/RyQaSnZ4uNxkh+MpEXgWbENUtOGzSFVOVOzQZ2eBRf4CsI1P
	 lnxNyp2oEfS/Nx3kyFbK3HZxHCoqm0jdnrRRzOPJgwcYODUDgGZirfgVP4obI/ehvR14+
	 msXX/PyJK4C4cIJs8YLd+XmDa1tgZ0vvnHutFabf8ZZO9HrWfWpK52xzPIbcKtgMQeRhk
	 6uvSbcZFVwf5bqxZHOn9hkOqHzXZ1F4LyDRMCRCZuFDnK2ydDfF+AtcHF4sszwN3op+5X
	 4BWYJxOzqFoNpTRjbn6jrV+eFX/tAlV9fR3DfapuP6Bf52LlVymqV9fGzx8WZ1xBaOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679488;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0W9XJ8wqV1/wfhh9bmfn3Rmhmh5SMi9NevkmQaM5nOY=;
	b=BYIVaufitjWrgs4prGzphIEAdPI2Ptt6hHuOhZQrluQEaHRIc8YyehwXd6NUP9dsiwcr
	 MQ+3iIVyQEM8xdvCc9JqQqa02mYXtQ20Zd5T0JxopvRaTWUuSxHj3wJ3RFaPcQ4Q5JJoW
	 KwvPSVEW2QKGJm2AJ1KHnCiDy+cfRbxP75Ncfix6FODptUj56kiN1QuIIJ1MSPMq3hR4p
	 kGxnMPUO0t6YKvWItz3hdNiNxXtc3OCBB6U9rlxXCxqi7oBeJdoaQw/002zXbqkHDFrLu
	 j6w2p6DZyi1j1Mi8Kd745KElZ4enzzjL/1U5ZSVHG+Mt12eq1brjR7hMR7VvECHssHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JxjQ7+dl;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07E9606A31D;
	Mon,  7 Dec 2026 21:38:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JxjQ7+dl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679487; x=1828215487;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0W9XJ8wqV1/wfhh9bmfn3Rmhmh5SMi9NevkmQaM5nOY=;
  b=JxjQ7+dl3hzgwR37/ahH52Rc7f4OcfH0vcDcJ+qQMcq6/fpGRxCWo88M
   wESrfkc/xSLK9cmlYIrzwQ1QHn2tk1mXB2ic2hmA5e+soJMabH3mSIfgv
   +vDyE8bYc4+4MpR7h1fbisjUJXscdkseotx7Pr3rM7NaSKbMUrUdHey43
   5dlAijHvRKrTIjgfC8dwldUX7A16IEfrMCeHIpS0GPvfJoFOvCGHyX9al
   d4oMprzlvunsD2hwgFucAFJNwpdkOxWGpuASoAEeUJXBQZ1BXMgO7l4fv
   KJU1MsOTg6dB5gZrSfXvMSpl8nbmxhNegdeB8t5LEEhGMWMXQqu52Vk/+
   g==;
X-CSE-ConnectionGUID: Py5/jHRUQ0uqwh/HrV7QWw==
X-CSE-MsgGUID: mzX9rhilQRufiv8L8v4HzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5617849"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5617849"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:07 -0800
X-CSE-ConnectionGUID: OWuis2o4ToaFmLbKPk5CBw==
X-CSE-MsgGUID: h5WFmvY3SCeUVhWrR0jjTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14946060"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:04 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 1/7] PCI: Fix double counted I/O size in optional I/O window sizing
Date: Mon,  7 Dec 2026 23:37:40 +0200
Message-ID: <20261207213748.2954-2-ilpo.jarvinen@linux.intel.com>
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

pbus_size_io() accumulates the sizes of I/O resources of at least 1k
into size1 and passes it to calculate_iosize(). The optional size
calculation reuses size1, but size1 is overwritten with size0 before the
calculation. As size0 already includes all I/O resources, the I/O
resources smaller than 1k are counted twice and the optional size of
the I/O window ends up too large.

Remove the assignment as size1 only matters when the optional size is
calculated.

Fixes: a55bf64b30e4 ("PCI: Simplify size1 assignment logic")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed16ef7c26fa..272d43b96022 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1119,7 +1119,6 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 	if (size0)
 		b_res->flags &= ~IORESOURCE_DISABLED;
 
-	size1 = size0;
 	if (realloc_head && (add_size > 0 || children_add_size > 0)) {
 		size1 = calculate_iosize(size, 0, size1, add_size,
 					 children_add_size, resource_size(b_res),
-- 
2.47.3

