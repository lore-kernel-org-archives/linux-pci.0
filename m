Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644566;
	b=uZaKsGgvHeNR6gtgw/Br7okb1MxTz1kBnuBI2beZb203dQ48SbmDE5w0X4iV2LkD4T5c
	 9X9pErpFGgCqEgK4/4CRNGUjTvJ1AtQCd/9ISPAuzfLWb+eBR1Tzp6wW50l3YHimR+xS9
	 HjE6g6FVBK8C2KTh0jK+E3syMjh3DmA3m5e8Qi9dp+g3yBXje2tywgmbkY2zp7rq5W0t/
	 XEGQqOkcSO27eQKjxO9RPdG0GRoHzRLuMJza7XwI8IyumLcXHeP4WnY1eGImxMA6Xkjej
	 X8dM+MkXdwzAP7pDlwPUD3PTDuMkOxs5Ajh7lMoiMWIFfiTxCX+h42qFtaSVDZMKo/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644566;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=qN7jtCrTahBwxrfZBQCM8PvWK9Tg3xohgXWkUqPi6XM=;
	b=zQWcvStxT/0ywCEWBtVA7doifLKtNC5RFbi77KPXWiwVY8dOVog0ZxKwg7pUPtHtUamQ
	 IwPF7yki+YgNTHGl9Da5cg4+G/7TYiXdwqtk+9+LfJl0vVkj3RQBKuED4js6K7k2SN5Yg
	 YVIZ5ViWlOeE+ONqBtasIIxygYRzAHEOZLnDdIufo1jihsc+mENQ42p/9wXESPPulxkuZ
	 8ceXDSFd1dMMzthhwFLYalYJoPV4om1bdf593O+SBPy2HHk1nlzrzxnOtIqvifm3Syl2A
	 7gl0VubuMExgWWuiYFIJ5ykq/7rTWPBNmI1A3FQzSoeXp38H/fKY2YJAZl8qBPPrrXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gSuFUp3t;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA03606A6B4;
	Mon,  7 Dec 2026 11:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA03606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gSuFUp3t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qN
	7jtCrTahBwxrfZBQCM8PvWK9Tg3xohgXWkUqPi6XM=; b=gSuFUp3t0wtWLy4jD6
	ft+lZ972IKKiCRvdlUhGbq0jE3FqlZGtwaOaMdjsJ41w20gNtel4qhA6KM+WZXQY
	DmMXDK+Gf+fp5pF9tr09IRkjgozADKSzh+WfCZD3N85fRqOGOf3JQPeDJWAVzzxe
	x+Xp5a4jIit3Z0NjSOTWJ6bsU=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD354aonhZrDhbdNA--.39806S3;
	Mon, 07 Dec 2026 19:55:23 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: linux-pci@vger.kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/8] PCI: Avoid underflow when clipping a resource to a region
Date: Mon,  7 Dec 2026 19:54:57 +0800
Message-ID: <20261207115504.1682865-2-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207115504.1682865-1-hsyysy@163.com>
References: <20261207115504.1682865-1-hsyysy@163.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD354aonhZrDhbdNA--.39806S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zw18Ar4rAryxZr4rtrykGrg_yoW8GFWkpa
	yakayFkr4fXr1xuwsIyr1UXFs8Za4vqFWakF47J3sxA3ZrJryjyFW8tryUKrWUKrZ2gF42
	yFn0yF17Ga17AaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2sjUUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7QsyZmsWnqu-lgAA3T

pci_clip_resource_to_region() represents a resource that does not
intersect the requested region as [start, start - 1].  If start is zero,
start - 1 underflows to the maximum resource_size_t, and the caller can
mistake the resource for a huge valid range.

Use an empty range that cannot underflow and skip it in the caller.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
 drivers/pci/bus.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/bus.c b/drivers/pci/bus.c
index 655ed5343..b489aeca2 100644
--- a/drivers/pci/bus.c
+++ b/drivers/pci/bus.c
@@ -181,10 +181,17 @@ static void pci_clip_resource_to_region(struct pci_bus *bus,
 	if (r.end > region->end)
 		r.end = region->end;
 
-	if (r.end < r.start)
-		res->end = res->start - 1;
-	else
+	if (r.end < r.start) {
+		/*
+		 * The resource does not intersect the region.  Use an
+		 * empty range that does not underflow when res->start
+		 * is zero.
+		 */
+		res->start = 1;
+		res->end = 0;
+	} else {
 		pcibios_bus_to_resource(bus, res, &r);
+	}
 }
 
 static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
@@ -221,6 +228,8 @@ static int pci_bus_alloc_from_region(struct pci_bus *bus, struct resource *res,
 
 		avail = *r;
 		pci_clip_resource_to_region(bus, &avail, region);
+		if (avail.end < avail.start)
+			continue;
 
 		/*
 		 * "min" is typically PCIBIOS_MIN_IO or PCIBIOS_MIN_MEM to
-- 
2.56.1

