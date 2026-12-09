Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854221;
	b=KTLsQuESt3CmsoLxJz/WWQOmoW4OxUspx7UF2JBBhveKaj2Zp14XPn9RVdo+Clo2v/Oz
	 2l7a9aDTbPnaRWre0D0F3/5FxXilpNYffbF4aNep20F8nwR/XIJtQMUThIBiHWzSs2PZE
	 Cp1yBRHHyE6g1lEL9pHG4dHtjOAnK7wEWxhIZdZah+YE/MeV1IkMlL/Gnlr6A/klkwxlJ
	 gMZ97bysnD2zkZp4jYcW/FgEMtt6h3NdsFFSBqWRvJp+/BzLFcIj9oUghs7woVccmxEzZ
	 oFPMIoOQoOuR8QzfYzbrgYpBZW/J7HIy6s3XhCmm9eSnGwMekPxIrcWhigM9mVxEWrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0KETRRRV9cUZxK3XCwDyRP+1kYTwS/3Lza8jUt+Jw2U=;
	b=B7ZsBwnAEKGi9l4qTks+tbctCyHY3Dh/03fZU6vAZDOLK7euYKQpGI/NTTsNdr0g9MYp
	 QUq6Je72cPbvM4wBqxs+/qObVVl3ZNrc9Ss6nuaM382pa+tkOlc1OPr/CIKBjG4hV1Xqk
	 FH6v0x7PMNxoP2k8+8QkEbD5IRxuuYBAWQ+J+9AqhhIIgegWbC7DAdJkQ2kCABWKv6dsL
	 EeZta6v/8iR6StirJr5wwA4Ft544aBCG2ldYorvGJliK3w1WJSjFaHCg+pWno+U8BAoiA
	 MpdF9Mv50IO9TpG8QdVxfaDPAmwR1BLRnivrR2eLAXDRVgN/UONbhl15O6ZVL7yzfyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aG5wtpEs;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58314606A31A;
	Wed,  9 Dec 2026 22:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58314606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aG5wtpEs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854221; x=1828390221;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=0KETRRRV9cUZxK3XCwDyRP+1kYTwS/3Lza8jUt+Jw2U=;
  b=aG5wtpEsv6rMnmoTUmACqqJ8h4W/9XXdzRi0qYRcgVsBRCEluYGCQYNT
   JhatoV2RSFhGhU1mnJvRU2nvN22UuQwNBV5c8QdE8qJRTvpX8CkSkTNJj
   Z/y9ZEX1pf97ci1x4uPgTS/hFJDLjH057LVuJfX/7XX/PnEyLYMv1SKM3
   WgcQmXm1iIu2dLGi1KTTtNcygT6IhVHOCpxQ3ISjtQbEPx6mHQvGoPO8J
   0dqFgQRDXadqBP5h3gO1lzEm71V3aBPNswveWiRyVO8E/kXEIrjpXV0Yz
   u2gONVC7E6VrDpVqaBUhifwDpNNeyuj4X61DztrqrNUUCpkaTm0wMRYRT
   g==;
X-CSE-ConnectionGUID: 4X3Mjy9CTVKzPUgNZK0aIQ==
X-CSE-MsgGUID: sztZ5dm7R6qxMqrR0LZgnQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5691359"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5691359"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:20 -0800
X-CSE-ConnectionGUID: 3xdoa824TkiIsdouw0X++w==
X-CSE-MsgGUID: ylETFRuWTz6gfn5byC7euw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15584207"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:18 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 0/6] PCI: Fix optional handling in resource assignment
Date: Thu, 10 Dec 2026 00:10:03 +0200
Message-ID: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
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

__assign_resources_sorted() applies optional sizes by enlarging the
resources in place. When the assignment fails, the enlarged sizes stay
around, breaking failure evaluation, and the head list is not re-sorted
when falling back to required sizes.
 
This series applies the optional size only at assignment time and
re-sorts the list before the fallback. The first three patches are simple
consistency improvements related to areas the fixes are changing.
 
In addition, properly determine resource optionality when the resource
itself has already been reset.


Ilpo Järvinen (6):
  PCI: Rename pci_dev_resource min_align to add_align
  PCI: Don't set IORESOURCE_START/SIZEALIGN when reassigning
  PCI: Add a helper for selecting between assign/reassign
  PCI: Apply optional sizes only while assigning a resource
  PCI: Re-sort resources by required alignment before fallback
    assignment
  PCI: Use the saved flags to check failed resources in BAR resize

 drivers/pci/pci.h       |   2 +-
 drivers/pci/setup-bus.c | 170 ++++++++++++++++++++++++++--------------
 2 files changed, 111 insertions(+), 61 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

