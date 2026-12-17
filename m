Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537018;
	b=LX6MgcJQprfVBm0E/xHm/jjXo3W4vRriNVHF9UwYx6v4xOeMDrxVKGuqry0mBKRF3zyl
	 51UKDpwyDdVOj35u4hpk3njXgxvg4GWGK2bh9hwhrfy3ZqtQN80wRM5oukm6qn8LO1lXh
	 aYDQnX4MJN/ea5U8lukQLUMiZ0ATHGtFBM3b5MSwZSUV4U6mS/K4f1AXoY1XCma85vRaD
	 ay2bJJqm88o8bBuThBKlFm4Nm25Kfahu47PGliquhWgzpYOlpoWypb1trhdoyu6IRJy8G
	 N/akeFeWHtjVrNz52eb1yKBHXux/3gOCTAZAMqAPUMrBMoHH0LpTepngdTJBYKxoXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MM68ccKsykPoKDrYuRTg6oj6cJ8mdqJMsfQThGrvM2U=;
	b=YDC6UNqHZ6cdJwfMW1qAKE59ehu+sWiRD5RKZLY708VqI6Q5A4SmF/EzHhoI1aColxve
	 XlKe2ClLhpjmlI3KMBmznjXdNUk2GQXfcvip7Za0RHbwWCUmVeajtCdM6ORjHEtm3Ybwu
	 uVENwXi+pfSPB+nA7LZIxk/KhRZKTPSKrdCOJay1rL1QqDai/9N6l/0sPOouc6ZpHHc/5
	 lPi2XtIbzbYaBFxy6V89ajChABOW31t5ImX3bquWp7X1aOSbNmzn5roB26anlBv/LKWRU
	 Yl9vLhsk0QSexGIZk4eSXhcU1GRe7Mg7NuIkqu2seytVJkizkpfPknGGkCt7s6UwMGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ciQTnXf5;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5554B606A31D;
	Thu, 17 Dec 2026 19:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5554B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ciQTnXf5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797537017; x=1829073017;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=MM68ccKsykPoKDrYuRTg6oj6cJ8mdqJMsfQThGrvM2U=;
  b=ciQTnXf5lcPTn+pAR5nm10ZdxzPWKhjaUewe2ShjVd24j6iBGUfR8bQm
   VvdT/oqpblDGcxXCTT4Ku9NjqPQtrDicj0zj+GHZh5psoXZ9+W/LgFan7
   72TR1ZL4OSdIA8Q/lZF/QElSehQ7KubKkPDJBpX13gGhbTb2cHntEbtz6
   sC6Hp2yZ2yYIIlXoO56BKNqOvGGotf2e9eGxWeI5z94+rpImkEUDSsH1I
   LK092iG1V9fg/yuU5R0tNTKvyiyeaD+fcBtrPOqLDzo1ENQxhGIalTzxF
   mCo57AL4Xpz27xKClJvzh8adYU6ahpjpbd57ZEpGGqtiiZsM2o0ZZR1EH
   w==;
X-CSE-ConnectionGUID: BDItcbq+RPaSv5eTu13aBw==
X-CSE-MsgGUID: 2qzzYjx6TduLWeOVZsiN5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6814066"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6814066"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:50:13 -0800
X-CSE-ConnectionGUID: cD0Q9QBNRj2avi0uW4wJIg==
X-CSE-MsgGUID: Up1Tj3FSQDmsgY40r8Csmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17537577"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.245])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 11:50:11 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: "Claude:claude-opus-5-5" <noreply@anthropic.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/1] PCI: Fix too low head alignment due to remainder leftover
Date: Thu, 17 Dec 2026 21:50:03 +0200
Message-ID: <20261217195004.1541-1-ilpo.jarvinen@linux.intel.com>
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

calculate_head_align() may return 1M alignment when any aligns[] order
smaller than max_order has more resources than its natural size. The
head fill loop first lowers head_align down to the current order's
alignment. If the remainder is not consumed completely, any remainder
leftover at that point is at least the current order's natural size
(the resources in aligns[] are always power-of-two sized). The
subsequent iterations then always find enough remainder to reduce
head_align one step further while leaving enough remainder for the
next step to do the same. This results in returning the lowest possible
alignment, 1M.

The remainder cannot be used to fill gaps smaller than its own
alignment. Therefore, zero the leftover when head_align has reached the
alignment of the current order.

Fixes: bc75c8e50711 ("PCI: Rewrite bridge window head alignment function")
Reported-by: Claude:claude-opus-5-5 <noreply@anthropic.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index ed16ef7c26fa..b3daad8954a4 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1202,6 +1202,13 @@ static resource_size_t calculate_head_align(resource_size_t *aligns,
 			head_align /= 2;
 			remainder -= head_align;
 		}
+
+		/*
+		 * The leftover remainder consists of resources aligned to
+		 * at least align1 so it cannot fill gaps smaller than that.
+		 */
+		if (head_align == align1)
+			remainder = 0;
 	}
 
 	return head_align;

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
-- 
2.47.3

