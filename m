Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854237;
	b=ylxA1NtCEEJP0hFsRks4l304hmbaLMSfXdnhxAPN9FTaAqrWTcmnw3uGuUT7sB0//RFZ
	 aYukBN+peJouLW4nEo29ZF5sFj+zPSd1h3+EqoqWu7kHxLTFeBChh5IPz08sBUmVSFhaO
	 k7dbzno9UWENqu/q71j8aWzZ+LXTCHD7KVTOVVbz5x4nDGkOg0gGiJUFyJUD8vyAZ3VcV
	 86CgSSN42VYdwuDz0QVWa7rsJ9hCPCqYzS8FszrpOtOgkIQGS4mSlKY5UyQUFp88QP60Q
	 qVril/bkrcYlsTmy9C1XOdzSbPxwWQsEQUMlasrMPeicLO/BD69d9onIq5F+DM7tLpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854237;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bEAC/kz5avlbGkDW7D3QTXCzhDUELacQKabKXAl66xM=;
	b=vXcX4SaEhhoc3chp74hUEiArJzCT65Lb1rY5tosZdgvjZH+1Nz0VIyNhM64C6/0pfsUB
	 BvFulEGgIRwPn3Fe7zV95ZamY++lRV5YOKqSO954x8HZrBL0WNq16Le+uXhoUkyHCaE1C
	 QarEyXtuBFfkpwY3gudeFD2XsfB7WcNTwQm3W1njB7lT/buC13g6JeZCqG1lB2lodPau0
	 /39ogjWl6/9kzkGfaj3wghxleNsKsJ0RkOz2CKHZrjAFfqEKJOpcdLeII8U9hshd/RKZr
	 vkR7k33kLrKTKcyCU8eMqMXKO02MAz3A39nUfLbMvDSxwQ4LCdib1NhrFGkV9TDV7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NPsliJiU;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4D8606A323;
	Wed,  9 Dec 2026 22:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F4D8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NPsliJiU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854237; x=1828390237;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bEAC/kz5avlbGkDW7D3QTXCzhDUELacQKabKXAl66xM=;
  b=NPsliJiUHnFB8WmLU2EL+KValHt7JhZw5ISKXxNh8vkTsjsoeyf3oCIk
   2Eh3bjHuZtpi7OqBLDef/HiY/P6obh8PCM8rx7SZ2QhAWKCI0SSLpJVAa
   K+Jjhs0w1idwQuIqZP8dyzBk5szSCDAuAr9FUAvsm+y0bj21DkJSFYab4
   WXuPD1qqNkw19BxwLpIK38ZVylYCSsPHBQExrQFyEc4SuX8Cw3wdPzfPt
   lnPfVuWS4QVYzybpFMZ9hu1382l2B3rLNEoogca0250+ZWtE2L3qUedw5
   3Sr6hKqWNPML+UvwMI7buRqJGxSi0+BqbMzOEM+i2A0Pjz4A4AbZpl3xa
   g==;
X-CSE-ConnectionGUID: jMzRwm8FT06FSWU+AZcF1Q==
X-CSE-MsgGUID: cOm7sYgxQYuOGGVeRTZ6Rg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5828274"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5828274"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:36 -0800
X-CSE-ConnectionGUID: +u4kxPM2TauF6K9aRkQmnQ==
X-CSE-MsgGUID: xMTGQ8x5TZKPG8t95dIw4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15584278"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:10:34 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/6] PCI: Don't set IORESOURCE_START/SIZEALIGN when reassigning
Date: Thu, 10 Dec 2026 00:10:05 +0200
Message-ID: <20261209221011.2413-3-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
References: <20261209221011.2413-1-ilpo.jarvinen@linux.intel.com>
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

reassign_resources_sorted() copies IORESOURCE_STARTALIGN and
IORESOURCE_SIZEALIGN from the struct pci_dev_resource into the resource
before reassigning it. pci_reassign_resource() and its callees do not
use those flags, as the alignment is passed to pci_reassign_resource()
in align. Setting IORESOURCE_STARTALIGN is also wrong because res->start
of an assigned resource is its address, not its alignment, and the flag
remains set if the reassignment fails.

Remove copying the IORESOURCE_STARTALIGN and IORESOURCE_SIZEALIGN flags
prior to reassigning an already assigned resource.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---

There seems to be no case that break because of these flags (until
somewhere later in work not part of this series but some follow-up one),
thus no Fixes tag.

 drivers/pci/setup-bus.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 3f1b9fa8c0a3..3048c8a186bc 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -458,8 +458,6 @@ static void reassign_resources_sorted(struct list_head *realloc_head,
 					res_name, res);
 			}
 		} else if (add_size > 0 || !IS_ALIGNED(res->start, align)) {
-			res->flags |= add_res->flags &
-				 (IORESOURCE_STARTALIGN|IORESOURCE_SIZEALIGN);
 			if (pci_reassign_resource(dev, idx, add_size, align))
 				pci_info(dev, "%s %pR: failed to add optional %llx\n",
 					 res_name, res,
-- 
2.47.3

