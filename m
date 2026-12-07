Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679522;
	b=kc6u1hAcgDnrPEaRoJ8me4kE5xENP4ZOLIxMXbn271xaUAzzFAj29deBJFzPfAZ0O1Ot
	 uVc6BXwISrY4txrnHWYZehYcF59m7eQ1Vl0dthceO5GZeJCLlsOaZMej8H6f+JnppX+6+
	 65nOLz9QQet798ZlzJvfFLiHyEIU9tkhnCa8SMP2rd5l/wTZSAxKUwTojMwbu3N6Lz+aQ
	 G76k9lNgCkC+v+mMh+LfioUfmqHDs7JAW/XD1AmN+QCiFBJTNI/c3gHHlo+adQ87IbhO2
	 jPVSs5LvpPEYAYj288hPj9KRP9Tq4yq7faYNLyKXrwvYzEj0gDZCuceGHf5ZBLaqKLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=r1FOcUFZFfXkPccuyI9eHwUB2XpNO3VVkisESnFgH7I=;
	b=FDzpKfzcowIGNceXoOPBXHyNi8+Wtv7KLPdnMUYFvLkYKuzvVCsomRPsAXb4NY9ku0ge
	 StbZqh74fdEeO3EOOK84V+TMnmf/9xuShy1ZNDXx8HVO7bxJir2BPkid8ujr635C6pxaJ
	 dEyiMSmlBYnwBJ7O8jOQDj4Lu67Egmrhi0xj9b8theFF18hYzSQztimpgMcv0P+N85qNg
	 qbqQnLwRbtf6f0NYdsCGh/MRUFuJLg2NpZG2lH2NtshLJDEborYmyEKraLOzH82Tkyn/s
	 ltCldr7D+JdoN2x+nu/WreUqbkFXAjifJi4xUNkt1zEdZzuLiVg1tKTF0UcXU7ROq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kmT5e3KX;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A3D606A31D;
	Mon,  7 Dec 2026 21:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kmT5e3KX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796679523; x=1828215523;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=r1FOcUFZFfXkPccuyI9eHwUB2XpNO3VVkisESnFgH7I=;
  b=kmT5e3KXYbK7MURl7FJsy+PR7s0HK2SrF0DnQhzBFz7E2BLGy4X8OBIC
   Nkcq4znNStTvliyHW0lQhN7JLkLjHNdEoIQflXJ/aNXZLgAFetKsca6aB
   mU93WbaSK3g5RDO2zc/9HYGpu3+r1ObocIRDkvIsc1DXPOlqlPK+ABttO
   VqwAbgrK3+yhlfCrsCbFJosgPabRbQVEFXqDhSr5gSympKI7VUJlhzVPQ
   M8oFkE0H951Pee7D4MO8D34Dsp0i3QCKO4OHxpDiVyXZfC5QIUocnae+j
   bpubp0Bjl/PG8TJZAFp7tORWyTV5MhDWv1Kj2EsSCQ4spvQGI2VK4pKKs
   w==;
X-CSE-ConnectionGUID: rb5nFZrKRaKpZU9ExXKYLg==
X-CSE-MsgGUID: h3tXM8H4S9Gyoz5ENC7i5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5547260"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5547260"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:42 -0800
X-CSE-ConnectionGUID: dh/17wYmRxirn9QCXIODDA==
X-CSE-MsgGUID: Q/XFZWJzRzy0018WW+aa9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15057670"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.244.41])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 13:38:40 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Subject: [PATCH 6/7] PCI: Disable bridge window if adding its optional size fails
Date: Mon,  7 Dec 2026 23:37:45 +0200
Message-ID: <20261207213748.2954-7-ilpo.jarvinen@linux.intel.com>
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

pbus_size_finish() clears IORESOURCE_DISABLED before adding the window
to realloc_head with pci_dev_res_add_to_list() but ignores a failure of
the memory allocation for the realloc_head entry. A window with zero
required size then stays enabled without any size.

Disable such a window and log an error. A window with a non-zero
required size can still work without its optional size.

Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
---
 drivers/pci/setup-bus.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index c4bd84694f00..7251113ab3cf 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -1096,8 +1096,16 @@ static void pbus_size_finish(struct pci_bus *bus, struct resource *b_res,
 		return;
 
 	b_res->flags &= ~IORESOURCE_DISABLED;
-	pci_dev_res_add_to_list(realloc_head, bus->self, b_res, add_size,
-				add_align);
+	if (pci_dev_res_add_to_list(realloc_head, bus->self, b_res, add_size,
+				    add_align)) {
+		if (!size0) {
+			pci_err(bus->self, "disabling bridge window %pR to %pR (out of memory)\n",
+				b_res, &bus->busn_res);
+			b_res->flags |= IORESOURCE_DISABLED;
+		}
+		return;
+	}
+
 	pci_info(bus->self, "bridge window %pR to %pR add_size %llx add_align %llx\n",
 		 b_res, &bus->busn_res, (unsigned long long)add_size,
 		 (unsigned long long)add_align);
-- 
2.47.3

