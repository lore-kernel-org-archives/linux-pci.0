Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679530;
	b=cFvEn3lpVfxhW6FhQ1KPxo0/x0td7+bBFhdbbwe2DkCHiSm9uN71Gjg+mJ/JjQnJRKK8
	 B93UF6FHfE8RldZWerr4iB5oXGloMrc1RO6UfZl+xFBEFZPp89MU5NSPRkXYz/tec+YmY
	 JGDR8w8YrY6L4XbUyMgkRWaThSS6iwXELjZXBEFflTDPMLp5bfnQCKyxQ0fyhuzzbTnjm
	 zAOxcN9AjvFhfgJSioNeDqdGbT1Cf4cGEzrz9szoJmJh0Jr/4hnMXbyMqFmHDFhwRKbMg
	 SvNEgjBlsi7HfqTUfqzsfArlW3JgnjOyg6hii2x56U/z3HihdMZYq9oHOK37Rxhky+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679530;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VC2YtLkxR8r0IhT63PFSSyKzGYXFNndkrncAq+Jw8eA=;
	b=tkq1dE8uWRuc0LCKCQoO1Qp5Gqy7R2R9OKRXYH3K6E9H7cHRcMJZJYN4E9oGG7qfPVyD
	 R+KKXd5OZbNf5TLMAgf1ti4kvc6k1lVvoIPeZD2+8FWBo/pkGBkMkNqnvXZxjVkRpUhv3
	 jjb6kXhbG4SmHZLEck61t0m7QmQt4FM/qRBNCGSeqdE7+6CQrn9iilTcZln2A6tf0USwe
	 JX4ru5TxJsWZnVWHA2T7pGiTFLuQBSkxVze0izhH9OqKbjyZDoUC7saGJ4znu/clJm/HX
	 fk3BJC51NXEk+zSEVjZigmdcF5EowHleU214aU8YR9HWY4UzM0OgSq7hEWIb1y/Q0ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dk+iUzjJ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEC8606A6AD;
	Mon,  7 Dec 2026 21:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACEC8606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dk+iUzjJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679530; x=1828215530;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=VC2YtLkxR8r0IhT63PFSSyKzGYXFNndkrncAq+Jw8eA=;
  b=dk+iUzjJGjdv3nb46V8OZ70jROeSAixeY6wMnI0QEvozIVzD1EuDNzE3
   YmBFg53OFTiFY8rcjmTuGvL2IPcYhcJJ5Tz6Bq1cpuzNRqVq6ZOtYLlvM
   3yAchVbZ9AdbS6Wxb7RWZKrPWeSUW8lih8xiaKnhXVOuTdyMkwskBnjb8
   KbOzN91z37njf95dptKGKr2bjj67xrDJGy9Zu3Plu/Af566q0C2g1TeDm
   9hsldk0RghiH2H290Jao6PV/kM6zFCIfylebE6whjL4n5l7Ar7CCQy91k
   O75bei+4eyE46n5CSn4blZF8pWc+4BrI3kJEXPJqOmAUF1UUhw8m58QyV
   g==;
X-CSE-ConnectionGUID: yepj0oo2QImTVdtRAx/ipg==
X-CSE-MsgGUID: Gi0k5B2tQb+JXSE3kLRzJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5617789"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5617789"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:49 -0800
X-CSE-ConnectionGUID: sNWgC4NYS4CnPwMY6JWvOg==
X-CSE-MsgGUID: GOXIy5UUQXe4ZqK00dGMWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14612215"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:47 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 7/7] PCI: Store old window size in pbus_size_io()
Date: Mon,  7 Dec 2026 23:37:46 +0200
Message-ID: <20261207213748.2954-8-ilpo.jarvinen@linux.intel.com>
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

pbus_size_io() calls resource_size(b_res) twice to get the size of the
window before sizing.

Store the size into old_size and use it instead. No functional changes
intended.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 7251113ab3cf..ffc1e4f935f8 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1128,7 +1128,7 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 {
 	struct pci_dev *dev;
 	struct resource *b_res = pbus_select_window_for_type(bus, IORESOURCE_IO);
-	resource_size_t size = 0, size0 = 0, size1 = 0;
+	resource_size_t size = 0, size0 = 0, size1 = 0, old_size;
 	resource_size_t children_add_size = 0;
 	resource_size_t min_align, align;
 
@@ -1139,6 +1139,8 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 	if (resource_assigned(b_res))
 		return;
 
+	old_size = resource_size(b_res);
+
 	min_align = pci_min_window_alignment(bus, IORESOURCE_IO);
 	list_for_each_entry(dev, &bus->devices, bus_list) {
 		struct resource *r;
@@ -1169,12 +1171,11 @@ static void pbus_size_io(struct pci_bus *bus, resource_size_t add_size,
 	}
 
 	size0 = calculate_iosize(size, realloc_head ? 0 : add_size, size1, 0, 0,
-			resource_size(b_res), min_align);
+				 old_size, min_align);
 
 	if (realloc_head && (add_size > 0 || children_add_size > 0)) {
 		size1 = calculate_iosize(size, 0, size1, add_size,
-					 children_add_size, resource_size(b_res),
-					 min_align);
+					 children_add_size, old_size, min_align);
 	}
 
 	pbus_size_finish(bus, b_res, size0, size1, min_align, min_align,
-- 
2.47.3

