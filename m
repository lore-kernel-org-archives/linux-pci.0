Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854268;
	b=tBA4KdIWkk+Za6c0EiDwkC19fMmHE/JWifc6mD1kj9Ge7eXM5XxJg7sczXqHrRiaBCdy
	 s71ieTWB1l6fNvckeIsTFfDJJc6BycItKAK0FerB3OWjZrl34jCk8fKi37hQEge72l/dc
	 E4SifyA/dUdRFBFgBrDcbv8zhKPr31FySfqI1C96TZA33xILBOZhHuQoVtyGOC/WrBxhe
	 iGE0aqK1pU3FC4/RkJFOKBYhRdlgQONWcVQIstS5rjqRtWz09BA9MTDWcCW16C47jG69Q
	 D0QnOEHhGW0U0sn8Vu4FrFPTrBwFRcFXs33owWOj9qi9w/DmpbtMvrtug0IaZZgAEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854268;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TLbgiYdIYeDp/fLWtvnnYEvyj9R9cZ1VqHRNcKLPnKI=;
	b=Q5RvOP6GjfEfTEUSwZbCRI4nSWHfplOyFTscAdRYXEJyJHRduNt9PluEjNIhwaN+WiX4
	 FeHANLnuVaFNTO9JaKJiaHnYeZu3plTm4Ga2VEvvqDeNBrd2FQdBfkylHtq2DgUmWQo3k
	 UL6CiHrH8j6uJOmDmVTK4mQBAGLhhL2qie7t7ta2sIhYQR8kZEpji+dMU05TjMqLLJlcS
	 wwgAYYnVnEGoC6wZg8hiWUfSbkqpl54cVJP4aDV8Mird1yGXyLu8Ng0hjDRJZOFvmslvb
	 4uC64+vYtmLYizZFGySEygk7XMTopKGySslSXRfM98OmH2y2lVSN3tB1lFfQgP26CTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cz8Li+4E;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A0F606A31A;
	Wed,  9 Dec 2026 22:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cz8Li+4E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796854268; x=1828390268;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=J+WqMcC+IbZwKa4Qr5zLhhJ/N7C75iBIda3EEBt4tpQ=;
  b=Cz8Li+4E6MiEZwMhIujzwUGdy0zNOF5GAi6fl2noSFbUvlaWKxgaZsHN
   lxOODXuDkouQdVKZLnSMqKAkyRXUH2iVkrqx9X7SAoUfsu11vkzBjsVGf
   mftrw+36XryaOK9cmqpwb2XrQxpQl1OWn0um8WKRI3f/QICtZNnE8QyLf
   pfAE43gomWJ/ELUncaCIHXgxt7UdAermxvZ5AH/GInLusQiR+wOrX9UD7
   gJennnS345qpkD1cs8fRW7I0EJMvY8XEKuIyfIEFmdfiK/tIMJqzGhBSV
   4LTA6v2h6gl4FmNtLUNcZdSvqDjbRrzCtvmYtpFwTYMw6KWETkI0NYkIH
   Q==;
X-CSE-ConnectionGUID: ofO/D1o7S7CcefTnukFkNQ==
X-CSE-MsgGUID: fGsDaG/IT96asNY1M/2UTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="598787"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="598787"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:11:07 -0800
X-CSE-ConnectionGUID: H4vAv38+S/OiL11bQUeGHg==
X-CSE-MsgGUID: 0A/DUO8ATPydihT4n9TsVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17360371"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.65])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 14:11:05 -0800
From: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
To: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	D Scott Phillips <scott@os.amperecomputing.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 6/6] PCI: Use the saved flags to check failed resources in BAR resize
Date: Thu, 10 Dec 2026 00:10:09 +0200
Message-ID: <20261209221011.2413-7-ilpo.jarvinen@linux.intel.com>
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

When an enabled Expansion ROM fails to be reassigned during a BAR resize,
reset_resource() clears its flags, including IORESOURCE_ROM_ENABLE,
before pbus_reassign_bridge_resources() calls
pci_required_resource_failed(). pci_resource_is_optional() then
considers the ROM optional, pci_required_resource_failed() returns
false, and pci_do_resource_release_and_resize() skips the rollback.
The previously enabled ROM is left unassigned and zeroed.

Decide the optionality of a failed resource from the flags saved into
its struct pci_dev_resource instead.

Fixes: 31af09b3eaf3 ("PCI: Fix failure detection during resource resize")
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: stable@vger.kernel.org
---
 drivers/pci/setup-bus.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/setup-bus.c b/drivers/pci/setup-bus.c
index 9ec2f257fcb5..a05a6f85df9b 100644
--- a/drivers/pci/setup-bus.c
+++ b/drivers/pci/setup-bus.c
@@ -390,13 +390,14 @@ static void pdev_sort_resources(struct pci_dev *dev, struct list_head *head)
 	}
 }
 
-bool pci_resource_is_optional(const struct pci_dev *dev, int resno)
+static bool __pci_resource_is_optional(const struct pci_dev *dev, int resno,
+				       unsigned long flags)
 {
 	const struct resource *res = pci_resource_n(dev, resno);
 
 	if (pci_resource_is_iov(resno))
 		return true;
-	if (resno == PCI_ROM_RESOURCE && !(res->flags & IORESOURCE_ROM_ENABLE))
+	if (resno == PCI_ROM_RESOURCE && !(flags & IORESOURCE_ROM_ENABLE))
 		return true;
 	if (pci_resource_is_bridge_win(resno) && !resource_size(res))
 		return true;
@@ -404,6 +405,13 @@ bool pci_resource_is_optional(const struct pci_dev *dev, int resno)
 	return false;
 }
 
+bool pci_resource_is_optional(const struct pci_dev *dev, int resno)
+{
+	const struct resource *res = pci_resource_n(dev, resno);
+
+	return __pci_resource_is_optional(dev, resno, res->flags);
+}
+
 static void reset_resource(struct pci_dev *dev, struct resource *res)
 {
 	int idx = pci_resource_num(dev, res);
@@ -616,7 +624,8 @@ static bool pci_required_resource_failed(struct list_head *fail_head,
 		if (type && (fail_res->flags & PCI_RES_TYPE_MASK) != type)
 			continue;
 
-		if (!pci_resource_is_optional(fail_res->dev, idx))
+		/* A failed resource may have been reset, use the saved flags */
+		if (!__pci_resource_is_optional(fail_res->dev, idx, fail_res->flags))
 			return true;
 	}
 	return false;
-- 
2.47.3

