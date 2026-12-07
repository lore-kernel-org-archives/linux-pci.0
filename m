Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679479;
	b=eU2Dj8lSbq5i9QEi9328k7rqlXtZfsRJLOq1qTgvDkcTO/1Ym6TTHR3/yMTyA9YS8Xvm
	 DIwcYKEt7Yhfzbj7JuOOWLFv26F21tYI2NtcPxu1SwwTrNbhOFH+j6vZ2RPpPl3pYYc3s
	 eoCTNDZLo1isxfFXPHtWuAT8f2QBhvPkfmZU5V80hhPICVYUgIVWvamEjR8poApFvXVOM
	 rpKZ2GQJtl3lQgcsJBEcBmvCk65dW+vgyb+DS8VDI8VBXdsaVZJqD7FS6q2sIqNjPYvgB
	 z4QB6gk+3D5TE+pBzCIFShUHkM6LFbgqqVC7RqHGfieALk0F2FWAy934oPzywWFNzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679479;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N2/aYbMux6DAE+CyA+Kn5fGJB31BdBMHPmvatG+W6L8=;
	b=isEwQp+UyAz+WodNdS1nUY9rvoEHI2k8XG0XRhntWGxW80Taq5KfMbC47K1jkTM84Ozc
	 CriMfsNSOnxxIX4SulXRRjjxc3MWbYGsN8JUNFD+QAoeaYIfqOozYV9GOQNs+NJrcj7AZ
	 US1mreSQGj3zr/aH0vFohTsym95K9sE9NsA56PMPN97bl5BClUNi5vwErFwvoa4iCV77z
	 sxoDwmCNT6OcHOsNfbfdK6DIQAHIHYCB+SWfVanfmOosUaMZNx8zbDXrJ/Re46kYZwYBe
	 Tdgx7FHLfFUoob6m7fwjtOX5fWT1M39bT3QO8QLSNPQKHY+i/bXsmNTFjAhoXFHgNBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oF3gmYlJ;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBB0606A330;
	Mon,  7 Dec 2026 21:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBB0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=oF3gmYlJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679478; x=1828215478;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=N2/aYbMux6DAE+CyA+Kn5fGJB31BdBMHPmvatG+W6L8=;
  b=oF3gmYlJDMnGwBYFW3fu7RoqxAEDqejN9B7H6Ok2uqoDktlzgPqiS+SJ
   YqkSi2JZt7csQosim2cxTYZCHXKknYkEvuLTSa0uiSoMUp11idd820AlP
   AWlqzXe0RUa8O7bJQdCh0i3ZBBPJ9ANVf5P7o/rSsoQsC1VKWsAqowKvW
   tcXmd0yRHQjQl8hYXf/uQIic2FsGia/wO1aJiQXgQ0uqVzG4EcChPhqqx
   fc15W8cq4lT4D/BT8xCnWVKFnpj/mEb3iu84qu2cxx6HqTg8iXBAipp4H
   aWeN5suwvn4ZAZ4GgdYTgLP8GBlGGHXRDtiScAhIahRdz/WJ8qgQsRTRt
   w==;
X-CSE-ConnectionGUID: 69Zmof93SEOwEYEXfn7rKg==
X-CSE-MsgGUID: Dx1SehisTHaJRVpFb5BAwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5614510"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5614510"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:37:57 -0800
X-CSE-ConnectionGUID: pnztduKzSBSFMwDDfAJBbw==
X-CSE-MsgGUID: Kq+CRliJQ9uupC+BxwBtpg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14685090"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:37:55 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 0/7] PCI: Handle bridge window sizing corner cases
Date: Mon,  7 Dec 2026 23:37:39 +0200
Message-ID: <20261207213748.2954-1-ilpo.jarvinen@linux.intel.com>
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

Hi all,
 
pbus_size_io() and pbus_size_mem() mishandle a few corner cases: the
optional I/O size, already disabled windows, and allocation failure.
 
The first patch fixes the I/O size double counting. The rest make the
end of I/O and memory window sizing shared, so the remaining corner
cases are handled in one place.
 
I'm preparing another series to fix many resource ->flags related
corner cases.

There's a small conflict with the pending patches of the PCI resource
placement generalization series (v5).

Ilpo Järvinen (7):
  PCI: Fix double counted I/O size in optional I/O window sizing
  PCI: Add pbus_disable_unused_window()
  PCI: Don't log disabling an already disabled bridge window
  PCI: Calculate optional size beforehand
  PCI: Share the end of bridge window sizing between I/O and memory
  PCI: Disable bridge window if adding its optional size fails
  PCI: Store old window size in pbus_size_io()

 drivers/pci/setup-bus.c | 115 ++++++++++++++++++++++------------------
 1 file changed, 64 insertions(+), 51 deletions(-)


base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

